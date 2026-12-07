# Referência de números: CityVille

O MegaCity seguia de perto o CityVille (Zynga, 2010), e a wiki do CityVille tem os números que faltam sobre o MegaCity.
Este arquivo guarda **só mecânicas e números** como referência para o balanceamento do Old City.
Os nomes dos prédios aqui são descrições genéricas; nomes, textos e arte do Old City são nossos.

Fonte: [CityVille Wiki (Fandom)](https://cityville.fandom.com/wiki/Build_Menu) e páginas ligadas
(Housing, Businesses, Decorations, List of Crops, Farm Plot, Storage, Shipping, Boat, Pier,
Community Buildings, Population Limit, City Population, Energy, Levels/0, City Cash, Asphalt Road), lidas em 2026-12-06.
A wiki tem conteúdo de eventos e itens pagos que não nos interessam; aqui ficou só o básico do jogo.

## Regras gerais

| Tema | Como era no CityVille |
|---|---|
| Construir | Todo prédio comprado vira um **canteiro de obras** do tamanho final. O jogador clica em **etapas**; cada etapa gasta **1 Energia** (casa inicial: 2 etapas; prédios maiores: 3 a 10). Cada etapa leva ~5 s de animação. A última etapa dá um pequeno bônus. |
| Casas e negócios prontos | Ficam prontos **logo depois da última etapa**. Edifícios públicos ainda pedem materiais ou funcionários. |
| Ruas | **Obrigatórias**: casa ou negócio sem ligação com rua (ou calçada ligada a uma rua) **não coleta nem é abastecido**. Rua custa 10 moedas por trecho 3x3; calçada 1x1 também conta se ligada a uma rua. |
| Coletar | Casa, negócio, colheita e descarga de barco: **1 Energia** cada. |
| Plantar | **Não gasta Energia**, só moedas. |
| XP | A maioria das ações dá XP, cerca de 1 por ação (INCERTO: a wiki não diz o valor; a tabela de níveis bate com ~1 XP por ação). |
| Subir de nível | Dá **+1 de moeda rara** e **enche a Energia**. |
| Moeda rara | Comprada com dinheiro real, ou **+1 por nível**. |

## Energia

| Tema | Valor |
|---|---|
| Recarga | **1 Energia a cada 5 minutos** |
| Máximo | **12 no nível 1**, +1 por nível até **30 no nível 28** (sobe a cada 1 ou 2 níveis) |
| Passar do máximo | Energia ganha de presentes, visitas e recargas compradas pode passar do máximo temporariamente |
| Outras fontes | Visitar vizinhos (1 por vizinho por dia), bônus diário (+1 a +5), chance de bônus ao coletar de prédios públicos |

## Níveis (XP total para chegar ao nível)

| Nível | XP | Energia máx. | Nível | XP | Energia máx. |
|---|---|---|---|---|---|
| 1 | 0 | 12 | 11 | 420 | 21 |
| 2 | 4 | 13 | 12 | 507 | 22 |
| 3 | 16 | 14 | 13 | 604 | 22 |
| 4 | 31 | 15 | 14 | 711 | 23 |
| 5 | 78 | 16 | 15 | 828 | 23 |
| 6 | 125 | 17 | 16 | 955 | 24 |
| 7 | 172 | 18 | 17 | 1.092 | 24 |
| 8 | 219 | 19 | 18 | 1.239 | 25 |
| 9 | 276 | 20 | 19 | 1.396 | 25 |
| 10 | 343 | 21 | 20 | 1.563 | 26 |

## Residências (casas)

Geram aluguel em moedas a cada X tempo e somam população ao ficarem prontas. Não precisam de produtos.

| Casa (descrição) | Custo | População | Aluguel | Intervalo | Tamanho | Etapas (Energia) | Nível |
|---|---|---|---|---|---|---|---|
| Chalé inicial | 200 | 10 | 50 | 1 h | 3x3 | 2 | 1 |
| Sobrado familiar | 400 | 20 | 100 | 4 h | 4x4 | 2 | 3 |
| Casa de campo | 600 | 30 | 10 | 5 min | 4x4 | 2 | 3 |
| Casa de subúrbio | 800 | 40 | 180 | 18 h | 4x4 | 2 | 4 |
| Lofts | 1.000 | 50 | 220 | ~2 dias | 4x4 | 3 | 5 |
| Prédio de tijolinhos | 2.500 | 70 | 150 | 8 h | 3x3 | 4 | 10 |
| Condomínio de apartamentos | 4.500 | 90 | 210 | 1 dia | 4x4 | 5 | 15 |
| Duplex | 6.000 | 100 | 95 | 2 h | 4x4 | 6 | 20 |
| Condomínio de luxo | 8.000 | 110 | 52 | 1 h | 4x4 | 6 | 25 |

Padrão: **intervalos curtos pagam menos por coleta, intervalos longos pagam mais por coleta**, mas rendem menos por hora.
Quem joga muito prefere casas rápidas; quem entra pouco, casas lentas.

### Nossas residências x Housing do CityVille (comparação de 2026-12-07)

Lida em https://cityville.fandom.com/wiki/Housing. Só referência: nenhum número nosso mudou por causa dela.
No CityVille a população da casa é somada (faixa mín.-máx.); no Old City ela é um custo no limite.

| Old City | Contraparte no CityVille | Custo | População | Aluguel | Tamanho | Requisito |
|---|---|---|---|---|---|---|
| Casa simples | Cozy Cottage | 200 | 10-20 | 50 / 1 h | 3x3 | nenhum |
| Casa de família | Family Townhouse | 400 | 20-30 | 100 / 4 h | 4x4 | nível 3 |
| Residência contemporânea | Stylish Contemporary | 3.500 | 80-140 | 240 / 3,1 dias | 3x3 | 8 vizinhos |
| Sobrado | Townhouse (sem números na wiki); o mais perto com números é o Terraced Brownstone | 2.500 | 70-130 | 150 / 8 h | 3x3 | nível 10 |
| Casa de chácara | Ranch House (Country Home tem o nome, mas é barata e de 5 min) | 6.000 | 100-200 | 189 / 18 h | 4x4 | 10 vizinhos |
| Edifício simples | Loft Apartments | 1.000 | 50-80 | 220 / 2,1 dias | 4x4 | nível 5 |
| Casa do subúrbio | TV Terrace (Suburban House tem o nome, mas é barata e de 18 h) | 10.500 | 190-350 | 11 / 5 min | 4x4 | missão |
| Edifício de bairro | Apartment Complex | 4.500 | 90-170 | 210 / 1 dia | 4x4 | nível 15 |
| Casa de veraneio (antes Casa de praia) | Sem par definido (a Coastal House passou para a nova Casa de praia) | — | — | — | — | — |
| Casa Brooklyn | Terraced Brownstone / Brownstone 3 | 2.500 | 70-130 | 150 / 8 h | 3x3 | nível 10 |
| Casa Manhattan (antes "prédio de sacadas") | Coastal Rowhouse (fileira de prédios de tijolo com escadinhas; Apartment Complex também lembra) | 120 zCoins | 100-200 | 173 / 30 min | 3x3 | zLevel 60 |
| A definir (torre com piscina) | Midtown Apartments (torre com sacadas e piscina no topo; apontado pelo Thiago) | 1.100.000 | 800-1.280 | 84 / 2 h | 4x4 | nível 53 |
| Casa de palafita | Sem par claro; parecido: Breezy Cabin (casa de férias) | 20.000 | 130-250 | 303 / 3,1 dias | 3x3 | nível 37 |
| Casa de praia (nova) | Coastal House (madeira e deque; a Eco House tem telhado verde) | 35.000 | 210-420 | 600 / 2,1 dias | 4x4 | — |
| Condomínio à beira-mar | Beachfront Condo | 50.000 | 240-480 | 325 / 18 h | 3x3 | — |
| Hotel | Hotel Suites | 12.500 | 130-250 | 231 / 2,1 dias | 3x6 | nível 35 |
| Torre dos Jardins | Stepped Skyscraper | 200 zCoins | 220-460 | 57 / 1 h | 5x5 | zLevel 70 |
| Residencial Mirante | Skyrise Heights | 160 zCoins | 140-280 | 253 / 2 dias | 4x4 | zLevel 60 |
| Edifício Centro | Downtown Flat | 140 zCoins | 120-240 | 260 / 4 h | 3x3 | zLevel 60 |
| Torre Vela | Penthouse Tower | 130.000 | 200-400 | 230 / 1 dia | 3x3 | bônus diário |

## Negócios

Pedem uma quantidade de produtos para abrir; quando os clientes compram tudo, ficam prontos para coletar.
**Não tinham cronômetro fixo:** o tempo dependia da população, da felicidade e de quantos negócios estavam abastecidos.
Cada negócio exige uma **população mínima** para ser comprado. A relação típica é **~4 a 4,5 moedas por produto**.

| Negócio (descrição) | Custo | Produtos | Moedas na coleta | Pop. mínima | Etapas (Energia) |
|---|---|---|---|---|---|
| Padaria | 200 | 10 | 40 | 10 | 2 |
| Quiosque de flores | 400 | 25 | 95 | 30 | ? |
| Cafeteria | 600 | 100 | 320 | 50 | ? |
| Loja de brinquedos | 800 | 50 | 180 | 100 | ? |
| Lanchonete | 1.000 | 75 | 240 | 150 | ? |
| Restaurante simples | 1.600 | 50 | 230 | 350 | ? |
| Loja de cosméticos | 1.900 | 25 | 120 | 400 | ? |
| Salão de sinuca | 2.200 | 100 | 420 | 450 | ? |
| Loja de sapatos | 3.500 | 130 | 572 | 700 | ? |
| Lavanderia | 5.000 | 115 | 515 | 1.000 | ? |

Negócios podiam subir de nível depois de muitas coletas (ex.: 200 coletas), pedindo mais produtos e pagando mais.

### Nossos negócios x Businesses do CityVille (comparação de 2026-12-07)

Fonte: https://cityville.fandom.com/wiki/Businesses. Números do CityVille: custo / moedas na coleta / produtos / requisito.

| Nosso negócio | Par no CityVille | Números do CityVille |
|---|---|---|
| Cafeteria | Coffee Shop | 600 / 320 / 100 / 50 de população |
| Lanchonete | Burger Joint | 1.000 / 240 / 75 / 150 de população |
| Hortifrúti | Produce Paradise | 12.500 / 1.413 / 253 / nível 40 (5x5) |
| Padaria | Bakery | 200 / 40 / 10 / 10 de população |
| Loja de esportes | Sporting Store | não comprável / 555 / 100 / meta "Sporting News!" |
| Sorveteria | Ice Cream Parlor | 2.200 / 308 / 70 / meta "Fourth Of July Fever!" |
| Loja de chocolate a granel | Chocolate Kiosk (e Swiss Chocolate Shop, de evento) | não comprável / 610 / 130 (2x2) |
| Loja de sapatos | Shoe Store | 3.500 / 572 / 130 / 700 de população |
| Pet shop | Song Bird Pet Shop | 150.000 / 1.719 / 320 / nível 50 |
| Restaurante de sushi | Sushi Bar | 12.500 / 605 / 110 / 2.300 de população |
| Bar de sucos | Juice Bar | 8.000 / 675 / 150 |
| Bar de coquetel | Tonga Room | 35 de Grana / 999 / 165 |
| Salão de sinuca | Pool Hall | 2.200 / 420 / 100 / 450 de população (4x4) |
| Joalheria | Jewelry Store | 500.000 / 830 / 155 / nível 60 |
| Loja de chinelos | sem par direto (Swimwear Shop é o mais perto) | 30 de Grana / 530 / 100 (4x4) |
| Cinema | Cinema | 100.000 / 749 / 140 / meta "Cinema Investment" (4x4) |

## Decorações

| Tema | Como era |
|---|---|
| Alcance | Casas e negócios a até **3 quadrados** da decoração |
| Bônus | Normalmente **% igual à área**: 1x1 = +1%, 2x2 = +4%, 4x4 = +16%. Decorações pagas: até 2x a área |
| Custo | 1x1 a partir de 50 moedas; 2x2 a partir de 300 |
| Soma | Os bônus se somam (estratégia de cercar um prédio caro) |
| Limite do bônus somado | Não encontrado na wiki (INCERTO) |
| Prédios públicos | O aluguel deles **não** recebia bônus de decoração |

## Agricultura

| Tema | Como era |
|---|---|
| Espaço de plantio | 2x2, custa **100 moedas** |
| Plantar | Custa moedas, **sem Energia** |
| Colher | **1 Energia**; dá produtos e XP |
| Estragar | **2x o tempo de crescimento**; o morango (5 min) nunca estraga (no Old City quem nunca estraga é o tomate) |
| Limpar planta estragada | **Sem Energia**, devolve metade do custo da planta (o Thiago decidiu que no Old City **gasta Energia**) |
| Salvar | Moeda rara, ou um vizinho revive |
| Armazém inicial | Cerca de 300 produtos (a wiki cita 715 com o celeiro inicial) |

| Planta (descrição) | Custo | Produtos | Tempo | Nível |
|---|---|---|---|---|
| Morango | 20 | 15 | 5 min | 1 (nunca estraga) |
| Tomate | 41 | 36 | 31 min | 1 |
| Berinjela | 28 | 30 | 1 h | 6 |
| Gengibre | 40 | 50 | 4 h | 1 |
| Melancia | 36 | 45 | 4 h | 9 |
| Espinafre | 40 | 54 | 5 h | 1 |
| Cenoura | 46 | 70 | 8 h | 2 |
| Repolho | 64 | 85 | 15 h | 10 |
| Trigo | 71 | 115 | 22 h | 20 |
| Milho | 62 | 110 | 24 h | 4 |

Padrão: **plantas rápidas rendem mais produtos por hora; plantas lentas rendem mais produtos por moeda** e por Energia.

| Silo / armazém (descrição) | Custo | + Capacidade | Tamanho | Etapas (Energia) |
|---|---|---|---|---|
| Silo pequeno | 250 | +100 | 2x2 | 2 |
| Celeiro | 1.000 | +415 | 4x4 | ? |
| Píer (também guarda) | 5.000 | +420 | 4x4 | 10 |

## Barcos

No CityVille havia dois sistemas: **barcos no píer** (viagens que trazem produtos) e **cultivos na água** (peixes plantados num espaço na água),
que é o que mais se parece com a boia do Old City. Regras iguais às plantas: estraga em 2x o tempo, a pesca mais curta nunca estraga,
descarregar gasta 1 Energia. Os cultivos na água eram liberados com o píer no nível 2.

| Pesca (descrição) | Custo | Produtos | Tempo |
|---|---|---|---|
| Camarão | 41 | 36 | 31 min |
| Lagosta | 40 | 40 | 1 h |
| Mexilhão | 45 | 52 | 3 h |
| Salmão | 100 | 100 | 6 h |
| Bacalhau | 70 | 105 | 8 h |
| Linguado | 117 | 150 | 20 h |
| Caranguejo-real | 150 | 240 | 24 h |

## Edifícios públicos e população

| Tema | Como era |
|---|---|
| Limite inicial de população | **120** |
| Casas e o limite | Não dá para colocar uma casa que passe do limite, nem como canteiro de obras |
| Felicidade | População até 75% do limite: feliz; 76-89%: infeliz; 90%+: muito triste. Afetava a velocidade dos negócios e a população bônus |
| Construção | Etapas com Energia (ex.: prefeitura 4 Energia), depois **materiais** **ou funcionários** (vizinhos ou moeda rara). Fontes dos materiais em [materiais.md](materiais.md) |
| Aluguel | Alguns pagavam aluguel fixo (ex.: prefeitura 250), sem bônus de decoração |

| Edifício (descrição) | Custo | + Limite | Tamanho | Nível |
|---|---|---|---|---|
| Prefeitura | 1.000 | +50 | 4x4 | missão inicial |
| Correio | 1.000 | +50 | 4x4 | 4 |
| Salão de festas | 1.250 | +70 | 3x3 | 5 |
| Delegacia | 2.000 | +100 | 4x4 | 7 |
| Pronto-socorro | 4.000 | +200 | 4x4 | 10 |
| Obras públicas | 6.000 | +350 | 4x4 | 9 |
| Banco | 6.000 | +250 | 4x4 | 13 |
| Museu | 8.000 | +300 | 4x4 | 15 |
| Biblioteca | 16.000 | +400 | 4x4 | 20 |
| Escola | 20.000 | +500 | 4x4 | 14 |
| Corpo de bombeiros | 30.000 | +900 | 6x3 | pop. 4.000 |
| Hospital | 40.000 | +1.300 | 8x4 | 45 |

Custo típico: **~20 a 40 moedas por +1 de limite** nos primeiros níveis.

## Decorações: regra de bônus (consulta de 2026-12-07)

Fonte: https://cityville.fandom.com/wiki/Decorations.
- Bônus vale para casas e negócios num raio de **3 quadrados** da decoração.
- Decoração comprada com moedas: bônus = área (ex.: 3x1 = 3%, 4x4 = 16%). Com dinheiro do jogo: geralmente o dobro da área.
- Ruas e calçadas não dão bônus. Rua 3x3 custava 10; calçada 1x1, 20.
- A comparação item a item com as nossas decorações está em [construcoes.md](construcoes.md#decorações).
