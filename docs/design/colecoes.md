# Coleções

## Como era no MegaCity

- O botão do Baú, no canto de baixo à direita, abria um menu com **Coleções** e **Baú**. Os materiais ficavam no Baú (print do Thiago).
- A janela **Coleções** mostrava 2 coleções por página (10 prints do Thiago, 2026-12-08). Cada coleção ocupava uma linha:
  - **à esquerda**, "Encontre-o em:": um carrossel com as construções onde os itens caíam, com o preço embaixo e o aviso "Necessário: Completar metas" quando a construção estava bloqueada;
  - **no meio**, o nome da coleção e os 5 itens, cada um com a quantidade (ex.: x3) e o nome embaixo;
  - **à direita**, o **Prêmio** e o botão **Trocar**, verde quando a coleção estava completa e cinza quando faltava item.
- Setas roxas nas laterais passavam as páginas.
- Os itens caíam ao coletar casas e negócios e ao colher plantações. Cada coleção vinha de um grupo de construções ou de uma plantação.
- Trocar a coleção dava o prêmio: Ouro, XP, Energia, Cafezinhos para o trem, Habilitações ou materiais.

## Decisões do Old City

**DECIDIDO (Thiago, 2026-12-08), implementado:** as Coleções são a **primeira fonte de Habilitação** para as expansões, pela coleção Cana-de-açúcar.

### Janela

- Fica no **Baú**: o botão abre um menu com **Materiais** e **Coleções**.
- **2 coleções por página.** Setas **roxas** passam as páginas e ficam **cinza** no começo e no fim.
- Cada linha mostra o carrossel "Encontre-o em:" (setinhas para ver as outras construções), os 5 itens com "xN" e o nome, o Prêmio e o botão **Trocar**.
- Nomes das coleções e dos itens: **iguais aos dos prints** (pedido do Thiago).
- Coleções cujo tema ainda não existe no jogo aparecem com **"Em breve"**.
- A arte dos itens é provisória: um círculo com as iniciais, na cor da coleção. A arte final entra depois.

### Regra de queda (PROPOSTA da IA, com base no CityVille; o Thiago pediu "a que achar melhor")

- Cada coleta de casa ou negócio e cada colheita de uma construção da coleção tem **15% de chance** de soltar 1 item.
  No CityVille cada item tinha cerca de **3%** de chance, o que dá uns 15% para a coleção inteira (wiki do CityVille, páginas das coleções).
- O item sorteado tem pesos **30, 25, 20, 15 e 10%**, do primeiro ao quinto. O último é o mais raro, como nos prints, onde ele tem menos unidades.
- Se a construção for de mais de uma coleção, sorteia uma delas.
- Trocar gasta **1 de cada** item. O que sobra fica guardado para a próxima troca.
- A Energia do prêmio pode passar do máximo, como a Energia dos outros prêmios.
- No Teste IA o item sempre cai, para testar mais rápido.
- Os números ficam em `data/collections.json` (`drop_chance` e `weights`).

### As coleções

