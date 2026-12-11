# Autenticação no app Android

## Contrato atual da API

O app usa `POST /auth/login` com `{ "email": string, "password": string }`. Sucesso retorna `accessToken`, `tokenType`, `expiresIn` e `role`, além de definir um refresh token em cookie HttpOnly. O access token é enviado como Bearer nas chamadas protegidas. O refresh token não deve ser lido nem copiado para armazenamento acessível ao app.

Access tokens duram 15 minutos. Refresh tokens rotacionam a cada uso, com sete dias de expiração por inatividade e 30 dias de limite absoluto. `POST /auth/refresh` renova a sessão; `POST /auth/logout` revoga a família do token e limpa o cookie. Os detalhes e respostas de erro estão em [`spec.md`](spec.md), na seção “Admin API separation”.

## Compatibilidade Android implementada

As chamadas `POST /auth/refresh` e `POST /auth/logout` exigem um header `Origin` permitido pela configuração da API. Em desenvolvimento e homologação, `AUTH_ORIGIN` pode ser omitido e a origem de `API_BASE_URL` será usada; informe `AUTH_ORIGIN` quando a API tiver outra origem permitida. Em produção, `AUTH_ORIGIN` é obrigatório.

O refresh token também é cookie HttpOnly. Dio usa `dio_cookie_manager` e `cookie_jar`, com dados do cookie persistidos através do Flutter Secure Storage. O app não copia o valor do refresh token para o estado de sessão nem armazena senha. O papel retornado no login é mantido pelo app quando o refresh retorna um novo access token sem papel.

## Sessão e navegação

- Guardar tokens/segredos de sessão com Flutter Secure Storage; manter o papel do usuário em estado de sessão Riverpod.
- Após login, encaminhar o usuário apenas para áreas permitidas para o papel retornado. A API continua sendo a autoridade de autorização.
- Ao receber `401`, renovar e repetir a chamada no máximo uma vez. Se a sessão não puder ser renovada, limpar estado em memória e retornar ao login.
- Ao iniciar o app com credenciais persistidas, tentar refresh antes de liberar rotas protegidas. Tratar expiração durante uso, falha de rede e logout explicitamente.
- Usar GoRouter para navegação autenticada e Riverpod para estado de sessão.

## Papéis

| Papel | Escopo funcional |
|---|---|
| `OWNER` | Administração e operação conforme permissões da API |
| `MANAGER` | Administração e operação conforme permissões da API |
| `WAITER` | Fluxos de salão/garçom permitidos pela API |
| `KITCHEN` | Fluxos de cozinha permitidos pela API |
| Ausente/desconhecido | Não mostrar áreas autenticadas; exigir resposta válida de login |

## Configuração

A URL base da API deve ser fornecida por ambiente; em produção, o valor `Origin` permitido também deve ser fornecido como `AUTH_ORIGIN`. Nenhum endpoint ou segredo de produção deve ser fixado em código.

Criação de conta, convite, recuperação de senha e opção “lembrar-me” não fazem parte do contrato atual.
