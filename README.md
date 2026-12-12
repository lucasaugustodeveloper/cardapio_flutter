# Cardápio Digital — Flutter Android

Aplicativo Android do Cardápio Digital, desenvolvido em Flutter e Dart. O app contempla o cardápio e os pedidos do cliente, administração, operação do salão e cozinha. Ele consome a API já pronta; contratos e regras de integração estão em [`docs/spec.md`](docs/spec.md).

## Projeto

- Plataformas alvo: Android em celulares e tablets.
- Dependências de aplicação: Flutter SDK, `material_ui`, Riverpod (`flutter_riverpod`), GoRouter, Dio, Freezed (`freezed_annotation` e `json_annotation`) e Flutter Secure Storage.
- Modelos JSON imutáveis usam Freezed com `json_serializable`; geração via `dart run build_runner build --delete-conflicting-outputs`.
- Ferramentas de desenvolvimento: `build_runner`, `freezed`, `json_serializable`, `flutter_lints`, `mocktail`, `http_mock_adapter`, `integration_test` e `alchemist`.
- Para começar: `flutter pub get` e `flutter run` com as definições de ambiente abaixo.
- Qualidade: `flutter analyze`; unit/widget tests com `flutter_test` + `mocktail`; mocks HTTP do Dio com `http_mock_adapter`; E2E com `integration_test`; regressão visual com Alchemist.

## Configuração do app

`APP_ENV` assume `development` quando não é informado; defina-o explicitamente como `staging` ou `production` nos respectivos builds. `API_BASE_URL` é obrigatório e deve ser a origem da API, sem caminho. `AUTH_ORIGIN` é obrigatório em produção; em desenvolvimento e homologação, se omitido, usa a origem de `API_BASE_URL`. Informe-o explicitamente nesses ambientes se a API permitir outra origem. Em homologação e produção, ambas as URLs precisam usar HTTPS. Para acessar a API local na porta 3036 pelo emulador Android, encaminhe a porta com ADB antes de iniciar o app:

```sh
adb reverse tcp:3036 tcp:3036
flutter run --dart-define=APP_ENV=development --dart-define=API_BASE_URL=http://localhost:3036
```

O app informa a configuração ausente ou inválida na tela inicial. Não inclua credenciais nem URLs privadas no repositório. A sessão administrativa usa Bearer em memória e Flutter Secure Storage; o refresh cookie é gerenciado por `dio_cookie_manager`/`cookie_jar` com armazenamento seguro. O papel vem do login e é preservado no refresh. Tokens de acompanhamento e de participante ficam em chaves separadas.

O estado de tela usa `AsyncValue`: `loading` durante consulta, `data` para sucesso, `data` com coleção vazia para vazio e `error` para falha. As rotas das áreas ainda não implementadas mostram um estado provisório. Execute `dart run build_runner build`, `flutter test`, `flutter analyze` e `flutter build apk --debug` para validar mudanças.

## Documentação

- [`docs/PRD.md`](docs/PRD.md): escopo do produto.
- [`docs/DESIGN.md`](docs/DESIGN.md): fluxos, UX e tokens visuais.
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md): limites entre app Android e API.
- [`docs/TASKS.md`](docs/TASKS.md): backlog.
- [`docs/RULES.md`](docs/RULES.md): padrões de código.
- [`docs/FRONTEND_AUTH.md`](docs/FRONTEND_AUTH.md): autenticação Android e pendências de compatibilidade.

## Regras deste projeto

1. Execute testes e análise estática aplicáveis antes de concluir mudanças de código; informe falhas.
2. Mude apenas o necessário. Pergunte antes de refatorar fora do escopo.
3. Siga a estrutura e as bibliotecas escolhidas. Dependência nova só com autorização.
4. Arquivos de ambiente e credenciais nunca devem ser incluídos. Não altere configurações locais sem avisar.
5. Não altere o contrato da API como parte de uma tarefa do app sem solicitação explícita.
6. Não utilize bibliotecas em RC nem troque extensões dos arquivos existentes.