| Coleção | Itens (nomes dos prints) | Onde cai | Prêmio | Situação |
|---|---|---|---|---|
| Medieval | Picareta do Explorador, Escudo Mágico, Chave do Tesouro, Gema Preciosa, Poção Transformadora | Construções do tema medieval | Torre Medieval | Em breve: o tema não existe |
| Aeroporto | Passagem Aérea, Passaporte, Painel de Voos, Buffet, Scanner | Construções do tema aeroporto | 20 XP | Em breve: o tema só existe no design |
| Tomate | Tomate Recheado, Suco de Tomate, Molho de Tomate, Ketchup, Pizza Napolitana | Só colhendo Tomate | +2 Energias | Ativa |
| Moda | Revista, Manequim, Sapato, Maquiagem, Vestido | Loja de chinelos, Loja de sapatos e outros prédios de roupa | 1.000 de Ouro | Ativa |
| Família | Álbum de Fotos, Desenho de Criança, Ventilador de Teto, Almoço de Domingo, Carro Familiar | Casas em geral: Casa simples, Casa de família, Residência contemporânea, Sobrado, Casa de chácara, Casa do subúrbio | 3 Cafezinhos | Ativa |
| NY | Lembrança de NY, Pretzel, Táxi de NY, Mapa do Metrô, Placa da 5th Avenue | Prédios do tema Nova York: Casa Brooklyn e Casa Manhattan | +2 Energias | Em breve: as duas casas ainda não têm números |
| Café | Capuccino, Café Expresso, Bala de Café, Café Gelado, Grãos de Café | Cafeteria (outros, talvez a Padaria: EM ABERTO) | 3 Cafezinhos | Ativa |
| Simples | Cortina de Bolinhas, TV de Plasma, Abajur, Arranjo de Flor, Pufe | Edifício simples e Edifício de bairro | +2 Energias | Ativa |
| Futebol | Bola, Camisa, Luvas, Taça, Chuteira | Loja de esportes (depois o Campinho e outros de esporte) | 1.200 de Ouro | Ativa |
| Fast Food | Caixinha Feliz, Sorvete, Refrigerante, Brinde, Anel de Cebola | Lanchonete e prédios do mesmo tema | 1 Microfone | Ativa |
| Sorvetes | Casquinha, Sundae, Picolé, Vaca Preta, Banana Split | Só a Sorveteria | 1 Placa de Bronze | Ativa |
| Melão | Suco, Melão Picado, Melão Decorado, Geleia, Gelatina | Só colhendo Melão | +2 Energias | Ativa |
| Padaria | Pão de Queijo, Leite, Bomba de Chocolate, Sonho, Pão Francês | Só a Padaria | 1 Lâmpada | Ativa |
| Dia dos Namorados | Cesta de Piquenique, Rosas Vermelhas, Maçã do Amor, Cupido, Cartão Dia dos Namorados | Hotel L'Amour e construções do tema. Vêm de um evento por tempo limitado, mas quem desbloqueou fica com elas para sempre | 1 Caneta Tinteiro (provável origem dos materiais do Corpo de Bombeiros) | Em breve: o Hotel L'Amour ainda não tem números |
| Cana-de-açúcar | Etanol, Açúcar Mascavo, Rapadura, Caldo de Cana, Melado de Cana | Só colhendo Cana-de-açúcar | **1 Habilitação** | Ativa |
| Praieira | Óculos de Sol, Cadeira de Praia, Guarda-Sol, Raquete de Frescobol, Concha | Residências e negócios do tema praia | 20 XP | Em breve: as casas de praia ainda não têm números |
| Luxo | Relógio, Anel, Coroa, Medalhão, Perfume | Prédios de fim de jogo (Torre dos Jardins, Residencial Mirante, Edifício Centro, Torre Vela) | 20 XP | Em breve |
| Pesca | Âncora, Timão, Cavalo-Marinho, Estrela-do-Mar, Salva-Vidas | Barcos (tema naval) | 20 XP | Em breve: os barcos ainda não coletam |
| Cofrinho (do Old City) | Moeda Antiga, Nota Dobrada, Cofrinho de Porquinho, Bilhete Premiado, Barra de Ouro | Qualquer coleta de casa ou negócio e qualquer colheita, com 1% de chance | 3 de Grana | Ativa |

A coleção **Picante** do MegaCity fica de fora (pedido do Thiago).

**Uma coleção por plantação (DECIDIDO, Thiago, 2026-12-08):** cada plantação tem a sua coleção, e as que não têm prêmio próprio dão **20 XP**.
As plantações sem print ganharam itens do Old City (PROPOSTA da IA, nomes podem mudar):

