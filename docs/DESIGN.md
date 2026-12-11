# DESIGN.md — Cardápio por QR e painel do restaurante (V1)

Fonte de verdade visual e de UX do aplicativo Flutter Android. Cada decisão tem uma origem:

- **Decidido**: o Lucas definiu.
- **Proposto**: sugestão a validar. Vale como padrão até alguém dizer o contrário.
- **Em aberto**: falta informação. Nada aqui deve ser desenhado como definitivo.

---

## 1. Escopo da V1

**Decidido**

- O mais importante é a exibição do cardápio.
- Atendimento só no salão: pedido por mesa, via QR code. Cada mesa tem um número.
- Sem delivery, sem retirada, sem pedido de balcão lançado pelo caixa.
- Sem pagamento online. Sem conta de cliente, sem telefone.
- A mesa precisa ser aberta pelo garçom ou caixa antes de o QR aceitar pedidos.
- Cada pessoa que entra pelo QR informa o nome. Sem nome, não pede.
- O pedido vai direto para a cozinha, sem passar pelo garçom.
- O cliente acompanha seus pedidos pela comanda da mesa. Pode cancelar, não pode alterar.
- Único botão extra do cliente: "Pedir a conta". Não há "Chamar garçom".
- Um único restaurante (sem multi-tenant).
- Plataforma: Android em celulares e tablets; tablet horizontal é a referência principal do KDS.
- Temas light e dark.

**Fora da V1**: entrega, taxa de entrega, Pix dinâmico, estoque, relatórios, recuperação de senha por e-mail.

---

## 2. Superfícies

| Superfície | Quem usa | Dispositivo principal | Natureza |
|---|---|---|---|
| Cardápio público | Cliente na mesa | Celular (390 px de referência) | Mobile-first, sem login |
| Cozinha (KDS) | Cozinha | Tablet na horizontal, também TV ou monitor | Leitura à distância |
| Painel de gestão | Dono, gerente, caixa/atendente, garçom | Android: celular e tablet | Denso, uso durante o serviço |

O cardápio público e o painel têm layouts separados e não compartilham navegação.

### Perfis e navegação do painel (Proposto, alinhar com PRD e RULES)

| Perfil | Vê |
|---|---|
| Dono | Salão, Cozinha, Cardápio, Usuários |
| Gerente | Salão, Cozinha, Cardápio |
| Caixa/atendente | Salão (abrir e fechar mesa, conta, pagamento) |
| Garçom | Salão (abrir mesa, ver comanda) |
| Cozinha | Somente a tela da Cozinha (KDS) |

Navegação: adaptar a navegação ao espaço disponível no Android; barra inferior em telas estreitas e navegação lateral em tablets quando couber.

---

## 3. Regras de UX que afetam o design

**Decidido**: as regras da seção 1.

**Proposto** (aguardam confirmação, e cada uma muda uma tela):

1. **Carrinho individual, comanda compartilhada.** Cada pessoa monta o próprio carrinho e envia o próprio pedido. Todos da mesa veem a comanda com os pedidos de todos, agrupados por nome. (O Lucas descreveu "carrinho compartilhado"; este ponto precisa de confirmação.)
2. **Cancelamento só enquanto o status for "Recebido".** Depois que a cozinha inicia o preparo, o cliente não cancela. Garçom, caixa e gerente cancelam qualquer pedido, com motivo obrigatório.
3. **Cada pessoa cancela só o que enviou**, identificada pelo aparelho/sessão. O nome digitado serve para atribuir e dividir a conta, não é segurança.
4. **"Pedir a conta" bloqueia novos pedidos da mesa** e avisa o caixa. A conta mostra o subtotal por pessoa e o total da mesa.
5. **Fechar a conta registra a forma de pagamento** (Pix, Dinheiro, Cartão/maquininha). O pagamento é só um registro manual, não há cobrança no sistema.
6. **Mesa fechada**: quem escaneia o QR de uma mesa ainda não aberta vê um aviso e nenhum acesso ao cardápio de pedidos.
7. **Atualização por consulta periódica a cada ~5 s** (KDS, comanda do cliente e grade de mesas). Sem WebSocket na V1.

