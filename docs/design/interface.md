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
| Ações do vizinho | Clique no cartão | **Visitar** e **Presentear** (DECIDIDO, Thiago, 2026-12-08, print do MegaCity) | As duas sem função por enquanto. O jogador não pode remover vizinhos |
| Adicionar vizinho | Primeiro cartão do carrossel | Traz de volta um bot removido | Feito |
| Mover / girar / remover | Menu de construção | Seta com submenu | Feito |
| Baú | Menu de construção | Abre um menu com **Materiais** (itens guardados: Habilitações, Cafezinhos e materiais) e **Coleções** ([colecoes.md](colecoes.md)). No MegaCity o botão abria um menu pequeno com **Coleções** e **Baú**, e os materiais ficavam no Baú (print do Thiago, 2026-12-08) | Implementado (2026-12-08) |
| Loja | Menu de construção | Troca a barra de vizinhos pela barra da loja (ver abaixo) | Feito; abas e prédios ainda a definir |

Os botões sem função mostram um aviso "em breve" na tela.

### Barra da loja

**DECIDIDO (2026-12-06):** a Loja **não abre uma janela separada**. Ela reaproveita o espaço da barra de baixo:

- Ao clicar em Loja, a **barra de vizinhos desce** e depois a **barra da loja sobe** no mesmo lugar, com transição. Fechar (X ou Esc) faz o caminho inverso.
- **Em cima:** as abas, **só com ícones e sem divisões**, saindo um pouco acima da barra. A aba escolhida fica maior, sobre um disco claro.
- **Embaixo:** o nome da aba e os **cartões das construções**: desenho em cima e preço embaixo, com setas para passar as páginas.
- Cartão bloqueado: preço cinza e o aviso "Necessário" com o que falta (ex.: "Nível 5").

