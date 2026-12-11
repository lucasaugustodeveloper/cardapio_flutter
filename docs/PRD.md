# PRD - Product Requirements Document

## Project: Cardapio Digital
**Version:** 1.0  
**Date:** 2026-11-19  
**Status:** Draft

---

## 1. Visão Geral do Produto

### 1.1 Descrição
Cardapio Digital é um aplicativo **Android para um único restaurante**. Clientes consultam o cardápio via QR Code nas mesas, fazem pedidos sem pagamento online e acompanham seu status. A equipe usa o mesmo app para administrar cardápio, mesas e pedidos e operar o salão e a cozinha. O app é desenvolvido em Flutter e consome a API existente.

### 1.2 Problema a Resolver
- Cardápios físicos sujam, rasgam e são caros para atualizar
- Garçons perdem tempo anotando pedidos manualmente
- Cozinha não tem visibilidade clara dos pedidos
- Clientes não sabem o status do pedido

### 1.3 Objetivos de Negócio
- Reduzir tempo de atendimento em 30%
- Eliminar erros de comunicação entre salão e cozinha
- Permitir atualização instantânea de preços e disponibilidade
- Melhorar experiência do cliente com cardápio visual e informativo

---

## 2. Usuários e Personas

| Persona | Descrição | Necessidades Principais |
|---------|-----------|------------------------|
| **Cliente (Público)** | Pessoa na mesa do restaurante escaneando QR Code | Ver cardápio com fotos, descrições, alérgenos; fazer pedido; ver status |
| **Gerente/Administrador** | Dono ou gerente do restaurante | CRUD completo do cardápio, configurações, relatórios |
| **Garçom/Atendente** | Staff de salão | Ver pedidos das mesas, confirmar, marcar como servido |
| **Cozinheiro/Cozinha** | Staff de cozinha | Ver pedidos para preparo, marcar como "preparando/pronto" |

---

## 3. Funcionalidades - MVP (V1)

### 3.1 Área Pública (Cliente)

#### 3.1.1 Visualização do Cardápio
- **Categorias**: Lista de categorias (Entradas, Pratos Principais, Bebidas, Sobremesas, etc.)
- **Itens**: Nome, descrição, preço, foto, tags de alérgenos/dieta
- **Modificadores**: Opções obrigatórias/opcionais (tamanho, ponto da carne, adicionais, remoções)
- **Multi-idioma**: Português (padrão) + Inglês
- **Busca/Filtro**: Por nome, categoria, tags dietéticas
- **Disponibilidade**: Itens indisponíveis ocultos ou marcados

#### 3.1.2 QR Code por Mesa
- Geração de QR Code único por mesa/número
- URL: `https://cardapio.restaurante.com/mesa/{token}`
- Identificação automática da mesa no pedido

#### 3.1.3 Carrinho e Pedido
- Adicionar/remover itens com modificadores
- Observações livres por item ("Sem cebola", "Bem passado")
- Resumo do pedido com subtotal
- Envio do pedido (sem pagamento) → Status: "Pendente"
- Confirmação visual: "Pedido enviado para a cozinha"

#### 3.1.4 Acompanhamento de Status (Tempo Real)
- WebSocket / Polling para atualizações
- Estados: `Pendente` → `Confirmado` → `Preparando` → `Pronto` → `Entregue`
- Notificação visual/toast quando status muda

---

### 3.2 Área Administrativa (Autenticada)

#### 3.2.1 Autenticação
- Login com email/senha somente no admin
- Registro de conta (apenas primeiro admin ou convite)
- Recuperação de senha
- Sessão persistente ("Lembrar-me")