| Coleção | Itens |
|---|---|
| Abacaxi | Abacaxi em Calda, Suco de Abacaxi, Bolo de Abacaxi, Espetinho de Abacaxi, Coroa de Abacaxi |
| Batata | Batata Frita, Purê, Batata Assada, Chips, Nhoque |
| Cacau | Fruto de Cacau, Nibs de Cacau, Barra de Chocolate, Achocolatado, Bombom |
| Soja | Grão de Soja, Leite de Soja, Tofu, Molho Shoyu, Óleo de Soja |
| Milho | Espiga, Pipoca, Pamonha, Curau, Fubá |
| Rosas | Botão de Rosa, Buquê, Pétalas, Água de Rosas, Coroa de Flores |
| Cenoura | Cenoura Ralada, Bolo de Cenoura, Suco de Cenoura, Sopa de Cenoura, Palito de Cenoura |
| Cogumelos | Champignon, Shiitake, Risoto, Estrogonofe, Cogumelo Recheado |
| Pimenta | Pimenta Dedo-de-moça, Pimenta Biquinho, Conserva de Pimenta, Geleia de Pimenta, Pimenta em Pó |
| Morango | Morango com Chocolate, Torta de Morango, Geleia de Morango, Milk-shake de Morango, Bombom de Morango |
| Melancia | Fatia de Melancia, Suco de Melancia, Picolé de Melancia, Salada de Frutas, Semente de Melancia |
| Algodão | Capulho, Fio de Algodão, Novelo, Camiseta de Algodão, Algodão-doce |
| Cafezal (plantação de Café) | Muda de Café, Grão Verde, Saca de Café, Torrador, Moedor |

### Coleção de Grana (DECIDIDO, Thiago, 2026-12-08, implementado)

O Thiago pediu (2026-12-08) uma coleção difícil que dê um pouco de Grana, como fonte grátis para quem joga bastante. Ela não existia no MegaCity.

**Como o CityVille dava City Cash sem dinheiro real (pesquisa, 2026-12-08):** 5 de Cash no começo do jogo; **1 de Cash a cada nível**;
uns 10 de Cash a mais em níveis marcantes; e eventos com limite, como uma árvore que dava 1 de Cash por dia até somar 5.
Não havia coleção que desse Cash; as fontes grátis eram poucas e lentas, para não competir com a compra.

**Aprovado pelo Thiago:**

- **Coleção Cofrinho**: Moeda Antiga, Nota Dobrada, Cofrinho de Porquinho, Bilhete Premiado e Barra de Ouro (nomes do Old City).
- Cai de **qualquer** coleta de casa ou negócio e de qualquer colheita, com **1% de chance** (as outras coleções têm 15%). Os pesos dos itens são os mesmos (a Barra de Ouro é a mais rara).
- Prêmio: **3 de Grana** por troca, o preço de 1 Habilitação na Loja.
- Na janela ela é a última, com "Qualquer coleta ou colheita" no lugar do carrossel (`any` e `drop_chance` próprio em `data/collections.json`). Ela só é sorteada quando a coleção da construção não soltou item.
- Ritmo esperado: quem faz umas 150 coletas e colheitas por dia ganha cerca de 1,5 item por dia e completa a coleção em mais ou menos **1 a 2 semanas**. Isso dá uns 2 de Grana por semana, menos que o CityVille dava por nível, e não atrapalha a venda de Grana.

### Itens de inventário dos prêmios

Os prêmios que não são recursos vão para o inventário (`inventory` no estado) e aparecem em **Baú > Materiais**:
Habilitação (`permit`), Cafezinho (`coffee`), Microfone (`microphone`), Placa de Bronze (`bronze_plaque`), Lâmpada (`light_bulb`),
Caneta Tinteiro (`ink_pen`) e Torre Medieval (`medieval_tower`). Os Cafezinhos e os materiais ainda não têm uso; eles servem para o trem e para os edifícios públicos que vêm depois.

### Em aberto

| Ponto | Situação |
|---|---|
| Quantos Cafezinhos as coleções Família e Café dão (hoje 3) | PROVISÓRIO |
| Outros prédios da coleção Café (talvez a Padaria) e da Fast Food | EM ABERTO |
| A Torre Medieval é uma decoração? Que bônus? | EM ABERTO |
| Pedir itens de coleção aos vizinhos ou ganhar de presente | EM ABERTO |

### Implementação

- Dados: `data/collections.json` (coleções, itens, onde caem, prêmio, `soon` e cor).
- Estado: `collectibles` = {id da coleção: [5 quantidades]} no save.
- Regras na `GameSim`: o item cai em `collect` e `harvest` (o resultado traz `collectible`, e o mapa mostra "+1 Nome do item"); a ação `trade_collection` faz a troca.
- Janela: `scripts/ui/collection_window.gd`, aberta em Baú > Coleções.
- Ponte: `bridge_collections()`, `bridge_open_collections(página)`, `bridge_trade_collection(id)` e `bridge_set_collectibles(id, [5 números])` (só no Teste IA).
