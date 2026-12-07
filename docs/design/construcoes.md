12 (proposta) |8 (proposta) |5 (proposta) |3 (proposta) ||0 |# Construções

## Como era no MegaCity

| Tipo | Função |
|---|---|
| Casas | Geram aluguel periódico e aumentam a população |
| Comércios | Vendem mercadorias da plantação; lucro coletado |
| Plantações e silos | Produzem e armazenam mercadorias |
| Prédios públicos (ex.: bombeiros) | Aumentam o limite de população; alguns exigiam itens de amigos |
| Decorações | Bônus percentual de renda aos prédios vizinhos |
| Ruas | Ligavam os prédios (função exata INCERTA) |

Detalhes e fontes em [referencia-megacity.md](referencia-megacity.md).

## Decisões do Old City

**DECIDIDO (2026-12-06):** os prédios geram e consomem os 5 recursos ([recursos.md](recursos.md)); é assim que eles são ganhos e gastos.
Existem **6 tipos de construção**, e cada um é uma **aba da loja**:

| Aba da loja | Chamada na loja | Função | Detalhes |
|---|---|---|---|
| Residências | Tenha mais habitantes | Casas: geram Ouro passivamente; aumentam os habitantes | [abaixo](#residências) |
| Negócios | Lucre | Lojas e serviços privados: consomem Produtos e geram Ouro | [abaixo](#negócios) |
| Decorações | Arrecade mais | Aumentam em porcentagem o Ouro das casas e negócios ao redor | [abaixo](#decorações) |
| Agricultura | Ganhe produtos | Plantações produzem Produtos; silos aumentam o limite de Produtos | [abaixo](#agricultura) |
| Barcos | Ganhe produtos | Pescam na água e geram Produtos, como as plantações | [abaixo](#barcos) |
| Edifícios públicos | Aumente o limite da população | Aumentam o limite de população; alguns dão bônus em área ou diários | [abaixo](#edifícios-públicos) |

O Thiago vai detalhar cada tipo a seguir: o que cada um gera, consome e custa. Até lá, não implemente.

### Construção, ruas e primeiros números

**DECIDIDO (2026-12-06)**, a partir das propostas baseadas no CityVille ([referencia-cityville.md](referencia-cityville.md)):

| Tema | Decisão |
|---|---|
| Construção | Feita em **etapas** de clique. Por enquanto **não gasta Energia**. Cada clique de etapa **dá XP**, para dar a sensação de construir. Casas e negócios ficam prontos na última etapa. |
| Ruas | **Obrigatórias:** o prédio precisa estar ligado a uma rua para funcionar. |
| Casa inicial | Custa **300 de Ouro** e paga **100 de Ouro**. Os números de cada construção serão definidos depois, um por um. |
| Decorações | Cada decoração tem **o seu próprio alcance** e **o seu próprio aumento de produção**, definidos depois, decoração por decoração. |
| Espaço de plantio e boia | Os dois custam **100 de Ouro**. |
| Limite de população | Começa em **120**. |

EM ABERTO na construção (o Thiago ainda não decidiu qual é melhor para o jogo):

| Opção para o futuro | Como seria |
|---|---|
| A | Cada etapa custa **1 de Energia** (como no CityVille) |
| B | Cada etapa é grátis, mas há um **cronômetro entre as etapas** |
| C | Cronômetro entre as etapas e também um **limite de construções ao mesmo tempo** (como no Clash of Clans) |

Hoje vale: etapas grátis, sem cronômetro e sem limite. A Energia está em [recursos.md](recursos.md).

### Propostas que ainda aguardam o OK do Thiago

Status de cada linha: **PROPOSTA** até o Thiago confirmar.

| Dúvida | Proposta |
|---|---|
| XP por etapa e por ação | ~1 XP por clique, como no CityVille (valor exato EM ABERTO). |
| Intervalo das casas | Casas lentas pagam mais por coleta (a Casa simples já está decidida: 100 de Ouro a cada 5 minutos). |
| Habitantes | A casa ocupa a população dela no limite da cidade (Casa simples: 10); os negócios exigem população mínima para serem comprados. |
| Números dos negócios | ~4 de Ouro por Produto. Ex.: negócio inicial pede 10 Produtos, paga 40, exige 10 habitantes. |
| Sem Produtos suficientes | Não dá para abastecer; o negócio espera parado. |
| Plantas | Ex.: morango 20 de Ouro, 15 Produtos, 5 min, nunca estraga; milho 62, 110 Produtos, 24 h. Plantar não gasta Energia. |
| Silos | Silo pequeno 2x2: 250 de Ouro, +100 de capacidade. Armazém inicial na faixa de 300 Produtos. |
| Pescas | Mesmos padrões das plantas (ex.: camarão 41 de Ouro, 36 Produtos, 31 min; caranguejo 150, 240 Produtos, 24 h). |
| Edifícios públicos e limite | Cada um soma ao limite (ex.: +50 por 1.000 de Ouro no início). Não dá para colocar casa que passe do limite. |
| Materiais e funcionários | Cada edifício pede um ou outro. Proposta completa em [materiais.md](materiais.md). |
| Ganhar Grana | **+1 por nível**, além de missões e eventos. |
| Níveis | Tabela de XP do CityVille (nível 2 = 4 XP, nível 5 = 78, nível 10 = 343). |

### Cronômetro ao passar o mouse

**DECIDIDO (2026-12-06):** ao **passar o mouse** sobre uma construção com cronômetro (casas, plantações, barcos), o jogo mostra **quanto tempo falta** até a próxima coleta. Negócios não têm cronômetro: mostram os clientes atendidos (ex.: "Atendidos: 17/110").

### Residências

**DECIDIDO (2026-12-06):**

- São as casas da cidade e geram **Ouro** passivamente, com um cronômetro.
- Quando o cronômetro termina, a casa fica com o **Ouro pronto** e espera o jogador.
- O jogador **clica na casa** para coletar: recebe o Ouro e um pouco de **XP** pela coleta.
- Depois da coleta, o cronômetro **reinicia** até a próxima coleta.
- Cada coleta **consome Energia**; sem Energia armazenada, não dá para coletar.

**Casas da aba Residências (DECIDIDO 2026-12-07),** também em `data/shop.json` (`price`, `population`, `gold`, `time`).

**A população é um custo da casa (DECIDIDO 2026-12-07):** cada casa traz moradores que ocupam o limite de população da cidade.
Só dá para construir a casa se a população dela couber no limite (população atual + população da casa ≤ limite).

**Tamanho das casas (DECIDIDO 2026-12-07):** formato largura x profundidade - altura (ex.: 4x3-1). No jogo só vale o 2D (os quadrados do mapa). A altura é uma escala relativa para os sprites futuros, não medida em ladrilhos: altura 1 é a definida, altura 2 é um prédio maior que o de altura 1, altura 3 maior que 1 e 2, e assim por diante. Fica em `data/shop.json` como `height`, ainda sem uso no jogo.

**Desbloqueio por nível (DECIDIDO 2026-12-07):** as casas não ficam disponíveis de uma vez; cada uma libera num nível ou com uma condição.
O jogador começa no **nível 0** só com a Casa simples. O tutorial leva rápido ao **nível 1**, que libera a Casa de família.
Os níveis das demais foram propostos pelo Claude e aprovados pelo Thiago (2026-12-07): seguem o preço, e as casas de coleta curta, que rendem mais para quem joga ativo, liberam mais tarde.

| Casa | Tamanho (LxP-altura) | Custo em Ouro | Custo em população | Gera | Nível |
|---|---|---|---|---|---|
| Casa simples | 3x3-1 | 300 de Ouro | 10 | 100 de Ouro a cada 5 minutos | 0 |
| Casa de família | 4x3-1 | 500 de Ouro | 30 | 200 de Ouro a cada 20 minutos | 1 |
| Residência contemporânea | 4x4-1 | 1.800 de Ouro | 30 | 400 de Ouro a cada 4 horas | 3 |
| Sobrado | 4x3-1 | 3.000 de Ouro | 40 | 600 de Ouro a cada 6 horas | 5 |
| Casa de chácara | 4x4-1 | 6.000 de Ouro | 60 | 1.000 de Ouro a cada 12 horas | Bloqueada na loja até cumprir uma meta (qual meta: EM ABERTO) |
| Edifício simples | 3x3-2 | 7.500 de Ouro | 70 | 1.200 de Ouro a cada 1,5 dia (36 horas) | 8 |
| Casa do subúrbio | 4x3-1 | 12.500 de Ouro | 65 | 280 de Ouro a cada 20 minutos | 12 e cumprir uma meta (qual meta: EM ABERTO) |
| Edifício de bairro | 4x4-2 | 15.000 de Ouro | 90 | 1.000 de Ouro a cada 24 horas | 16 |

**Casas avançadas guardadas na loja (DECIDIDO 2026-12-07):** já aparecem na aba Residências, bloqueadas com "Em breve" (`lock` em `data/shop.json`).
Custo, população, renda e desbloqueio: **EM ABERTO**, o Thiago define depois.
As imagens de referência são prints do MegaCity enviados pelo Thiago e estão na biblioteca do projeto, fora do repositório: servem só de referência, a arte será própria.

| Casa | Tamanho (LxP-altura) | Referência (MegaCity e CityVille) |
|---|---|---|
| Casa de veraneio (antes chamada Casa de praia) | 4x4-1 | Casa moderna baixa, com terraço, guarda-sóis e piscina na frente |
| Casa Brooklyn | 3x3-2 | Prédio estreito de tijolo, janelas com peitoril branco, grafite no térreo |
| Casa Manhattan | 3x3 provisório, altura EM ABERTO | Prédio de tijolo escuro com sacadas de grade. Gera em torno de **800 de Ouro**; custo, população e tempo EM ABERTO |
| A definir (torre com piscina) | 3x3 provisório, altura EM ABERTO | Torre fina com sacadas e piscina no topo (par no CityVille: Midtown Apartments) |
| Casa de palafita | 3x3-1 | Cabana de madeira sobre estacas, com deque, na areia |
| Casa de praia | 4x4 provisório, altura EM ABERTO | Casa de madeira e vidro com deque (par no CityVille: Coastal House, escolhida por ser a mais parecida; a Eco House tem telhado verde e outro estilo) |
| Condomínio à beira-mar | 5x4, altura EM ABERTO | Torre branca de cantos curvos, com coqueiro no topo (par no CityVille: Beachfront Condo) |
| Hotel L'Amour | 5x3, altura EM ABERTO | Hotel de duas torres, telhado azul, tema de Dia dos Namorados. **Item de evento sazonal** (tempo limitado), fica bloqueado para os eventos (`event` em `data/shop.json`) |
| Hotel | 6x3 provisório (no CityVille é 3x6), altura EM ABERTO | Duas alas e um bloco central, telhado vermelho (par no CityVille: Hotel Suites) |

**Residências de fim de jogo (DECIDIDO 2026-12-07):** versões próprias do Old City, inspiradas em prédios do CityVille, liberadas em nível alto (qual nível: EM ABERTO).
Nomes e desenhos são nossos; tamanhos vêm do par do CityVille e as alturas são uma proposta do Claude (provisórias).
O Thiago mandou uma imagem de dois arranha-céus (um em degraus com jardins, outro de vidro em forma de vela) como referência futura para estes prédios; ela está na biblioteca do projeto.

| Casa | Tamanho (LxP-altura) | Inspirada em (CityVille) | Ideia |
|---|---|---|---|
| Torre dos Jardins | 5x5-5 | Stepped Skyscraper | Arranha-céu de vidro em degraus, com jardins em cada recuo |
| Residencial Mirante | 4x4-4 | Skyrise Heights | Prédio alto com sacadas em toda a fachada e mirante no topo |
| Edifício Centro | 3x3-4 | Downtown Flat | Prédio clássico creme com coroamento em degraus |
| Torre Vela | 3x3-5 | Penthouse Tower | Torre de vidro em forma de vela, com fonte na entrada |

O Thiago vai mandar as próximas casas da aba.

EM ABERTO:

| Assunto | Status |
|---|---|
| XP e Energia por coleta de cada casa | EM ABERTO |
| Metas que liberam a Casa de chácara e a Casa do subúrbio | EM ABERTO |
| Para que servem os habitantes (ex.: mínimo para os negócios) | EM ABERTO |
| O Ouro pronto espera para sempre ou estraga? (No MegaCity esperava, a confirmar) | EM ABERTO |
| Grana pode acelerar o cronômetro? | EM ABERTO |

### Negócios

**DECIDIDO (2026-12-06):**

- São as lojas e os prestadores de serviços privados da cidade. **Consomem Produtos e geram Ouro.**
- Quando o negócio está pronto, o jogador **clica nele para coletar**. A coleta **consome Energia**.
- A coleta dá **mais Ouro que as Residências** e um pouco de **XP**.
- Depois da coleta, o negócio **exige uma quantidade de Produtos** para abrir de novo.
- O jogador **clica no negócio para abastecê-lo** com os Produtos do estoque. **Abastecer não gasta Energia** (só os Produtos).

**Clientes em vez de cronômetro (DECIDIDO 2026-12-07, como no CityVille):** negócio **não tem cronômetro**.
Abastecido, ele abre e os moradores da cidade vão comprar. Cada negócio precisa **atender um número de clientes** para fechar;
quando atende o último, fica pronto para coletar. Ao passar o mouse, o jogo mostra os atendidos, por exemplo "Atendidos: 17/110".
- Resumo: Energia só para coletar, Produtos para produzir Ouro.

**Negócios da loja (DECIDIDO 2026-12-07):** o Thiago passou os negócios na ordem de progressão, com custo, tamanho e forma de desbloqueio.
Todos são 3x3-1 (altura não informada vale 1). Lucro e Produtos da Cafeteria até a Loja de sapatos vieram dele.

**PROPOSTA do Claude (aguarda o OK do Thiago):** os números em *itálico* foram estimados cruzando com a página Businesses da wiki do CityVille
e balanceados com os do Thiago: os níveis que ele não passou e o lucro e os Produtos do Pet shop em diante.
Regra usada: de 5 a 10 de Ouro por Produto (mais que os ~4,5 do CityVille, como nos números do Thiago).
**Clientes para fechar (DECIDIDO 2026-12-07):** no CityVille o máximo de atendidos acompanhava os Produtos do abastecimento (o exemplo da wiki, "Served: 17/110", bate com os 110 Produtos da Coffee Shop no nível 2).
**1 cliente por Produto**: cada cliente compra 1 Produto e o negócio fecha quando vende tudo (o Thiago aprovou a tabela abaixo).

**Velocidade do atendimento (DECIDIDO 2026-12-07):** a mesma mecânica do CityVille. Os clientes vêm da população da cidade:
mais moradores atendem mais rápido; moradores felizes compram mais; turistas valem o dobro; e os clientes se dividem entre os negócios abertos ao mesmo tempo
(com poucos negócios abertos e muita gente, eles vendem tudo rápido; com muitos negócios e pouca gente, demoram).

**Números (DECIDIDO 2026-12-07; a wiki não publica a fórmula do CityVille, o Thiago aprovou esta proposta):**
- A cada minuto a cidade manda **1 cliente para cada 10 moradores**, divididos por igual entre os negócios abastecidos.
- Felicidade (faixas do CityVille): feliz 100%, infeliz 75%, muito triste 50% desses clientes.
- Cada turista conta como 2 clientes.
- Exemplo: 120 moradores felizes e 2 negócios abertos dão 6 clientes por minuto para cada um; a Cafeteria (10 clientes) fecha em menos de 2 minutos e a Loja de sapatos (200) em pouco mais de meia hora.
- Como manda o AGENTS.md, o GameSim calcula isso pelo horário (quando abasteceu e quantos clientes por minuto), sem contar quadros.
"Meta" = precisa cumprir uma meta (a definir) além do nível.

| Negócio | Custo em Ouro | Produtos | Lucro na coleta | Clientes para fechar | Desbloqueio | Par no CityVille |
|---|---|---|---|---|---|---|
| Cafeteria | 300 | 10 | 100 | *10* | Nível 0 (início) | Coffee Shop |
| Lanchonete | 500 | 20 | 200 | *20* | *Nível 2* | Burger Joint |
| Hortifrúti | 1.200 | 50 | 300 | *50* | *Nível 4* | Produce Paradise |
| Padaria | 2.000 | 70 | 350 | *70* | *Nível 6* + meta | Bakery |
| Loja de esportes | 8.500 | 100 | 800 | *100* | *Nível 9* + meta | Sporting Store |
| Sorveteria | 10.000 | 120 | 900 | *120* | *Nível 11* + meta | Ice Cream Parlor (também por meta) |
| Loja de chocolate a granel | 1.500 | 50 | 300 | *50* | Só no Natal (evento), *nível 4* | Chocolate Kiosk |
| Loja de sapatos | 12.000 | 200 | 1.600 | *200* | Nível 15 | Shoe Store |
| Pet shop | 14.000 | *240* | *1.800* | *240* | *Nível 16* + meta | Song Bird Pet Shop |
| Restaurante de sushi | 18.000 | *270* | *2.100* | *270* | *Nível 17* + meta | Sushi Bar |
| Bar de sucos | 20.000 | *290* | *2.300* | *290* | *Nível 18* + meta | Juice Bar |
| Bar de coquetel | 16.000 | *260* | *2.000* | *260* | *Nível 19* + meta | Tonga Room (bar tiki) |
| Salão de sinuca | 25.000 | *340* | *2.800* | *340* | Nível 20 | Pool Hall |
| Joalheria | 40.000 | *400* | *3.500* | *400* | *Nível 24* + meta | Jewelry Store |
| Loja de chinelos (telhado em forma de chinelo) | 55.000 | *480* | *4.200* | *480* | Nível 28 | Sem par direto; o mais perto é a Swimwear Shop |
| Cinema | 120.000 | *600* | *6.000* | *600* | Nível 29 | Cinema |

Quanto tempo leva para atender todos os clientes depende da cidade: no CityVille, mais população, moradores felizes, turistas e menos negócios abertos ao mesmo tempo deixavam o atendimento mais rápido.
A Loja de chocolate a granel é construção de evento: só aparece na loja numa época do ano (Natal).

EM ABERTO:

| Assunto | Status |
|---|---|
| O que acontece sem Produtos suficientes (o negócio fica parado esperando?) | EM ABERTO |
| XP e Energia por coleta de cada negócio (Ouro, Produtos e clientes estão na tabela acima, como proposta) | EM ABERTO |
| Metas que liberam a Padaria, Loja de esportes, Sorveteria, Pet shop, Sushi, Bar de sucos, Bar de coquetel e Joalheria | EM ABERTO |
| O negócio novo começa pronto para coletar ou pedindo Produtos? | EM ABERTO |

### Moradores andando nas calçadas

**DECIDIDO (2026-12-07):** moradores aparecem de tempos em tempos, em pontos aleatórios das calçadas, andam pelas ruas e somem depois de um tempo.
Quanto mais moradores nas casas do mapa, mais gente na rua (hoje: 1 pessoa andando para cada 2 moradores).
Por enquanto é só visual: não muda o estado do jogo.

**Desempenho (DECIDIDO 2026-12-07):** quando há gente demais na rua, cada entidade passa a valer por um **grupo de 10 pessoas**
e aparece como um grupinho andando junto. Isso só liga quando fica pesado (hoje: acima de 150 pessoas na rua). Há também um teto de 400 entidades.
Nenhuma pessoa é um nó da cena; o mapa desenha só as que estão na tela, na ordem certa para ficarem atrás das construções que estão na frente.

**Comparação com o CityVille (pesquisa de 2026-12-07):** lá também havia moradores andando pelas ruas e calçadas, e eles entravam nos negócios abastecidos:
"quando você abre um negócio novo, muitos moradores vão até a loja" (wiki Businesses). Os turistas andavam pela cidade e gastavam o dobro.
Não achamos documentado como eles escolhiam o caminho nem quantos apareciam por vez. O que o Thiago descreveu bate com isso;
o que falta para ficar igual é ligar os moradores andando aos clientes dos negócios (pessoas indo até a loja e entrando), quando a mecânica de abastecer existir.

**DECIDIDO (2026-12-06):** funcionam como no MegaCity.

- Aumentam **em porcentagem o Ouro** recebido nas coletas (ex.: +2%, +5%, +10%).
- **Área de influência quadrada:** ao escolher uma decoração, antes de colocá-la no chão, o jogo mostra um quadrado colorido ao redor dela.
  Todas as **Residências e Negócios** dentro dessa área recebem o bônus.
- **Efeito acumulativo:** os bônus de várias decorações se somam. O jogador pode cercar um negócio caro (ex.: um shopping ou hotel) com dezenas de decorações (árvores, carrinhos de coco) para multiplicar o Ouro de cada coleta.

**Decorações da loja (DECIDIDO 2026-12-07):** o Thiago passou a primeira leva, nesta ordem. O resto da lista (fontes maiores, áreas de parque e outras árvores) fica para depois.
**Rua, Calçada e Trilha ligam as casas e os negócios** à rede de ruas; sem essa ligação eles não funcionam.

**PROPOSTA do Claude (aguarda o OK do Thiago):** valores em *itálico* foram ajustados ou inferidos a partir da página Decorations da wiki do CityVille.
- No CityVille, a decoração comprada com moedas dá **1% por quadrado que ocupa** (2x1 = 2%, 4x4 = 16%) e a comprada com dinheiro do jogo dá **o dobro** (2% por quadrado).
- No CityVille o alcance era sempre 3 quadrados. Como no Old City cada decoração tem o seu alcance, a proposta é: pequena (1x1, 2x1, 1x2) **2**, média (2x2, 3x1) **3**, grande (3x3) **4**, muito grande (4x3, 4x4) **5** quadrados em volta dela.
- Onde o Thiago disse "não dá nada", ficou 0%.

| Decoração | Tamanho | Custo | Bônus | Alcance | Par no CityVille |
|---|---|---|---|---|---|
| Rua | 3x3 | 2 | 0% (liga) | — | Asphalt Road (10, 0%) |
| Calçada | 1x1 | 40 | 0% (liga) | — | City Sidewalk (20, 0%) |
| Trilha | 1x1 | 40 | 0% (liga) | — | Board Sidewalk (100, 0%) |
| Barraca de doces | 2x1 | 1.000 | 2% | *2* | Cotton Candy Stand (1x1, 1%) |
| Parque da cerejeira | 3x3 | 25 de Grana | *18%* (o Thiago disse 5%) | *4* | Cherry Hill (3x3, 18%) |
| Escultura de galinha | *2x2* (o Thiago disse 3x3) | 1.500 | *4%* (o Thiago disse 3%) | *3* | Clover Topiary (2x2, 4%) |
| Escultura de coelho | *2x2* (o Thiago disse 3x3) | 1.500 | *4%* (o Thiago disse 3%) | *3* | Clover Topiary (2x2, 4%) |
| Cerca branca | 1x1 | 50 | 1% | *2* | White Picket Fence (1%) |
| Bloqueio | 1x1 | 100 | 0% | — | Barricade (2x2, 4%) |
| Cerca viva | 1x1 | 100 | 1% | *2* | Sturdy Fence (1%) |
| Vaso de planta | 1x1 | 100 | 1% | *2* | Pot Of Flowers (100, 1%) |
| Cadeira de sol | 1x2 | 500 | 2% | *2* | Sunbather (1x1, 1%) |
| Mastro com bandeira | 1x1 | 500 | 2% | *2* | American Flag (1x1, 2%) |
| Vaso com flores | 1x1 | 100 | 1% | *2* | Pot Of Flowers (100, 1%) |
| Guarda-sol | 1x1 | 200 | 0% | — | Umbrella Table (2x2, 4%) |
| Banco de praça | 1x1 | 100 | *1%* | *2* | Picnic Table (75, 1%) |
| Orelhão | 1x1 | 100 | *1%* | *2* | Red Telephone Box (1.000, 1%) |
| Árvore | 1x1 | 100 | *1%* | *2* | Shade Tree (50, 1%) |
| Poço | 1x1 | 500 | *2%* | *2* | sem par; igual ao mastro de mesmo preço |
| Portão de madeira | 1x1 | 100 | *1%* | *2* | Driveway Gate (2x1, 2%) |
| Ponto de ônibus | 2x1 | 2.000 | *2%* | *2* | News Stand (2x1, 2%) |
| Pedra | 1x1 | 100 | *1%* | *2* | sem par direto |
| Carrinho de água de coco | 1x1 | 4.000 | *4%* | *2* | Kiwi Tree (1x1, 5.000, 4%) |
| Fonte de praça | *2x2* (o Thiago disse 1x1) | 2.500 | *4%* | *3* | Parisian Fountain (2x2, 4%) |
| Pedras e coqueiros | 3x1 | 3.000 | *3%* | *3* | Bamboo Fence (3x1, 3%) |
| Lago com fonte | 4x3 | 7.500 | *12%* | *5* | Frog Pond (3x3, 12%) |
| Praça arborizada | 4x4 | *10.000* | *16%* | *5* | Arboretum / St. Patrick's Park (4x4, 16%) |

Nível para liberar cada decoração: EM ABERTO (por enquanto todas no nível 0).

EM ABERTO:

| Assunto | Status |
|---|---|
| Bônus e tamanho da área de cada decoração | **DECIDIDO (2026-12-06):** cada decoração tem os seus. Primeira leva na tabela acima, como proposta |
| Existe limite para o bônus somado de um prédio? | EM ABERTO |
| Um prédio conta se só parte dele está dentro da área? | EM ABERTO |
| O bônus vale também para o XP da coleta? | EM ABERTO |
| Nível para desbloquear cada decoração | EM ABERTO |

### Agricultura

**DECIDIDO (2026-12-06):** tem 2 tipos de construção.

**Plantações**

- O **espaço de plantio** é uma construção comprada na loja.
- O jogador compra a planta com **Ouro** e planta num espaço de plantio.
- Depois de um tempo, que depende do tipo de planta, ela **cresce** e fica pronta.
- O jogador **clica para colher**: gasta **Energia** e recebe **Produtos** e um pouco de **XP**.
- Depois da colheita, o espaço de plantio fica **limpo**, pronto para plantar de novo.
- Quando a planta fica pronta, começa **outro cronômetro**; se ele acabar antes da colheita, a planta **estraga** (murcha).
- **Tempo para estragar = 2x o tempo de crescimento.** Ex.: cresce em 4 horas, estraga 8 horas depois de ficar pronta.
- **Exceção:** a planta inicial rápida (ex.: morango, 5 minutos para crescer) **nunca estraga**; serve para jogadores novos e para quem entra pouco no jogo.
- **Planta estragada:** a colheita de Produtos se perde. O jogador gasta **Energia para limpar** o espaço (arar de novo) antes de plantar outra coisa e recebe de volta **metade do Ouro** gasto na planta.
- **Salvar a planta estragada:** gastando **Grana**, a colheita é restaurada na hora.
  No MegaCity um vizinho também podia reviver a plantação ao visitar a cidade; no Old City isso depende do que vai substituir os amigos (ver [interacao-e-eventos.md](interacao-e-eventos.md)), **EM ABERTO**.
- **Armazenamento cheio:** com o armazém totalmente cheio não dá para colher, e a planta continua no lugar, com o **cronômetro de estragar correndo normalmente**.
  Se sobra pouco espaço, a colheita é feita e o excedente se perde (ex.: a planta dá 10 Produtos, há espaço para 1, então 9 se perdem).

**Silos**

- Aumentam a **quantidade máxima de Produtos** que a cidade pode armazenar.

EM ABERTO:

| Assunto | Status |
|---|---|
| Custo e tamanho do espaço de plantio | EM ABERTO |
| Quanta Energia custa limpar e quanta Grana custa restaurar | EM ABERTO |
| Tipos de planta: preço, tempo, Produtos, XP e nível de cada um | EM ABERTO |
| Plantar também gasta Energia? | EM ABERTO |
| Quanto cada silo aumenta o limite e quanto custa | EM ABERTO |

### Barcos

**DECIDIDO (2026-12-06):** funcionam **exatamente como as plantações**, só que na água.
Boia = espaço de plantio; barco de pesca = planta; coletar = o barco some com a pesca e a boia fica vazia.

1. **Colocar a boia:** o jogador compra a boia na loja e a coloca num quadrado de **água desbloqueada**. Ela fica fixa ali.
2. **Iniciar a pesca:** clicando na boia vazia, o jogador escolhe o **tipo de pesca/barco** (ex.: camarão, sardinha, atum, lagosta), cada um com seu tempo e custo em Ouro.
   O barco aparece navegando ou parado ao redor da boia enquanto o cronômetro roda.
3. **Pronto para coletar:** quando o tempo acaba, o barco **continua na boia** com um ícone de coleta em cima (ex.: caixa de peixes), esperando o clique.
4. **Coleta:** o jogador clica, gasta **Energia** e recebe **Produtos** e um pouco de **XP**. O **barco some** e a boia fica **vazia**, pronta para outra pesca.
5. **Estraga:** se o barco pronto ficar na boia mais que **2x o tempo da pesca**, a pesca estraga (ícone de peixe podre com mosquinhas).
   Os Produtos se perdem e o jogador gasta **Energia para limpar a boia** antes de usar de novo, recebendo de volta **metade do Ouro** da pesca.
6. **Exceção:** a pesca mais curta (ex.: 5 minutos) **nunca estraga**, para jogadores novos testarem sem risco.
7. **Salvar a pesca estragada:** gastando **Grana**, ela é restaurada na hora. A ajuda de um vizinho depende do substituto dos amigos, **EM ABERTO** (como na Agricultura).
8. **Armazém cheio:** mesma regra da plantação (não coleta com o armazém cheio; com pouco espaço, o excedente se perde; o cronômetro de estragar continua).

EM ABERTO:

| Assunto | Status |
|---|---|
| Tipos de pesca: preço, tempo, Produtos, XP e nível de cada um (os nomes do MegaCity são só exemplo) | EM ABERTO |
| Quanta Energia custa limpar e quanta Grana custa restaurar | EM ABERTO |
| Custo da boia; onde há água no mapa e como ela é desbloqueada (o protótipo ainda não tem água) | EM ABERTO |

### Edifícios públicos

**DECIDIDO (2026-12-06):** prédios comunitários (ex.: prefeitura, delegacia, escola, hospital, corpo de bombeiros, correios, museu, estádio) que destravam o crescimento da cidade.

**1. Limite de população**

- A cidade tem **População atual / População máxima** (ex.: 450/500). Cada Residência ocupa parte do limite com os moradores dela (é o custo em população da casa).
- Não dá para construir casas sem limite: cada edifício público **aumenta o teto** (ex.: escola +150, hospital +400).
- Só com o teto mais alto dá para construir novas Residências, e com mais moradores, abrir mais Negócios: **cada negócio exige um mínimo de moradores**.

**2. Construção em etapas**

- Não ficam prontos na hora: exigem **vários cliques** para erguer a estrutura (por enquanto sem gastar Energia; ver [Construção](#construção-ruas-e-primeiros-números)).
- Depois pedem **materiais de construção** (ex.: tijolos, cimento, vidro, madeira). No MegaCity vinham de amigos ou de missões. Ver [materiais.md](materiais.md).
- No MegaCity, depois de construído, o prédio pedia para **contratar vizinhos** (amigos) para os cargos (ex.: prefeito, policial, médico) antes de ser inaugurado e liberar o bônus total.

**3. Bônus secundários**

- Alguns edifícios maiores (ex.: parque temático, estádio, monumento) têm **área de influência** que aumenta o Ouro das construções vizinhas, como uma superdecoração.
- Alguns (ex.: prefeitura, banco) dão um **bônus diário** para coletar (Ouro, Energia ou itens colecionáveis).
- **Não estragam e não consomem Produtos:** depois de inaugurados (e ligados a uma rua), ficam ativos para sempre, sem manutenção.

EM ABERTO:

| Assunto | Status |
|---|---|
| Materiais de construção: existem? De onde vêm? | PROPOSTA em [materiais.md](materiais.md): itens num inventário, fora dos 5 recursos |
| Contratar funcionários: como funciona sem amigos | PROPOSTA em [materiais.md](materiais.md): Grana ou item "Equipe extra" |
| Ruas: os prédios precisam estar ligados a uma rua para funcionar? | **DECIDIDO (2026-12-06):** sim |
| Mínimo de moradores de cada negócio | EM ABERTO |
| Quantos cliques cada edifício exige e quanto aumenta o teto (as etapas não gastam Energia por enquanto) | EM ABERTO |
| Itens colecionáveis: existem no Old City? | PROPOSTA em [materiais.md](materiais.md): sim, como uma das fontes de materiais |
| A população aparece no HUD? (não é um dos 5 recursos) | EM ABERTO |

Ainda em aberto:

| Assunto | Status |
|---|---|
| O que cada tipo gera e consome, e quanto | EM ABERTO |
| Rua: obrigatória para conectar (**DECIDIDO 2026-12-06**). É construção da loja? Quanto custa? | EM ABERTO |
| Tamanho em tiles de cada prédio | EM ABERTO |
| Construção leva tempo ou é instantânea | EM ABERTO |
| Melhorias (upgrade) de prédios | EM ABERTO |
| Prédios especiais / marcos | EM ABERTO |
| O protótipo atual pinta zonas R/C/I; será trocado pelos prédios da loja | Protótipo |
