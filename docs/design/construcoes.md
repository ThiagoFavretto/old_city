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
| Construção | Feita em **etapas** de clique. Cada clique de etapa **dá XP**, para dar a sensação de construir. Casas e negócios ficam prontos na última etapa. (Energia por etapa: ver abaixo, opção A.) |
| Ruas | **Obrigatórias:** o prédio precisa estar ligado a uma rua para funcionar. **Implementado (Thiago, 2026-12-08):** vale para **residências e negócios**; ligado = encostar lado com lado (não só na diagonal) numa **Rua, Calçada ou Trilha**. Sem ligação, a casa não deixa coletar, o negócio não abastece nem recebe clientes e aparece o ícone de rua com o texto "Sem rua". Edifícios públicos, decorações e plantações não precisam |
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

**Pela fonte (acervo, 2026-12-07):** no MegaCity construir gastava Energia (o MegaShopping pedia 8 de Energia para ser construído, o Condomínio também 8, e inaugurar o Balneário usava Energia). Isso aponta para a **opção A**; a escolha final continua com o Thiago.
**DECIDIDO pela fonte (pesquisa, 2026-12-07):** um guia de lançamento do MegaCity (abril de 2011) diz que a Energia era usada para coletar e também para **construir** residências, negócios e edifícios públicos. Fica valendo a **opção A**: cada etapa de construção gasta 1 de Energia.

**Obras implementadas (Thiago, 2026-12-08: "igual ao MegaCity, etapas e Energia por etapa, cronômetro inicia depois de inaugurado"):**