As abas e as construções de cada uma ficam em `data/shop.json`. **EM ABERTO:** o Thiago vai definir quais são as abas e as construções de cada uma.
Por enquanto estão as 6 abas de [construcoes.md](construcoes.md), mais a aba Expansões (compra de seções do mapa, ver [progressao-e-expansao.md](progressao-e-expansao.md#expansões)), e as construções da tabela abaixo, mais a boia (100). A casa simples custa 300 de Ouro (DECIDIDO, ver [construcoes.md](construcoes.md#residências)) e o campo arado usa o preço do espaço de plantio (a confirmar).
**Protótipo de construção (DECIDIDO 2026-12-06):** por enquanto as construções são colocadas direto no mapa:
escolher a construção na loja fecha a loja, e clicar no mapa coloca a construção com o mouse no meio da área dela.
Arrastar coloca várias lado a lado (ex.: uma rua comprida). Botão direito ou Esc param.
A prévia fica vermelha quando a construção não cabe: **duas construções nunca ocupam o mesmo quadrado**.
**Mover** (menu da seta): a construção sob o mouse fica destacada em amarelo; um clique a pega e outro a põe onde couber (botão direito ou Esc devolvem ao lugar).
**Girar** (menu da seta): a construção sob o mouse fica em azul e o clique a gira no lugar, trocando largura e profundidade (ex.: uma construção 4x2 vira 2x4), se couber. Ao construir ou mover, a tecla R gira a prévia. No protótipo o desenho girado é o mesmo, espelhado.
**Remover** (menu da seta): a construção sob o mouse fica em vermelho e o clique apaga a construção inteira; "Sua casa" aparece em cinza e não sai.
Ainda não gasta Ouro e não salva o mapa. O jogo abre com a câmera em 80% de zoom (DECIDIDO 2026-12-06), olhando para o centro da cidade, e o mapa tem 96x96 quadrados.

**Tamanhos (DECIDIDO 2026-12-06),** em quadrados (largura x profundidade), no campo `size` de `data/shop.json`.
O Thiago passa os tamanhos como LxP-altura (ex.: 4x3-1): a altura é só uma escala relativa para os sprites futuros (campo `height`), e no jogo vale só o 2D.
As demais residências e as alturas estão em [construcoes.md](construcoes.md#residências).

| Aba | Construção | Tamanho | Preço |
|---|---|---|---|
| Residências | Casa simples | 3x3 | 300 |
| Negócios | Cafeteria e mais 15 negócios (lista em construcoes.md) | 3x3 | 300 a 120.000 |
| Decorações | Rua, mais 36 decorações e 5 animais decorativos (lista em construcoes.md) | 1x1 a 4x4 | 2 a 25.000 (Parque da cerejeira: 25 de Grana) |
| Agricultura | Terreno arado e 16 sementes (tabela em [construcoes.md](construcoes.md#agricultura)) | 2x2 | 100 |
| Agricultura | Silo pequeno, Silo, Celeiro, Celeiro vermelho, Celeiro de luxo | 2x2 a 4x4 | 100 a 25.000, ou 15 de Grana |
| Edifícios públicos | Sua casa (não vendida, ver abaixo) | 5x6 | — |

Preço ainda não definido aparece como "—" no cartão.

### Calçada da rua e escala da arte (DECIDIDO 2026-12-07)

- A rua tem calçada de ladrilhos como parte do próprio segmento, **por dentro** dos 3x3: o tamanho da rua não muda.
- A calçada corre nas bordas sem rua vizinha; onde outra rua encosta, o asfalto continua, e os cantos sempre têm ladrilho (as esquinas de um cruzamento).
- **Escala:** cada ladrilho tem meio quadrado de lado. 2 ladrilhos = 1 de distância, então 4 ladrilhos (2x2) formam 1 quadrado 1x1 do jogo.
- Essa medida é a régua das proporções dos pixels da arte: uma rua 3x3 tem 6 ladrilhos de lado, com 1 ladrilho de calçada de cada lado e 4 de asfalto. Em pixels, no zoom 100%: o quadrado é 64x32 e o ladrilho 32x16.

As ruas desenham a faixa no sentido das ruas vizinhas, e as duas faixas num cruzamento.

**Sua casa (DECIDIDO 2026-12-06; chamada de "Casa do prefeito" até 2026-12-07, quando o Thiago trocou o nome):** sobrado de paredes claras e telhado vinho, pórtico com colunas brancas e jardim ao lado.
É a residência oficial e prédio comunitário que aumenta o limite de população da cidade (quanto: **EM ABERTO**).
É uma **construção única**: diferente das casas comuns, **não é vendida na loja** e não pode ser comprada de novo.
Ela **já vem no mapa ao iniciar uma cidade nova** e só pode ser **movida ou girada**, nunca demolida.
O Remover e as outras construções não a apagam; ela pode ser movida e girada.
A aba Edifícios públicos tem 8 edifícios (tabela em construcoes.md).

### Cidade inicial

**DECIDIDO (2026-12-06, layout atualizado pelo Thiago em 2026-12-07):** todo jogador novo começa com a mesma cidade, montada pelo Thiago, guardada em `data/start_city.json`:

- Sua casa à esquerda, com uma rua saindo dela que dobra e sobe até um cruzamento.
- Outra rua passa pelo cruzamento: numa ponta, barricadas fecham a rua; a outra ponta segue reta e termina sem curva. Do cruzamento sai também um trecho curto para o outro lado.
- Cafeteria encostada no cruzamento. Uma calçada sai da rua e desce até uma casa simples.
- Celeiro inicial (guarda 100 Produtos, o limite do começo) e uma plantação (4 terrenos arados de 2x2) perto da ponta das barricadas.
- As construções que o jogador coloca, move, gira ou remove ficam salvas no save (`buildings`).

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

**DECIDIDO (Thiago, 2026-12-08):** por enquanto o menu do vizinho tem só **Visitar** e **Presentear**, como no print do MegaCity.
Enviar presente virou Presentear; Lista de desejos e Remover vizinho saíram, e o jogador não pode remover vizinhos
(a regra de trazer de volta um bot removido, de 2026-12-06, deixa de valer; Adicionar vizinho fica para os amigos da Steam na fase online).

### Coleções

**DECIDIDO (2026-12-06):** existem. Algumas construções específicas (ex.: um cinema) têm chance de dar um item da sua coleção ao coletar.
Juntando os 5 itens diferentes, a coleção é trocada por um prêmio. Detalhes mais para frente.

### Menu inicial

**DECIDIDO (Thiago, 2026-12-08), implementado:** ao abrir, o jogo mostra três opções:

| Opção | O que faz |
|---|---|
| **Novo jogo** | Começa do zero com a cidade inicial (`data/start_city.json`), no save do jogador. Se já existe uma cidade salva, pede confirmação antes de apagar |
| **Continuar** | Carrega a cidade salva do jogador (mostra o nível). Fica apagado se ainda não há save. Toda a progressão é gravada a cada ação |
| **Teste IA** | Save separado, só para os testes da IA pela ponte de depuração. Constrói qualquer coisa sem pagar nem desbloquear, sem limite de população, com Energia sempre cheia e cronômetros, plantações e clientes instantâneos (a barrinha de coleta dura 0,3 s). Uma faixa "TESTE IA" aparece no topo |

Esc no jogo (sem ferramenta escolhida) volta ao menu. No build final o Teste IA pode sair do menu (EM ABERTO).

## EM ABERTO

| Assunto | Status |
|---|---|
| O que a visita a um bot faz (ver a cidade dele? ajudar? recompensa?) | DECIDIDO (2026-12-08) em [interacao-e-eventos.md](interacao-e-eventos.md#vizinhos-bots): cidade fixa, 5 ações, bônus diário, conta para metas |
| Presentes: quais itens, limite por dia, se os bots também mandam presentes | EM ABERTO |
| Lista de desejos dos bots: o que eles pedem | EM ABERTO |
| O que fica em Configurações (som, tela cheia, idioma...) | EM ABERTO |
| Coleções: quais existem, de onde caem e os prêmios | DECIDIDO e implementado em 2026-12-08: [colecoes.md](colecoes.md) |

### Abas da loja no MegaCity (acervo, 2026-12-07)

Pelas fontes do acervo, a loja tinha as abas **Residências, Negócios, Decorações, Agricultura, Barcos, Edifícios Públicos** e uma aba **Novo**, com os itens lançados na última atualização.
O Old City já tem as seis abas (mais Expansões). **Falta a aba Novo**, que entra junto com a primeira atualização de conteúdo (ver [roadmap-atualizacoes.md](roadmap-atualizacoes.md)).
No MegaCity, ao escolher uma decoração, o jogo já mostrava em % quanto ela aumentava os prédios próximos, como no Old City.

**Pesquisa nova (2026-12-07):** a ordem das abas que o Thiago levantou é Novo, Residências, Negócios, Edifícios públicos, Decorações, Agricultura e Barcos, mas a posição dos Edifícios públicos é dedução dele.
Por isso a ordem da loja não foi mudada. Em 2014 os barcos apareciam dentro de Agricultura, e em 2013 havia seções temáticas por país numa agência de viagens.
