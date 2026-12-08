# Referência: o que foi o MegaCity

> Este arquivo descreve o jogo original só como referência de *mecânicas*. O Old City não copia nome, arte, sons, textos ou visual dele.
> As decisões do Old City ficam nos arquivos de cada mecânica (veja `README.md`).

### Contexto

- Jogo social de cidade da **Vostu** (empresa brasileira/argentina de jogos sociais), lançado no **Orkut em abril de 2011**, apresentado como o primeiro jogo de cidade da rede feito para o público brasileiro. Depois foi para o **Facebook**. [1][2]
- Jogado no navegador (Flash), com visual isométrico e em 2D, partidas sem fim e sessões curtas.
- A Zynga conseguiu uma liminar alegando plágio do CityVille; a Vostu recorreu e a liminar caiu cerca de dois meses depois. [1] Isso mostra que o MegaCity era do gênero "CityVille", não do gênero SimCity.
- Encerrado em **junho de 2016**, junto com Mini Fazenda e Café Mania, quando a Vostu fechou. As datas exatas variam entre 8 e ~15 de junho conforme a fonte. [1][7][8]

### Ciclo principal (core loop)

O jogador é o **prefeito** e faz a cidade crescer até virar metrópole. [1][2]

1. Gasta **energia** para fazer ações (construir, colher, coletar).
2. **Planta** e **colhe** para obter mercadorias; também havia **pesca**. [2][3]
3. Abastece os **comércios** com essas mercadorias; comércio cheio rende mais por visita de cidadãos. [9]
4. **Coleta aluguel** das casas e lucro dos comércios em Mega Ouro. [4]
5. Ganha **experiência (estrelas)** em cada ação, sobe de nível e libera novos itens. [2][3]
6. Constrói **prédios públicos** para aumentar o **limite de população**, o que permite mais casas. [9]
7. Repete, expandindo o terreno.

Diferença importante para o nosso protótipo atual: no MegaCity o jogador **coloca cada prédio individualmente** e **coleta manualmente**. Não havia zoneamento residencial/comercial/industrial como no SimCity.

### Elementos

| Elemento | Como funcionava | Confiança |
|---|---|---|
| Casas | Geram aluguel periódico e aumentam a população | Média [4][9] |
| Comércios | Precisam de mercadorias da plantação; lucro coletado | Média [9] |
| Plantações e silos | Produzem mercadorias; silos aumentam o estoque | Média [9] |
| Prédios públicos | Aumentam o limite de população (ex.: bombeiros) | Média [9] |
| Decorações | Dão bônus percentual de renda aos prédios vizinhos | Média [9] |
| Prédios que exigem itens | Alguns prédios públicos pediam itens (ex.: canetas, lâmpadas) obtidos com ajuda de amigos | Baixa [3] |
| Missões / metas | Dão Mega Ouro e experiência; liberam casas e prédios | Média [3][4] |
| Expansão de terreno | Comprar mais área com Ouro e Habilitações; algumas só no nível 30 ou com metas (ver "Acervo" abaixo) | Alta [10][11] |

### Recursos e moedas

| Recurso | Uso | Confiança |
|---|---|---|
| **Mega Ouro** | Moeda comum: aluguéis, lucros, missões, visitas | Média [4] |
| **Mega Grana** | Moeda premium, comprada com dinheiro real; itens especiais e energia | Média [4][5] |
| **Energia** | Gasta em cada ação; recarrega com o tempo (uma fonte diz 1 a cada 3 min) e com presentes de amigos | Baixa [3] |
| **Estrelas / XP** | Sobe o nível do jogador | Média [2] |
| **Reputação** | Ganha ao visitar vizinhos; nível maior permite mais visitas por dia | Baixa [4] |
| Saldo inicial | 5.000 Mega Ouro e 15 Mega Grana | Média [4][13] |

### Social

- Visitar cidades de amigos e trabalhar em até 6 estabelecimentos deles a cada 24 h, ganhando reputação, energia, XP e moedas. [3][4]
- Presentes entre amigos; alguns itens só vinham de amigos. [3]
- "Agitar" a cidade até 3 vezes por dia, um bônus temporário com duração variável; feito por vizinhos com itens de agito (ver "Acervo"). [4][10]
- Presentes: no lançamento, 1 a cada 12 horas. [4]

### Monetização e eventos

- Microtransações com Mega Grana. [5]
- Ações de marcas dentro do jogo, como loja virtual da TIM (recarga dava Mega Grana) e do Walmart. [5][6]