- Ao colocar, a construção vira **obra** (chão de terra, andaime e o prédio transparente). Cada clique é uma etapa (ação `build_step`), com a barrinha de 3 segundos: gasta **1 de Energia** e dá **1 XP** (`build_energy` e `build_xp` em `data/collect.json`). Quantas etapas: `build_steps` no mesmo arquivo, pela tabela de [Custos de construção que faltavam](#custos-de-construção-que-faltavam).
- Casas e negócios ficam prontos na última etapa e o cronômetro (ou o abastecimento) começa só aí.
- Edifícios públicos, na última etapa, ficam **prontos para inaugurar** (ícone de fita). Inaugurar (ação `inaugurate`) é um clique **grátis por enquanto**; os funcionários e materiais pedidos para inaugurar ([materiais.md](materiais.md)) entram depois. Só depois de inaugurado o prédio aumenta a população máxima e começa o cronômetro do imposto.
- A missão "Construa" conta a obra terminada; a de inaugurar conta só os prédios inaugurados.
- As construções que já estavam no mapa (cidade inicial e saves antigos) contam como prontas e inauguradas.
- No Teste IA a obra é pulada: tudo já é colocado pronto e inaugurado.
Antes disso valia: etapas grátis, sem cronômetro e sem limite. A Energia está em [recursos.md](recursos.md).

### Propostas que ainda aguardam o OK do Thiago

Status de cada linha: **PROPOSTA** até o Thiago confirmar.

| Dúvida | Proposta |
|---|---|
| XP por etapa e por ação | 1 XP por clique; coletas na tabela [XP e Energia por ação](#xp-e-energia-por-ação) (DECIDIDO 2026-12-08). |
| Intervalo das casas | Casas lentas pagam mais por coleta (a Casa simples já está decidida: 100 de Ouro a cada 5 minutos). |
| Habitantes | A casa ocupa a população dela no limite da cidade (Casa simples: 10); os negócios exigem população mínima para serem comprados. |
| Números dos negócios | ~4 de Ouro por Produto. Ex.: negócio inicial pede 10 Produtos, paga 40, exige 10 habitantes. |
| Sem Produtos suficientes | Não dá para abastecer; o negócio espera parado. |
| Plantas | Tabela da aba Agricultura abaixo (**DECIDIDO 2026-12-07**). Plantar não gasta Energia. |
| Silos | Tabela de armazéns da aba Agricultura abaixo (**DECIDIDO 2026-12-07**). |
| Pescas | Mesmos padrões das plantas (ex.: camarão 41 de Ouro, 36 Produtos, 31 min; caranguejo 150, 240 Produtos, 24 h). |
| Edifícios públicos e limite | Cada um soma ao limite (ex.: +50 por 1.000 de Ouro no início). Não dá para colocar casa que passe do limite. |
| Materiais e funcionários | Cada edifício pede um ou outro. Proposta completa em [materiais.md](materiais.md). |
| Ganhar Grana | **Corrigido pela fonte (pesquisa, 2026-12-07):** no MegaCity **não** se ganhava Grana subindo de nível. Grana vinha de compra, de algumas metas e eventos, de concursos e de prédios especiais que davam Grana por dia durante um tempo. |
| Níveis | Tabela de XP do CityVille (nível 2 = 4 XP, nível 5 = 78, nível 10 = 343). |

### XP e Energia por ação

**DECIDIDO (2026-12-08):** o Thiago aprovou o ritmo com 1 a 2 XP por coleta. Thiago: "a energia era fixa em 1".

**Pela fonte (CityVille, tabelas de "Collecting Bonuses" da wiki: [Private Estate](https://cityville.fandom.com/wiki/Private_Estate), [Bakery](https://cityville.fandom.com/wiki/Bakery), [Grade School](https://cityville.fandom.com/wiki/Grade_School), [Crops](https://cityville.fandom.com/wiki/Crops)):**
- O XP da coleta **não crescia com o prédio**. Casas e negócios, do mais barato ao mais caro, davam **1 XP (85% das vezes) ou 2 XP (15%)**, na mesma tabela ("DefaultXPTable").
  Os edifícios públicos davam 1 ou 2 XP, meio a meio.
- O que crescia com o prédio era o **Ouro**, e o XP do jogador crescia porque ele tinha **mais prédios** e fazia missões maiores.
- Cada coleta tinha **10% de chance de devolver 1 de Energia** (casas e negócios). Nos edifícios públicos eram 20% de +1, 6% de +2 e 3% de +4.
- Plantar não gastava Energia; colher gastava 1 e dava XP e Produtos.
- **No MegaCity**, a exceção eram os prédios especiais, de Grana ou de evento: as "Casas suspeitosas" davam **100 XP por coleta** (Mini Granas, 2013).

| Ação | Energia | XP | Bônus de Energia |
|---|---|---|---|
| Coletar residência | 1 | 1 (85%) ou 2 (15%) | 10% de chance de +1 |
| Coletar negócio | 1 | 1 (85%) ou 2 (15%) | 10% de chance de +1 |
| Coletar imposto de edifício público | 1 | 1 ou 2 (meio a meio) | 20% de +1, 6% de +2, 3% de +4 |
| Colher plantação ou pesca | 1 | 1 | 10% de chance de +1 |
| Plantar | 0 (já DECIDIDO) | 0 | — |
| Abastecer negócio | 0 (gasta Produtos) | 0 | — |
| Remover árvore | 1 (DECIDIDO) | 1 (DECIDIDO) | — |
| Clique de etapa de obra | 1 (DECIDIDO pela fonte, opção A) | 1 por clique | — |
| Prédio especial (de Grana ou evento) | 1 | O valor dele, maior (ex.: 25 a 100) | — |

- **Por que fixo:** o XP vem do volume de coletas, das obras e das missões. Prédio melhor paga mais Ouro, não mais XP. Assim a curva de XP do CityVille funciona igual a lá.
- **Ritmo (revisto em 2026-12-08, a pedido do Thiago):** a conta de "horas de jogo" enganava, porque supunha o jogador jogando sem parar.
  O que trava é a **Energia máxima**: quem volta depois que a barra encheu perde a recarga. Então o ritmo real se conta em **dias**, pelo número de vezes que o jogador abre o jogo.
  - **No CityVille** (pela fonte): a Energia voltava +1 a cada 5 minutos, com máximo de 12 a 30. Cada ação dava 1 ou 2 XP, "não importa quanto tempo a ação leve".
    Os jogadores diziam que a recarga ficava "glacial" depois de um tempo, e por isso precisavam dos vizinhos.
  - **No MegaCity** (pela fonte): o nível máximo, 100, já tinha sido alcançado em julho de 2011, três meses depois do lançamento. O MegaCity era **mais rápido** que o CityVille, não mais lento.
    A Energia voltava +1 a cada **3 minutos** (Fascinados por MegaCity, 21/02/2013: "a cada 3 minutos, ele ganha uma energia de volta"). Em junho de 2011, dois meses depois do lançamento, a primeira expansão já pedia nível 30.
    No começo as coletas davam muito XP (o sushi dava 12 XP por coleta) e em setembro de 2011 a Vostu cortou para 1 XP (Tudo de MegaCity). Nenhuma fonte diz em quantas horas se chegava ao nível 20.
  - **Conta para um jogador que abre o jogo 4 vezes por dia** e gasta a barra cheia em cada vez (mais a recarga durante a sessão, os 5 bônus dos bots e cerca de 50 XP por dia de missões):

    | Configuração | Nível 10 | Nível 20 | Nível 30 | Nível 50 |
    |---|---|---|---|---|
    | A: recarga de 3 min, máximo de 10 a 30 (o que está decidido e proposto) | 3 dias | 9 dias | 3 semanas | 6 semanas |
    | B: recarga de **5 min** e máximo **mais lento**: 10 no nível 1, +1 a cada 2 níveis até 20, depois +1 a cada 4 até 30 | 3 a 4 dias | 11 dias | 3 semanas e meia | 7 semanas |
    | Jogador que abre o jogo só 2 vezes por dia (com a B) | 4 dias | 16 dias | 5 semanas | 10 semanas |

  - Na B, a barra enche em 50 minutos no começo e em 2 h 30 no máximo. Isso obriga o jogador a voltar de tempos em tempos, mas sem compensar ficar o dia inteiro.
  - **DECIDIDO (2026-12-08):** a **B**, com 1 a 2 XP por coleta. O Thiago escolheu a recarga de **5 minutos** ("energia carrega a cada 5 minutos"). Substitui a recarga de 3 minutos e a regra "o máximo será bem maior que o do CityVille". Nível 20 em cerca de 11 dias para quem abre o jogo 4 vezes por dia.
- **Implementação:** as tabelas de chance ficam em `data/` (`xp_table` e `energy_table` por tipo de prédio). O sorteio é feito pela `GameSim`.

### Custos de construção que faltavam

**DECIDIDO (Thiago, 2026-12-08).** Usa o que já está em `data/shop.json` e completa o resto com o CityVille e o MegaCity.

**1. Etapas de obra (cada uma gasta 1 de Energia, DECIDIDO pela fonte em 2026-12-07)**

Pela fonte, no CityVille: Casa de campo 2, Padaria 2, Prédio de apartamentos 5, Correio 5, Polícia 5, Escola 7, Joalheria 8, Corpo de Bombeiros 9.
No MegaCity: MegaShopping 8, Condomínio 8, Banco Central 8.

| Construção | Etapas (= Energia) |
|---|---|
| Residência ou negócio até 1.000 de Ouro | 2 |
| De 1.001 a 10.000 | 3 |
| De 10.001 a 30.000 | 5 |
| Acima de 30.000 | 7 |
| Prefeitura | 3 |
| Correio | 5 |
| Corpo de Bombeiros, Pronto-socorro | 7 |
| Escola, Rádio, Delegacia | 8 |
| Prédios especiais (Shopping, Condomínio, Estação Central, Banco) | 8, como no MegaCity |
| Decorações, ruas, terreno arado, boia | 0: ficam prontos ao colocar, como no CityVille |

**2. Preço e população das residências "Em breve"**

Segue a tendência das casas que já têm preço: o Ouro por morador sobe de 30 (Casa simples) para cerca de 170 (Edifício de bairro).
O Ouro por coleta e o tempo de cada uma ficam para quando a casa for liberada.

| Casa | Moradores | Preço |
|---|---|---|
| Casa de veraneio | 80 | 14.000 |
| Casa de praia | 100 | 18.000 |
| Casa Brooklyn | 100 | 20.000 |
| Casa de palafita | 130 (já no shop) | 22.000 |
| Casa Manhattan | 110 | 24.000 |
| Torre com piscina | 150 | 35.000 |
| Condomínio à beira-mar | 180 | 45.000 |
| Hotel | 200 | 60.000 |
| Torre dos Jardins | 250 | 80.000 |
| Residencial Mirante | 300 | 100.000 |
| Edifício Centro | 350 | 130.000 |
| Torre Vela | 400 | 160.000 |

**3. Mínimo de moradores para comprar cada negócio**

O CityVille pedia uma população mínima (a Padaria pedia 10). Proposta: cerca de 1 morador para cada 80 a 100 de Ouro do preço, arredondado.

| Negócio | Mínimo | Negócio | Mínimo |
|---|---|---|---|
| Cafeteria | 0 | Loja de bebê | 200 |
| Lanchonete | 20 | Pet shop | 250 |
| Hortifrúti | 40 | Restaurante de sushi | 300 |
| Padaria | 60 | Bar de coquetel | 300 |
| Loja de chocolate | 40 | Bar de sucos | 350 |
| Loja de esportes | 120 | Salão de sinuca | 400 |
| Sorveteria | 150 | Joalheria | 600 |
| Loja de sapatos | 180 | Loja de chinelos | 800 |
| | | Cinema | 1.200 |

**4. Plantação e pesca estragadas**

- **Limpar:** 1 de Energia (já está em [recursos.md](recursos.md)) e devolve metade do preço da semente, como no CityVille.
- **Restaurar sem perder:** 1 Grana por plantação ou barco.
- No online, um vizinho pode restaurar de graça numa visita.

**5. Rua**

Já está na loja (aba Decorações) por 2 de Ouro. Proposta: manter assim, porque a rua é obrigatória e não deve pesar no começo.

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
| Residência contemporânea | 4x4-1 | 1.800 de Ouro | 30 | 400 de Ouro a cada 4 horas | 5 |
| Sobrado | 4x3-1 | 3.000 de Ouro | 40 | 600 de Ouro a cada 6 horas | 8 |
| Casa de chácara | 4x4-1 | 6.000 de Ouro | 60 | 1.000 de Ouro a cada 12 horas | Bloqueada na loja até cumprir uma meta (qual meta: EM ABERTO) |
| Edifício simples | 3x3-2 | 7.500 de Ouro | 70 | 1.200 de Ouro a cada 1,5 dia (36 horas) | 10 |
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
| Casa de palafita | 3x3-1 | Cabana de madeira sobre estacas, com deque, na areia. **Pela fonte (acervo, 2026-12-07):** 130 de população e 900 de Ouro a cada 6 horas; custo e desbloqueio EM ABERTO |
| Casa de praia | 4x4 provisório, altura EM ABERTO | Casa de madeira e vidro com deque (par no CityVille: Coastal House, escolhida por ser a mais parecida; a Eco House tem telhado verde e outro estilo) |
| Condomínio à beira-mar | 5x4, altura EM ABERTO | Torre branca de cantos curvos, com coqueiro no topo (par no CityVille: Beachfront Condo) |
| Hotel L'Amour | 5x3, altura EM ABERTO | Hotel de duas torres, telhado azul, tema de Dia dos Namorados. **Só no evento de Dia dos Namorados** (DECIDIDO 2026-12-07): custa **2.500 de Ouro** e libera ao completar as metas do evento. População, coleta e as metas: EM ABERTO |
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
| XP e Energia por coleta de cada casa | DECIDIDO (2026-12-08): ver [XP e Energia por ação](#xp-e-energia-por-ação) |
| Metas que liberam a Casa de chácara e a Casa do subúrbio | EM ABERTO |
| Para que servem os habitantes (ex.: mínimo para os negócios) | EM ABERTO |
| O Ouro pronto espera para sempre ou estraga? (No MegaCity esperava, a confirmar) | EM ABERTO |
| Grana pode acelerar o cronômetro? | **Pela fonte (pesquisa, 2026-12-07):** acelerar era feito com itens: **Relógios Mágicos** aceleravam o aluguel das casas e **Sementes Mágicas** as plantações. Vinham de metas e de vizinhos, ou compradas. Quanto e como no Old City: EM ABERTO |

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
| Lanchonete | 500 | 20 | 200 | *20* | *Nível 2*, ou antes pela missão Hora do lanche do nível 1 (DECIDIDO, Thiago, 2026-12-08; ver [missoes-e-progressao.md](missoes-e-progressao.md)) | Burger Joint |
| Hortifrúti | 1.200 | 50 | 300 | *50* | *Nível 4* | Produce Paradise |
| Padaria | 2.000 | 70 | 350 | *70* | *Nível 6* + meta | Bakery |
| Loja de esportes | 8.500 | 100 | 800 | *100* | *Nível 9* + meta | Sporting Store |
| Sorveteria | 10.000 | 120 | 900 | *120* | *Nível 11* + meta | Ice Cream Parlor (também por meta) |
| Loja de bebê | 15.000 | 100 | 1.100 | 100 | Nível 13 | sem par direto (pedido do Thiago; custo e nível estimados pelo Claude e aprovados em 2026-12-07) |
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
| XP e Energia por coleta de cada negócio | DECIDIDO (2026-12-08): ver [XP e Energia por ação](#xp-e-energia-por-ação) |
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

**Moradores indo aos negócios (Thiago, 2026-12-08, implementado):** os clientes não precisam entrar de verdade (a conta dos clientes continua na GameSim, pelo horário), mas aparecem na rua, como no CityVille:

- Cada negócio que está recebendo clientes (abastecido, ligado à rua e ainda sem todos os clientes) faz nascer um morador **de tempos em tempos** (a cada 4 a 9 segundos, sorteado), numa esquina de calçada a **3 a 10 trechos** de distância.
- O morador **já nasce com o destino**: anda pelo caminho mais curto das calçadas até a frente do negócio e **some ao chegar** (entrou).
- No máximo 2 indo ao mesmo negócio ao mesmo tempo, e 60 na cidade inteira. São pessoas sozinhas, mesmo quando os outros andam em grupos.
- Só visual, em `scripts/world/pedestrians.gd`; os números ficam lá porque não são regra de jogo. No Teste IA os negócios enchem na hora e não chamam clientes; a ponte tem `bridge_show_shoppers(true)` para vê-los.

**DECIDIDO (2026-12-06):** funcionam como no MegaCity.

- Aumentam **em porcentagem o Ouro** recebido nas coletas (ex.: +2%, +5%, +10%).
- **Área de influência quadrada:** ao escolher uma decoração, antes de colocá-la no chão, o jogo mostra um quadrado colorido ao redor dela.
  Todas as **Residências e Negócios** dentro dessa área recebem o bônus.
- **Efeito acumulativo:** os bônus de várias decorações se somam. O jogador pode cercar um negócio caro (ex.: um shopping ou hotel) com dezenas de decorações (árvores, carrinhos de coco) para multiplicar o Ouro de cada coleta.

**Decorações da loja (DECIDIDO 2026-12-07):** o Thiago passou a primeira leva, nesta ordem. O resto da lista (fontes maiores, áreas de parque e outras árvores) fica para depois.
**Rua, Calçada e Trilha ligam as casas e os negócios** à rede de ruas; sem essa ligação eles não funcionam.

**DECIDIDO (2026-12-07, o Thiago aprovou a proposta do Claude):** valores em *itálico* foram ajustados ou inferidos a partir da página Decorations da wiki do CityVille.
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

**Segunda leva (pedido do Thiago em 2026-12-07). DECIDIDO (2026-12-07, o Thiago aprovou):** tamanho e custo são do Thiago; bônus e alcance em *itálico* foram inferidos pela mesma regra da tabela acima (1% por quadrado, um pouco mais para as decorações caras de 1x1, como o carrinho de água de coco).

| Decoração | Tamanho | Custo | Bônus | Alcance | Desbloqueio |
|---|---|---|---|---|---|
| Feirinha | 2x1 | 2.500 | *3%* | *2* | — |
| Carrinho de cachorro-quente | 1x1 | 2.000 | *3%* | *2* | — |
| Torre de salva-vidas | 1x1 | 6.000 | *5%* | *3* | Uma meta |
| Araucária | 1x1 | 1.000 | *2%* | *2* | — |
| Palmeira | 1x1 | 1.000 | *2%* | *2* | — |
| Arbusto | 1x1 | 500 | *2%* | *2* | — |
| Salgueiro | 1x1 | 1.000 | *2%* | *2* | — |
| Canteiro de flores | 3x3 | 6.000 | *9%* | *4* | — |
| Gazebo | 3x3 | 7.500 | *10%* | *4* | — |
| Cascatas e pedras | 4x4 | 15.000 | *18%* | *5* | — |

**Animais decorativos (DECIDIDO 2026-12-07):** não aumentam o Ouro das casas e negócios.
Em vez disso, as **plantações** dentro do alcance rendem **mais Produtos** na colheita, e o alcance é um pouco maior que o das decorações do mesmo tamanho, para cobrir os terrenos arados.
Bônus e alcance abaixo foram estimados pelo Claude e aprovados pelo Thiago (DECIDIDO 2026-12-07).

| Animal | Tamanho | Custo | + Produtos nas colheitas | Alcance |
|---|---|---|---|---|
| Cavalo | 2x1 | 100 | *2%* | *3* |
| Vaca | 2x1 | 500 | *3%* | *3* |
| Caranguejo | 1x1 | 2.500 | *3%* | *3* |
| Pelicano | 1x1 | 25.000 | *6%* | *4* |
| Galinha | 1x1 | 500 | *2%* | *3* |

Nível para liberar cada decoração: DECIDIDO em 2026-12-08 (tabela abaixo).

EM ABERTO:

| Assunto | Status |
|---|---|
| Bônus e tamanho da área de cada decoração | **DECIDIDO (2026-12-06):** cada decoração tem os seus. Primeira leva na tabela acima, como proposta |
| Existe limite para o bônus somado de um prédio? | **DECIDIDO (Thiago, 2026-12-08), implementado:** não, os bônus se somam sem teto (no CityVille chegavam a "centenas de por cento", wiki Bonus) |
| Um prédio conta se só parte dele está dentro da área? | **DECIDIDO (Thiago, 2026-12-08), implementado:** sim, basta um quadrado dentro do alcance. Ao escolher a decoração, o jogo mostra o quadrado do alcance e contorna as construções que ganham o bônus |
| O bônus vale também para o XP da coleta? | **DECIDIDO (Thiago, 2026-12-08), implementado:** não, só o Ouro (como no CityVille). Os animais aumentam os Produtos da colheita. O texto da construção mostra o bônus, ex.: "Pronto: 115 de Ouro (+15%)" |
| Nível para desbloquear cada decoração | **DECIDIDO (Thiago, 2026-12-08), implementado:** pelo preço: até 500 de Ouro nível 1, até 2.500 nível 3, até 7.500 nível 6, acima nível 10. As de Grana e as de evento não pedem nível; Rua, Calçada e Trilha ficam no nível 0 |

### Árvores-obstáculo

DECIDIDO (Thiago, 2026-12-07): árvores espalhadas pelo mapa desde o começo, tanto na área liberada quanto nas bloqueadas.

| Tema | Decisão |
|---|---|
| O que são | Obstáculos: o jogador não pode movê-las, elas não dão nada e ocupam o quadrado onde o tronco toca o chão, impedindo construir ali |
| Remover | Gasta Energia e dá XP. Só dá para remover as que estão em área liberada (as da área bloqueada esperam a expansão). Clique na árvore sem nenhuma ferramenta escolhida |
| Energia e XP | DECIDIDO: 1 de Energia e +1 XP por árvore (`data/obstacles.json`) |
| Onde e quantas | Pelas imagens do MegaCity do Thiago: espalhadas sem padrão, sozinhas (nunca coladas umas nas outras), longe das ruas e construções e nunca na areia ou na água. Cerca de 2% dos quadrados livres da área liberada e mais nas áreas bloqueadas (cerca de 4 a 5%). No mapa atual: 43 na área liberada e 204 nas bloqueadas |
| Tipos | Três desenhos originais, sorteados por peso: pinheiro (45%), árvore de copa redonda amarelada (35%) e árvore fina tipo cipreste (20%), na mesma proporção das imagens |
| Sorteio | Sempre o mesmo mapa (semente em `data/obstacles.json`), feito uma vez no jogo novo e guardado no save; na fase online o servidor sorteia |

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
- **Exceção:** o **tomate** (planta inicial, 5 minutos para crescer) **nunca estraga**; serve para jogadores novos e para quem entra pouco no jogo (no CityVille era o morango). O café, comprado com Grana e pronto em 1 minuto, também não estraga.
- **Planta estragada:** a colheita de Produtos se perde. O jogador gasta **Energia para limpar** o espaço (arar de novo) antes de plantar outra coisa e recebe de volta **metade do Ouro** gasto na planta.
- **Salvar a planta estragada:** gastando **Grana**, a colheita é restaurada na hora.
  No MegaCity um vizinho também podia reviver a plantação ao visitar a cidade; no Old City isso depende do que vai substituir os amigos (ver [interacao-e-eventos.md](interacao-e-eventos.md)), **EM ABERTO**.
- **Armazenamento cheio:** com o armazém totalmente cheio não dá para colher, e a planta continua no lugar, com o **cronômetro de estragar correndo normalmente**.
  Se sobra pouco espaço, a colheita é feita e o excedente se perde (ex.: a planta dá 10 Produtos, há espaço para 1, então 9 se perdem).

**Silos**

- Aumentam a **quantidade máxima de Produtos** que a cidade pode armazenar.

**Aba Agricultura da loja (DECIDIDO 2026-12-07).**
Valores sem marca são do Thiago (loja do MegaCity); **(est.)** = estimado pelo Claude a partir da wiki do CityVille ou balanceado, e aprovado pelo Thiago.
Ordem da loja como no MegaCity; as plantas novas entram perto do nível delas.

| Item | Preço | Produtos | Tempo | Desbloqueio | Origem da estimativa |
|---|---|---|---|---|---|
| Terreno arado (2x2) | 100 | — | — | — | |
| Tomate | 20 | 12 | 5 min | — (nunca estraga) | |
| Melão | 40 | 35 | 20 min | — | |
| Abacaxi | 60 | 65 | 4 h | Uma meta | |
| Batata | 80 | 120 | 8 h | Uma meta | |
| Cacau | 60 | 65 | 6 h | — | |
| Soja | 150 | 175 | 24 h | — | |
| Milho | 200 | 225 | 1,5 dia | — | |
| Rosas | 40 (Thiago) | 45 (est.) | **2 h (fonte: acervo, 2026-12-07; antes 14 h estimado)** | Só no evento de Dia dos Namorados; bloqueada por enquanto (Thiago, 2026-12-07) | Pink Roses: 50, 84 Produtos, 14 h, nível 14 |
| Cenoura | 80 | 65 | 35 min | Nível 19 | |
| Cogumelos | 90 (est.) | 110 (est.) | 12 h (Thiago) | Nível 24 (est.) | Mushrooms: 52, 90 Produtos, 18 h |
| Pimenta (no lugar do 2º "tomate", escolha do Thiago) | 150 | 170 (est.) | 18 h (est.) | Nível 29 | Pumpkin: 52, 90 Produtos, 18 h |
| Morango | 125 | 140 | 2 h | Nível 39 | |
| Cana-de-açúcar | 110 | 125 (est.) | 10 h (est.) | Uma meta | Sugar Cane: 47, 75 Produtos, 10 h |
| Melancia | 500 | 600 (est.) | 24 h (est.) | Nível 49 | planta de fim de jogo, melhor por hora que soja e milho |
| Algodão (o "?" de 500) | 500 | 575 (est.) | 16 h (est.) | Uma meta | sem par no CityVille; balanceado perto da melancia |
| Café | 1 de Grana (Thiago) | 450 (est.) | 1 min (Thiago), nunca estraga | — | Coffee Plant: 5 Cash, 450 Produtos, instantâneo |

| Armazém | Preço | Tamanho | Aumenta o limite em | Desbloqueio |
|---|---|---|---|---|
| Silo pequeno | 100 | 2x2 | 100 (est., Silo do CityVille) | — |
| Silo | 500 | 2x2 | 300 | — |
| Celeiro | 5.000 | 3x3 (Thiago, 2026-12-07) | 1.000 | — |
| Celeiro vermelho | 25.000 | 3x3 (Thiago, 2026-12-07) | 2.000 | Nível 15 |
| Celeiro de luxo | 15 de Grana | 4x4 (est.) | 4.000 (Thiago) | — |
| Celeiro inicial | não é vendido | 3x3 (Thiago, 2026-12-07; antes 4x4) | 100 | já vem na cidade inicial; é o que dá o limite de 100 Produtos do começo (DECIDIDO 2026-12-07) |

No protótipo as sementes ficam na loja só para ver; plantar num terreno arado ainda não funciona.

EM ABERTO:

| Assunto | Status |
|---|---|
| Custo e tamanho do espaço de plantio | **DECIDIDO (2026-12-07):** Terreno arado 2x2, 100 de Ouro |
| Quanta Energia custa limpar e quanta Grana custa restaurar | DECIDIDO (2026-12-08): ver [Custos de construção que faltavam](#custos-de-construção-que-faltavam) |
| Tipos de planta: preço, tempo, Produtos e nível de cada um | **DECIDIDO (2026-12-07)** (tabela acima); XP: PROPOSTA de 1 por colheita (2026-12-08) |
| Plantar também gasta Energia? | Não (já na tabela de propostas; o CityVille também não gastava) |
| Quanto cada silo aumenta o limite e quanto custa | **DECIDIDO (2026-12-07)** (tabela acima) |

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

**Aba Barcos da loja (pedido do Thiago em 2026-12-07).** Valores do Thiago; **(est.)** = estimado pelo Claude, aguardando o OK.

- A **boia** (ponto de pesca) só pode ser colocada **na água**. Os **barcos** são postos **em cima de uma boia vazia** e ocupam o mesmo espaço dela (2x2).
- Os três barcos precisam de uma meta para liberar (nível: nenhum além da meta).

| Item | Preço | Produtos | Tempo | Desbloqueio |
|---|---|---|---|---|
| Boia (2x2, só na água) | 100 | — | — | — |
| Barco Raio de Sol | 200 | 150 | 25 min | Uma meta; é a pesca mais curta, então **nunca estraga** (pela regra acima) |
| Barco Atlântida | 500 | 800 | 12 h | Uma meta |
| Barco Rainha do Mar | 600 | 900 | 24 h | Uma meta |

No protótipo a boia já pode ser colocada na água; pescar numa boia chega depois.

**Água e praia (DECIDIDO 2026-12-07):** como no MegaCity, a borda da terra é feita de **linhas retas na direção da grade** (medidas em `data/terrain.json`).
- A água fica **à esquerda e embaixo** da praia, olhando a tela, e já vem liberada desde o começo.
- Na tela, a praia começa na **borda de cima-esquerda** do mapa e **desce reta para a direita**, faz uma **curva de 90 graus arredondada** e **sobe reta para a direita** (desenho do Thiago, 2026-12-07).
- A praia é uma faixa larga de areia (5 quadrados), para casas e prédios de praia no futuro. Areia conta como terra para construir.
- A faixa de areia **termina** quando encontra o resto do mapa. Dali a terra encontra a água direto, numa **encosta** sem praia, que **desce reta para a direita** até a borda de baixo do mapa.
- Só a **boia** vai na água; todo o resto só vai em terra ou areia. A grade só aparece na terra e na areia.
- **Cores do chão (DECIDIDO 2026-12-07)**, tiradas das imagens de referência do Thiago (só as cores e o padrão; a textura é gerada pelo jogo, em `data/terrain.json`):

| Chão | Liberado (dá para construir) | Bloqueado (precisa liberar) |
|---|---|---|
| Terra | verde claro `#6b9e35` | verde escuro `#364f1b` |
| Areia da praia | degradê: granulada `#ebc455` na maior parte, depois fina e clara `#fcdc62`, e uma faixa fina de areia molhada `#d5ba63` onde encontra a água | cor sólida `#79652c` |
| Água | azul `#025481` | azul escuro `#012a40` |
- A cidade inicial foi deslocada 10 quadrados no mapa para ficar longe da água (`origin` de `data/start_city.json`), sem mudar o layout dela.

EM ABERTO:

| Assunto | Status |
|---|---|
| Tipos de pesca: preço, tempo, Produtos e nível | **DECIDIDO (2026-12-07):** os 3 barcos da tabela acima. XP: PROPOSTA de 1 por coleta (2026-12-08) |
| Quanta Energia custa limpar e quanta Grana custa restaurar | DECIDIDO (2026-12-08): ver [Custos de construção que faltavam](#custos-de-construção-que-faltavam) |
| Custo da boia | **DECIDIDO (2026-12-07):** 100 de Ouro, 2x2 |
| Onde há água no mapa e como ela é desbloqueada | **DECIDIDO (2026-12-07):** à esquerda e embaixo, já liberada (ver acima) |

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
- **Impostos (pela fonte (pesquisa, 2026-12-07)):** no MegaCity o jogador também **arrecadava impostos** dos edifícios públicos (ex.: Maternidade e Pronto-socorro), como coleta de Ouro com cronômetro.
  **DECIDIDO (Thiago, 2026-12-08), implementado,** como no CityVille (todo prédio comunitário pagava 250 a cada 24 h, wiki City Hall, Post Office, Grade School e Hospital):
  **250 de Ouro a cada 24 horas em todos os edifícios públicos**, com o ícone do saco de dinheiro; as decorações não aumentam o imposto;
  por enquanto rende assim que o prédio é colocado e, quando a inauguração existir, passa a render só depois dela. Energia, XP e chance de Energia da coleta seguem a tabela de coletas acima.
- **Inauguração (pela fonte (pesquisa, 2026-12-07)):** a Prefeitura era inaugurada contratando um vizinho (ou pagando 10 de Grana); o Corpo de Bombeiros pedia materiais. Isso confirma a regra "funcionários **ou** materiais" de [materiais.md](materiais.md). Exceção: o Cartório pedia os dois (pesquisa de 2026-12-08 em [materiais.md](materiais.md)).

**Aba Edifícios públicos da loja (pedido do Thiago em 2026-12-07).** Valores do Thiago; **(est.)** = estimado pelo Claude, aguardando o OK.
O desbloqueio por meta do Correio e da Delegacia vem da imagem da loja do MegaCity que o Thiago mandou.

| Edifício | Preço | Tamanho | + População máxima | Desbloqueio |
|---|---|---|---|---|
| Prefeitura | 1.500 | 4x3 | 100 | — |
| Fonte de chocolate | 2.000 | 4x4 | 200 | Só em eventos de Natal |
| Correio | 3.000 | 3x3 | 300 | Uma meta |
| Corpo de bombeiros | 6.000 | 4x3 | 550 | — |
| Pronto-socorro | 10.500 | 3x3 | 700 | Nível 15 |
| Escola | 16.500 | 4x4 | 800 | Uma meta |
| Rádio | 27.000 | 3x3, altura 2 | 1.000 | Uma meta |
| Delegacia | 39.000 | 3x2 | 1.250 (est.) | Uma meta |

A Prefeitura da loja é outro prédio, diferente de "Sua casa" (antes Casa do prefeito), única da cidade inicial.
Implementado (2026-12-08): a população máxima é 120 mais o aumento de cada edifício público no mapa, e a população atual é a soma das residências.

EM ABERTO:

| Assunto | Status |
|---|---|
| Materiais de construção: existem? De onde vêm? | PROPOSTA em [materiais.md](materiais.md): itens num inventário, fora dos 5 recursos |
| Contratar funcionários: como funciona sem amigos | DECIDIDO (2026-12-08) em [materiais.md](materiais.md): item Funcionários públicos (pacotes de metas) ou Grana |
| Ruas: os prédios precisam estar ligados a uma rua para funcionar? | **DECIDIDO (2026-12-06):** sim |
| Mínimo de moradores de cada negócio | DECIDIDO (2026-12-08): ver [Custos de construção que faltavam](#custos-de-construção-que-faltavam) |
| Quantos cliques cada edifício exige (cada etapa gasta 1 de Energia, DECIDIDO) | DECIDIDO (2026-12-08): ver [Custos de construção que faltavam](#custos-de-construção-que-faltavam). O aumento do teto já está na tabela de Edifícios públicos |
| Itens colecionáveis: existem no Old City? | PROPOSTA em [materiais.md](materiais.md): sim, como uma das fontes de materiais |
| A população aparece no HUD? (não é um dos 5 recursos) | EM ABERTO |

Ainda em aberto:

| Assunto | Status |
|---|---|
| O que cada tipo gera e consome, e quanto | EM ABERTO |
| Rua: obrigatória para conectar (**DECIDIDO 2026-12-06**). É construção da loja? Quanto custa? | DECIDIDO (2026-12-08): ver [Custos de construção que faltavam](#custos-de-construção-que-faltavam): loja, 2 de Ouro |
| Tamanho em tiles de cada prédio | EM ABERTO |
| Construção leva tempo ou é instantânea | EM ABERTO |
| Melhorias (upgrade) de prédios | **Pela fonte (acervo):** no MegaCity os prédios especiais (praça, shopping, condomínio, arena, estação de trem) subiam de nível com uma sequência de **3 metas** e depois **3 funcionários contratados**; cada nível muda o desenho e aumenta o rendimento. Números do Old City: EM ABERTO (ver [roadmap-atualizacoes.md](roadmap-atualizacoes.md)) |
| Prédios especiais / marcos | EM ABERTO |
| O protótipo atual pinta zonas R/C/I; será trocado pelos prédios da loja | Protótipo |

### Construções futuras (vindas das missões)

**PARA FAZER MAIS TARDE (2026-12-07).** Construções que as missões de [missoes-e-progressao.md](missoes-e-progressao.md) dão ou liberam
e que ainda não estão na loja. Ficam anotadas aqui para entrar no jogo junto com a missão; tamanhos, preços e números: EM ABERTO.

| Construção | Tipo | Como chega | Missão | Inspiração no MegaCity |
|---|---|---|---|---|
| Praça da Cidade | Decoração especial com níveis (1 a 4) | Prêmio no Baú | 3.1 A praça da cidade | Grande Praça / Mega Praça |
| Parquinho | Decoração | Loja, liberada por missão | 4.2 Primeira aula | Parquinho das metas da escola (CityVille) |
| Campo de futebol (depois Estádio) | Edifício especial com níveis | Missão, com 3 contratações | 3.4 O campinho | MegaCampo e estádio do Brasileirão |
| Loja de ferragens | Negócio | Liberada por meta (**DECIDIDO**, 2026-12-08) | 4.5 Loja de ferragens | Loja de ferragens do MegaCity (o Thiago lembra do nível 17; aparece em metas de 2014). Cerca de 40% de chance de soltar um material ao coletar ([materiais.md](materiais.md)) |
| Píer | Barcos | Liberado por missão | 5.2 Ao mar | Porto do CityVille; barcos do MegaCity |
| Estação Central | Edifício público especial com níveis | Prêmio no Baú da missão "Não perca o trem!"; inaugurada com 3 funcionários (Chefe de estação, Maquinista, Informações; 2 Grana cada sem amigo). Janela com abas Viagens, Passageiros e Melhorias; viagens de 2 h (1.000 Ouro, 1 café), 4 h (2.500, 2), 6 h (3.500, 3) e 8 h (5.500, 5), pela fonte | 6.1 e 6.2 | Estação Central do trem (prints do Thiago) |
| Trilhos e Estações | Decoração (a Estação ficava na seção Decorações, pela fonte; precisa ser inaugurada) | Loja, depois da Estação Central; trilho precisa estar ligado à estação ou a outro trilho | 6.3 Nova parada! e 6.4 | Trem do MegaCity |
| Cartório | Edifício público | Missão; inaugurado com materiais e funcionários | 7.4 Novo nome | Cartório (1/6/2011): renomear cidade e negócios com assinaturas |
| Pista, Torre de controle e Achados e perdidos | Edifícios especiais | Prêmio no Baú | 7.5 Aeroporto Municipal | MegaAeroporto |
| Casa de praia, Casa de palafita, Condomínio à beira-mar | Residências (já na loja como "Em breve") | Liberadas por missão | 5.1 e 5.5 | Praias do MegaCity |

Outras construções de sistemas novos (Monumento da Colheita, Condomínio, Metrô, Estação de Reciclagem...) já estão no [roadmap](roadmap-atualizacoes.md).

### Construções fixas no mapa (Balneário, Cascata, Arena e Campinho)

**DECIDIDO (Thiago, 2026-12-08):** quatro construções já vêm no mapa, nas **partes bloqueadas**, como no MegaCity.
Elas não estão na loja e não dá para mover nem vender. A pesquisa com datas e fontes está em
[referencia-megacity.md](referencia-megacity.md#construções-fixas-no-mapa-pesquisa-de-2026-12-08).

**Como funcionam (igual ao MegaCity):**
1. Desde o começo, o jogador **vê** a construção na área escura, abandonada ou em obra, com a placa "Inauguração em breve".
   Passar o mouse sobre ela, no modo de expansão, mostra o que falta para liberar.
2. O jogador **compra a expansão** onde ela está. Algumas pedem uma meta ou Habilitações, além do Ouro.
3. Com a área liberada, clicar na construção abre a primeira **meta dela** ("habilitar"). As metas restauram a construção e ela é **inaugurada**,
   com Energia, funcionários ou materiais, conforme a construção.
4. Depois disso, cada uma tem o seu sistema próprio, que ganha níveis em atualizações (ver o [roadmap](roadmap-atualizacoes.md)).

| Construção | Onde fica (PROPOSTA) | O que pede para liberar | O que faz depois |
|---|---|---|---|
| **Campinho** (vira estádio) | Seção logo abaixo da área inicial, perto da cidade: é a primeira a ser liberada | Expansão comum | Metas de ampliação até virar estádio, com contratações (MegaCampo, mai/2011) |
| **Arena** | Mata bloqueada à esquerda da área inicial | Uma meta específica, mostrada ao passar o mouse na área (como no MegaCity) | Palco de shows; níveis de melhoria com metas e funcionários |
| **Balneário** | Na praia, numa seção própria da costa | Expansões da praia, depois "habilitar" e terminar a obra com Energia | Atrações na areia e na água, banhistas que aparecem ao coletar casas, renovação e sócios |
| **Cascata** | No alto do mapa, no meio da mata, com o rio descendo | Expansão com Ouro e Habilitações | Clube Náutico, trechos de rio ligados à Cascata e corridas de caiaque |

**Notas de implementação:**
- Ficam num arquivo próprio, por exemplo `data/landmarks.json`, com id, tamanho e quadrado de cada uma. O estado de cada construção também é guardado:
  bloqueada, liberada, em obra ou inaugurada.
- A posição exata em quadrados é escolhida quando forem para o mapa. Ela precisa cair fora da área inicial (37x37) e,
  no caso do Balneário, em cima da areia.
- O mapa já desenha a área bloqueada escura; as construções fixas aparecem nela, também escurecidas, sem poder clicar até a expansão ser comprada.

| EM ABERTO | Status |
|---|---|
| Posição exata e tamanho de cada uma | EM ABERTO (a tabela acima é a proposta de região) |
| Em que nível ou meta cada uma abre | EM ABERTO |
| Nomes e arte próprios do Old City | EM ABERTO |

### Prédios que guardam outros: Shopping e Condomínio

**Pesquisa (2026-12-08), a pedido do Thiago. DECIDIDO (Thiago, 2026-12-08): a proposta abaixo foi aprovada inteira.** Entram com as atualizações 6 (Shopping Central) e 10 (Condomínio) do [roadmap](roadmap-atualizacoes.md).

**Como era no MegaCity** (blog Tudo de MegaCity, agosto a novembro de 2011, e acervo):

| Tema | MegaShopping (negócios) | Condomínio (residências) |
|---|---|---|
| Como ganhava | Linha de metas: a 1ª pedia construir um negócio e dava o MegaShopping no Baú | Linha "Tenha seu Condomínio" de 5 metas; o prédio vinha no Baú na 1ª |
| Construir | 8 de Energia e **3 amigos contratados** para inaugurar | 8 de Energia |
| Guardar | No menu do prédio, botão de ver o interior e **Colocar**: o mapa mostra os negócios da cidade que podem entrar; escolher um e confirmar tira ele do mapa e guarda dentro | Igual: "Visualizar a planta" e **Colocar**, escolhendo uma residência da cidade |
| Rendimento | Coleta **todos os negócios de uma vez**. Abastecer cobra a **soma dos Produtos** de todos os guardados (2 negócios de 200 = 400) | Coleta **todas as residências de uma vez**, gastando **1 de Energia** |
| Extra | **Investidores** (vizinhos convidados) aumentam a coleta seguinte; ao coletar, os investidores saem. Vizinhos podiam **agitar** o shopping | — |
| Níveis | Até o **nível 4**. Cada nível: **3 metas** e depois **3 contratações**; o desenho muda e cabem mais negócios | Até o **nível 4**, com metas "ecológicas" (comunidade verde, consumo consciente, orgânicos, energia renovável) e 3 contratações por nível |
| Exemplos de metas de nível | Nível 2: ter uma loja de camisetas, coletar o shopping 2 vezes, colocar um parquinho perto. Nível 4: 3 investidores, colocar uma loja de videogames dentro, agitar o shopping de 2 vizinhos | Nível 2: ter floriculturas e colher Rosas; gastar mais de 12 mil de Ouro |
| Vagas por nível | INCERTO (não achamos os números do MegaCity) | INCERTO |

**Como era no CityVille** (base do MegaCity; wiki [Mall](https://cityville.fandom.com/wiki/Mall) e [Gated Community](https://cityville.fandom.com/wiki/Gated_Community), lidas em 2026-12-08):

- **Shopping (Mall):** prêmio de missão no nível 22, 4x8, 10 de Energia para construir. Cinco andares; cada andar abre com materiais (5, 10, 15 e 20 de cada) e funcionários.
  - Vagas: 4, 8, 12, 16 e 20 negócios.
  - Bônus de Ouro: +5%, +10%, +15%, +20% e +25%.
  - Abastecer cobra a soma dos Produtos; **coletar gasta 1 de Energia por negócio guardado**.
  - O negócio que entra perde o que tinha acumulado. Coletar o shopping **não conta** para missões que pedem coletar aquele negócio.
  - Só as decorações próprias de shopping dão bônus nele. Tirar o shopping do mapa manda ele para o inventário com os negócios dentro.
- **Condomínio (Gated Community):** nível 30, 10.000 moedas, 8x8, 6 de Energia. Só aceita **residências de família** (cada condomínio aceita um grupo de casas).
  - Três quadras, abertas com funcionários (ou 5 de moeda rara cada) e materiais.
  - Vagas: 5, 10 e 15 casas. Bônus de aluguel: +5%, +10% e +15%.

**Decisão do Old City (DECIDIDO, Thiago, 2026-12-08; ainda não implementado):**

- **Shopping** guarda Negócios; **Condomínio** guarda Residências. Os dois vêm no Baú como prêmio de uma linha de missões ([missoes-e-progressao.md](missoes-e-progressao.md)), custam Energia para construir e são inaugurados com 3 funcionários.
- **Guardar:** no menu do prédio, **Colocar** destaca no mapa as construções da classe certa; clicar numa e confirmar tira ela do mapa e a guarda, liberando o espaço. **Retirar** devolve ao Baú.
- **Render:** uma coleta pega tudo o que está guardado. O Shopping cobra a soma dos Produtos para abastecer; o Condomínio gasta 1 de Energia por coleta, como no MegaCity, em vez de 1 por casa do CityVille.
- **População:** as residências guardadas **continuam contando moradores**, como no CityVille.
- **Níveis 1 a 4,** cada um com 3 missões e 3 contratações, como no MegaCity. Vagas (base CityVille): Shopping 4, 8, 12 e 16; Condomínio 5, 10, 15 e 20. Bônus de +5% por nível.
- **Investidores** e **agitar** ficam para a fase online.
- **Implementação futura:** o prédio guarda uma lista com os dados das construções dentro (`"stored": [...]`). Ações novas: `store_building` e `unstore_building`, validadas na `GameSim`.
