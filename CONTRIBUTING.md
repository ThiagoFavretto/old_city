# Padrão de commits

Este projeto usa [Conventional Commits](https://www.conventionalcommits.org/pt-br/) com mensagens em português.

```
<tipo>(<escopo opcional>): <resumo no imperativo, minúsculo, sem ponto final>

<corpo opcional: o quê e por quê>
```

## Tipos

| Tipo | Quando usar |
|---|---|
| `feat` | nova funcionalidade do jogo |
| `fix` | correção de bug |
| `refactor` | mudança de código sem alterar comportamento |
| `perf` | melhoria de desempenho |
| `art` | sprites, sons, fontes e outros assets |
| `docs` | documentação |
| `build` | exportação, configuração do projeto, dependências |
| `chore` | manutenção geral |
| `test` | testes |

## Escopos sugeridos

`mapa`, `camera`, `ui`, `simulacao`, `zonas`, `transito`, `economia`, `steam`, `export`

## Exemplos

```
feat(zonas): adiciona zona residencial de alta densidade
fix(camera): corrige zoom ao passar do limite do mapa
build(export): ajusta preset de exportação para Windows
```

## Regras

- Resumo com até 72 caracteres.
- Um assunto por commit.
- Sem linhas de coautoria (`Co-Authored-By`).

Para usar o modelo de mensagem no editor do git:

```
git config commit.template .gitmessage
```
