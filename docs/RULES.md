# RULES.md — Padrões do projeto

## Projeto

- Aplicativo nativo Android desenvolvido com Flutter e Dart.
- O aplicativo atende clientes, administração, garçons e cozinha.
- A API existente é consumida pelo app; este repositório documenta apenas a integração Flutter.
- Bibliotecas escolhidas: Riverpod (`flutter_riverpod`), GoRouter, Dio, Freezed e Flutter Secure Storage.
- Freezed usa `freezed_annotation`, `json_serializable` e `build_runner` para modelos JSON imutáveis.
- Não adicionar outras dependências sem autorização.

## 1. Princípios

- Siga os padrões já existentes no código e mantenha as mudanças focadas.
- Prefira widgets e APIs do Flutter SDK antes de adicionar uma dependência.
- Separe interface, estado de tela, regras de domínio e acesso à API; use Riverpod para estado/injeção, Dio para API e GoRouter para navegação.
- Trate valores monetários em centavos conforme o contrato da API; não use `double` para cálculos de dinheiro.
- Trate a API como autoridade para validação, disponibilidade, autenticação e autorização.
- Estados de pedido devem ter texto e ícone além da cor; ofereça alvos de toque adequados e suporte a leitores de tela.

## 2. Dart e Flutter

- Siga `analysis_options.yaml` e `flutter_lints`.
- Use `PascalCase` para tipos e widgets, `camelCase` para membros e `lowercase_with_underscores.dart` para arquivos.
- Use `const` quando possível e mantenha widgets pequenos quando isso melhorar leitura ou reutilização.
- Não coloque chamadas HTTP, persistência ou regras de negócio extensas dentro de `build`.
- Não escolha entre Material e Cupertino por plataforma: o alvo documentado é Android e a interface deve seguir o design aprovado.
- Layout deve acomodar diferentes tamanhos de tela Android, orientação e escala de fonte; não codifique dimensões de um único aparelho como requisito universal.
- Respeite áreas seguras, navegação do sistema, ciclo de vida do app e estados sem conexão/carregamento/erro/vazio.
- Persista tokens/segredos de sessão apenas com Flutter Secure Storage. Nunca persista senha em texto claro.

## 3. Integração com API

- Contratos, rotas, payloads, status e erros estão em [`spec.md`](spec.md); não os redefina na interface.
- Configure a URL base por ambiente quando a integração for implementada; não grave segredos ou URLs privadas no código.
- Envie o access token como Bearer nas chamadas protegidas. Siga o contrato atual de refresh com cookie HttpOnly e header `Origin` permitido, descrito em `FRONTEND_AUTH.md`.
- Converta falhas de rede e respostas de erro em estados compreensíveis e permita tentar novamente quando fizer sentido.
- Use Freezed e `json_serializable` para modelos imutáveis com conversão JSON gerada; não mantenha manualmente arquivos gerados.
- Centralize configurações Dio e mapeie `DioException` para estados de erro compreensíveis. Política de retry deve ser explícita por operação.
- A integração de refresh no Dio deve seguir o contrato atual da API, incluindo cookie HttpOnly e header `Origin` permitido.

## 4. Testes e qualidade

- Testes unitários e de widgets: `flutter_test` com `mocktail` para doubles/stubs.
- Testes HTTP: `http_mock_adapter` com Dio para simular request/response sem chamar a API real.
- Testes E2E no app Android: `integration_test`.
- Regressão visual (golden tests): Alchemist; atualizar goldens intencionalmente quando a interface mudar.
- Para gerar/atualizar goldens após revisar uma mudança visual, executar `flutter test --update-goldens`.
- Mantenha cada camada coberta com o tipo de teste adequado; não use mocks HTTP como substituto dos testes E2E.
- Antes de concluir mudanças de código, execute os testes e a análise estática aplicáveis; informe falhas sem ocultá-las.
- Mudanças visuais devem ser verificadas nos tamanhos de tela e estados relevantes.
- Alterações apenas documentais não exigem criar novos testes.

## 5. Segurança e mudanças

- Não inclua arquivos `.env`, credenciais, tokens ou dados reais de clientes.
- Não altere os contratos da API como parte de uma tarefa do app sem solicitação explícita.
- Não introduza bibliotecas em RC.
- Preserve extensões e estrutura existentes do projeto.

## 6. Decisões técnicas em aberto

- Atualização periódica versus canal em tempo real.
- Impressão de comandas e geração/compartilhamento de QR Code no Android.
- Política de operação offline e armazenamento local.

## 7. Geração de código

- Depois de criar/alterar modelos Freezed, gerar código com `dart run build_runner build --delete-conflicting-outputs`.
- Durante desenvolvimento, pode-se usar `dart run build_runner watch --delete-conflicting-outputs`.
- Commitar os arquivos gerados que o projeto mantiver sob controle de versão; não editar arquivos `.freezed.dart` ou `.g.dart` à mão.

## 8. Dependências de teste

- `flutter_test` e `integration_test` são dependências do Flutter SDK.
- `mocktail`, `http_mock_adapter` e `alchemist` são dependências de desenvolvimento declaradas no `pubspec.yaml`.
