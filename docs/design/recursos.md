# Recursos

## Como era no MegaCity

| Recurso | Como ganhava | Como gastava |
|---|---|---|
| Mega Ouro (moeda comum) | Aluguéis, lucro de comércios, missões, visitas a amigos | Construções, sementes, expansão |
| Mega Grana (moeda premium) | Dinheiro real (raramente jogando) | Itens especiais, energia |
| Energia | Recarga com o tempo, presentes de amigos, Mega Grana | Cada ação |
| Estrelas / XP | Toda ação (colher, construir, coletar, metas) | Não se gasta: sobe o nível |
| Mercadorias | Plantação e pesca | Abastecer comércios |
| Reputação | Visitar vizinhos | Não se gasta: libera mais visitas |
| Itens de construção (ex.: canetas, lâmpadas) | Amigos | Concluir prédios públicos |

Detalhes e fontes em [referencia-megacity.md](referencia-megacity.md).

## Decisões do Old City

**DECIDIDO (2026-12-06):** o jogo tem **5 recursos** e a economia se baseia neles. Não há outros recursos.

| Recurso | O que é | Como ganhar | Como gastar | Mostrado no HUD |
|---|---|---|---|---|
| **Ouro** | Moeda comum (equivale ao Mega Ouro) | Coleta nas Residências e nos Negócios, com bônus em % das Decorações (outras fontes EM ABERTO) | Construções, compras comuns e plantas para plantar (detalhes EM ABERTO) | Valor (ex.: 71.873) |
| **Grana** | Moeda rara, o "cash" do jogo | EM ABERTO (sem dinheiro real? ver [identidade.md](identidade.md)) | Acelerar construções, comprar itens exclusivos e restaurar plantas estragadas | Valor (ex.: 2) |
| **Energia** | Limite de ações (como no MegaCity) | Recarga de **+1 a cada 3 minutos**; prédios ou mecanismos que dão Energia (ver abaixo) | Cada coleta nas Residências e nos Negócios, cada colheita e limpar planta estragada (outras ações e quanto: EM ABERTO) | Atual/máximo com barra (ex.: 10/10) |
| **Produtos** | Quantidade de comida guardada (produtos), com limite de armazenamento que os silos aumentam | Colheita das plantações (Agricultura) e pesca dos barcos (Barcos) | Os Negócios exigem Produtos para produzir Ouro | Atual/capacidade (ex.: 309/600) |
| **XP** | Experiência; não se gasta, sobe o nível | Um pouco a cada coleta nas Residências e nos Negócios, a cada colheita e a cada clique de etapa de construção (outras fontes EM ABERTO) | — | Nível com barra de progresso (ex.: Nível 12) |

Consequências:

- **Mercadorias** do MegaCity viram os **Produtos** (comida).
- **Reputação** não existe no Old City. (A fonte (pesquisa, 2026-12-07) confirma que o MegaCity tinha pontos de reputação por ajudar vizinhos; isso fica para a fase online, em [interacao-e-eventos.md](interacao-e-eventos.md).) **Itens/materiais de construção** voltaram com os Edifícios públicos: **PROPOSTA** de que sejam itens num inventário, fora dos 5 recursos e do HUD (ver [materiais.md](materiais.md)).
- **População atual / máxima** existe, mas não é um dos 5 recursos: as Residências aumentam a população e os Edifícios públicos aumentam o máximo (ver [construcoes.md](construcoes.md)).
- Os recursos são ganhos e gastos pelos prédios, que geram e consomem cada um (detalhes por tipo em [construcoes.md](construcoes.md)).
- **Saldo inicial (pela fonte (pesquisa, 2026-12-07)):** duas fontes dizem que o jogador começava com **15 de Grana**, e uma delas com **5.000 de Ouro**. `data/resources.json` passou a usar esses valores.
- **Valores iniciais (DECIDIDO 2026-12-07):** Energia máxima **10** e limite de Produtos **100**, que vem do **Celeiro inicial** da cidade. Os outros valores iniciais e a tabela de XP por nível: **EM ABERTO** (recarga da Energia decidida abaixo).
  Os números atuais em `data/resources.json` são provisórios, só para o HUD ter o que mostrar.

### Energia

**DECIDIDO (2026-12-06):**

- A Energia **limita as ações**: o jogador precisa voltar ao jogo periodicamente. Esse limite de ações aumenta com a progressão.
- Recarga de **+1 a cada 3 minutos** (no CityVille era a cada 5).
- O máximo será **bem maior** que o do CityVille (12 no nível 1, até 30).
- Haverá **mecanismos ou construções que dão Energia**, para o jogador não ficar preso muito tempo sem Energia.
- As etapas de construção **não gastam Energia** por enquanto (ver [construcoes.md](construcoes.md#construção-ruas-e-primeiros-números)).

EM ABERTO:

| Assunto | Status |
|---|---|
| Máximo inicial e como ele cresce (por nível? por construção?) | **Pela fonte (pesquisa, 2026-12-07):** o máximo de Energia cresce **ao subir de nível**. Quanto por nível: EM ABERTO |
| Quais mecanismos e construções dão Energia, e quanto | **Pela fonte (pesquisa, 2026-12-07):** metas davam +2, +6 ou +12 de Energia; havia prédios geradores (estação de reciclagem, torres de energia limpa que davam centenas de Energia por clique), presentes de vizinhos e compra com Grana. Um banco central e um "coletor" deixavam coletar sem gastar Energia. Números do Old City: EM ABERTO |
| Subir de nível enche a Energia (como no CityVille)? | PROPOSTA |

### HUD dos recursos

**DECIDIDO:** barra no topo da tela com os 5 recursos, na ordem Ouro, Grana, Energia, Produtos e XP,
seguindo o layout de referência do Thiago (cápsulas com ícone redondo à esquerda e valor no meio).
Arte e ícones são próprios do Old City (desenhados no código por enquanto, até haver arte final).

### Bônus diário

**Pela fonte (acervo, 2026-12-07):** no MegaCity, entrar no jogo em dias seguidos dava um prêmio que crescia a cada dia. Se o jogador falhasse um dia, voltava ao dia 1.

| Dia | Prêmio |
|---|---|
| 1 | 1.000 de Ouro |
| 2 | 2.000 de Ouro |
| 3 | 3.000 de Ouro |
| 4 | 5 de Energia |
| 5 | 1 de Grana |

Ainda não implementado. Como dá Grana, conversa com a decisão de como se ganha Grana (EM ABERTO).

### Itens fora dos 5 recursos (acervo)

O MegaCity também tinha itens que não apareciam no HUD: **Habilitações** (usadas nas expansões; ver [progressao-e-expansao.md](progressao-e-expansao.md)), itens de **coleções** (caíam ao coletar casas, negócios e plantações) e itens pedidos aos amigos para metas (como as Sementes Mágicas, que aceleravam plantações).
Isso confirma a proposta de um **inventário de itens** fora dos 5 recursos ([materiais.md](materiais.md)).

> Histórico: o recurso **Produtos** se chamava "Estoque" até 2026-12-06.