---

## 4. Princípios

1. **A foto do prato é o conteúdo; a interface fica quieta.** Fundo neutro, pouco ornamento, um único acento.
2. **Gastar a ousadia em um lugar só**: o número da mesa e a leitura do status. Todo o resto é disciplinado.
3. **Estrutura é informação.** Bordas, divisores e rótulos existem para dizer algo. Nada de numeração decorativa, rótulos em caixa-alta acima de cada título ou sequências "A · B · C".
4. **Status nunca depende só de cor.** Sempre cor, ícone e texto.
5. **Uma ação tem um nome só** em todo o fluxo (ver seção 9).
6. **Movimento só responde a uma ação** (abrir, adicionar, confirmar), com uma exceção: avisar a cozinha de um novo pedido.
7. **Alvos de toque de pelo menos 44 px**, sem exceção no cardápio e no KDS.

---

## 5. Tokens

> **Proposto.** A identidade visual não está definida: faltam referências, logo, cores e o tipo de cozinha. Estes valores são um ponto de partida deliberado, para trocar quando houver marca. A cor de destaque foi escolhida para **não colidir com as cores de status** (azul, âmbar, verde, vermelho). Um acento terracota/âmbar ficaria confuso ao lado de "Preparando" e "Cancelado".

### 5.1 Cores

Contraste mínimo AA (4,5:1 para texto). Validar cada par em uma ferramenta de contraste antes de congelar.

| Token | Light | Dark | Uso |
|---|---|---|---|
| `bg` | `#F6F6F3` | `#151514` | Fundo da página |
| `surface` | `#FFFFFF` | `#1E1E1C` | Cards, sheets, tabelas |
| `surface-2` | `#EEEEE9` | `#272725` | Áreas rebaixadas, campos |
| `border` | `#DAD9D2` | `#3A3A36` | Divisores e contornos |
| `text` | `#22211F` | `#ECEBE6` | Texto principal |
| `text-muted` | `#5F5D57` | `#A5A39B` | Texto secundário |
| `accent` | `#B84D32` (terracota) | `#E99479` | Ação principal, mesa aberta |
| `accent-soft` | `#F8E6DF` | `#3A251F` | Fundo de destaque suave |
| `on-accent` | `#FFFFFF` | `#2A1712` | Texto sobre o acento |
| `focus` | `#B84D32` | `#E99479` | Anel de foco (2 px, deslocamento 2 px) |

**Status do pedido** (cada par é texto/ícone + fundo):

| Status | Light fg / bg | Dark fg / bg | Ícone |
|---|---|---|---|
| Recebido | `#1D4F9F` / `#E4EEFB` | `#8DB8FF` / `#1B2A44` | inbox |
| Preparando | `#8A4B00` / `#FFEFD0` | `#F5BF5B` / `#3A2A0E` | chama/panela |
| Pronto | `#1B6B34` / `#DFF3E5` | `#7AD893` / `#14301C` | check |
| Cancelado | `#A32018` / `#FBE4E2` | `#FF9B93` / `#3D1916` | x |

**Status da mesa**: Livre (contorno neutro), Aberta (`accent-soft` com borda `accent`), Conta solicitada (preenchimento sólido `accent`, é o único estado que exige ação imediata).

### 5.2 Tipografia

| Papel | Família (Proposto) | Observação |
|---|---|---|
| Títulos, nomes de prato, número da mesa | Bricolage Grotesque, 600–700 | Personalidade nos títulos |
| Texto e interface | Plus Jakarta Sans, 400/500/600 | Escolha do Lucas. Distinta dos títulos |

- Hospedar as fontes no próprio projeto (sem depender de CDN), com `system-ui` como reserva.
- Preços e quantidades usam `font-variant-numeric: tabular-nums`. Confirmar na Plus Jakarta Sans se o recurso existe; se não existir, os valores não alinham em coluna e o preço passa para a fonte dos títulos.
- Linha de descrição com no máximo ~65 caracteres.