#### 3.2.2 Gestão de Cardápio
- **Categorias**: CRUD (nome, descrição, ordem, ícone, ativo/inativo)
- **Itens**: CRUD (nome, descrição, preço, categoria, foto, ativo/inativo, destaque)
- **Modificadores**: Grupos de opções por item (ex: "Tamanho: P/M/G", "Adicionais: Bacon, Queijo")
- **Tags Alérgenos/Dieta**: Sistema de tags (Vegetariano, Vegano, Sem Glúten, Contém Nozes, etc.)
- **Traduções**: Campos traduzíveis para PT/EN

#### 3.2.3 Gestão de Mesas
- CRUD de mesas (número, nome, capacidade, QR Code)
- Regenerar QR Code
- Status da mesa: Livre, Ocupada, Aguardando Pagamento

#### 3.2.4 Gestão de Pedidos
- Dashboard tempo real: Lista de pedidos por status
- Filtros: Por mesa, status, período
- Ações: Confirmar, Iniciar Preparo, Marcar Pronto, Entregar, Cancelar
- Histórico completo de pedidos

#### 3.2.5 Relatórios Básicos
- Vendas por período
- Itens mais vendidos
- Ticket médio
- Tempo médio de preparo

---

## 4. Requisitos Não-Funcionais

| Requisito | Especificação |
|-----------|---------------|
| **Performance** | Carregamento inicial < 2s; Time to Interactive < 3s |
| **Disponibilidade** | 99.9% uptime em horário comercial |
| **Segurança** | HTTPS obrigatório; Sanitização de inputs; Rate limiting em APIs públicas |
| **Escalabilidade** | Suportar 100 mesas simultâneas, 500 pedidos/hora |
| **Acessibilidade** | WCAG 2.1 AA; Contraste adequado; Navegação por teclado; Screen readers |
| **Plataforma** | Android; interface adaptável a telefones e tablets, incluindo tablet horizontal para cozinha |
| **Offline** | Comportamento offline e envio posterior de pedidos precisam ser definidos; não assumir Service Worker nem fila local |

---

## 5. Fora do Escopo (V1)

- ❌ Pagamento online (PIX, cartão, carteiras digitais)
- ❌ Delivery/ifood/rappi integration
- ❌ Programa de fidelidade/pontos
- ❌ Gestão de estoque/ingredientes
- ❌ Agendamento de reservas
- ❌ Multi-restaurante (SaaS)
- ❌ Aplicativo iOS
- ❌ Integração com PDV/fiscal (NFC-e, SAT)

---

## 6. Métricas de Sucesso (KPIs)

| Métrica | Target V1 |
|---------|-----------|
| Taxa de adoção (clientes que usam QR vs cardápio físico) | > 60% |
| Tempo médio pedido → cozinha | < 30 segundos |
| Erros de pedido (item errado, faltando) | < 2% |
| Satisfação do cliente (NPS) | > 40 |
| Uptime em horário de pico | 99.9% |

---

## 7. Roadmap Pós-V1

| Fase | Funcionalidades |
|------|-----------------|
| **V1.1** | Pagamento na mesa (QR Code PIX), impressão automática na cozinha |
| **V1.2** | Gestão de ingredientes/estoque, alertas de baixo estoque, recuperação administrativa de produtos removidos |
| **V2.0** | Multi-restaurante, white-label, API para integrações |
| **V2.1** | App iOS e modo offline completo |

---

## 8. Riscos e Mitigações

| Risco | Probabilidade | Impacto | Mitigação |
|-------|---------------|---------|-----------|
| QR Code não lê / câmera ruim | Média | Alto | Fallback: URL curta + código numérico manual |
| Internet cai no restaurante | Baixa | Crítico | Definir comportamento offline e recuperação; conexão alternativa no restaurante |
| Imagens pesadas lentas no 3G | Média | Médio | WebP, lazy loading, CDN, thumbnails |
| Staff não adota sistema | Média | Alto | Treinamento, UX simples, suporte dedicado primeira semana |

---

## 9. Aprovação

| Papel | Nome | Assinatura | Data |
|-------|------|------------|------|
| Product Owner | | | |
| Tech Lead | | | |
| Designer | | | |
