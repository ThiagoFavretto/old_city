# Missões e progressão

As missões (no MegaCity, **metas**) são o que guia o jogador do começo ao fim: cada uma pede poucas tarefas,
dá um prêmio e libera a próxima, e as linhas de missão vão abrindo construções, recursos e áreas novas da cidade.
Pesquisa e proposta feitas em 2026-12-07 a pedido do Thiago; nada aqui está implementado.

## Como era no MegaCity

### A janela da meta (print do Thiago, primeira meta do jogo)

- Título grande **"HORA DO LANCHE!"**, um personagem (um cozinheiro) e uma frase curta de história:
  os novos moradores querem um bom lugar para comer.
- Lista de tarefas, cada uma com contador:
  1. Compre e coloque 1 Lanchonete (0/1)
  2. Construa 1 Lanchonete (0/1)
  3. Compre e coloque 2 Ruas (0/2)
- Uma **dica** dizendo em que aba da loja achar cada coisa (Lanchonete em Negócios, Ruas em Decorações).
- Botão **Aceitar**. Nesse momento a cidade tinha população 50/150.

### Ícones de meta no canto esquerdo e o caderno

- Cada meta ativa aparece como um **ícone redondo no canto esquerdo** da tela, com o número de metas daquele grupo.
  No print há o hambúrguer (a Hora do lanche) e um **casal de moradores**.
- O blog oficial (6/5/2011) explica: quando havia muitas metas, aparecia um **caderno de metas** no canto da tela.
  Nele o jogador via todas as metas abertas e **ativava** as que queria fazer primeiro; só as ativadas ficavam como
  ícones na esquerda. Com poucas metas, o caderno não aparecia e as metas ficavam direto no canto.
- O **casal** é outra meta ativa ao mesmo tempo que a do lanche. Pela época (população 50/150) e pelo desenho,
  provavelmente era a linha dos **moradores e da população** (colocar casas, coletar aluguel, chegar a X moradores).
  **INCERTO:** não achamos o texto dessa meta.

### Como as metas funcionavam

| Tema | Como era | Fonte |
|---|---|---|
| Formato | Sequências de **3 a 7 metas** com uma história e personagens; cada meta com **1 a 3 tarefas** | Acervo e pesquisa ([referencia-megacity.md](referencia-megacity.md)) |
| Tarefas | Comprar e colocar, construir (terminar a obra), coletar, colher, abastecer, ter X moradores, pedir itens aos amigos, agitar, contratar, visitar vizinhos | Acervo, print |
| Prêmios | Ouro (50 a 15.000), XP (10 a 1.000), Energia (+2, +6, +12), Habilitações e itens. A última meta da sequência dava o **prêmio grande**: um prédio que ia para o **Baú** | Acervo e pesquisa |
| Desbloqueio | Muitas residências, negócios e plantações só eram vendidos depois de uma meta ("Uma meta" na loja) | Imagens da loja e acervo |
| Exemplos do começo | "Bom apetite" liberava o **Correio**; metas da **Sorveteria**; metas da **Grande Praça**; "Contratação e Upgrade do MegaCampo" (maio de 2011) | Blogs de 2011 |
| Sistemas novos por meta | A **Estação Central** do trem vinha no Baú depois de metas; depois os trilhos e as estações eram comprados na loja (junho de 2011) | Blog oficial |
| Melhorias | Praça, shopping, condomínio, arena e trem subiam até o nível 4 com **3 metas** e depois **3 contratações** por nível | Acervo |
| Metas com prazo | No fim do jogo (2015–2016) as metas de evento tinham **prazo de 2 a 6 dias** e 1 a 6 partes; quem não fazia uma parte podia **pagar uma multa** (Grana) para passar dela | Guia de Metas (blog), 2016 |
| Itens pedidos | Metas e prédios pediam itens aos amigos: café para o maquinista do trem, assinaturas para o Cartório, malas no aeroporto, materiais dos edifícios públicos | Blog oficial e acervo |

### O esqueleto do CityVille (base do MegaCity)

