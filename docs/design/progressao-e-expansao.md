# Progressão e expansão

## Como era no MegaCity

- Toda ação dava estrelas (XP); subir de nível liberava novos prédios e itens.
- Missões e metas davam Mega Ouro e XP, e algumas liberavam casas e prédios específicos.
- O limite de população crescia com prédios públicos, permitindo mais casas.
- O terreno podia ser expandido (detalhes INCERTOS).

Detalhes e fontes em [referencia-megacity.md](referencia-megacity.md).

## Decisões do Old City

| Tema | Decisão |
|---|---|
| Sistema de níveis por XP | DECIDIDO (2026-12-08): ver [Níveis e XP](#níveis-e-xp) |
| Missões / metas (lista, tutorial, objetivos longos) | PROPOSTA completa em [missoes-e-progressao.md](missoes-e-progressao.md) (2026-12-07). **Pela fonte (pesquisa, 2026-12-07):** as metas vinham em sequências de 3 a 7, cada uma com 2 ou 3 tarefas (construir, coletar, colher, abastecer, conseguir itens) e um prêmio pequeno (50 a 15.000 de Ouro, 10 a 1.000 de XP, +2/+6/+12 de Energia, Habilitações ou um item); a última dava o prêmio grande. Muitas residências e prédios só eram vendidos depois de uma meta |
| O que cada nível desbloqueia | DECIDIDO (2026-12-08); do 31 em diante os níveis são reserva e ficam exatos quando cada atualização for detalhada): ver [O que cada nível libera](#o-que-cada-nível-libera) |
| Limite de população e como aumentar | DECIDIDO: Edifícios públicos aumentam o teto (ver [construcoes.md](construcoes.md)) |
| Tamanho inicial do terreno | DECIDIDO (Thiago, 2026-12-07): o mapa começa bloqueado, só com uma parte central liberada para o jogador começar a cidade. Mapa de 96x96 quadrados dividido em seções de 16x16 (6x6 seções); a parte central liberada tem **37x37 quadrados** (Thiago, 2026-12-07; antes eram 3x3 seções, 48x48), em volta da cidade inicial (`start_area` em `data/expansions.json`). Como 37 não é múltiplo de 16, a área inicial não segue as seções: as 8 seções em volta dela ficam com uma faixa bloqueada, e comprar uma delas libera a seção inteira |
| Como expandir o terreno (custo, requisitos) | DECIDIDO (Thiago, 2026-12-07): as expansões são compradas na loja e vão liberando novas seções do mapa. Ver [Expansões](#expansões) abaixo |
| Fim de jogo / metas de longo prazo | DECIDIDO (2026-12-08): o jogo não tem fim; ver [Níveis e XP](#níveis-e-xp) |

## Níveis e XP

**DECIDIDO (2026-12-08):** o Thiago aprovou a proposta abaixo (níveis, XP e o que cada nível libera) junto com a ordem do roadmap.

### O que as fontes dizem

- **MegaCity:** o nível máximo era **100** (julho de 2011). Depois dele o XP continuava subindo, mas o jogo não mostrava ("o XP continua subindo normalmente", Tudo de MegaCity, 23/07/2011).
  Nos prints do Thiago os vizinhos estão nos níveis 52 a 58. Subir de nível aumentava o máximo de Energia (pesquisa de 2026-12-07).
  A fonte não diz quanto XP pedia cada nível.
- **CityVille** ([Levels](https://cityville.fandom.com/wiki/Levels), tabela completa em [Levels/0](https://cityville.fandom.com/wiki/Levels/0)):
  - **XP por nível:** sobe aos poucos.

    | Nível | 2 | 5 | 10 | 20 | 30 | 50 | 75 | 100 |
    |---|---|---|---|---|---|---|---|---|
    | XP total | 4 | 78 | 343 | 1.563 | 3.693 | 8.523 | 47.298 | 148.573 |

    Do nível 2 ao 50, cada nível pede de 10 a 250 de XP a mais que o anterior; depois do 50, a diferença cresce bem mais rápido.
  - **Energia máxima:** 12 no nível 1, +1 por nível até o 10 (21), +1 a cada 2 níveis até **30** (nível 28). Depois disso, só por itens. (No Old City cresce mais devagar: ver a tabela abaixo.)
  - **Desbloqueios:** quase todos até o nível 60. Depois disso, aparecem só de vez em quando (85, 90). O jogo ia até o nível 250.

### Proposta

| Tema | Proposta | Origem |
|---|---|---|
| Curva de XP | A **tabela do CityVille** até o 100, igual, porque o XP por coleta também vem dele ([XP e Energia por ação](construcoes.md#xp-e-energia-por-ação)). Fica em `data/levels.json` | CityVille |
| Nível máximo | **100**, como no MegaCity | MegaCity |
| Depois do 100 | O XP continua contando. A cada **10.000 de XP** o jogador ganha um "nível extra" (sem número novo), com o prêmio de subir de nível | MegaCity (XP contínuo) + nosso (prêmio) |
| Prêmio de subir de nível | **Energia cheia** (DECIDIDO 2026-12-08) e mais **Ouro** (nível × 100). **Sem Grana**: no MegaCity subir de nível não dava Grana (pesquisa de 2026-12-07). A tela mostra o que acabou de ser liberado | Energia: CityVille; Ouro: inferido |
| Energia máxima | **DECIDIDO (2026-12-08):** **10** no nível 1, +1 a cada 2 níveis até **20** (nível 21), depois +1 a cada 4 níveis até **30** (nível 61) | Mais lento que o CityVille, a pedido do Thiago |
| Fim de jogo | **Não tem fim.** Depois do capítulo 7 o jogador segue com: as expansões até cobrir o mapa (27), as melhorias dos prédios especiais (4 níveis cada), as atualizações do roadmap, os eventos com prazo e, no online, os vizinhos | Pedido do Thiago; igual ao MegaCity |

### O que cada nível libera

Os níveis da loja que já estão em `data/shop.json` ficam como estão. A proposta completa os buracos com as construções do design,
na ordem dos capítulos de missão. Liberar por **meta** continua valendo: o nível só diz a partir de quando a missão aparece.

| Faixa | O que libera | Ritmo |
|---|---|---|
| **1 a 10** | Loja: Casa de família, Lanchonete (missão 1.2), Hortifrúti, Residência contemporânea, Padaria, Sobrado, Loja de esportes, Edifício simples. Missões dos capítulos 1 e 2: Prefeitura, Correio, Silo. **Praça** (nível 6) e **Campinho** (nível 8, a primeira construção fixa) | 1 coisa por nível |
| **11 a 20** | Loja: Sorveteria, Casa do subúrbio, Loja de bebê, Celeiro vermelho, Loja de sapatos, Pronto-socorro (15), Pet shop e Edifício de bairro (16), Sushi, Bar de sucos, Cenoura, Bar de coquetel, Salão de sinuca. Capítulos 3 a 5: Corpo de Bombeiros, Escola, barcos e praia. **Loja de ferragens** (17, como o Thiago lembra), **Trem** (18, logo depois do Edifício de bairro, que ele pede) e **Shopping** (20) | 1 a 2 por nível |
| **21 a 30** | Loja: Joalheria e Cogumelos (24), Loja de chinelos (28), Cinema e Pimenta (29). Capítulo 7: Rádio (22), Delegacia (24), Cartório (26), Aeroporto (28). **Condomínio** (22), **Arena** (25, por meta) e a **praia leste com o Balneário** (30, o nível da fonte) | 1 a cada 1 ou 2 níveis |
| **31 a 50** | Morango (39) e Melancia (49). Atualizações do roadmap 11 a 20, uma a cada 2 níveis: Festival do Rock, Rei do Mar, Cidade Verde, Festival Japonês, Armazém, Reforma da Sua casa, Banco da Cidade. **Cascata** (45, com Habilitações) | 1 a cada 2 níveis |
| **51 a 100** | Atualizações do roadmap 21 em diante (zoológico, autódromo, distritos, metrô, mapas separados), uma a cada 2 ou 3 níveis, mais as residências altas ("Em breve") | 1 a cada 2 ou 3 níveis |

Os níveis 31 a 100 (reserva, DECIDIDO 2026-12-08) dependem de conteúdo que ainda não existe. Cada atualização do roadmap, quando for feita, recebe o seu nível nesta tabela.
Com a curva do CityVille, do 50 em diante cada nível pede bem mais XP, então dá para espaçar mais os desbloqueios sem o jogador sentir o buraco.

### Notas de implementação

- `data/levels.json`: lista com o XP total de cada nível, a Energia máxima e o prêmio. A `GameSim` sobe o nível quando o XP passa do valor
  e aplica o prêmio na mesma ação que deu o XP.
- O nível de cada item fica no `level` de `data/shop.json`, como hoje.

## Expansões

DECIDIDO (Thiago, 2026-12-07): o mapa fica bloqueado e o jogador compra expansões na loja para liberar novas seções; uma parte central já vem liberada.

| Tema | Decisão |
|---|---|
| Onde comprar | Loja, aba **Expansões** (cartão "Expansão de terreno"). Ao escolher o cartão, o mapa mostra as seções que podem ser compradas; clicar numa delas pede confirmação e compra |
| Quais seções | Uma seção com parte bloqueada que tenha quadrados dentro da área inicial ou encoste (lado com lado) numa seção já comprada. O modo expansão marca só a parte bloqueada dela. Vale para terra, praia e água |
| Tamanho da seção | DECIDIDO: 16x16 quadrados |
| Preço | DECIDIDO: em Ouro, sobe a cada compra: 5.000 (print do MegaCity, 2026-12-08), 5.500, 10.500, 16.000, 22.500, 29.500... até 280.500 na última (`prices` em `data/expansions.json`). O preço de 2.000 da primeira saiu com a opção B abaixo |
| Outros requisitos | **DECIDIDO (Thiago, 2026-12-08, opção B), implementado:** **toda** expansão pede Ouro **e Habilitações**, já a partir da primeira, como no CityVille: 1 na primeira, 2 na segunda... até 10 na décima, depois 12, 14, 16, 18 e 20 (escada do CityVille; ver [Habilitações](#habilitações-implementado-2026-12-08)). Sem nível, vizinhos nem população. Substitui a regra "só a primeira pede só Ouro", do mesmo dia |
| Árvores na área comprada | Continuam lá; viram removíveis quando a seção é liberada (ver [construcoes.md](construcoes.md#árvores-obstáculo)) |

### O que o acervo mostra sobre as expansões (2026-12-07)

O Thiago pediu para tratar o acervo de fontes do MegaCity como verdade. Nas expansões ele diverge da decisão de "só Ouro" tomada no mesmo dia:

| Tema | No MegaCity (acervo) | No Old City hoje |
|---|---|---|
| Custo | Ouro **e Habilitações** ("junte bastante habilitações e compre as novas expansões"); as últimas passavam de 1.000.000 de Ouro | Só Ouro, até 280.500 |
| Requisitos | Algumas seções só a partir do **nível 30**; outras exigiam completar metas | Nenhum |
| Mapa de possibilidades | Tela "Conheça suas possibilidades": **verde** = pode expandir, **azul** = precisa completar metas, **vermelho** = ainda não lançada | Só mostra as seções compráveis |
| Expansões temáticas | Áreas novas lançadas aos poucos (praias, balneário, ilha), cada uma com metas e itens próprios | Uma área só |
| Expansão como prêmio | Eventos davam uma expansão de 12x12 de prêmio | Não existe |

**Habilitação** era um item (não um dos 5 recursos) ganho em metas, coleções e na "Casa do Progresso", uma casa comprada com Grana que dava 2 Habilitações a cada coleta.
No Old City ela entraria como item do inventário, junto com os materiais ([materiais.md](materiais.md)).

O Thiago decidiu (2026-12-07): as primeiras expansões pedem só Ouro e os itens extras entram depois, conforme a tabela de [itens extras](#itens-extras-nas-expansões).

### Itens extras nas expansões

O Thiago lembrou (2026-12-07) que as primeiras expansões pediam **só Ouro**. Os itens extras (como as Habilitações) só apareciam nas expansões mais avançadas e nos terrenos específicos, como a praia.

**Superada para a terra em 2026-12-08** (a coluna Terra foi trocada pela escada de [Habilitações](#habilitações-implementado-2026-12-08); a coluna Praia ou água continua valendo no design). Texto de 2026-12-07: **DECIDIDO no design, sem implementar agora:** o Thiago aprovou a tabela abaixo, mas ela ainda vai ser refinada quando houver mais dados (inventário, metas e coleções). O código continua com a regra de só Ouro até lá.

| Expansão (ordem de compra) | Terra | Praia ou água |
|---|---|---|
| 1ª a 6ª (2.000 a 29.500 de Ouro) | Só Ouro | 2 Habilitações |
| 7ª a 12ª | 2 Habilitações | 4 Habilitações |
| 13ª a 18ª | 4 Habilitações | 6 Habilitações |
| 19ª a 24ª | 6 Habilitações | 8 Habilitações |
| 25ª a 27ª | 8 Habilitações | 10 Habilitações |

- O Ouro continua sendo o da tabela `prices`; as Habilitações se somam a ele.
- Praia e água sempre pedem Habilitações. São as áreas "especiais", como a praia no MegaCity, e é ali que entram os itens de praia.
- **De onde vêm as Habilitações sem vizinhos:** prêmio de metas, troca de coleções e chance ao coletar a futura loja de ferragens. Também dá para comprar cada uma por **3 Granas**, como os materiais.
- Ficam no inventário de itens, fora dos 5 recursos e do HUD ([materiais.md](materiais.md)).
- Nível 30 e metas como requisito (no MegaCity, algumas seções pediam isso) ficam de fora desta proposta. Podem voltar nas expansões temáticas do roadmap.

### Habilitações (implementado, 2026-12-08)

**Atualização (Thiago, 2026-12-08, opção B):** as Habilitações passam a ser pedidas **desde a primeira expansão** (5.000 de Ouro e 1 Habilitação), igual ao CityVille.
`permits` em `data/expansions.json` agora é [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 14, 16, 18, 20] e a missão **Expandindo horizontes** voltou a abrir pelo nível (5).
O texto abaixo explica a decisão anterior (primeira só com Ouro) e fica como histórico.

**O que o Thiago viu no MegaCity:** a aba Expansões mostrava o cartão com **5.000 de Ouro** e o aviso "Necessário: Requer 1 habilitação",
mas o jogador do vídeo já tinha uma expansão feita e ainda tinha a missão "Coloque uma Expansão 0/1" aberta.

**O que o CityVille fazia (wiki, páginas Expansions, Zoning Permit e Expansive Thinking):**

- Cada expansão custava Ouro e **Zoning Permits** (as Habilitações dele): 1 na primeira, 2 na segunda, e assim até 10 na décima;
  depois 12, 14, 16, 18 e 20 (da 15ª em diante), chegando a 40 mais tarde. A partir de dezembro de 2011 também passou a pedir população.
- Permits vinham de presentes dos amigos, postagens no mural, caixas surpresa, Grana (City Cash), metas, a Zoning Permit Center
  e uma **chance ao coletar** a Prefeitura nível 2/3 e a **Loja de ferragens**.
- A primeira meta de expansão (**Expansive Thinking**) aparecia com a dica "talvez você precise de Zoning Permits" e a tarefa era
  **"Tenha 1 expansão"** (contava o que já existia).

**Como resolvemos a inconsistência:** no MegaCity a tarefa era "**Coloque** uma Expansão" (evento), que, como as outras tarefas de colocar,
só conta o que acontece **depois de aceitar** a missão. Então o jogador do vídeo provavelmente fez a primeira expansão antes de a missão aparecer
(ou antes de aceitar), e o cartão de 5.000 com 1 Habilitação já era o da **segunda** expansão. Isso bate com a proposta do Thiago:

1. A primeira expansão custa só Ouro (2.000).
2. Depois dela aparece a missão **Expandindo horizontes** (`requires_expansions: 1` em `data/missions.json`), que pede colocar mais uma expansão.
3. Daqui em diante cada expansão pede Ouro e Habilitações: a segunda, 5.000 de Ouro e 1 Habilitação.

**Implementado:**

- `permits` em `data/expansions.json`: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 14, 16, 18, 20], a escada do CityVille deslocada uma posição
  (a primeira é grátis). Só o 0 e o 1 têm fonte do MegaCity; o resto é **PROVISÓRIO**.
- A Habilitação é um item do inventário (`inventory.permit` no estado), fora dos 5 recursos e do HUD.
- **Fontes (2026-12-08):** a **coleção Cana-de-açúcar** ([colecoes.md](colecoes.md)), que dá 1 Habilitação a cada troca, e a **Loja**, aba Expansões, por 3 Granas cada (PROVISÓRIO). As outras fontes (coleções, um prédio de Grana com
  chance de dar Habilitação ao coletar, prêmios de missão) entram depois.
- O cartão da expansão mostra "Necessário: Requer N Habilitação(ões)", como no MegaCity, e a compra avisa quando falta Habilitação.
- A regra de praia e água pedirem mais Habilitações (tabela acima) continua no design, sem implementar.

### O que a pesquisa nova mostra sobre as expansões (pesquisa, 2026-12-07)

- **Expansões como prêmio de metas:** de 2013 em diante, sequências de metas davam uma expansão "para colocar onde quiser" (numeradas 7.0, 8.0, 9.0...), às vezes duas.
- **Áreas por Habilitações:** expandir sobre o rio (a "Cascata") pedia Ouro e Habilitações; uma ilha pedia centenas de Licenças (outro nome das Habilitações).
- **Mapas separados:** em 2014 o jogador "viajava" para outros mapas (ilha, cidade do carnaval, serra, polo norte no Natal), cada um com expansões próprias. Entra no roadmap.
