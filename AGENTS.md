# AGENTS.md

Guia para agentes de IA (Claude e outros) que trabalham neste repositório. Leia inteiro antes de mudar qualquer coisa.

## O projeto

**Old City** (nome provisório) é um city-builder isométrico para PC, com destino à Steam, que revive a experiência do MegaCity (Vostu, 2011–2016).

- **Mecânicas, sistemas, números e ritmo:** o mais fiéis possível ao MegaCity. Na dúvida, siga como o MegaCity fazia (veja `docs/design/referencia-megacity.md`).
- **Visual e som:** mesmo gênero e época, isométrico, colorido e cartunesco, com identidade própria do Old City.
- **Nome, logos, sprites, músicas e textos:** criações originais do projeto, sem copiar nem imitar de perto os do MegaCity.
  Assets de terceiros só com licença livre e origem anotada em `assets/CREDITS.md`.

## Stack

- **Godot 4.7.2** (versão padrão, não Mono) com **GDScript**.
- Plataforma alvo: **Windows x86_64**, distribuição pela **Steam** (integração futura via GodotSteam em `addons/`).
- **Online no futuro:** servidor em **TypeScript (Node.js)**. Por enquanto o jogo é local, mas pronto para migrar (veja abaixo e `docs/design/online-e-servidor.md`).
- Renderização 2D isométrica, tiles de 64x32 px.

## Estrutura

```
project.godot        configuração do projeto
export_presets.cfg   preset "Windows Desktop" -> build/windows/
scenes/              cenas .tscn (main.tscn é a cena inicial)
scripts/             GDScript, organizado por domínio
  world/             mapa, grade e simulação da cidade (CityMap)
  camera/            câmera
  sim/               simulação: estado da cidade, regras e save local (GameSim)
  ui/                HUD (barra de recursos)
assets/              sprites, audio, fonts
data/                dados de balanceamento (JSON ou Resources .tres)
addons/              plugins do Godot (game_bridge: ponte de depuração para a IA)
tools/               ferramentas fora do jogo (game-bridge-mcp; tem .gdignore)
docs/                documentação de design (GDD, decisões)
build/               builds exportados (ignorado pelo git)
```

## Como rodar e exportar

Executável da Godot nesta máquina:
`%LOCALAPPDATA%\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.7.2-stable_win64_console.exe`
(chamado abaixo de `godot`).

```
godot --headless --path . --import                      # reimporta e checa scripts
godot --headless --path . --quit-after 120              # roda a cena principal sem janela
godot --headless --path . --export-release "Windows Desktop" build/windows/OldCity.exe
```

Depois de mudar código, rode pelo menos os dois primeiros comandos e confira que não aparece `ERROR` nem `SCRIPT ERROR` na saída.

## Ferramentas de IA (MCP)

Configuradas em `.mcp.json` (escopo do projeto; o Claude Code pede aprovação na primeira vez e só carrega depois de reiniciar a sessão).

