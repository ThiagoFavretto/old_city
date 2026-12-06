# Construções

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
| Intervalo da casa inicial | 1 h (no CityVille, 50 de Ouro a cada 1 h). Casas lentas pagam mais por coleta. |
| Habitantes | Cada casa soma população ao ficar pronta; os negócios exigem população mínima para serem comprados. |
| Números dos negócios | ~4 de Ouro por Produto. Ex.: negócio inicial pede 10 Produtos, paga 40, exige 10 habitantes. |
| Tempo dos negócios | No CityVille dependia da população. Como o Thiago decidiu por cronômetro, um tempo fixo por negócio (a definir), mais curto que o das casas de mesmo preço. |
| Sem Produtos suficientes | Não dá para abastecer; o negócio espera parado. |
| Plantas | Ex.: morango 20 de Ouro, 15 Produtos, 5 min, nunca estraga; milho 62, 110 Produtos, 24 h. Plantar não gasta Energia. |
| Silos | Silo pequeno 2x2: 250 de Ouro, +100 de capacidade. Armazém inicial na faixa de 300 Produtos. |
| Pescas | Mesmos padrões das plantas (ex.: camarão 41 de Ouro, 36 Produtos, 31 min; caranguejo 150, 240 Produtos, 24 h). |
| Edifícios públicos e limite | Cada um soma ao limite (ex.: +50 por 1.000 de Ouro no início). Não dá para colocar casa que passe do limite. |
| Materiais e funcionários | Cada edifício pede um ou outro. Proposta completa em [materiais.md](materiais.md). |
| Ganhar Grana | **+1 por nível**, além de missões e eventos. |
| Níveis | Tabela de XP do CityVille (nível 2 = 4 XP, nível 5 = 78, nível 10 = 343). |

### Cronômetro ao passar o mouse

**DECIDIDO (2026-12-06):** ao **passar o mouse** sobre uma construção com cronômetro (casas, negócios, plantações, barcos), o jogo mostra **quanto tempo falta** até a próxima coleta.

### Residências

**DECIDIDO (2026-12-06):**

- São as casas da cidade e geram **Ouro** passivamente, com um cronômetro.
- Quando o cronômetro termina, a casa fica com o **Ouro pronto** e espera o jogador.
- O jogador **clica na casa** para coletar: recebe o Ouro e um pouco de **XP** pela coleta.
- Depois da coleta, o cronômetro **reinicia** até a próxima coleta.
- Cada coleta **consome Energia**; sem Energia armazenada, não dá para coletar.

EM ABERTO:

| Assunto | Status |
|---|---|
| Ouro, XP e Energia por coleta, e tempo do cronômetro de cada casa | EM ABERTO |
| Custo de compra (Ouro? Grana?) e nível para desbloquear cada casa | EM ABERTO |
| Quantos habitantes cada casa dá e para que servem | EM ABERTO |
| O Ouro pronto espera para sempre ou estraga? (No MegaCity esperava, a confirmar) | EM ABERTO |
| Grana pode acelerar o cronômetro? | EM ABERTO |

### Negócios

**DECIDIDO (2026-12-06):**

- São as lojas e os prestadores de serviços privados da cidade. **Consomem Produtos e geram Ouro.**
- Quando o negócio está pronto, o jogador **clica nele para coletar**. A coleta **consome Energia**.
- A coleta dá **mais Ouro que as Residências** e um pouco de **XP**.
- Depois da coleta, o negócio **exige uma quantidade de Produtos** para o cronômetro começar.
- O jogador **clica no negócio para abastecê-lo** com os Produtos do estoque. **Abastecer não gasta Energia** (só os Produtos). Abastecido, o cronômetro corre; quando termina, o negócio fica pronto para coletar de novo.
- Resumo: Energia só para coletar, Produtos para produzir Ouro.

EM ABERTO:

| Assunto | Status |
|---|---|
| O que acontece sem Produtos suficientes (o negócio fica parado esperando?) | EM ABERTO |
| Ouro, XP, Energia e Produtos por ciclo, e tempo do cronômetro de cada negócio | EM ABERTO |
| Custo de compra e nível para desbloquear cada negócio | EM ABERTO |
| O negócio novo começa pronto para coletar ou pedindo Produtos? | EM ABERTO |

### Decorações

**DECIDIDO (2026-12-06):** funcionam como no MegaCity.

- Aumentam **em porcentagem o Ouro** recebido nas coletas (ex.: +2%, +5%, +10%).
- **Área de influência quadrada:** ao escolher uma decoração, antes de colocá-la no chão, o jogo mostra um quadrado colorido ao redor dela.
  Todas as **Residências e Negócios** dentro dessa área recebem o bônus.
- **Efeito acumulativo:** os bônus de várias decorações se somam. O jogador pode cercar um negócio caro (ex.: um shopping ou hotel) com dezenas de decorações (árvores, carrinhos de coco) para multiplicar o Ouro de cada coleta.

EM ABERTO:

| Assunto | Status |
|---|---|
| Bônus e tamanho da área de cada decoração | **DECIDIDO (2026-12-06):** cada decoração tem os seus; os valores, EM ABERTO, serão definidos decoração por decoração |
| Existe limite para o bônus somado de um prédio? | EM ABERTO |
| Um prédio conta se só parte dele está dentro da área? | EM ABERTO |
| O bônus vale também para o XP da coleta? | EM ABERTO |
| Custo de compra e nível para desbloquear cada decoração | EM ABERTO |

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

- A cidade tem **População atual / População máxima** (ex.: 450/500). As Residências aumentam a população atual.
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
