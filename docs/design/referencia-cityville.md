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
| Estragar | **2x o tempo de crescimento**; o morango (5 min) nunca estraga |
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