- **godot** ([Coding-Solo/godot-mcp](https://github.com/Coding-Solo/godot-mcp), via npx): `run_project`, `get_debug_output`, `stop_project`, `launch_editor`, `create_scene`, `add_node` etc. Use para rodar o jogo e ler erros e avisos.
- **game-bridge** (nosso, em `tools/game-bridge-mcp/`): abre o jogo em janela com a ponte `addons/game_bridge` ligada e oferece
  `game_launch`, `game_screenshot`, `game_click`, `game_drag`, `game_mouse_move`, `game_key`, `game_call`, `game_logs`, `game_stop`.
  - `game_call` só chama métodos `bridge_*` da cena atual. Hoje existem `bridge_state()` (ferramenta, construções do mapa e os 5 recursos), `bridge_cell_to_screen(x, y)`, `bridge_set_resource(chave, valor)` (muda um recurso para testar o HUD), `bridge_ui()` (centro na tela de cada botão do HUD de baixo e se há janela aberta), `bridge_place(id, x, y)` (coloca uma construção da loja com o canto de cima no lote x,y), `bridge_zoom(valor)` (zoom da câmera), `bridge_focus(x, y)` (centraliza a câmera num lote), `bridge_tool(id)` (escolhe a ferramenta: id da loja, `move`, `rotate`, `demolish` ou `expand`), `bridge_pedestrians()` (moradores andando: entidades, pessoas, se estão em grupos e clientes indo aos negócios), `bridge_show_shoppers(on)` (só visual: faz todo negócio ligado à rua chamar clientes, para vê-los no Teste IA), `bridge_trees()` (árvores-obstáculo na área liberada e na bloqueada), `bridge_clear_tree(x, y)` (remove a árvore como o clique), `bridge_expansions()` (seções liberadas, as que dá para comprar, o preço e as Habilitações pedidas e no inventário) `bridge_buy_expansion(sx, sy)` (compra a seção sem a confirmação), `bridge_status()` (ícone, ação e texto de cada construção com coleta, abastecimento ou plantação), `bridge_click_building(x, y)` (clica na construção como o jogador, com a barrinha de 3 segundos) `bridge_skip_time(segundos)` (adianta o relógio do jogo), `bridge_collections()` (coleções com quantidades e prêmio), `bridge_open_collections(página)` (abre a janela das Coleções), `bridge_trade_collection(id)` (troca uma coleção completa), `bridge_set_collectibles(id, [5 números])` (só no Teste IA), `bridge_session()` (modo, Teste IA e arquivo do save) e `bridge_reset_test()` (recomeça do zero o save do Teste IA; recusa fora dele).
  - A ponte só liga com `-- --game-bridge` em build de debug; nunca roda no jogo normal nem no build exportado.
  - Precisa de `npm install` em `tools/game-bridge-mcp/` numa máquina nova.

Fluxo para verificar mudanças visuais: `game_launch` → interagir → `game_screenshot` → analisar a imagem → conferir com `game_call bridge_state` → `game_stop`.
Ao criar mecânicas novas, adicione métodos `bridge_*` na cena para a IA conseguir ler o estado e achar posições na tela.

## Arquitetura: local agora, servidor depois

O jogo roda local, mas tudo é escrito para migrar para o servidor sem reescrever a interface:

- **Só a simulação (`GameSim`, em `scripts/sim/`) muda o estado.** A interface lê o estado e pede ações com `sim.execute({"action": ...})`, que devolve `{"ok": true}` ou `{"ok": false, "error": ...}`.
- **Toda regra nova é uma ação** em `GameSim.execute`, validada lá (Energia, Ouro, cronômetro, armazém). Nunca mude recursos direto da interface.
- **Cronômetros por horário:** guarde o horário de início em segundos Unix (`sim.now()`) e calcule o restante; nunca conte quadros nem use `Timer` para regra de jogo.
- **Estado só com dados simples** (int, String, Array, Dictionary), salvo em `user://city_save.json` com `version`. Mudou o formato? Suba `SAVE_VERSION` e trate o save antigo.
- **Números de balanceamento em `data/`**, que o servidor também vai ler.

## Skills

Em `.claude/skills/`: `commit` (do projeto) e, de terceiros (origem em `.claude/skills/THIRD_PARTY.md`),
`godot-gdscript`, `godot-resources`, `godot-ui-control` e `save-systems`.
Mantenha a lista curta; só adicione uma skill nova com o OK do Thiago.

## Estilo de código

- Siga o [guia de estilo oficial do GDScript](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_styleguide.html): tabs, `snake_case` para funções e variáveis, `PascalCase` para classes e nós, `CONSTANTES_EM_MAIÚSCULO`.
- Use tipagem estática sempre (`var x: int`, `func f() -> void`, `:=`).
- Use `class_name` em scripts reutilizáveis.
- Comentários e textos de interface em **português**; nomes de código (variáveis, funções, classes) em **inglês**.
- Sinais para comunicação entre sistemas; evite caminhos frágeis como `get_node("../../X")`.
- Dados de balanceamento (custos, demanda, taxas) ficam em `data/`, não fixos no código.
- Mudanças pequenas e focadas. Não reescreva sistemas inteiros sem pedir.

## Commits

- [Conventional Commits](https://www.conventionalcommits.org/pt-br/) em português, veja `CONTRIBUTING.md`.
  Ex.: `feat(zonas): adiciona zona residencial de alta densidade`.
- **Nunca** adicione `Co-Authored-By` nem qualquer linha de atribuição de IA (também desligado em `.claude/settings.json`).
- Só faça commit quando o Thiago pedir, e todo commit é seguido do push na hora. O passo a passo está na skill `.claude/skills/commit/SKILL.md` (`/commit`).

## Design do jogo

Decisão central: as mecânicas seguem o mais perto possível do MegaCity (colocar prédios e coletar, estilo CityVille), com nome, arte, sons e visual originais.
**Menu inicial** (`scenes/menu.tscn`, cena de abertura): **Novo jogo** (cidade inicial do zero no save do Thiago, `user://city_save.json`; pede confirmação se já existe um), **Continuar** (carrega esse save) e **Teste IA** (save da IA, `user://ai_test_save.json`, com construção livre, sem custos nem desbloqueios, Energia sempre cheia e tempos instantâneos: `test_mode` na `GameSim`). O modo fica em `GameSession` (`scripts/sim/game_session.gd`).
**A IA só testa no Teste IA e nunca abre, grava nem apaga o save do Thiago.** Com a ponte ligada, o jogo abre direto no Teste IA; Esc no jogo volta ao menu (lá, `bridge_menu()` dá a posição dos botões e `bridge_start_test()` reabre o Teste IA). Testes sem janela (`GameSim.new()` sem menu) não gravam save.

Estado atual: protótipo com grade isométrica 96x96, câmera (WASD, arrastar, zoom; começa em 80%), cidade inicial vinda de `data/start_city.json`, HUD dos 5 recursos, barra de baixo (população, vizinhos bots, baú e a barra da loja que entra no lugar dos vizinhos) e construções da loja colocadas no mapa com o tamanho de cada uma, sem sobrepor (custam Ouro ou Grana; as construções ficam no estado da `GameSim`; o save é gravado a cada ação, no arquivo escolhido pelo menu inicial), água à esquerda e embaixo, com bordas retas, praia e encosta (`data/terrain.json`), mapa bloqueado com a parte central liberada e expansões compradas na loja (`data/expansions.json`; da segunda em diante pedem Habilitações, compradas na loja com Grana), árvores-obstáculo que custam Energia para remover (`data/obstacles.json`), moradores andando nas calçadas (`scripts/world/pedestrians.gd`, só visual), limites de população e Produtos vindos das construções, Energia com recarga de 5 minutos, coletas com cronômetro e barrinha de 3 segundos, negócios com abastecimento e clientes (moradores nascem perto e andam até o negócio), plantações, subida de nível, obras em etapas com Energia (ações `build_step` e `inaugurate`; campos `build` e `opened` na construção), casas e negócios que só funcionam ligados a Rua, Calçada ou Trilha, Energia acima do máximo (regras em `data/collect.json`) e Coleções no Baú, que soltam itens ao coletar e colher e são trocadas por prêmios (`data/collections.json`).

As regras e definições do jogo ficam em **`docs/design/`**, um arquivo por mecânica, com índice em `docs/design/README.md`.
Antes de trabalhar em uma mecânica, leia o arquivo dela; quando o Thiago decidir algo, atualize o arquivo.
Itens marcados **EM ABERTO** ainda não foram decididos: não implemente nada deles sem confirmar com o Thiago.