| Token | Tamanho / linha | Uso |
|---|---|---|
| `text-xs` | 12 / 16 | Metadados, tempo |
| `text-sm` | 14 / 20 | Descrição, tabelas |
| `text-base` | 16 / 24 | Texto padrão |
| `text-lg` | 18 / 26 | Nome do produto |
| `text-xl` | 22 / 28 | Títulos de seção |
| `text-2xl` | 28 / 34 | Título de tela |
| `kds-mesa` | 64 / 64, 700 | Número da mesa no KDS |
| `kds-item` | 24 / 30, 600 | Itens no KDS |
| `kds-obs` | 20 / 26 | Observações no KDS |

### 5.3 Espaçamento, raios, elevação

- Base de 4 px: 4, 8, 12, 16, 24, 32, 48.
- Margens laterais: 16 px em celulares, 24 px em tablets e até 32 px em tablets maiores.
- Raios por hierarquia, não um único valor em tudo: `sm` 6 (campos, chips), `md` 10 (botões), `lg` 14 (cards), `xl` 22 (topo do bottom sheet), `pill` 999 (badges).
- Elevação: **só** a barra flutuante do carrinho e os sheets/modais têm sombra (`0 -2px 16px rgba(0,0,0,.08)` no light; borda + sombra mais forte no dark). Todo o resto se separa por borda.

### 5.4 Ícones e imagens

- Um único conjunto de ícones de traço, 20 px (24 px no KDS).
- Fotos no Cloudinary: miniatura quadrada 192 px na lista, 4:3 no detalhe, com entrega automática de formato e qualidade e `loading="lazy"`.
- Sem foto: bloco `surface-2` com ícone neutro. Nunca imagem quebrada.
- Texto alternativo da foto = nome do produto.

### 5.5 Movimento

- Só em resposta a ação: abrir/fechar sheet (200 ms), contador do carrinho ao adicionar item, troca de status.
- Exceção: novo pedido no KDS, com destaque breve no card e som opcional.
- Respeitar `prefers-reduced-motion`.

---

## 6. Telas e estados

### 6.1 Cardápio público (celular)

```
┌──────────────────────────┐
│ Mesa 7        Olá, Ana   │
│ [Buscar prato...]        │
│ Entradas  Pratos  Bebidas│  ← abas fixas, rolagem horizontal
│ ──────────────────────── │
│ Nome do prato      ┌────┐│
│ Descrição curta    │foto││
│ R$ 32,00  [vegano] └────┘│
│ ──────────────────────── │
│ ...                      │
│ ┌──────────────────────┐ │
│ │ Meu pedido · 3 · R$87│ │  ← barra flutuante
│ └──────────────────────┘ │
└──────────────────────────┘
```

| Tela | Conteúdo | Estados obrigatórios |
|---|---|---|
| Entrada pelo QR | "Mesa 7", campo "Como podemos te chamar?", botão "Ver cardápio" | Nome vazio (erro inline), mesa fechada (aviso sem acesso), erro de rede |
| Cardápio | Abas de categoria fixas, busca, lista de produtos, barra do carrinho | Carregando (esqueleto), vazio, esgotado, busca sem resultado |
| Detalhe do produto (bottom sheet) | Foto, descrição, variações (rádio), adicionais (caixas), observação, quantidade, "Adicionar · R$ x" | Variação obrigatória não escolhida, esgotado |
| Meu pedido | Itens, observações, total, "Enviar para a cozinha" com confirmação | Carrinho vazio, erro ao enviar (mantém o carrinho) |
| Comanda da mesa | Pedidos agrupados por pessoa, status de cada um, "Cancelar pedido" (só em Recebido e só no próprio), total da mesa, "Pedir a conta" | Sem pedidos, conta solicitada (faixa de aviso, envio bloqueado), mesa fechada |

Decisões de layout (**Proposto**):

