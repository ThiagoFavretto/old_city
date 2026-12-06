# Materiais de construção

Itens únicos que alguns Edifícios públicos pedem para serem concluídos. São o desafio de "juntar as peças" antes de inaugurar.

## Como era no MegaCity e no CityVille

- **MegaCity:** depois das etapas de obra, a tela "Termine: Corpo de Bombeiros" pedia 5 materiais diferentes, 4 de cada
  (microfone, caneta tinteiro, lâmpada, plano e placa de bronze). Cada material tinha um botão **Pedir** (aos amigos)
  e um botão para comprar por **3 Granas**, além de **Comprar tudo**. Dica da tela: peça aos amigos ou compre com Granas.
- **CityVille** ([Firehouse](https://cityville.fandom.com/wiki/Firehouse) e páginas dos materiais, lidas em 2026-12-06):
  - O Corpo de Bombeiros custava 30.000 moedas, 9 de Energia em etapas, e **5 de cada um de 5 materiais**. Liberava com 4.000 de população e aumentava o limite em +900.
  - **Materiais ou funcionários:** cada edifício público pedia **um ou outro**. Os que pedem materiais não pedem funcionários.
  - Os mesmos 5 materiais básicos serviam para vários edifícios, em quantidades crescentes: museu 1 de cada, biblioteca da faculdade 2, escolas 3, Corpo de Bombeiros 5, hospital 7, tribunal 9.
  - Cada material tinha **limite de 25 no inventário**.
  - Comprar com moeda rara custava 1 a 2 cada.

### De onde vinham os materiais

| Fonte | Como funcionava | Precisa de amigos? |
|---|---|---|
| Pedir aos amigos | Pedido direto ou postagem no mural; quem clicava ganhava uma cópia. No CityVille, até 3 recompensas por postagem, renovando a cada 4 h | Sim |
| Loja de ferragens | Negócio liberado por missão (o Thiago lembra do nível 17 no MegaCity). A cada coleta, **chance de cair 1 material**: 10% mármore, 10% douração, 8% licença, 8% fita, 4% selo (CityVille) | Não |
| Edifícios públicos melhorados | Nível 2 e 3 de alguns edifícios (correio, banco, pronto-socorro, escola) também tinham chance de dar um material específico ao coletar | Não |
| Coleções | Ao coletar casas, negócios e plantações, ~**3% de chance** de cair um item colecionável. Completar a coleção (5 itens) e **trocar** dava recompensas: Ouro, XP, Energia, licenças, pacotes de materiais | Não |
| Missões | Missões paralelas davam 1 ou 2 do material que faltava para o edifício daquela etapa | Não |
| Bônus diário | Prêmio por login consecutivo podia ser um material | Não |
| Presente surpresa | Caixa com prêmio aleatório (Ouro, Produtos, Energia, decorações ou materiais); vinha de amigos, eventos ou do bônus diário | Em parte |
| Visitar vizinhos | Ajudar na cidade do amigo dava caixas de recompensa que podiam ter materiais | Sim |
| Comprar | Moeda rara (CityVille 1 a 2; MegaCity 3 Granas) | Não |

## Proposta para o Old City (aguardando o OK do Thiago)

**PROPOSTA:** os materiais são **itens**, guardados num **inventário de itens**. Não são um dos 5 recursos e não aparecem no HUD:
só na tela de concluir o edifício e no inventário. Isso resolve o conflito com a regra dos 5 recursos.

### Como funciona a conclusão

1. O jogador compra o edifício público, que vira canteiro de obras, e faz as etapas gastando Energia.
2. Na última etapa abre a tela **Termine: <edifício>**, com os materiais que faltam (ex.: "3 de 4").
   Cada edifício pede **funcionários ou materiais**, nunca os dois, como no CityVille.
3. Materiais que o jogador já tem são usados na hora. Para os que faltam há **Comprar (Grana)** e **Comprar tudo**.
   O botão **Pedir** só aparece na fase online, com os vizinhos.
4. Com tudo completo o edifício é inaugurado e aumenta o limite de população.

### Números iniciais (baseados no CityVille e no MegaCity)

| Tema | Proposta |
|---|---|
| Materiais básicos | **5 materiais** comuns a vários edifícios, com nomes e arte nossos. Sugestão: tijolo refratário, planta do projeto, alvará carimbado, vitral e placa de inauguração |
| Materiais especiais | Edifícios grandes ou de evento podem pedir 1 ou 2 materiais próprios (ex.: mangueira para o Corpo de Bombeiros) |
| Quantidade | Crescente com o porte: edifício pequeno 1 de cada, médio 3, grande 5, muito grande 7 a 9 |
| Preço em Grana | **3 Granas cada**, como no MegaCity; "Comprar tudo" soma o que falta |
| Limite no inventário | **25 de cada** material |

### De onde vêm na fase local (sem vizinhos)

| Fonte | Proposta |
|---|---|
| **Loja de materiais** | Negócio liberado por missão. Cada coleta tem chance de dar 1 material (4% a 10% por material, como no CityVille). É a fonte principal jogando sozinho |
| **Edifícios públicos melhorados** | Melhorias de nível 2 e 3 dão chance de um material específico ao coletar o aluguel |
| **Coleções** | Itens colecionáveis caem com ~3% de chance ao coletar casas, negócios e plantações (cada coleção vem de um grupo de prédios). Completar e trocar dá Ouro, XP e um pacote de materiais |
| **Missões** | A missão que pede um edifício público dá 1 ou 2 dos materiais que ele exige |
| **Bônus diário** | Calendário de login consecutivo; alguns dias dão material ou presente surpresa |
| **Presente surpresa** | Caixa com prêmio aleatório, ganha em subir de nível, missões e eventos |
| **Grana** | Sempre disponível, 3 cada |

Na fase online entram **Pedir aos amigos** (cada amigo manda 1 por dia, por exemplo) e as **caixas de recompensa ao ajudar vizinhos**.

### Funcionários na fase local

**PROPOSTA:** até os vizinhos existirem, cada cargo vazio pode ser preenchido com **Grana** (1 a 5, como no CityVille)
ou com um item **Equipe extra** ganho em missões e no bônus diário. Na fase online, os amigos da Steam ocupam os cargos.

### Notas de implementação

- No estado da cidade: `"items": {"<id_do_material>": quantidade}`, com o limite de 25 checado pela simulação.
- As chances de queda, os materiais de cada edifício e os preços ficam em `data/` (ex.: `data/materials.json`).
- O sorteio é feito pela simulação, nunca pela interface. Na fase online, o servidor sorteia.
- Ações novas: `buy_material`, `finish_building`, `trade_collection`.

## EM ABERTO

| Assunto | Status |
|---|---|
| Materiais como itens fora dos 5 recursos, com inventário | PROPOSTA |
| Nomes e arte dos 5 materiais básicos | PROPOSTA (sugestão acima) |
| Fontes da fase local (loja de materiais, coleções, missões, bônus diário, presente surpresa, Grana) | PROPOSTA |
| Preço de 3 Granas cada e limite de 25 | PROPOSTA |
| Funcionários com Grana ou "Equipe extra" até haver vizinhos | PROPOSTA |
| Quais edifícios pedem materiais e quais pedem funcionários | EM ABERTO |
| Em que nível ou missão a loja de materiais é liberada | EM ABERTO |
| Coleções: quais existem e o que cada uma dá | EM ABERTO |