A [wiki de Goals do CityVille](https://cityville.fandom.com/wiki/Goals) lista as metas do lançamento em ordem.
Usamos a **forma** dessa progressão (o que vem antes do quê), não os nomes nem os personagens:

1. Dar nome à cidade, primeiro bairro (50 moradores), receber produtos, plantar e colher.
2. Primeiro negócio (padaria): comprar, abastecer e coletar.
3. Bandeira da cidade, que libera a **prefeitura**; construir e contratar a prefeitura.
4. Limpar árvores, jardins e decorações; primeiro **silo**; trem de mercadorias e visitar vizinhos.
5. Franquias; coletar 10 negócios e 10 casas; chegar a 250 moradores.
6. **Primeira expansão**; parque; 500 moradores; escola e parquinho.
7. Eleição (1.000 moradores); **porto** (3 expansões, píer e barco).
8. Restaurantes, parque central, feira, fazenda, time de esportes.
9. **Corpo de bombeiros** (com itens dos amigos), **hospital**, capital do estado.
10. Linhas longas de história (médico, namoro e casamento) e metas por nível: loja de ferragens (17), porto e navios (20),
    shopping (22), universidade e hotel (23–24), aeroporto e maravilhas (30), energia, governador e arranha-céus (50).

O MegaCity seguia esse ritmo com conteúdo brasileiro e foi trocando o meio e o fim por sistemas próprios
(praça, campo de futebol, trem, praias, condomínio, aeroporto). A proposta abaixo segue o MegaCity onde achamos a meta
e usa o CityVille só para preencher a ordem onde falta fonte.

## Decisões do Old City

**DECIDIDO (Thiago, 2026-12-08):** o Thiago aprovou esta seção inteira: janela, ícones e caderno, tipos de tarefa, prêmios, linhas e personagens, capítulos 1 a 7 e 4 missões ativas na tela.
Os números dos capítulos continuam ajustáveis no balanceamento.
**Personagens:** por enquanto valem só os nomes e os papéis. O visual (retratos e sprites) terá uma **etapa separada de design de sprites**, ainda EM ABERTO.

### Janela da missão

**DECIDIDO:** igual à do MegaCity, com arte e textos nossos.

- Título, personagem (retrato), uma ou duas frases de história.
- 1 a 3 tarefas com contador (ex.: "Coloque 2 Ruas 0/2"). Tarefa feita fica marcada.
- Dica de onde achar cada coisa na loja. Clicar na tarefa abre a loja na aba certa e já escolhe o item.
- **O prêmio não aparece na janela da missão** (DECIDIDO, Thiago, 2026-12-08). No MegaCity a janela não dizia o que a missão dava
  (no trem, o jogador só descobria que ganhou a Estação quando concluía). O CityVille fazia igual: a janela da meta mostrava só a tarefa e a dica,
  e o prêmio aparecia na tela **"Meta concluída!"** (wiki do CityVille, imagens da meta Expansive Thinking).
- As metas simples davam prêmio pequeno ao concluir: no CityVille, a Expansive Thinking dava 50 de Produtos; no MegaCity, Ouro, XP e Energia
  pelo acervo (tabela de Prêmios abaixo). Não achamos print do MegaCity com a tela de conclusão, então os valores seguem a tabela.
- Botões: **Aceitar** (abertura; fecha a janela) e **Fechar**. Quando tudo foi feito, clicar no ícone (que brilha) conclui a missão e abre a
  **tela de conclusão**: "Missão concluída!", a lista do que o jogador ganhou e a subida de nível, se houver.
  Cada tarefa tem **Pular por N Grana** (a "multa" do MegaCity, EM ABERTO).

### Ícones e caderno de missões

**DECIDIDO:**

- Até **4 missões ativas** aparecem como ícones redondos na esquerda da tela, cada linha de missão com seu ícone
  (hambúrguer para os negócios, casal para os moradores, enxada para o campo e assim por diante).
- Um número no ícone mostra quantas tarefas faltam; o ícone brilha quando a missão está pronta para receber o prêmio.
- Com mais de 4 missões abertas aparece o **caderno de missões**: lista de todas, e o jogador escolhe quais ficam na tela.
- Missão de evento com prazo mostra o tempo restante no ícone.

### Tipos de tarefa

**DECIDIDO:** a simulação conta eventos; a missão só olha os contadores. Toda tarefa é uma destas:

| Tipo | Exemplo | Evento que a simulação conta |
|---|---|---|
| Colocar | Coloque 1 Lanchonete | Construção colocada (por id ou por aba) |
| Construir | Construa 1 Lanchonete | Obra terminada |
| Ter | Tenha 3 Casas de família / 100 moradores | Estado atual da cidade (conta o que já existe) |
| Coletar | Colete aluguel 5 vezes | Coleta de residência, negócio ou edifício público |
| Abastecer | Abasteça 2 negócios | Abastecer com Produtos |
| Plantar / colher | Plante 4 Tomates, colha 4 | Plantio e colheita |
| Limpar | Remova 3 árvores | Árvore-obstáculo removida |
| Expandir | Compre 1 expansão | Seção comprada |
| Inaugurar | Inaugure a Prefeitura | Edifício público com funcionários ou materiais completos |
| Juntar itens | Junte 5 cafés | Item no inventário (materiais, Habilitações, itens de missão) |
| Gastar / ganhar | Ganhe 2.000 de Ouro em aluguéis | Soma de Ouro coletado |
| Visitar / agitar | Visite 3 vizinhos, agite 3 vezes | Fase online ou vizinhos bots (ver [interacao-e-eventos.md](interacao-e-eventos.md)) |

Tarefas do tipo **Ter** contam o que o jogador já tem, para não obrigar a construir de novo. As de evento (colocar, coletar)
contam só o que acontece depois de aceitar a missão, como no MegaCity.

### Prêmios

**DECIDIDO,** na faixa do MegaCity:

| Fase | Ouro | XP | Energia | Outros |
|---|---|---|---|---|
| Começo (níveis 1–5) | 50 a 300 | 10 a 25 | +2 numa a cada 2 ou 3 missões | Libera itens da loja |
| Meio (níveis 6–20) | 500 a 3.000 | 30 a 200 | +2 ou +6 | Habilitações, materiais, Relógio Mágico, Semente Mágica |
| Fim (nível 20+) | 3.000 a 15.000 | 200 a 1.000 | +6 ou +12 | Prédios exclusivos no Baú, expansão de prêmio |

- A **última missão de cada linha** dá o prêmio grande (prédio no Baú ou liberação de um sistema).
- O desbloqueio por missão é o que aparece como **"Uma meta"** nos cartões da loja (`lock` em `data/shop.json`).
- Pular uma tarefa custa Grana: 1 a 3 no começo, até 10 nas missões grandes (EM ABERTO).

### Linhas de missão

**DECIDIDO:** como no MegaCity, várias linhas correm ao mesmo tempo, cada uma com seu personagem e ícone.
Nomes e personagens são nossos.

| Linha | Ícone | Personagem | Tema |
|---|---|---|---|
| Principal | Bandeira | **Lia**, secretária da prefeitura (guia do jogador) | Crescer a cidade, edifícios públicos, expansões |
| Comércio | Hambúrguer | **Seu Bento**, cozinheiro | Negócios e abastecer |
| Moradores | Casal | **Dona Zezé e Seu Quim**, casal de moradores | Residências, população, aluguéis |
| Campo | Enxada | **Cida**, agricultora | Plantações, silos, celeiros |
| Obras | Capacete | **Tonho**, mestre de obras | Limpar árvores, ruas, expansões, materiais |
| Litoral | Âncora | **Capitã Marina** | Praia, barcos, pesca |
| Ferrovia | Trem | **Otávio**, chefe da estação | Trem e turistas |
| Serviços | Cruz | **Dra. Helena** e **Sargento Lopes** | Saúde, bombeiros, polícia, escola |

### Progressão do início ao fim

**DECIDIDO.** Cada capítulo é uma sequência de missões em várias linhas. Os níveis são aproximados e dependem
do sistema de XP (EM ABERTO em [progressao-e-expansao.md](progressao-e-expansao.md)).
**Existe** = já está na loja (`data/shop.json`); **FUTURO** = construção nova, marcada em
[construcoes.md](construcoes.md#construções-futuras-vindas-das-missões) para fazer mais tarde.

#### Capítulo 1: Chegada (níveis 1 a 3)

| # | Linha | Missão | Tarefas | Prêmio e desbloqueio |
|---|---|---|---|---|
| 1.1 | Principal | **Bem-vindo, prefeito** (tutorial) | Colete 1 aluguel numa casa e 1 lucro na Cafeteria da cidade inicial (dar nome à cidade fica para depois) | 50 Ouro, 5 XP (sobe para o nível 1) |
| 1.1b | Principal | **O lugar certo** (continuação do tutorial, print do MegaCity) | Coloque a Prefeitura; finalize e inaugure a Prefeitura | 500 Ouro, 50 XP, +6 Energia. **DECIDIDO (Thiago, 2026-12-08):** vem logo depois do tutorial; as missões do capítulo 1 (1.2 a 1.7) só aparecem depois dela |
| 1.2 | Comércio | **Hora do lanche** (a primeira do MegaCity) | Compre e coloque 1 Lanchonete; construa 1 Lanchonete; compre e coloque 2 Ruas | 100 Ouro, 15 XP. **DECIDIDO (Thiago, 2026-12-08):** a missão abre no **nível 1** e libera a Lanchonete na hora, antes do nível 2 da loja |
| 1.3 | Moradores | **Chegam vizinhos** (o ícone do casal) | Coloque 2 Casas simples; colete aluguel 3 vezes | 100 Ouro, 15 XP |
| 1.4 | Campo | **Horta da Cida** | Coloque 4 Terrenos arados; plante 4 Tomates; colha 4 | 50 Ouro, 15 XP, +2 Energia |
| 1.5 | Comércio | **Mesa posta** | Abasteça a Lanchonete; colete a Lanchonete | 150 Ouro, 20 XP |
| 1.6 | Obras | **Abrindo caminho** | Remova 3 árvores-obstáculo; coloque 4 Calçadas | 100 Ouro, 20 XP |
| 1.7 | Moradores | **Primeiro bairro** | Tenha 100 moradores; tenha 2 Casas de família | 200 Ouro, 25 XP. Libera a **Casa de chácara** (existe, "Uma meta") |

#### Capítulo 2: Prefeitura (níveis 3 a 6)

| # | Linha | Missão | Tarefas | Prêmio e desbloqueio |
|---|---|---|---|---|
| 2.1 | Principal | **A bandeira da cidade** | Coloque 1 Mastro com bandeira perto da Sua casa | 200 Ouro, 25 XP (a Prefeitura já vem do tutorial) |
| 2.2 | Principal | ~~Prefeitura de pé~~ | Virou a **O lugar certo** (1.1b) | — |
| 2.3 | Campo | **Guardar a colheita** | Coloque 1 Silo pequeno; colha 8 vezes | 300 Ouro, 30 XP |
| 2.4 | Comércio | **Bom apetite** (do MegaCity) | Tenha 1 Cafeteria e 1 Lanchonete; abasteça os dois; colete 5 negócios | 500 Ouro, 50 XP. Libera o **Correio** (existe, "Uma meta") |
| 2.5 | Comércio | **Pão quentinho** | Tenha 1 Hortifrúti; plante 6 Milho | 400 Ouro, 40 XP. Libera a **Padaria** (existe, "Uma meta") |
| 2.6 | Principal | **Expandindo horizontes** (nome do print do MegaCity) | Coloque uma Expansão. **DECIDIDO (Thiago, 2026-12-08):** aparece depois que o jogador compra a primeira expansão (que custa só Ouro); a tarefa conta só a próxima, que já pede Habilitação ([progressao-e-expansao.md](progressao-e-expansao.md#habilitações-implementado-2026-12-08)) | 500 Ouro, 50 XP |
| 2.7 | Principal | **Cartas para todos** | Construa e inaugure o Correio | 800 Ouro, 80 XP, +2 Energia |

#### Capítulo 3: Praça e futebol (níveis 6 a 12)

| # | Linha | Missão | Tarefas | Prêmio e desbloqueio |
|---|---|---|---|---|
| 3.1 | Principal | **A praça da cidade** (como a Grande Praça) | 3 missões: colocar decorações em volta (bancos, Canteiros de flores, Fonte de praça), coletar negócios perto dela | Prêmio final: **Praça da Cidade** no Baú (FUTURO, nível 1 de 4) |
| 3.2 | Moradores | **Bairro bonito** | Tenha 250 moradores; coloque 6 decorações | 1.000 Ouro, 80 XP. Libera a **Casa do subúrbio** (existe, "Uma meta") |
| 3.3 | Comércio | **Bola no pé** | Tenha 300 moradores; colete 10 negócios | Libera a **Loja de esportes** (existe, "Uma meta") |
| 3.4 | Principal | **O campinho** (como o MegaCampo) | Construa o Campo de futebol; contrate 3 jogadores | **Campo de futebol** (FUTURO), que depois vira estádio (atualização 4 do [roadmap](roadmap-atualizacoes.md)) |
| 3.5 | Comércio | **Dia de sol** | Colete 15 negócios; tenha 4 Palmeiras | Libera a **Sorveteria** (existe, "Uma meta"; o MegaCity tinha metas dela) |
| 3.6 | Campo | **Novas sementes** | Colha 20 vezes; tenha 2 Silos | Libera **Abacaxi** e **Batata** (existem, "Uma meta") |
| 3.7 | Obras | **Bairro novo** | Compre mais 2 expansões; remova 10 árvores | 2.000 Ouro, 150 XP, 2 Habilitações |

#### Capítulo 4: Serviços da cidade (níveis 12 a 17)

| # | Linha | Missão | Tarefas | Prêmio e desbloqueio |
|---|---|---|---|---|
| 4.1 | Serviços | **Fogo no bairro** | Construa o Corpo de bombeiros; junte os materiais (ver [materiais.md](materiais.md)) | 2.000 Ouro, 150 XP, +6 Energia. A missão dá 1 de cada material, como no CityVille |
| 4.2 | Serviços | **Primeira aula** | Tenha 500 moradores; tenha 1 Parquinho (FUTURO, decoração) | Libera a **Escola** (existe, "Uma meta") |
| 4.3 | Serviços | **Plantão** | Construa o Pronto-socorro (existe, nível 15); colete impostos 3 vezes | 3.000 Ouro, 200 XP |
| 4.4 | Moradores | **Bicho de estimação** | Tenha 10 residências; colete aluguel 30 vezes | Libera o **Pet shop** (existe, "Uma meta") |
| 4.5 | Obras | **Loja de ferragens** | Tenha 600 moradores; abasteça 20 negócios | Libera a **Loja de ferragens** (DECIDIDO 2026-12-08: entra como negócio liberado por meta; dá materiais ao coletar; o Thiago lembra dela no nível 17) |
| 4.6 | Campo | **Celeiro grande** | Colha 40 vezes; guarde 500 Produtos | Libera **Cana-de-açúcar** e **Algodão** (existem, "Uma meta") |
| 4.7 | Comércio | **Festival japonês** (pequeno) | Tenha 3 negócios diferentes; colete 20 negócios | Libera o **Restaurante de sushi** (existe, "Uma meta") |

#### Capítulo 5: Litoral (níveis 15 a 20)

| # | Linha | Missão | Tarefas | Prêmio e desbloqueio |
|---|---|---|---|---|
| 5.1 | Litoral | **Pé na areia** | Compre 1 expansão de praia (pede Habilitações); coloque 2 Guarda-sóis e 2 Cadeiras de sol | Libera a **Torre de salva-vidas** (existe, "Uma meta") e a **Casa de praia** |
| 5.2 | Litoral | **Ao mar** | Coloque 2 Boias; tenha 1 Píer (FUTURO) | Libera o **Barco Raio de Sol** (existe, "Uma meta") |
| 5.3 | Litoral | **Pesca farta** | Colete os barcos 10 vezes | Libera o **Barco Atlântida** e depois o **Barco Rainha do Mar** (existem, "Uma meta") |
| 5.4 | Comércio | **Quiosques** (como as metas praieiras de 2011) | Tenha 1 Carrinho de água de coco; colete 25 negócios | Libera o **Bar de sucos** e o **Bar de coquetel** (existem, "Uma meta") |
| 5.5 | Moradores | **Casas sobre a água** | Compre 1 expansão de água; tenha 1.000 moradores | Libera a **Casa de palafita** e o **Condomínio à beira-mar** (existem, "Em breve") |

#### Capítulo 6: Ferrovia (pela fonte)

**Pela fonte (prints do Thiago, 2026-12-07):** a linha do trem do MegaCity, em sequência. O personagem é o **chefe de estação**
(no Old City, Otávio). No print a cidade tinha população **130/250**, então a linha do trem abria cedo, antes da praia;
o que a liberava era ter um **Edifício de bairro** e uma **Prefeitura**. Quando ela abre no Old City (nível ou missão): EM ABERTO,
porque hoje o Edifício de bairro é do nível 16 na nossa loja.

| # | Linha | Missão | Tarefas | Prêmio e desbloqueio |
|---|---|---|---|---|
| 6.1 | Ferrovia | **Não perca o trem!** (fonte). Fala: a chegada do trem custa caro e a cidade precisa se preparar | Receba o aluguel de Edifícios de bairro 1 vez; arrecade os impostos de Prefeituras 1 vez | **Estação Central** no Baú (fonte): "agora você já pode colocar uma Estação" |
| 6.2 | Ferrovia | **Locomotiva de melhorias!** (fonte) | Coloque e construa a Estação Central; inaugure contratando **Chefe de estação**, **Maquinista** e **Informações** (cada vaga por um amigo ou **2 Grana**, pela fonte) | **300 Ouro** (fonte). Texto: a inauguração é o assunto da cidade. Libera **Trilhos** e **Estações** na loja |
| 6.3 | Ferrovia | **Nova parada!** (fonte). Fala: os moradores querem explorar outros caminhos | Construa 2 Estações (0/2); inaugure 1 Estação (0/1). Dica: a Estação fica na seção **Decorações** da loja | Prêmio INCERTO (o print não mostra) |
| 6.4 | Ferrovia | **Café do maquinista** (PROPOSTA) | Coloque 10 Trilhos ligados à estação; junte 5 Cafés; envie o trem 1 vez | Primeira viagem; turistas valem 2 clientes nos negócios |
| 6.5 | Ferrovia | **Melhorias da estação** (pelo acervo) | 3 missões e 3 contratações por nível, até o nível 4 | Estação maior e viagens que rendem mais |

**Janela da Estação Central (fonte):** três abas, **Viagens**, **Passageiros** e **Melhorias**. Em Viagens, cada viagem gasta **cafezinhos**
e rende Ouro ao voltar; se faltar café, o cartão avisa quantos faltam (ex.: "Faltam 2 cafezinhos").

| Viagem | Lucro (Ouro) | Cafés |
|---|---|---|
| 2 horas | 1.000 | 1 |
| 4 horas | 2.500 | 2 |
| 6 horas | 3.500 | 3 |
| 8 horas | 5.500 | 5 |

A lista tinha seta para mais viagens (INCERTO quais). A aba Passageiros tinha metas de passageiros (ver o [roadmap](roadmap-atualizacoes.md), atualização 3).

**Ícones da esquerda nos prints do trem (fonte):** chefe de estação, uma moça (outra linha de metas), um prédio, taças de brinde
e, por último, o **caderno de metas**, confirmando o que o blog oficial descreve.

#### Capítulo 7: Cidade grande (níveis 25 a 35)

| # | Linha | Missão | Tarefas | Prêmio e desbloqueio |
|---|---|---|---|---|
| 7.1 | Serviços | **No ar** | Tenha 1.500 moradores; coloque 3 decorações perto da Rádio | Libera a **Rádio** (existe, "Uma meta") |
| 7.2 | Serviços | **Ordem na cidade** | Tenha 2.000 moradores; inaugure a Escola | Libera a **Delegacia** (existe, "Uma meta") |
| 7.3 | Comércio | **Brilho** | Colete 50 negócios; tenha 1 Salão de sinuca | Libera a **Joalheria** (existe, "Uma meta") |
| 7.4 | Principal | **Novo nome** | Construa o Cartório; junte 10 Assinaturas | **Cartório** (FUTURO): renomear a cidade e os negócios |
| 7.5 | Principal | **Aeroporto Municipal** | Pista e Torre de controle vêm no Baú; construa as duas | **Aeroporto** (FUTURO): aviões trazem malas; Achados e perdidos troca malas por prêmios |
| 7.6 | Moradores | **Prédios altos** | Tenha 3.000 moradores; tenha 5 Edifícios de bairro | Libera Torre dos Jardins, Residencial Mirante, Edifício Centro e Torre Vela (existem, "Em breve") aos poucos |

#### Depois do capítulo 7

O jogo continua com as **atualizações de conteúdo** do [roadmap](roadmap-atualizacoes.md): cada uma é uma linha de
3 a 7 missões que traz um sistema novo (condomínio, metrô, porto, estádio nível 4, metrópole) e as missões de
**melhoria** (3 por nível) dos prédios especiais. Os eventos do calendário trazem missões com **prazo** (2 a 6 dias).
O fim de jogo (marcos, maravilhas, governador) está EM ABERTO.

### Missões de evento

**PROPOSTA:**

- Ficam ativas só durante o evento, com o tempo restante no ícone.
- 3 a 6 partes; o prêmio final é um item exclusivo do evento (ex.: Hotel L'Amour no Dia dos Namorados).
- Cada tarefa pode ser pulada com Grana (a "multa").
- Missão não terminada some no fim do evento; o que foi ganho nas partes fica com o jogador.

### Notas de implementação

- Definição das missões em `data/missions.json`: id, linha, personagem, textos, tarefas (`type`, alvo, quantidade),
  prêmio, missões que precisa ter terminado antes (`requires`), nível mínimo e prazo opcional.
- No estado da cidade: `"missions": {"<id>": {"state": "active|done", "accepted_at": unix, "progress": [n, n, n]}}`
  e a lista de missões ativas na tela.
- A simulação conta os eventos (colocar, construir, coletar...) e atualiza o progresso; a interface só mostra.
- Ações novas em `GameSim.execute`: `accept_mission`, `claim_mission`, `skip_mission_task`, `set_mission_pinned`.
- O `lock` "Uma meta" da loja passa a apontar para o id da missão que libera o item.
- Bridge para testes: `bridge_missions()` (ativas, progresso) e `bridge_complete_task(id, i)`.

## EM ABERTO

| Assunto | Status |
|---|---|
| Formato da janela, ícones na esquerda e caderno de missões | DECIDIDO (2026-12-08) |
| Tipos de tarefa e regra "Ter conta o que já existe" | DECIDIDO (2026-12-08) |
| Faixas de prêmio por fase | DECIDIDO (2026-12-08) |
| Linhas, personagens e nomes (Lia, Seu Bento, Dona Zezé e Seu Quim, Cida, Tonho, Capitã Marina, Otávio, Dra. Helena, Sargento Lopes) | DECIDIDO (2026-12-08) |
| Visual dos personagens (retratos e sprites) | EM ABERTO: etapa separada de design de sprites |
| Lista de missões dos capítulos 1 a 7 | DECIDIDO (2026-12-08); números ajustáveis no balanceamento |
| Quando a linha do trem abre (na fonte, com população 130/250, pedindo Edifício de bairro e Prefeitura) | EM ABERTO |
| A Hora do lanche abre já no nível 1 e libera a Lanchonete antes do nível 2? | **DECIDIDO (Thiago, 2026-12-08):** sim, a missão é do nível 1 e libera a Lanchonete |
| O que o ícone do casal era no MegaCity | INCERTO (provável linha dos moradores) |
| Preço em Grana para pular tarefa | EM ABERTO |
| Quantas missões ativas ao mesmo tempo (proposta: 4 na tela, o resto no caderno) | DECIDIDO (2026-12-08) |
| Sistema de XP e níveis (as missões dependem dele) | EM ABERTO em [progressao-e-expansao.md](progressao-e-expansao.md) |
| Fim de jogo | EM ABERTO |

## Fontes

- Print da primeira meta do MegaCity e do HUD, enviado pelo Thiago (2026-12-07).
- Prints da linha do trem do MegaCity (Não perca o trem!, funcionários, Locomotiva de melhorias!, Nova parada!, janela da Estação Central), enviados pelo Thiago (2026-12-07).
- Blog oficial do MegaCity (blog.vostu.com/megacity, cópia do archive.org de junho de 2011): caderno de metas (6/5/2011),
  Prêmio diário (20/5/2011), atualização de metas da Grande Praça e do MegaCampo (30/5/2011), Cartório (1/6/2011), trem.
- Blogs de jogadores de 2011 (ver [referencia-megacity.md](referencia-megacity.md)).
- Guia de Metas — Viciados em MegaCity (blog, 2016): metas com prazo, partes e multa.
- [CityVille Wiki: Goals](https://cityville.fandom.com/wiki/Goals), lida em 2026-12-07.
