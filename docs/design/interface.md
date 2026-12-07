# Interface (HUD)

## Como era no MegaCity

- **Topo:** os recursos (Ouro, Grana, Energia, Mercadorias e XP).
- **Embaixo, quase toda a barra era dos amigos:** um carrossel com a foto, o nome e o nível de cada vizinho, setas para passar
  um, uma página ou ir até o fim, e um cartão "Adicionar amigo" no começo. Clicar num amigo abria Visitar, Enviar presente,
  Lista de desejos e Remover vizinho.
- **Acima da barra:** população atual/limite à esquerda e configurações à direita.
- **Canto de baixo à direita:** menu de construção com três botões: seta (mover, girar ou demolir), baú (materiais e coleções) e Loja.
- **Coleções:** tela com cada coleção, onde ela cai, os 5 itens com a quantidade de cada e o prêmio da troca.

## Decisões do Old City

**DECIDIDO (2026-12-06):** o HUD segue esse layout, com visual próprio do Old City (cores, ícones e retratos nossos).

### Barra de cima

Os 5 recursos, ver [recursos.md](recursos.md#hud-dos-recursos).

### Barra de baixo

| Parte | Onde | O que faz | Estado |
|---|---|---|---|
| População | Acima da barra, à esquerda | "Pop.: atual/limite" com ícone de moradores. Não é um dos 5 recursos | Feito (limite inicial 120) |
| Configurações | Acima da barra, à direita | Engrenagem | Sem função por enquanto |
| Carrossel de vizinhos | Barra de baixo, à esquerda | Cartão "Adicionar vizinho" e um cartão por vizinho: nome, retrato e nível. Setas: um, uma página, até o fim | Feito |
| Ações do vizinho | Clique no cartão | Visitar, Enviar presente, Lista de desejos, Remover vizinho | Remover funciona; as outras sem função por enquanto |
| Adicionar vizinho | Primeiro cartão do carrossel | Traz de volta um bot removido | Feito |
| Mover / girar / remover | Menu de construção | Seta com submenu | Feito |
| Baú | Menu de construção | Janela com as abas Materiais ([materiais.md](materiais.md)) e Coleções | Janela feita; conteúdo sem função |
| Loja | Menu de construção | Troca a barra de vizinhos pela barra da loja (ver abaixo) | Feito; abas e prédios ainda a definir |

Os botões sem função mostram um aviso "em breve" na tela.

### Barra da loja

**DECIDIDO (2026-12-06):** a Loja **não abre uma janela separada**. Ela reaproveita o espaço da barra de baixo:

- Ao clicar em Loja, a **barra de vizinhos desce** e depois a **barra da loja sobe** no mesmo lugar, com transição. Fechar (X ou Esc) faz o caminho inverso.
- **Em cima:** as abas, **só com ícones e sem divisões**, saindo um pouco acima da barra. A aba escolhida fica maior, sobre um disco claro.
- **Embaixo:** o nome da aba e os **cartões das construções**: desenho em cima e preço embaixo, com setas para passar as páginas.
- Cartão bloqueado: preço cinza e o aviso "Necessário" com o que falta (ex.: "Nível 5").

As abas e as construções de cada uma ficam em `data/shop.json`. **EM ABERTO:** o Thiago vai definir quais são as abas e as construções de cada uma.
Por enquanto estão as 6 abas de [construcoes.md](construcoes.md) e as construções da tabela abaixo, mais a boia (100). A casa simples custa 300 de Ouro (DECIDIDO, ver [construcoes.md](construcoes.md#residências)) e o campo arado usa o preço do espaço de plantio (a confirmar).
**Protótipo de construção (DECIDIDO 2026-12-06):** por enquanto as construções são colocadas direto no mapa:
escolher a construção na loja fecha a loja, e clicar no mapa coloca a construção com o mouse no meio da área dela.
Arrastar coloca várias lado a lado (ex.: uma rua comprida). Botão direito ou Esc param.
A prévia fica vermelha quando a construção não cabe: **duas construções nunca ocupam o mesmo quadrado**.
**Mover** (menu da seta): a construção sob o mouse fica destacada em amarelo; um clique a pega e outro a põe onde couber (botão direito ou Esc devolvem ao lugar).
**Girar** (menu da seta): a construção sob o mouse fica em azul e o clique a gira no lugar, trocando largura e profundidade (ex.: uma construção 4x2 vira 2x4), se couber. Ao construir ou mover, a tecla R gira a prévia. No protótipo o desenho girado é o mesmo, espelhado.
**Remover** (menu da seta): a construção sob o mouse fica em vermelho e o clique apaga a construção inteira; a Casa do prefeito aparece em cinza e não sai.
Ainda não gasta Ouro e não salva o mapa. O jogo abre com a câmera em 80% de zoom (DECIDIDO 2026-12-06), olhando para o centro da cidade, e o mapa tem 96x96 quadrados.

**Tamanhos (DECIDIDO 2026-12-06),** em quadrados (largura x profundidade), no campo `size` de `data/shop.json`.
O Thiago passa os tamanhos como LxP-altura (ex.: 4x3-1): a altura é só uma escala relativa para os sprites futuros (campo `height`), e no jogo vale só o 2D.
As demais residências e as alturas estão em [construcoes.md](construcoes.md#residências).

| Aba | Construção | Tamanho | Preço |
|---|---|---|---|
| Residências | Casa simples | 3x3 | 300 |
| Negócios | Cafeteria e mais 15 negócios (lista em construcoes.md) | 3x3 | 300 a 120.000 |
| Decorações | Rua e mais 26 decorações (lista em construcoes.md) | 1x1 a 4x4 | 2 a 10.000 (Parque da cerejeira: 25 de Grana) |
| Agricultura | Campo arado (plantação) | 2x2 | 100 |
| Agricultura | Celeiro | 4x4 | EM ABERTO |
| Edifícios públicos | Casa do prefeito (não vendida, ver abaixo) | 5x6 | — |

Preço ainda não definido aparece como "—" no cartão.

### Calçada da rua e escala da arte (DECIDIDO 2026-12-07)

- A rua tem calçada de ladrilhos como parte do próprio segmento, **por dentro** dos 3x3: o tamanho da rua não muda.
- A calçada corre nas bordas sem rua vizinha; onde outra rua encosta, o asfalto continua, e os cantos sempre têm ladrilho (as esquinas de um cruzamento).
- **Escala:** cada ladrilho tem meio quadrado de lado. 2 ladrilhos = 1 de distância, então 4 ladrilhos (2x2) formam 1 quadrado 1x1 do jogo.
- Essa medida é a régua das proporções dos pixels da arte: uma rua 3x3 tem 6 ladrilhos de lado, com 1 ladrilho de calçada de cada lado e 4 de asfalto. Em pixels, no zoom 100%: o quadrado é 64x32 e o ladrilho 32x16.

As ruas desenham a faixa no sentido das ruas vizinhas, e as duas faixas num cruzamento.

**Casa do prefeito (DECIDIDO 2026-12-06):** sobrado de paredes claras e telhado vinho, pórtico com colunas brancas e jardim ao lado.
É a residência oficial e prédio comunitário que aumenta o limite de população da cidade (quanto: **EM ABERTO**).
É uma **construção única**: diferente das casas comuns, **não é vendida na loja** e não pode ser comprada de novo.
Ela **já vem no mapa ao iniciar uma cidade nova** e só pode ser **movida ou girada**, nunca demolida.
O Remover e as outras construções não a apagam; ela pode ser movida e girada.
A aba Edifícios públicos ficou vazia até o Thiago definir as construções dela. A Boia continua na aba Barcos, mas ainda não pode ser colocada (falta a água).

### Cidade inicial

**DECIDIDO (2026-12-06):** todo jogador novo começa com a mesma cidade, montada pelo Thiago, guardada em `data/start_city.json`:

- Casa do prefeito à esquerda, com uma rua saindo dela que dobra e sobe até um cruzamento.
- Outra rua passa pelo cruzamento, com barricadas fechando a ponta de cima; na outra ponta, uma curva desce até uma casa simples.
- Cafeteria encostada no cruzamento e outra casa simples do outro lado da rua.
- Celeiro e uma plantação (6 campos arados de 2x2) perto da ponta das barricadas.

Como no MegaCity, a cidade já vem com ruas, casas, um negócio e a plantação prontos para o jogador começar a coletar.

### Vizinhos bots

**DECIDIDO (2026-12-06):** os vizinhos são importantes e não podem esperar a fase online. Por enquanto o jogo tem **de 3 a 5 vizinhos bots**
(hoje são 5, em `data/neighbors.json`), com nomes e retratos fictícios do Old City. Os amigos da Steam entram na fase online
(ver [interacao-e-eventos.md](interacao-e-eventos.md)).

| Ação | Como era no MegaCity |
|---|---|
| Visitar | Abre a cidade do amigo para explorar e ajudar |
| Enviar presente | Abre a tela de presentes grátis para mandar um item (Energia, Produtos, materiais de construção, itens de coleção) |
| Lista de desejos | Mostra os materiais que o amigo marcou como prioridade para terminar obras ou missões |
| Remover vizinho | Tira o amigo da lista |

**DECIDIDO (2026-12-06):** um bot removido pode voltar: o jogador clica em **Adicionar vizinho** e escolhe um dos bots removidos.
Se todos já estão na lista, aparece o aviso de que os amigos da Steam chegam na fase online.

### Coleções

**DECIDIDO (2026-12-06):** existem. Algumas construções específicas (ex.: um cinema) têm chance de dar um item da sua coleção ao coletar.
Juntando os 5 itens diferentes, a coleção é trocada por um prêmio. Detalhes mais para frente.

## EM ABERTO

| Assunto | Status |
|---|---|
| O que a visita a um bot faz (ver a cidade dele? ajudar? recompensa?) | EM ABERTO |
| Presentes: quais itens, limite por dia, se os bots também mandam presentes | EM ABERTO |
| Lista de desejos dos bots: o que eles pedem | EM ABERTO |
| O que fica em Configurações (som, tela cheia, idioma...) | EM ABERTO |
| Coleções: quais existem, de onde caem e os prêmios | EM ABERTO |