## Acervo do Thiago (lido em 2026-12-07)

O Thiago montou um acervo de fontes de 2011 a 2016 e pediu para tratá-las como verdade quando diferirem do design.
Lidos: os blogs Loucos por MegaCity [10], Tudo de MegaCity [11], Mega City Vostu [4] e Aplicativos da Vostu [12].
Nomes próprios do MegaCity, marcas e pessoas reais servem só como referência do tipo de conteúdo; o Old City usa nomes próprios.

| Sistema | Como era | Fonte |
|---|---|---|
| Bônus diário | Dias seguidos: 1.000, 2.000 e 3.000 de Ouro, 5 de Energia, 1 de Grana | [10] |
| Expansões | Ouro + Habilitações; seções por nível 30 ou metas; mapa verde/azul/vermelho; áreas temáticas (praias, balneário, ilha); expansão 12x12 como prêmio | [10][11][12] |
| Construir | Prédios grandes gastavam Energia para construir (shopping e condomínio: 8) | [11] |
| Funcionários | Edifícios públicos e especiais pediam 3 vizinhos contratados para inaugurar ou subir de nível | [10][11] |
| Melhorias | Praça, shopping, condomínio, arena e estação de trem subiam até o nível 4 com 3 metas por nível | [11] |
| Coleções | Itens caíam ao coletar (ex.: a coleção de família nas casas do subúrbio); trocar a coleção dava prêmios | [11] |
| Sementes Mágicas e monumento | Aceleravam as plantações; o monumento vinha de uma meta de plantar cacau | [10][11] |
| Trem e turistas | Estação com melhorias; turistas apareciam ao coletar casas | [10][11] |
| Shopping | Guarda negócios dentro e coleta todos de uma vez; abastecer cobra a soma dos Produtos; investidores (vizinhos) aumentam a coleta seguinte | [11][12] |
| Condomínio | Guarda residências dentro e coleta todas de uma vez, gastando 1 de Energia | [10][11] |
| Balneário | Área de praia com atrações de areia e mar; banhistas aparecem ao coletar casas e são mandados às atrações; sócios evitam gastar Energia | [11] |
| Aeroporto | Pista e torre de controle; aviões pousam e trazem malas; prédio de achados e perdidos troca malas por prêmios | [11] |
| Armazém | Seção para guardar construções; não rende nada | [11] |
| XP | Em set/2011 o XP das lojas caiu muito (o sushi de 12 para 1 XP por coleta) | [11] |
| Casa de palafita | 130 de população, 900 de Ouro a cada 6 horas | [10] |
| Rosas | Prontas em 2 horas | [11] |
| Eventos | Tema novo a cada 2 a 4 semanas, com itens, metas e prêmio | [10][11] |

## Pesquisa nova do Thiago (lida em 2026-12-07)

O Thiago mandou mais uma pesquisa com links. Lidos: o guia de lançamento [3], Sobre MegaCity [13], MegaCity Connect (jul 2012 a mar 2013) [14], Mini Granas no MegaCity (nov 2013 a mai 2014) [15] e o blog oficial do jogo (cópia de 2012 no Internet Archive) [16].
Não deu para usar: os vídeos do YouTube (não consigo assistir), o Fascinados por MegaCity e o Jogando MegaCity (os endereços hoje levam a sites de spam) e o Google Sites (pede login).

| Sistema | Como era | Fonte |
|---|---|---|
| Energia | Gasta para coletar e para construir; o máximo cresce com o nível; não se ganha Grana subindo de nível | [3] |
| Saldo inicial | 15 de Grana | [13] |
| Edifícios públicos | Corpo de Bombeiros +550 de população; Prefeitura inaugurada com um vizinho contratado ou 10 de Grana; Corpo de Bombeiros com materiais; impostos arrecadados da Maternidade e do Pronto-socorro | [3][13][16] |
| Armazéns | Celeiros de 100 e 1.000, silos de 100 e 300 (bate com a nossa tabela) | [3] |
| Metas | Sequências de 3 a 7, prêmios de Ouro, XP, +2/+6/+12 de Energia, Habilitações e itens | [14][15][16] |
| Acelerar | Relógios Mágicos (aluguel) e Sementes Mágicas (plantações) | [14] |
| "Sua Casa" | A casa do jogador se chamava "Sua Casa" e ganhou uma reforma com 3 modelos para escolher | [14] |
| Coletar em massa | Banco central (coleta sem Energia), coletores e colhedores de um clique, relógios que coletam todos os barcos ou negócios | [14][15] |
| Prédios que guardam outros | Super condomínio, shopping flutuante, torre comercial (15 negócios), central administrativa (15 edifícios públicos) | [14][15] |
| Distritos | Áreas temáticas com uma entrada própria, ligadas por calçadas temáticas (cassinos, independência, cultural) | [14][16] |
| Mapas separados | Viagem a outros mapas: ilha, cidade do carnaval, serra, polo norte | [15] |
| Materiais | Loja de troca de materiais e terminal para vender materiais sobrando | [14][15] |
| Noite | Modo noite liberado por meta | [14] |
| Loja | Em 2013 havia seções temáticas por país dentro de uma agência de viagens; em 2014 os barcos apareciam na seção Agricultura | [14][15] |
| Eventos | Semanais: zoológico, autódromo, estação meteorológica, metrô, entregas, academia de polícia, clube náutico, banco, detetive, aliens, zumbis, robô gigante, dragões, Páscoa, Dia das Mães, Ano-Novo Chinês, Copa, estação espacial, patrimônio histórico | [14][15] |