- Produto em **linha**: texto à esquerda, foto quadrada à direita. É o formato mais eficiente para muitos itens. Se o cardápio for pequeno (poucos itens), trocar por cards com foto grande. **Em aberto** até saber a quantidade de produtos.
- Esgotado: foto a 50% de opacidade, selo "Esgotado" e botão desabilitado. O item **não some** da lista.
- Rótulos como "Vegano" e "Picante" são chips em caixa normal, não em caixa-alta.
- Barra do carrinho respeita a área segura inferior do aparelho.

### 6.2 Cozinha (KDS)

```
┌───────────────────────────────────────────────────────┐
│ Cozinha            🔔 som ligado         4 em aberto  │
├───────────────┬───────────────────┬───────────────────┤
│ Novos         │ Em preparo        │ Prontos           │
│ ┌───────────┐ │ ┌───────────────┐ │ ┌───────────────┐ │
│ │ MESA 7    │ │ │ MESA 3        │ │ │ MESA 12       │ │
│ │ Ana       │ │ │ Pedro         │ │ │ Lia           │ │
│ │ 2x Prato  │ │ │ ...           │ │ │ ...           │ │
│ │ 04:12     │ │ │ 11:40         │ │ │ [Entregue]    │ │
│ └───────────┘ │ └───────────────┘ │ └───────────────┘ │
└───────────────┴───────────────────┴───────────────────┘
```

- Três colunas: Novos, Em preparo, Prontos. Ordem por chegada, mais antigo no topo.
- Card: número da mesa em `kds-mesa`, nome da pessoa, itens em `kds-item`, observações destacadas em `kds-obs`, tempo de espera que muda de tom conforme demora (neutro, atenção, crítico; sempre com o número visível, nunca só cor).
- Ações grandes: "Iniciar preparo" e "Marcar como pronto".
- Pedido cancelado pelo cliente aparece riscado com "Cancelado pelo cliente" e o botão "Ciente".
- Ação de imprimir/compartilhar comanda depende de integração Android e suporte à impressora; biblioteca e fluxo permanecem em aberto.
- Alto contraste nos dois temas. Estados: sem pedidos ("Nenhum pedido em aberto"), sem conexão (faixa fixa "Sem conexão. Tentando de novo...").

### 6.3 Painel de gestão

| Tela | Conteúdo | Estados |
|---|---|---|
| Salão (grade de mesas) | Cards por mesa com status, "Abrir mesa", "Fechar mesa", "Ver QR code" (versão imprimível com o número) | Nenhuma mesa cadastrada, conta solicitada em destaque |
| Conta da mesa | Pedidos por pessoa, cancelamento com motivo, subtotal por pessoa, total, forma de pagamento, "Fechar conta" | Conta vazia, mesa sem pedidos |
| Cardápio: lista | Categorias reordenáveis por arrastar, tabela de produtos (foto, nome, categoria, preço, interruptor Disponível/Esgotado), busca e filtro | Vazio ("Cadastre o primeiro produto"), erro ao salvar |
| Cardápio: produto | Nome, descrição, foto, preço, categoria, variações, adicionais, tags, disponibilidade, "Salvar" | Campo obrigatório vazio, upload de foto falhou |

- O interruptor Disponível/Esgotado fica na própria linha da lista: um toque, sem abrir o formulário. **Em aberto**: quais perfis podem usá-lo (gerente e caixa seriam os candidatos naturais).
- Em telas estreitas, priorizar lista de cards; em tablets, usar grade ou tabela quando a leitura continuar confortável.
- QR imprimível: número da mesa grande, QR e uma linha curta de instrução.

### 6.4 Comanda impressa (térmica)

- Fundo branco, texto preto, sem imagens. Número da mesa grande, nome, itens, observações, horário.
- Comanda térmica: fundo branco, texto preto, sem imagens; número da mesa, nome, itens, observações e horário. Integração de impressão no Android e largura da impressora (58 mm ou 80 mm) permanecem em aberto.

---

## 7. Componentes principais

