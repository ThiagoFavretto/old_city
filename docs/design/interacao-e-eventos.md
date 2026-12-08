# Interação e eventos

## Como era no MegaCity

- Visitar até 6 estabelecimentos de amigos por dia, ganhando reputação, energia, XP e moedas.
- Presentes entre amigos; alguns itens de construção só vinham de amigos.
- "Agitar" a cidade até 3 vezes por dia, um bônus temporário (INCERTO).
- Eventos de marcas reais (lojas da TIM e do Walmart dentro do jogo).

Detalhes e fontes em [referencia-megacity.md](referencia-megacity.md).

## Decisões do Old City

**DECIDIDO (2026-12-06):** o Old City é **online**, com servidor, e a parte social volta: os **vizinhos são os amigos da Steam** (ver [online-e-servidor.md](online-e-servidor.md)).
O sistema de vizinhos entra **no futuro**, depois do jogo base.

| Tema | Decisão |
|---|---|
| Vizinhos | **DECIDIDO**: amigos da Steam que também jogam. Dá para visitar a cidade deles e presenteá-los, ganhando bônus ou Energia extra. Entra no futuro. |
| O que exatamente a visita e o presente dão; limites por dia | DECIDIDO (2026-12-08): ver [Vizinhos: visitas, ajuda e bots](#vizinhos-visitas-ajuda-e-bots) |
| Vizinhos revivem plantas e cargas estragadas, enviam materiais e ocupam cargos nos Edifícios públicos? (como no MegaCity) | DECIDIDO (2026-12-08): sim, como no MegaCity; ver [Vizinhos: visitas, ajuda e bots](#vizinhos-visitas-ajuda-e-bots) |
| Vizinhos bots | **DECIDIDO (2026-12-06)**: até a fase online, 3 a 5 vizinhos bots no carrossel do HUD (ver [interface.md](interface.md#vizinhos-bots)) |
| Presentes / ajuda | DECIDIDO: existem, entre vizinhos. **Pela fonte (acervo):** no começo do MegaCity era **1 presente a cada 12 horas**; depois os presentes viraram pedidos de itens de metas (energia, sementes, credenciais), com retribuição |
| Bônus temporário estilo "agitar a cidade" | **Pela fonte (acervo, 2026-12-07):** "agitar" era usar um item na cidade de um vizinho. Cada cidade podia ser agitada **até 3 vezes por dia**, uma agitação ativa de cada vez, com duração que variava. Exemplos do shopping (2.000 de Ouro cada): **+15% de lucro**, **-15% de Produtos** para abastecer ou **-30% de Energia** para coletar; quem agitava ganhava Energia, XP, Ouro e às vezes virava investidor. Fica para a fase online |
| Eventos do jogo (festas, datas comemorativas, desastres) | **Pela fonte (acervo):** o MegaCity lançava um tema novo a cada 2 a 4 semanas (datas comemorativas, países, praia, festivais), sempre com itens novos na loja, uma sequência de metas e um prêmio. Calendário proposto em [roadmap-atualizacoes.md](roadmap-atualizacoes.md) |
| Marcas reais | Não usar marcas reais — EM ABERTO, a confirmar |

## Vizinhos: visitas, ajuda e bots

**DECIDIDO (Thiago, 2026-12-08)**, com a chance de material ao ajudar bem menor que a normal. O Thiago descreveu a base: a visita tem 5 ações por dia; o visitante ganha parte do que coleta
(Ouro, XP, Produtos) e ajuda o dono (revive plantações, conta para as metas); os bots não mexem na cidade do jogador e servem para quem joga sozinho não travar.

### O que as fontes dizem

- **MegaCity:**
  - Cada visita tinha **5 cliques** nas construções do vizinho. Um bug de maio de 2011 mostrava "Missão cumprida" depois de clicar "todas as 5 vezes nas construções dos vizinhos" (Tudo de MegaCity, 14/05/2011).
  - Na visita o jogador ajudava a colher plantações, receber aluguéis e arrecadar lucros. Ganhava **Ouro, Energia, Produtos, XP e pontos de Reputação**.
    **Quanto maior o nível de reputação, mais visitas com bônus por dia** (Fascinados por MegaCity, 2013). Uma fonte de 2011 fala em até 6 estabelecimentos por dia.
  - **Metas contavam a ajuda:** "arrecade os lucros de 12 Lanchonetes dos seus vizinhos", "colha 7 plantações dos seus vizinhos",
    "arrecade o lucro do Music Hall de seus vizinhos". Também valia com um prédio que o jogador **não tinha**.
  - Agitar era feito na visita, pela seta laranja no canto de cima.
- **CityVille** ([Neighbors](https://cityville.fandom.com/wiki/Neighbors), [Reputation](https://cityville.fandom.com/wiki/Reputation)):
  - Cada visita dá **5 ações de ajuda**, que valem como 5 de Energia mas só podem ser usadas na cidade do vizinho.
  - O **bônus da visita** renova a cada 23 h: 50 moedas, 1 de Energia e 1 XP. A primeira visita a um vizinho novo dá 300 moedas, 5 de Energia e 15 XP.
  - Dá para visitar de novo depois de 12 h e ganhar mais 5 ações, mas sem o bônus.
  - Cada ação dá **1 de Reputação**. O nível de reputação é **quantos vizinhos por dia dão bônus** (nível 1 = 0 pontos, 2 = 10, 3 = 25, 4 = 45, 5 = 70, 6 = 100, depois +100 por nível).
- **Material ao ajudar num prédio que o jogador não tem** (ideia do Thiago): **não confirmado** em nenhuma fonte.

### Proposta

| Tema | Proposta | Origem |
|---|---|---|
| Ações por visita | **5 ações de ajuda**, que não gastam a Energia do jogador. Dá para visitar o mesmo vizinho de novo depois de 12 h, com mais 5 ações | MegaCity e CityVille |
| O que a ação faz | Coletar aluguel, lucro ou imposto pronto; colher plantação ou pesca pronta; **reviver** plantação estragada | MegaCity |
| O que o visitante ganha por ação | 10% do Ouro da coleta (no mínimo 5), 1 XP, 1 de Reputação. Na colheita, também 10% dos Produtos. Tem chance de **material** só de **um quinto** da tabela de queda (Thiago: "porcentagem bem menor"): 1% num edifício público, 0,4% num negócio, cerca de 8% no total na Loja de ferragens. A garantia de 15 coletas não vale na ajuda | MegaCity (Ouro, XP, Produtos e Reputação); as porcentagens e o material são nossos |
| O que o dono ganha | A coleta é dele: o valor vai para a cidade dele, como se ele tivesse coletado, sem gastar a Energia dele | CityVille |
| Bônus da visita | Uma vez por dia por vizinho: 50 de Ouro, +1 de Energia e 1 XP. A primeira visita a um vizinho novo dá 300 de Ouro, +5 de Energia e 15 XP | CityVille |
| Visitas com bônus por dia | Igual ao **nível de Reputação**, com a tabela do CityVille (começa em 1 e sobe com a ajuda dada) | MegaCity e CityVille |
| Metas | Ajudar num prédio do vizinho conta para as tarefas "dos vizinhos", mesmo se o jogador não tiver aquele prédio | MegaCity |
| Agitar | Como já está acima (até 3 vezes por dia em cada cidade) | MegaCity |

### Vizinhos bots

- **Não fazem nada na cidade do jogador** (Thiago, 2026-12-08). Não visitam e não coletam.
- **Dá para visitá-los** como um vizinho de verdade: a cidade de cada bot é fixa, montada num arquivo de dados com prédios de níveis diferentes.
  A visita tem as 5 ações, o bônus diário e conta para as metas "dos vizinhos". Assim as metas sociais não travam quem joga sozinho.
- **Ajuda contra o travamento:** cada bot atende **1 pedido por dia** (botão Pedir): 1 material, 1 Funcionário público ou 1 item de missão.
  Com 5 bots são até 5 por dia, o bastante para não travar e pouco para não substituir as outras fontes.
- Na fase online, os bots continuam para quem tem poucos amigos, e os amigos da Steam entram na mesma lista.
- **Conflito de nomes:** os bots "Lia" e "Dona Cida" de `data/neighbors.json` têm o mesmo nome de personagens das missões. Proposta: trocar os nomes dos bots.

### Notas de implementação

- A visita é uma ação da `GameSim` (`visit_neighbor`, `help_neighbor`), com o horário da última visita em segundos Unix.
- Na fase local, a cidade do bot é só leitura. A ajuda soma os prêmios do visitante e não guarda nada na cidade do bot.

