# Online e servidor

## Como era no MegaCity

Jogo de navegador dentro do Facebook: a cidade ficava nos servidores da Vostu, o login era a conta do Facebook
e os vizinhos eram os amigos do Facebook que também jogavam. Os cronômetros corriam com o jogo fechado.
Detalhes em [referencia-megacity.md](referencia-megacity.md).

## Decisões do Old City

**DECIDIDO (2026-12-06):**

- O jogo é **online**, com **servidor próprio**, e roda pela **Steam**. Deixa de ser local.
- A cidade de cada jogador fica salva no servidor; os cronômetros correm com o jogo fechado.
- No futuro haverá **vizinhos**: amigos da Steam que também jogam. Dá para visitar a cidade deles e presenteá-los,
  ganhando bônus ou Energia extra (ver [interacao-e-eventos.md](interacao-e-eventos.md)).

| Tema | Status |
|---|---|
| Primeiro local, depois servidor | **DECIDIDO (2026-12-06)**: por enquanto o jogo é local, seguindo as práticas da fase local abaixo, prontas para migrar |
| Separação cliente e servidor | **Reforçado pelo Thiago (2026-12-08):** tudo é desenvolvido já pensando em separar cliente e servidor. O jogo roda local para testar e definir o jogo, mas cada regra nova segue as práticas abaixo (só a `GameSim` muda o estado, ações validadas, cronômetros por horário, números em `data/`), para a migração não virar um desafio técnico |
| Compras com dinheiro real (microtransações) | DECIDIDO (2026-12-08): compras pela Steam, validadas e creditadas pelo servidor, nunca pelo cliente. Ver [identidade.md](identidade.md#modelo-de-venda-microtransações) |
| Linguagem do servidor | **DECIDIDO (2026-12-06)**: TypeScript (Node.js) |
| Resto da arquitetura do servidor (PostgreSQL, HTTP, login Steam) | Proposta abaixo; detalhar quando chegar a fase online |
| Jogar sem internet | EM ABERTO (proposta: não; o servidor é obrigatório) |
| Onde hospedar e quanto custa | EM ABERTO |
| Conta Steamworks (App ID e chave da Web API) | EM ABERTO: necessária para o login real |

## Fase local, preparada para o servidor (DECIDIDO)

Até haver algo jogável, o jogo roda local, mas organizado para virar online sem reescrever tudo:

- **Regras separadas da tela:** um módulo de simulação (`scripts/sim/`) decide tudo (coletar, plantar, gastar Energia); a interface só mostra e pede ações.
- **Ações como comandos:** cada ação do jogador vira um pedido (`{"acao": "coletar", "predio": 12}`) entregue à simulação, que aceita ou recusa. Depois, o mesmo pedido vai para o servidor.
- **Cronômetros por horário**, não por quadro: guarda-se quando começou, e o tempo restante é calculado pelo relógio. Já funciona com o jogo fechado.
- **Estado em dados simples** (dicionários/JSON), salvo em arquivo local por enquanto. Esse formato vira o que o servidor guarda.
- **Números em `data/`**, lidos pela simulação. O servidor vai ler os mesmos arquivos.

Na mudança para o servidor, os números e o formato do estado ficam; a lógica das regras (pequena) é portada para o servidor, e a simulação local pode continuar como previsão na tela.

## Proposta de arquitetura do servidor (para a fase online)

### Recomendação: servidor próprio em TypeScript (Node.js) com PostgreSQL

- **Servidor autoritativo:** o cliente só pede ações ("coletar a casa 12", "plantar morango no espaço 3").
  O servidor confere tudo com o relógio dele (cronômetro, Energia, Ouro, armazém), aplica e devolve o novo estado.
  Assim ninguém trapaceia mudando o relógio do PC ou editando arquivos.
- **API HTTP com JSON.** Um city-builder como o MegaCity não precisa de tempo real a cada quadro:
  cada clique é uma requisição curta, como um site. É simples de hospedar, testar e depurar.
- **Tempo calculado na hora:** o servidor guarda quando cada cronômetro começou, e não fica rodando nada em loop.
  A Energia que recarrega é calculada pela diferença de horário quando o jogador abre o jogo.
- **Mesmos dados de balanceamento:** os arquivos de `data/` (custos, tempos, recompensas) são lidos pelo servidor e pelo cliente.
  O servidor é quem vale; o cliente usa os dados só para mostrar a interface.
- **PostgreSQL** guarda jogadores, prédios e o histórico de ações. É o "save" do jogo.
- **Pasta `server/`** no mesmo repositório, com o próprio `package.json` e testes automáticos das regras.

### Login pela Steam

1. O cliente, com o addon **GodotSteam**, pede um ticket à Steam (`GetAuthTicketForWebApi`).
2. Envia o ticket ao servidor, que confirma com a Steam (`ISteamUserAuth/AuthenticateUserTicket`) e recebe o SteamID verdadeiro.
3. O servidor devolve um token de sessão, usado nas próximas requisições.
4. Em desenvolvimento, sem Steam, há um login de teste que só funciona no servidor local.

O servidor guarda só o SteamID e o nome de exibição: nenhum dado pessoal além disso.

### O que muda no cliente Godot

- Um autoload `Api` faz as requisições e avisa por sinais quando o estado chega.
- `CityResources` e os prédios passam a refletir o estado que veio do servidor, em vez de calcular sozinhos.
- O clique mostra a resposta na hora (animação, número subindo) e corrige se o servidor recusar.
- A skill `save-systems` deixa de ser necessária para o save da cidade (o save é o servidor); continua útil para configurações locais.

### Alternativas consideradas

| Opção | Prós | Contras |
|---|---|---|
| **Servidor próprio TS + PostgreSQL** (recomendado) | Simples, controle total, regras testáveis, fácil de hospedar | Amigos e presentes precisam ser feitos por nós |
| [Nakama](https://heroiclabs.com/docs/nakama/client-libraries/godot/) (open source, auto-hospedado) | Já traz login Steam, amigos, armazenamento e lógica no servidor | Mais uma plataforma para aprender e operar; o cliente Godot 4 é pouco atualizado e há relatos de erro no login Steam |
| Servidor em Godot headless | Mesma linguagem do cliente | Feito para multiplayer em tempo real; pesado e desnecessário para um jogo de cliques |
| Só Steam Cloud (sem servidor) | Barato | Não é autoritativo: fácil de trapacear, e não permite visitar vizinhos |

### Ordem sugerida

1. Servidor local mínimo: login de teste, carregar a cidade e uma ação (coletar uma Residência), com testes.
2. Cliente Godot falando com o servidor local (autoload `Api`), HUD vindo do servidor.
3. Prédios, cronômetros, Energia e Produtos no servidor, tipo por tipo.
4. GodotSteam e login Steam real (precisa da conta Steamworks e do App ID).
5. Servidor de teste hospedado (staging).
6. Vizinhos: amigos da Steam, visitas e presentes.

### Riscos

- Sem servidor no ar, ninguém joga: precisa de hospedagem confiável e backup do banco.
- Custo mensal de hospedagem enquanto o jogo existir.
- Mais código para manter (cliente e servidor).