| Componente | Regras |
|---|---|
| Botão primário | Fundo `accent`, texto `on-accent`, altura 48, raio `md`. Um por tela. |
| Botão secundário | Contorno `border`, texto `text`. |
| Botão destrutivo | Texto/contorno `Cancelado`. Sempre pede confirmação. |
| Campo de texto | Altura 48, rótulo visível (não só placeholder), erro abaixo do campo com texto. |
| Badge de status | Fundo e texto do par do status, ícone à esquerda, raio `pill`. |
| Card de produto | Linha com foto à direita (ver 6.1). Estado esgotado conforme 6.1. |
| Bottom sheet | Topo com raio `xl`, alça, fecha por arrastar, botão ou toque fora. |
| Barra do carrinho | Flutuante, contador animado ao adicionar, respeita a área segura. |
| Card de mesa | Número em destaque, status, uma ação principal. |
| Ticket do KDS | Ver 6.2. |
| Toast | Confirma ação com o mesmo verbo do botão ("Pedido enviado para a cozinha."). Some em 4 s. |

---

## 8. Responsividade e acessibilidade

- Adaptar a interface às dimensões lógicas disponíveis, orientação, áreas seguras e escala de fonte do Android. Os valores de 390 px e 1024 × 768 são referências visuais, não dimensões físicas garantidas.
- KDS projetado primeiro para tablet na horizontal.
- Tema: seguir a preferência do sistema e permitir troca manual, salva no aparelho.
- Elementos interativos acessíveis por toque, teclado quando disponível e TalkBack; foco e ordem de navegação devem ser previsíveis.
- Respeitar o tamanho de fonte do sistema e evitar cortes de texto.
- Erros descritos em texto e ligados ao campo.
- Sem informação só por cor (status sempre com ícone e texto).
- Som do KDS opcional, com controle visível.

---

## 9. Conteúdo e tom

Português do Brasil, frase com inicial maiúscula só no começo, verbos diretos, sem diminutivos nem exclamações.

**Vocabulário fixo**

| Termo | Significa |
|---|---|
| Mesa | O ponto de atendimento com número |
| Comanda | A conta aberta da mesa, com todos os pedidos |
| Pedido | O que uma pessoa envia à cozinha de uma vez |
| Item | Um produto dentro de um pedido |

**Ações** (o mesmo nome na tela, no toast e no histórico): Adicionar, Enviar para a cozinha, Cancelar pedido, Pedir a conta, Abrir mesa, Fechar mesa, Fechar conta, Salvar.

**Mensagens**

- Erro: diz o que houve e o que fazer. Exemplo: "Não foi possível enviar o pedido. Seu carrinho foi mantido. Tente de novo."
- Vazio: convida a agir. Exemplo: "Nenhum pedido em aberto."
- Mesa fechada: "Esta mesa ainda não foi aberta. Peça a um atendente para liberar."
- Conta solicitada: "Conta solicitada. Um atendente já está a caminho."

---

## 10. Notas de implementação (Flutter Android)

- Aplicar os tokens de cor, tipografia, espaçamento e forma através do tema Flutter; evitar cores e estilos divergentes definidos isoladamente nos widgets.
- Manter áreas públicas e autenticadas claramente separadas na navegação com GoRouter; usar Riverpod para estado de sessão e de tela.
- Atualização por consulta periódica de ~5 s está proposta para KDS, comanda e grade de mesas. Definir como pausar/retomar com o ciclo de vida do app; alternativa em tempo real permanece em aberto.
- Imagens: URLs do Cloudinary com transformação por contexto, conforme disponibilidade na API.
- Fontes devem ser empacotadas localmente se as famílias propostas forem aprovadas e adicionadas ao projeto.
- Usar Dio para HTTP, Freezed/JSON para modelos imutáveis e Flutter Secure Storage para tokens/segredos de sessão. Impressão Android permanece sem biblioteca escolhida.

