# Recursos

## Como era no MegaCity

| Recurso | Como ganhava | Como gastava |
|---|---|---|
| Mega Ouro (moeda comum) | Aluguéis, lucro de comércios, missões, visitas a amigos | Construções, sementes, expansão |
| Mega Grana (moeda premium) | Dinheiro real (raramente jogando) | Itens especiais, energia |
| Energia | Recarga com o tempo, presentes de amigos, Mega Grana | Cada ação |
| Estrelas / XP | Toda ação (colher, construir, coletar, metas) | Não se gasta: sobe o nível |
| Mercadorias | Plantação e pesca | Abastecer comércios |
| Reputação | Visitar vizinhos | Não se gasta: libera mais visitas |
| Itens de construção (ex.: canetas, lâmpadas) | Amigos | Concluir prédios públicos |

Detalhes e fontes em [referencia-megacity.md](referencia-megacity.md).

## Decisões do Old City

**DECIDIDO (2026-12-06):** o jogo tem **5 recursos** e a economia se baseia neles. Não há outros recursos.

| Recurso | O que é | Como ganhar | Como gastar | Mostrado no HUD |
|---|---|---|---|---|
| **Ouro** | Moeda comum (equivale ao Mega Ouro) | Coleta nas Residências e nos Negócios, com bônus em % das Decorações (outras fontes EM ABERTO) | Construções, compras comuns e plantas para plantar (detalhes EM ABERTO) | Valor (ex.: 71.873) |
| **Grana** | Moeda rara, o "cash" do jogo | EM ABERTO (sem dinheiro real? ver [identidade.md](identidade.md)) | Acelerar construções, comprar itens exclusivos e restaurar plantas estragadas | Valor (ex.: 2) |
| **Energia** | Limite de ações (como no MegaCity) | EM ABERTO (recarga com o tempo?) | Cada coleta nas Residências e nos Negócios, cada colheita e limpar planta estragada (outras ações e quanto: EM ABERTO) | Atual/máximo com barra (ex.: 12/12) |
| **Produtos** | Quantidade de comida guardada (produtos), com limite de armazenamento que os silos aumentam | Colheita das plantações (Agricultura) e pesca dos barcos (Barcos) | Os Negócios exigem Produtos para produzir Ouro | Atual/capacidade (ex.: 309/600) |
| **XP** | Experiência; não se gasta, sobe o nível | Um pouco a cada coleta nas Residências e nos Negócios e a cada colheita (outras fontes EM ABERTO) | — | Nível com barra de progresso (ex.: Nível 12) |

Consequências:

- **Mercadorias** do MegaCity viram os **Produtos** (comida).
- **Reputação** não existe no Old City. **Itens/materiais de construção** voltaram à discussão com os Edifícios públicos: **EM ABERTO** (ver [construcoes.md](construcoes.md)).
- **População atual / máxima** existe, mas não é um dos 5 recursos: as Residências aumentam a população e os Edifícios públicos aumentam o máximo (ver [construcoes.md](construcoes.md)).
- Os recursos são ganhos e gastos pelos prédios, que geram e consomem cada um (detalhes por tipo em [construcoes.md](construcoes.md)).
- Valores iniciais, limites, recarga e tabela de XP por nível: **EM ABERTO**.
  Os números atuais em `data/resources.json` são provisórios, só para o HUD ter o que mostrar.

### HUD dos recursos

**DECIDIDO:** barra no topo da tela com os 5 recursos, na ordem Ouro, Grana, Energia, Produtos e XP,
seguindo o layout de referência do Thiago (cápsulas com ícone redondo à esquerda e valor no meio).
Arte e ícones são próprios do Old City (desenhados no código por enquanto, até haver arte final).

> Histórico: o recurso **Produtos** se chamava "Estoque" até 2026-12-06.
