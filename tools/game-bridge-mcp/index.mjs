#!/usr/bin/env node
// MCP "game-bridge" do Old City.
// Abre o jogo com a ponte de depuração ligada (addons/game_bridge) e expõe ferramentas
// para tirar prints, mover/clicar/arrastar o mouse, apertar teclas e ler o estado.

import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { StdioServerTransport } from "@modelcontextprotocol/sdk/server/stdio.js";
import { z } from "zod";
import { spawn, spawnSync } from "node:child_process";
import net from "node:net";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";

const HERE = path.dirname(fileURLToPath(import.meta.url));
const PROJECT = process.env.GAME_PROJECT_PATH || path.resolve(HERE, "..", "..");
const GODOT = process.env.GODOT_PATH || "godot";
const PORT = Number(process.env.GAME_BRIDGE_PORT || 9777);
const SHOTS = process.env.GAME_SCREENSHOT_DIR || path.join(os.tmpdir(), "old-city-shots");

let game = null;
let logs = [];

function log(line) {
  logs.push(line);
  if (logs.length > 500) logs = logs.slice(-500);
}

function send(cmd, timeoutMs = 15000) {
  return new Promise((resolve, reject) => {
    const sock = net.createConnection({ host: "127.0.0.1", port: PORT });
    let buf = "";
    const timer = setTimeout(() => { sock.destroy(); reject(new Error("tempo esgotado esperando o jogo")); }, timeoutMs);
    sock.on("connect", () => sock.write(JSON.stringify(cmd) + "\n"));
    sock.on("data", (d) => {
      buf += d.toString("utf8");
      const i = buf.indexOf("\n");
      if (i >= 0) {
        clearTimeout(timer);
        sock.end();
        try { resolve(JSON.parse(buf.slice(0, i))); } catch (e) { reject(e); }
      }
    });
    sock.on("error", (e) => { clearTimeout(timer); reject(e); });
  });
}

async function waitForBridge(ms = 20000) {
  const end = Date.now() + ms;
  while (Date.now() < end) {
    try { return await send({ cmd: "ping" }, 2000); } catch { await new Promise((r) => setTimeout(r, 300)); }
  }
  throw new Error("o jogo não respondeu; veja game_logs");
}

const text = (obj) => ({ content: [{ type: "text", text: typeof obj === "string" ? obj : JSON.stringify(obj, null, 2) }] });
const checked = async (cmd) => {
  const r = await send(cmd);
  if (!r.ok) throw new Error(r.error || "falha");
  return r;
};

// No Windows o executável _console abre o jogo como processo filho; matar só o pai deixa o jogo aberto.
function killGame() {
  if (!game) return;
  if (process.platform === "win32" && game.pid) {
    spawnSync("taskkill", ["/PID", String(game.pid), "/T", "/F"], { stdio: "ignore" });
  } else {
    game.kill();
  }
  game = null;
}

const server = new McpServer({ name: "game-bridge", version: "0.1.0" });

server.tool("game_launch", "Abre o jogo em janela com a ponte de depuração ligada. Fecha antes uma instância aberta por esta ferramenta.",
  { scene: z.string().optional().describe("Cena opcional, ex.: res://scenes/main.tscn") },
  async ({ scene }) => {
    killGame();
    logs = [];
    const args = ["--path", PROJECT];
    if (scene) args.push(scene);
    args.push("--", "--game-bridge", `--game-bridge-port=${PORT}`);
    game = spawn(GODOT, args, { stdio: ["ignore", "pipe", "pipe"] });
    game.stdout.on("data", (d) => d.toString().split(/\r?\n/).filter(Boolean).forEach(log));
    game.stderr.on("data", (d) => d.toString().split(/\r?\n/).filter(Boolean).forEach((l) => log("[stderr] " + l)));
    game.on("exit", (code) => { log(`[jogo encerrado, código ${code}]`); game = null; });
    const info = await waitForBridge();
    return text({ started: true, ...info });
  });

server.tool("game_stop", "Fecha o jogo aberto por game_launch.", {}, async () => {
  if (!game) return text("nenhum jogo aberto");
  killGame();
  return text("jogo fechado");
});

server.tool("game_screenshot", "Tira um print do jogo e devolve a imagem para análise.",
  { name: z.string().optional().describe("Nome do arquivo, sem extensão") },
  async ({ name }) => {
    fs.mkdirSync(SHOTS, { recursive: true });
    const file = path.join(SHOTS, `${name || "shot-" + Date.now()}.png`);
    const r = await checked({ cmd: "screenshot", path: file.replaceAll("\\", "/") });
    const data = fs.readFileSync(file).toString("base64");
    return { content: [
      { type: "image", data, mimeType: "image/png" },
      { type: "text", text: `salvo em ${file} (${r.width}x${r.height})` },
    ] };
  });

server.tool("game_mouse_move", "Move o mouse dentro do jogo (pixels da janela).",
  { x: z.number(), y: z.number() },
  async ({ x, y }) => text(await checked({ cmd: "mouse_move", x, y })));

server.tool("game_click", "Clica em um ponto do jogo (pixels da janela). button: 1 esquerdo, 2 direito, 3 meio.",
  { x: z.number(), y: z.number(), button: z.number().int().optional() },
  async ({ x, y, button }) => text(await checked({ cmd: "click", x, y, button: button ?? 1 })));

server.tool("game_drag", "Arrasta o mouse com o botão pressionado de um ponto a outro.",
  { from: z.tuple([z.number(), z.number()]), to: z.tuple([z.number(), z.number()]), steps: z.number().int().optional(), button: z.number().int().optional() },
  async ({ from, to, steps, button }) => text(await checked({ cmd: "drag", from, to, steps: steps ?? 10, button: button ?? 1 })));

server.tool("game_key", "Aperta e solta uma tecla. Aceita uma letra/dígito (ex.: \"1\", \"W\") ou um keycode da Godot.",
  { key: z.union([z.string(), z.number()]) },
  async ({ key }) => {
    const named = { ESCAPE: 4194305, ENTER: 4194309, SPACE: 32, LEFT: 4194319, UP: 4194320, RIGHT: 4194321, DOWN: 4194322 };
    let code = key;
    if (typeof key === "string") code = named[key.toUpperCase()] ?? key.toUpperCase().charCodeAt(0);
    return text(await checked({ cmd: "key", keycode: code }));
  });

server.tool("game_call", "Chama um método bridge_* da cena atual (ex.: bridge_state, bridge_cell_to_screen) e devolve o resultado.",
  { method: z.string(), args: z.array(z.any()).optional() },
  async ({ method, args }) => text((await checked({ cmd: "call", method, args: args ?? [] })).result));

server.tool("game_logs", "Mostra a saída (print/erros) do jogo aberto por game_launch.",
  { lines: z.number().int().optional() },
  async ({ lines }) => text(logs.slice(-(lines ?? 100)).join("\n") || "(sem saída)"));

process.on("exit", killGame);
await server.connect(new StdioServerTransport());
