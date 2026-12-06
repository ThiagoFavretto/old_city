# old_city

City-builder isométrico original para PC (alvo: Steam), feito em **Godot 4.7** com **GDScript**.

## Requisitos

- Godot 4.7.2 (versão padrão, não a Mono): `winget install GodotEngine.GodotEngine`
- Templates de exportação 4.7.2 (Editor > Gerenciar Templates de Exportação)

## Como abrir

1. Abra o Godot e clique em **Importar**.
2. Selecione o arquivo `project.godot` desta pasta.
3. Aperte **F5** para rodar.

## Controles do protótipo

| Tecla | Ação |
|---|---|
| 1 a 5 | Rua, Residencial, Comercial, Industrial, Demolir |
| Clique/arraste esquerdo | Construir no lote |
| WASD / setas / botão do meio | Mover a câmera |
| Roda do mouse | Zoom |
| Esc | Sair |

## Estrutura

```
scenes/          cenas (.tscn)
scripts/         código GDScript
  world/         mapa e simulação da cidade
  camera/        câmera
assets/          sprites, áudio e fontes
data/            dados de balanceamento (JSON/Resources)
addons/          plugins do Godot (ex.: GodotSteam no futuro)
docs/            documentação de design
```

## Exportar para Windows

Projeto > Exportar > "Windows Desktop". O build vai para `build/windows/` (ignorado pelo git).

## Commits

Seguimos Conventional Commits em português. Veja [CONTRIBUTING.md](CONTRIBUTING.md).