---

## Construções fixas no mapa (pesquisa de 2026-12-08)

O Thiago lembra de construções que já ficavam no mapa, em área bloqueada, e que o jogador liberava e depois restaurava com metas.
**DECIDIDO (2026-12-08):** Balneário, Cascata, Arena e Campinho entram no Old City como construções fixas nas partes bloqueadas do mapa; ver [construcoes.md](construcoes.md#construções-fixas-no-mapa-balneário-cascata-arena-e-campinho).
Ele mandou prints (biblioteca do projeto). As datas abaixo vêm dos posts; elas ajudam a entender por que a construção aparece em algumas versões e em outras não.

### Balneário (o edifício na praia) — confirmado

| Data | O que aconteceu | Fonte |
|---|---|---|
| 29/06/2011 | Primeira expansão "em direção à praia do Leste", só para nível 30 | Blog oficial, "Expandindo seus horizontes" |
| 13/09/2011 | Mistério anunciado pela Ana ("vai trazer mais qualidade de vida") | Blog oficial, copiado no Tudo de MegaCity |
| 23/09/2011 | "Apareceu uma construção diferente na praia". Dava para expandir naquele canto; expandida, ela mostrava a placa **"Inauguração em breve"** | Tudo de MegaCity |
| 07/10/2011 e 14/10/2011 | Expansão da praia liberada; metas do salva-vidas Roger preparando o Balneário (Casa de Palafitas, loja de pranchas, artesanato, Restaurante de Praia, colher abacaxis) | Blog oficial, categoria Expansão |
| 21/10/2011 | **Balneário liberado**: as 5 últimas expansões da costa abertas. Habilitar o Balneário, terminar a construção (gastando Energia) e abastecer | Blog oficial, "MegaBanhistas, o Balneário foi liberado!"; Tudo de MegaCity, "Balneário MegaCity" |
| 22 a 23/10/2011 | Atrações de areia (Futevôlei, Rede de Praia, Aula de Axé, Sessão de Spa) e de água (Jogo com Boias, Escorregador Aquático, Bar Aquático, **Jet Ski Amarelo**) | Blog oficial (posts da Ana) |
| 23/10/2011 | 4 metas para evoluir o Balneário (Diversão aquática, A nova onda da praia, Descobridor dos 7 mares, Maré alta de lucros); Jet Ski Vermelho e Baleia Azul a caminho | Tudo de MegaCity |
| 17/02/2012 | Metas havaianas: Ondas Oahu, Águas Termais, **Postinhos de Massagem** (enviar banhistas e renovar) | Blog oficial, "Uma onda havaiana invade o MegaCity" |
| 2014 | Águas Termais na seção "Balneário" da loja; zumbis "dentro do seu balneário" | Mini Granas no MegaCity |

**Como funcionava:** ficava fixo na Praia do Leste, numa expansão própria; não dava para mover. Primeiro o jogador expandia até ele, depois o "habilitava" e terminava a obra com Energia.
Pelo menu do Balneário colocava **Atrações** na areia (amarelas) ou na água (azuis). Ao coletar aluguel de qualquer residência aparecia um **banhista**, que o jogador arrastava até uma atração ou deixava ir sozinho ao Balneário.
As atrações rendiam e precisavam ser **renovadas** (gastando Energia); **sócios** (vizinhos) evitavam esse gasto. Vizinhos podiam **agitar** o Balneário ("Festas DJ"). A última meta da primeira sequência pedia coletar o próprio Balneário.

### Cascata (corredeiras e caiaque) — confirmada, com a data de chegada incerta

| Data | O que aconteceu | Fonte |
|---|---|---|
| Antes de out/2012 | A Cascata já estava no mapa, no meio da mata bloqueada. Expandir sobre o rio (a Cascata) pedia Ouro e Habilitações | Acervo; prints do Thiago. A data em que ela apareceu: INCERTA |
| Set–out/2012 (antes do dia 10/10) | Entrevista da Ana no blog oficial: "nas próximas semanas chegarão novidades para a Cascata", com um clube de esportes radicais | Blog oficial (cópia de nov/2012) |
| 10 a 11/10/2012 | **Clube Náutico** e liberação para todos de "expandir sobre a Cascata". Metas: Contato com a natureza (Habilitações), Por rio abaixo (1.000 Ouro), Encontro de águas (+2 Energia), **Kayak n'água!** (5.000 Ouro), Para relaxar (+2), Rally aquático (150 XP), Motoqueiros fluviais (+6), Esporte ancestral (Habilitações) | Megacity Connect, "Clube Náutico no Megacity!" |
| 12/10/2012 | **Corridas**: liberar a expansão ao lado da Cascata, mover o **Trecho de Rio** até a largada e ligá-lo à Cascata; clicar na Cascata e "Começar corrida" | Megacity Connect, "Realizando corridas na Cascata" |
| 15 a 26/10/2012 | Concurso "MegaCascata" de cascatas decoradas | Megacity Connect |
| Dez/2012 | "Cascatas Escher", decorações de investimento (outra coisa, só no nome) | Megacity Connect |
| 2013–2014 | Clube Náutico vira edifício público da loja; metas pedem corridas de Kayak na cascata e impostos do clube | Mini Granas no MegaCity |

**Como funcionava:** a Cascata era fixa no alto do mapa. Comprar a expansão dela pedia Habilitações. As metas davam **trechos de rio**, que o jogador encaixava como pista ligada à Cascata (como os trilhos do trem). Com a pista montada, clicar na Cascata começava uma **corrida** de caiaque, que rendia Ouro.

### Arena — confirmada

| Data | O que aconteceu | Fonte |
|---|---|---|
| Jun–jul/2011 | Show da Ivete: "providencie um megaespaço para o palco do show" (16/06/2011); expansão "bem do lado da Arena de Ivete Sangalo" (29/07/2011) | Loucos por MegaCity; blog oficial, categoria Expansão |
| 30/09/2011 | Rock in Mega: "se você ainda não tem a Arena habilitada, cumpra as metas"; para ver qual meta desbloqueia, passar o mouse sobre aquela área no modo Expansões. Dois níveis novos de melhoria | Blog oficial, categoria MegaArena |
| 07/10/2011 | Muitos não viram a primeira meta porque "já tínhamos expandido ali, reformado-a e inaugurado" | Tudo de MegaCity, "Mega Jornal: #3" |
| 2014 | Na Copa, um mapa separado (Cidade da Copa) pedia "expanda sua cidade até o Estádio Arena" | Mini Granas no MegaCity |

### Campinho / estádio — confirmado, com sumiço em algumas cidades

| Data | O que aconteceu | Fonte |
|---|---|---|
| 17/05/2011 | "Comece ampliando o seu campinho e transforme-o num Grande Estádio" | Blog oficial |
| 30/05/2011 | Metas de "Contratação e Upgrade do MegaCampo" | Blog oficial |
| 14 a 24/07/2011 | Estádio verde-amarelo para a Copa; nível 4 até 24/07 dava 100.000 Ouros | Blog oficial; Loucos por MegaCity |
| Mar/2013 | Um blogueiro reclama que uma meta pedia o "Campinho", mas "na minha ele sumiu a quase 1 ano" | Megacity Connect, "Mega Academia no Megacity!" |

O sumiço explica por que o campinho aparece em algumas versões e em outras não.

### Praça — não era fixa (correção do Thiago)

Os blogs chamam a Grande Praça de "aquela do começo do jogo" (Loucos por MegaCity, 25 e 27/08/2011), mas nenhuma fonte diz que ela ficava num lugar fixo. O Thiago acha que ela vinha como prêmio de metas, como o trem. Ela subia até o nível 4 (Central Park) com 3 metas de 150 Ouros e 3 contratações por nível. Fica como prêmio de meta.

### Complexo comercial com pista de patinação (MegaFeller) — não era fixo

Era parte das melhorias de Nova York (julho e agosto de 2011), com 4 níveis; o nível 4 pedia um Museu de Arte Moderna, agitar vizinhos e Music Halls (Tudo de MegaCity, 25/08/2011). O Thiago confirma que não ficava fixo no mapa.

## Fontes

1. [MegaCity — Wikipédia](https://pt.wikipedia.org/wiki/MegaCity)
2. [Orkut lança primeiro jogo de cidades criado para o público brasileiro — Cada Minuto (2011)](https://www.cadaminuto.com.br/noticia/2011/04/18/orkut-lanca-primeiro-jogo-de-cidades-criado-para-o-publico-brasileiro)
3. [MegaCity: Administre sua Cidade! — Guia Mini Fazenda (blog, 2011)](http://guiaminifazenda.blogspot.com/2011/04/megacity-administre-sua-cidade.html)
4. [Dicas para MegaCity — Emula](https://www.emula.com.br/dicas-para-megacity/) e [Mega City Vostu (blog de fãs)](https://megacity-vostu.blogspot.com/)
5. [TIM lança loja virtual de recarga dentro do MegaCity — Canaltech](https://arquivo.canaltech.com.br/telecom/TIM-lanca-loja-virtual-de-recarga-dentro-do-jogo-social-MegaCity/)
6. [Walmart estreia loja virtual no jogo MegaCity — Exame](https://exame.com/marketing/walmart-estreia-loja-virtual-no-jogo-megacity/)
7. [Vostu tira do Facebook jogos como o Mini Fazenda — Misto Brasília (2016)](https://mistobrasilia.com/2016/06/09/vostu-tira-do-facebook-jogos-como-o-mini-fazenda-e-irrita-usuarios/)
8. [Guia de Metas — Viciados em MegaCity (blog)](http://guiademetasviciados.blogspot.com/)
9. [Fascinados por MegaCity (blog)](https://fascinadospormegacity.blogspot.com/) e [MegaCity — GamerGeek](https://gamergeek.com.br/jogo/megacity)
10. [Loucos por MegaCity (blog, mai–nov 2011)](https://loucospormegacityindraft.wordpress.com/)
11. [Tudo de MegaCity (blog, jul 2011–mar 2012)](https://tudodemegacity.blogspot.com/)
12. [Aplicativos da Vostu (blog, ago 2011)](https://appsdavostu.blogspot.com/2011/08/novo-jogo-city-da-vostu-monte-sua.html)
13. [Sobre MegaCity (blog, jul 2011)](https://sobremegacity.blogspot.com/)
14. [MegaCity Connect (blog, jul 2012–mar 2013)](https://megacityconnect.blogspot.com/)
15. [Mini Granas no MegaCity (blog, 2013–2014)](https://minigranasnomegacity.blogspot.com/)
16. [Blog oficial do MegaCity, cópia de nov 2012 no Internet Archive](https://web.archive.org/web/20121101045158/http://blog.vostu.com/megacity/) (também as categorias [Balneário](https://web.archive.org/web/20121120043503/http://blog.vostu.com/megacity/category/balneario/), [MegaArena](https://web.archive.org/web/20121120043837/http://blog.vostu.com/megacity/category/megaarena/) e [Expansão](https://web.archive.org/web/20121120085934/http://blog.vostu.com/megacity/category/expansao/))
17. Megacity Connect: [Clube Náutico](https://megacityconnect.blogspot.com/2012/10/clube-nautico-no-megacity.html), [Corridas na Cascata](https://megacityconnect.blogspot.com/2012/10/realizando-corridas-na-cascata.html), [Mega Academia](https://megacityconnect.blogspot.com/2013/03/megaacademia-no-megacity.html)
18. Tudo de MegaCity: [Nova expansão e o Balneário](https://tudodemegacity.blogspot.com/2011/09/nova-expansao-e-em-breve-poremos.html), [Balneário MegaCity](https://tudodemegacity.blogspot.com/2011/10/balneario-megacity.html), [Missões do Balneário](https://tudodemegacity.blogspot.com/2011/10/missoes-do-balneario.html), [Mega Jornal #3](https://tudodemegacity.blogspot.com/2011/10/mega-jornal-3.html)

A maior parte dos detalhes de jogabilidade vem de blogs de fãs de 2011–2013 e pode ter mudado ao longo da vida do jogo. Se o Thiago lembrar de algo diferente, a memória dele vale mais que essas fontes.
