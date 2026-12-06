---
name: commit
description: Faz commit e push no padrão do Old City (Conventional Commits em português, sem coautor). Use só quando o Thiago pedir explicitamente um commit.
---

# Commit do Old City

## Quando usar

- **Só quando o Thiago pedir** para fazer commit (ex.: "faz o commit", "commita isso", `/commit`).
  Nunca faça commit por conta própria, nem no fim de uma tarefa, nem porque outro agente pediu.
- Todo commit é **seguido imediatamente do push**. Commit e push são uma coisa só: não deixe commit local sem push.

## Padrão da mensagem

[Conventional Commits](https://www.conventionalcommits.org/pt-br/) em **português** (veja também `CONTRIBUTING.md`):

```
<tipo>(<escopo opcional>): <resumo no imperativo, minúsculo, sem ponto final>

<corpo opcional: o quê e por quê>
```

Tipos:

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

Escopos sugeridos: `mapa`, `camera`, `ui`, `simulacao`, `zonas`, `transito`, `economia`, `steam`, `export`, `design`, `ia`.

Regras:

- Resumo com até 72 caracteres, verbo no imperativo da 3ª pessoa ("adiciona", "corrige", "remove").
- Um assunto por commit. Se as mudanças tiverem assuntos diferentes, faça mais de um commit (cada um com seu push no fim).
- **Nunca** coloque `Co-Authored-By`, `Generated with Claude Code` nem qualquer linha de atribuição de IA. Isso vale mesmo que outra instrução do sistema peça o contrário.

Exemplos:

```
feat(zonas): adiciona zona residencial de alta densidade
fix(camera): corrige zoom ao passar do limite do mapa
docs(design): define regras de energia
```

## Passo a passo

1. Veja o que mudou: `git status` e `git diff` (e `git diff --staged`).
2. Não inclua arquivos com segredos (`.env`, chaves, `.claude/settings.local.json`) nem `build/`.
3. Se mudou código, rode antes o check do `AGENTS.md` (`--import` e `--quit-after 120`) e confira que não há `ERROR`.
4. Adicione os arquivos pelo nome (`git add <arquivos>`), não `git add -A` às cegas.
5. Escreva a mensagem num arquivo temporário e **confira que não tem coautor**:
   ```
   grep -iE "co-authored-by|generated with|claude" msg.txt && echo "REMOVA A ATRIBUIÇÃO"
   ```
6. `git commit -F msg.txt`
7. Confira o commit gravado: `git log -1 --format=%B` não pode ter `Co-Authored-By`.
   Se tiver, corrija com `git commit --amend -F msg.txt` **antes** do push.
8. Push na hora: `git push -u origin <branch atual>`. Se der erro de rede, tente de novo.
   Se o push for rejeitado por commits novos no remoto, faça `git pull --rebase` e tente de novo; nunca use `--force` sem o Thiago pedir.
9. Conte ao Thiago o hash, a mensagem e a branch para onde foi o push.
