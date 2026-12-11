# Arquitetura

## Visão geral

Este repositório contém apenas o aplicativo Android do Cardápio Digital, feito com Flutter/Dart. O app atende os fluxos públicos de cliente e os fluxos autenticados de administração, salão/garçom e cozinha. Ele consome a API REST já pronta; os contratos de integração estão em `spec.md`.

```text
┌─────────────────────────┐       HTTPS / JSON       ┌──────────────────────┐
│ App Android             │ ───────────────────────▶ │ API REST pronta      │
│ Flutter + Dart          │                           │ contratos em spec.md │
│ Cliente / Admin / KDS   │ ◀─────────────────────── │ contratos em spec.md │
└─────────────────────────┘                           └──────────────────────┘
```

## Stack confirmada

| Área | Escolha documentada |
|---|---|
| Aplicativo | Flutter, Dart, Android |
| UI | `material_ui` |
| Estado | Riverpod via `flutter_riverpod` |
| Navegação | GoRouter |
| HTTP | Dio |
| Modelos imutáveis e geração | Freezed, `freezed_annotation`, `json_serializable` e `build_runner` |
| Segredos de sessão | Flutter Secure Storage |
| Lints | `flutter_lints` |

Permanecem em aberto: estratégia de atualização em tempo real e biblioteca de impressão. Novas dependências para outras áreas também dependem de autorização.

## Limite entre app e API

- O app apresenta os fluxos e envia comandos à API pronta, que define validação, permissões e transições de pedido.
- Os contratos existentes estão em [`spec.md`](spec.md) e a autenticação detalhada em [`FRONTEND_AUTH.md`](FRONTEND_AUTH.md).
- IDs, nomes de campos, status, unidades monetárias e códigos de erro devem seguir o contrato da API.
- A URL base deve ser configurável por ambiente quando a integração for implementada. Segredos não devem ser embutidos no app.
- A API exige `Origin` permitido em refresh e logout. O cliente Android deve atender esse contrato junto com o cookie HttpOnly; veja `FRONTEND_AUTH.md`.

## Organização Flutter

O núcleo em `lib/core` contém configuração de ambiente, modelos Freezed/JSON, repositórios, cliente Dio, credenciais, sessão Riverpod e GoRouter. `lib/main.dart` inicializa o app e mostra erros de configuração. As rotas públicas e autenticadas estão registradas; suas telas de negócio serão implementadas nas tarefas seguintes. Mantenha widgets de apresentação separados de acesso à API e regras de domínio.

## Fluxos de integração

### Cardápio e QR de mesa

1. Ler/receber o token da mesa a partir do QR.
2. Resolver o token em `GET /tables/resolve/{token}`.
3. Exibir identificação e carregar categorias/produtos segundo `spec.md`.
4. Permitir montar o pedido e refletir no app respostas de indisponibilidade ou falhas de rede.

### Sessão de mesa e pedidos

O app deve seguir os endpoints de sessão compartilhada, participação, itens, confirmação e criação de pedidos descritos em `spec.md`. A API pronta controla a revisão da sessão e a criação consistente do pedido. A estratégia de atualização periódica ou tempo real no Android segue em aberto.

### Administração, salão e cozinha

Usar Bearer access token nos endpoints protegidos e aplicar os papéis retornados pela API apenas para apresentar a navegação adequada. A API pronta é a autoridade para autorização. A tela de cozinha consulta as filas e transições disponíveis; não inferir ou criar transições localmente.

## Requisitos do Android

- Atender telefones e tablets Android, orientação relevante para o KDS e diferentes escalas de fonte.
- Tratar ciclo de vida, retomada do app, conectividade, carregamento, estados vazios e erros recuperáveis.
- Guardar tokens/segredos de sessão com Flutter Secure Storage; nunca persistir senhas em texto claro.
- QR, notificações, impressão térmica, funcionamento offline e distribuição do app são decisões de implementação ainda abertas.

## Qualidade

- `flutter_lints` e `flutter analyze` para análise estática.
- `flutter_test` + `mocktail` para testes unitários e de widgets.
- `http_mock_adapter` para simular HTTP através do adapter Dio.
- `integration_test` para testes E2E em app Android.
- Alchemist para testes de regressão visual (golden tests).
- Testar contratos de integração com a API sem substituir a API como autoridade de negócio.
- Verificar interfaces de cliente e operação em aparelhos/tamanhos representativos.

## Documentos relacionados

- [`PRD.md`](PRD.md): escopo e requisitos de produto.
- [`DESIGN.md`](DESIGN.md): fluxos e decisões de UX.
- [`TASKS.md`](TASKS.md): backlog do app Flutter Android.
- [`RULES.md`](RULES.md): padrões de implementação.