```text
Light {
  --bg: #F6F6F3;        --surface: #FFFFFF;     --surface-2: #EEEEE9;
  --border: #DAD9D2;    --text: #22211F;        --text-muted: #5F5D57;
  --accent: #B84D32;    --accent-soft: #F8E6DF; --on-accent: #FFFFFF;
  --focus: #B84D32;
  --st-received-fg: #1D4F9F;  --st-received-bg: #E4EEFB;
  --st-preparing-fg: #8A4B00; --st-preparing-bg: #FFEFD0;
  --st-ready-fg: #1B6B34;     --st-ready-bg: #DFF3E5;
  --st-cancelled-fg: #A32018; --st-cancelled-bg: #FBE4E2;
  --radius-sm: 6px; --radius-md: 10px; --radius-lg: 14px; --radius-xl: 22px;
}
Dark {
  --bg: #151514;        --surface: #1E1E1C;     --surface-2: #272725;
  --border: #3A3A36;    --text: #ECEBE6;        --text-muted: #A5A39B;
  --accent: #E99479;    --accent-soft: #3A251F; --on-accent: #2A1712;
  --focus: #E99479;
  --st-received-fg: #8DB8FF;  --st-received-bg: #1B2A44;
  --st-preparing-fg: #F5BF5B; --st-preparing-bg: #3A2A0E;
  --st-ready-fg: #7AD893;     --st-ready-bg: #14301C;
  --st-cancelled-fg: #FF9B93; --st-cancelled-bg: #3D1916;
}
```

---

## 11. Em aberto

1. **Referências visuais**: 2 ou 3 cardápios que o Lucas considera bonitos. Define se a identidade proposta fica ou muda.
2. **Marca**: logo, cores, nome e tipo de cozinha.
3. **Tamanho do cardápio**: número de produtos e categorias (define linha compacta ou card com foto grande, e se a busca entra na V1).
4. **Variações e adicionais**: os produtos têm tamanhos ou extras? Se não, o detalhe do produto simplifica.
5. **Carrinho**: individual com comanda compartilhada (proposto) ou carrinho único da mesa.
6. **Janela de cancelamento** do cliente (proposto: só em "Recebido").
7. **"Pedir a conta"**: bloqueia novos pedidos? A conta sai única ou dividida por nome? (proposto: bloqueia, com subtotal por pessoa)
8. **Quem marca "Esgotado"** e em qual aparelho.
9. **Largura da impressora térmica** (58 ou 80 mm).
10. **Permissões por perfil** (alinhar com PRD e RULES).

---

## 12. Registro de decisões

| # | Decisão | Origem |
|---|---|---|
| 1 | V1 sem delivery e sem pagamento online | Decidido |
| 2 | Prioridade: exibição do cardápio | Decidido |
| 3 | Pedido só por mesa, via QR, com número de mesa | Decidido |
| 4 | Mesa aberta por garçom ou caixa | Decidido |
| 5 | Nome obrigatório por pessoa, sem conta nem telefone | Decidido |
| 6 | Pedido direto para a cozinha | Decidido |
| 7 | Cliente acompanha pela comanda; só cancela, não altera | Decidido |
| 8 | Único botão extra: "Pedir a conta" | Decidido |
| 9 | Light e dark; celulares e tablets Android | Decidido |
| 10 | Stack: Flutter/Dart para Android; fotos no Cloudinary | Decidido |
| 11 | KDS por consulta periódica (~5 s) | Decidido |
| 12 | Impressão térmica Android e tamanho de papel | Em aberto |
| 13 | Carrinho individual com comanda compartilhada | Proposto |
| 14 | Cancelamento só em "Recebido"; cada pessoa cancela o que enviou | Proposto |
| 15 | "Pedir a conta" bloqueia novos pedidos | Proposto |
| 16 | Registro de pagamento (Pix, Dinheiro, Cartão) ao fechar a conta | Proposto |
| 17 | Acento terracota, neutros quentes discretos, status em azul/âmbar/verde/vermelho | Decidido |
| 18 | Texto e interface em Plus Jakarta Sans | Decidido |
| 19 | Produto em linha com foto à direita; esgotado continua visível | Proposto |
| 20 | Sombra só em barra flutuante e sheets; resto por borda | Proposto |
| 21 | Títulos, nomes de prato e número da mesa em Bricolage Grotesque | Proposto |
