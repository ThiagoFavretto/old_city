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
| Expansão de terreno | Comprar mais área para construir | INCERTO |

### Recursos e moedas

| Recurso | Uso | Confiança |
|---|---|---|
| **Mega Ouro** | Moeda comum: aluguéis, lucros, missões, visitas | Média [4] |
| **Mega Grana** | Moeda premium, comprada com dinheiro real; itens especiais e energia | Média [4][5] |
| **Energia** | Gasta em cada ação; recarrega com o tempo (uma fonte diz 1 a cada 3 min) e com presentes de amigos | Baixa [3] |
| **Estrelas / XP** | Sobe o nível do jogador | Média [2] |
| **Reputação** | Ganha ao visitar vizinhos; nível maior permite mais visitas por dia | Baixa [4] |
| Saldo inicial | 5.000 Mega Ouro e 15 Mega Grana | Baixa [4] |

### Social

- Visitar cidades de amigos e trabalhar em até 6 estabelecimentos deles a cada 24 h, ganhando reputação, energia, XP e moedas. [3][4]
- Presentes entre amigos; alguns itens só vinham de amigos. [3]
- "Agitar" a cidade até 3 vezes por dia, um bônus temporário. Detalhes desconhecidos. [4] INCERTO

### Monetização e eventos

- Microtransações com Mega Grana. [5]
- Ações de marcas dentro do jogo, como loja virtual da TIM (recarga dava Mega Grana) e do Walmart. [5][6]

---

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

A maior parte dos detalhes de jogabilidade vem de blogs de fãs de 2011–2013 e pode ter mudado ao longo da vida do jogo. Se o Thiago lembrar de algo diferente, a memória dele vale mais que essas fontes.
