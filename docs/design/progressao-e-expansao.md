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
| Sistema de níveis por XP | EM ABERTO |
| Missões / metas (lista, tutorial, objetivos longos) | EM ABERTO. **Pela fonte (pesquisa, 2026-12-07):** as metas vinham em sequências de 3 a 7, cada uma com 2 ou 3 tarefas (construir, coletar, colher, abastecer, conseguir itens) e um prêmio pequeno (50 a 15.000 de Ouro, 10 a 1.000 de XP, +2/+6/+12 de Energia, Habilitações ou um item); a última dava o prêmio grande. Muitas residências e prédios só eram vendidos depois de uma meta |
| O que cada nível desbloqueia | EM ABERTO |
| Limite de população e como aumentar | DECIDIDO: Edifícios públicos aumentam o teto (ver [construcoes.md](construcoes.md)) |
| Tamanho inicial do terreno | DECIDIDO (Thiago, 2026-12-07): o mapa começa bloqueado, só com uma parte central liberada para o jogador começar a cidade. Mapa de 96x96 quadrados dividido em seções de 16x16 (6x6 seções); a parte central liberada tem **37x37 quadrados** (Thiago, 2026-12-07; antes eram 3x3 seções, 48x48), em volta da cidade inicial (`start_area` em `data/expansions.json`). Como 37 não é múltiplo de 16, a área inicial não segue as seções: as 8 seções em volta dela ficam com uma faixa bloqueada, e comprar uma delas libera a seção inteira |
| Como expandir o terreno (custo, requisitos) | DECIDIDO (Thiago, 2026-12-07): as expansões são compradas na loja e vão liberando novas seções do mapa. Ver [Expansões](#expansões) abaixo |
| Fim de jogo / metas de longo prazo | EM ABERTO |

## Expansões

DECIDIDO (Thiago, 2026-12-07): o mapa fica bloqueado e o jogador compra expansões na loja para liberar novas seções; uma parte central já vem liberada.

| Tema | Decisão |
|---|---|
| Onde comprar | Loja, aba **Expansões** (cartão "Expansão de terreno"). Ao escolher o cartão, o mapa mostra as seções que podem ser compradas; clicar numa delas pede confirmação e compra |
| Quais seções | Uma seção com parte bloqueada que tenha quadrados dentro da área inicial ou encoste (lado com lado) numa seção já comprada. O modo expansão marca só a parte bloqueada dela. Vale para terra, praia e água |
| Tamanho da seção | DECIDIDO: 16x16 quadrados |
| Preço | DECIDIDO: em Ouro, sobe a cada compra: 2.000, 5.500, 10.500, 16.000, 22.500, 29.500... até 280.500 na última (`prices` em `data/expansions.json`) |
| Outros requisitos | DECIDIDO: as 6 primeiras expansões de terra pedem só Ouro; depois delas, e na praia e na água, entram Habilitações ([itens extras](#itens-extras-nas-expansões), a refinar). Sem nível, vizinhos nem população |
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

**DECIDIDO no design (Thiago, 2026-12-07), sem implementar agora:** o Thiago aprovou a tabela abaixo, mas ela ainda vai ser refinada quando houver mais dados (inventário, metas e coleções). O código continua com a regra de só Ouro até lá.

| Expansão (ordem de compra) | Terra | Praia ou água |
|---|---|---|
| 1ª a 6ª (2.000 a 29.500 de Ouro) | Só Ouro | 2 Habilitações |
| 7ª a 12ª | 2 Habilitações | 4 Habilitações |
| 13ª a 18ª | 4 Habilitações | 6 Habilitações |
| 19ª a 24ª | 6 Habilitações | 8 Habilitações |
| 25ª a 27ª | 8 Habilitações | 10 Habilitações |

- O Ouro continua sendo o da tabela `prices`; as Habilitações se somam a ele.
- Praia e água sempre pedem Habilitações. São as áreas "especiais", como a praia no MegaCity, e é ali que entram os itens de praia.
- **De onde vêm as Habilitações sem vizinhos:** prêmio de metas, troca de coleções e chance ao coletar a futura loja de materiais. Também dá para comprar cada uma por **3 Granas**, como os materiais.
- Ficam no inventário de itens, fora dos 5 recursos e do HUD ([materiais.md](materiais.md)).
- Nível 30 e metas como requisito (no MegaCity, algumas seções pediam isso) ficam de fora desta proposta. Podem voltar nas expansões temáticas do roadmap.

### O que a pesquisa nova mostra sobre as expansões (pesquisa, 2026-12-07)

- **Expansões como prêmio de metas:** de 2013 em diante, sequências de metas davam uma expansão "para colocar onde quiser" (numeradas 7.0, 8.0, 9.0...), às vezes duas.
- **Áreas por Habilitações:** expandir sobre o rio (a "Cascata") pedia Ouro e Habilitações; uma ilha pedia centenas de Licenças (outro nome das Habilitações).
- **Mapas separados:** em 2014 o jogador "viajava" para outros mapas (ilha, cidade do carnaval, serra, polo norte no Natal), cada um com expansões próprias. Entra no roadmap.
