# Tarefas do aplicativo Android

## Projeto

Este backlog cobre somente o app Flutter Android. A API pronta é consumida conforme os contratos de [`spec.md`](spec.md). Subtarefas descrevem entregas visíveis e podem ser concluídas de forma independente quando fizer sentido.

## 1. Fundação Flutter

- [x] **T0.1** Criar scaffold Flutter Android
  - [x] Criar projeto Flutter com suporte Android
  - [x] Manter estrutura inicial para os demais alvos gerados pelo Flutter
  - [x] Substituir a tela de exemplo pelo shell inicial do Cardápio Digital e definir o rótulo Android
  - [x] Cobrir a abertura do app com teste de widget e validar análise estática e build do APK de debug
- [x] **T0.2** Definir stack: Riverpod, GoRouter, Dio, Freezed, Flutter Secure Storage
  - [x] Registrar bibliotecas e responsabilidades na arquitetura
  - [x] Registrar regras para integração, segurança e estrutura de código
- [x] **T0.3** Adicionar code generation Freezed/JSON com `build_runner`
  - [x] Configurar dependências de geração e anotações
  - [x] Documentar comando de geração e política para arquivos gerados
- [x] **T0.4** Definir stack de testes: `flutter_test`, Mocktail, HTTP Mock Adapter, `integration_test` e Alchemist
  - [x] Declarar dependências de teste escolhidas
  - [x] Documentar quando usar cada tipo de teste
- [x] **T0.5** Configurar URL da API por ambiente
  - [x] Definir configuração para desenvolvimento, homologação e produção
  - [x] Injetar a URL base sem embutir endereços privados ou segredos
  - [x] Validar configuração ausente ou inválida com erro compreensível
- [x] **T0.6** Validar autenticação Android com o contrato existente de refresh cookie e header `Origin`
  - [x] Implementar login administrativo e leitura do papel retornado
  - [x] Configurar Dio para access token Bearer e retenção do cookie HttpOnly
  - [x] Enviar `Origin` permitido em refresh e logout conforme configuração
  - [x] Tratar rotação de refresh, sessão expirada e retorno ao login
  - [x] Cobrir login, refresh, logout e falhas de sessão com testes HTTP
- [x] **T0.7** Estruturar navegação das áreas com GoRouter
  - [x] Definir rotas públicas de QR, cardápio, sessão de mesa e acompanhamento
  - [x] Definir rotas autenticadas para administração, salão e cozinha
  - [x] Implementar redirecionamentos de sessão e saída para login
  - [x] Tratar links inválidos e rotas desconhecidas
- [x] **T0.8** Implementar estado e injeção com Riverpod
  - [x] Definir providers para configuração, cliente HTTP, repositórios e sessão
  - [x] Definir convenção para estados de carregamento, sucesso, vazio e erro
  - [x] Ligar dependências de tela aos providers sem chamadas de rede em `build`
- [x] **T0.9** Implementar cliente Dio e modelos Freezed/JSON dos contratos consumidos
  - [x] Centralizar base URL, timeouts, headers e interceptors
  - [x] Mapear erros de rede e respostas HTTP para erros de domínio apresentáveis
  - [x] Criar modelos para cardápio, mesas, sessões, pedidos, autenticação e filas
  - [x] Gerar código Freezed/JSON e cobrir serialização dos contratos usados
- [x] **T0.10** Integrar Flutter Secure Storage para tokens/segredos de sessão, sem persistir senhas
  - [x] Persistir somente credenciais de sessão necessárias e seus metadados
  - [x] Implementar leitura, atualização e remoção no logout/expiração
  - [x] Manter token de acompanhamento e credencial de participante separados da sessão administrativa
  - [x] Validar recuperação de sessão após reinício sem armazenar senha

## 2. Cardápio e pedidos do cliente

- [ ] **T1.1** Ler token do QR da mesa e resolver a mesa pela API
  - [ ] Receber token por link `/mesa/{token}` e encaminhá-lo à tela do fluxo
  - [ ] Consultar resolução da mesa antes de carregar o cardápio
  - [ ] Exibir identificação retornada pela API e manter a mesa selecionada
  - [ ] Tratar token inválido/inativo, falha de rede e tentativa de novamente
- [ ] **T1.2** Carregar categorias e produtos, com estados de carregamento, erro, vazio e indisponibilidade
  - [ ] Buscar categorias e produtos públicos após resolver a mesa
  - [ ] Exibir categorias e produtos disponíveis conforme os dados recebidos
  - [ ] Implementar navegação por categorias e atualização do conteúdo
  - [ ] Exibir estados de carregamento, erro recuperável e cardápio vazio
  - [ ] Não apresentar campos que o contrato atual não fornece, como imagem e alérgenos
- [ ] **T1.3** Implementar busca, detalhe de produto, modificadores e observações conforme os dados disponíveis
  - [ ] Buscar produtos por nome e permitir filtrar pela categoria carregada
  - [ ] Exibir detalhe com nome, descrição e preço formatado a partir do valor da API
  - [ ] Restringir opções de detalhe e personalização aos campos realmente fornecidos pelo contrato
  - [ ] Não oferecer modificadores ou observações por item até que o contrato da API os suporte
- [ ] **T1.4** Implementar sessão compartilhada da mesa: entrada pelo nome, participantes e itens por participante
  - [ ] Solicitar e validar nome do participante na interface
  - [ ] Criar ou retomar a participação na sessão compartilhada da mesa
  - [ ] Armazenar a credencial de participante com segurança e enviá-la no header exigido
  - [ ] Exibir participantes, itens atribuídos e total compartilhado
  - [ ] Permitir adicionar, alterar quantidade e remover itens do próprio participante
  - [ ] Permitir sair da sessão e refletir a remoção dos itens próprios
  - [ ] Atualizar sessão periodicamente e tratar mudanças de revisão/confirmação
- [ ] **T1.5** Implementar confirmação da revisão atual e envio do pedido conforme o contrato da API
  - [ ] Apresentar revisão completa do pedido compartilhado antes de confirmar
  - [ ] Exibir valor e itens por participante, além do total compartilhado
  - [ ] Enviar confirmação vinculada à revisão atual e informar confirmações pendentes
  - [ ] Exibir o pedido criado quando a última confirmação concluir o checkout
  - [ ] Evitar confirmação de sessão vazia e permitir revisar após alteração da revisão
- [ ] **T1.6** Exibir status e erros de pedido; manter no app as informações necessárias para acompanhamento
  - [ ] Guardar ID e token de acompanhamento retornados ao criar pedido
  - [ ] Consultar acompanhamento enviando token somente no header
  - [ ] Exibir status, itens e totais usando snapshots em centavos retornados pela API
  - [ ] Tratar token inválido, pedido não encontrado, erro de rede e dados históricos nulos
  - [ ] Disponibilizar nova tentativa e atualização do status durante o ciclo de vida do app
- [ ] **T1.7** Tratar indisponibilidade de produtos durante a revisão e criação do pedido
  - [ ] Interpretar resposta `409` e identificar produtos indisponíveis pelo campo retornado
  - [ ] Sinalizar os itens afetados e permitir removê-los ou substituí-los no carrinho/sessão
  - [ ] Recalcular a apresentação do total com base nos dados atuais da sessão

## 3. Administração do cardápio

- [ ] **T2.1** Implementar telas de listagem, criação e edição de categorias
  - [ ] Listar categorias existentes para usuários autorizados
  - [ ] Criar categoria com campos aceitos pela API
  - [ ] Editar categoria existente e refletir o resultado da API na lista
  - [ ] Validar campos no formulário e apresentar erros retornados pela API
- [ ] **T2.2** Implementar telas de listagem, criação e edição de produtos
  - [ ] Listar produtos administrativos com categoria, preço e disponibilidade
  - [ ] Criar produto com campos aceitos pela API e preço tratado em centavos
  - [ ] Editar dados do produto e exibir validações do servidor
  - [ ] Formatar preços em BRL para exibição sem usar `double` em cálculos
- [ ] **T2.3** Implementar disponibilidade e remoção lógica conforme endpoints existentes
  - [ ] Alterar disponibilidade e atualizar o estado visual após resposta da API
  - [ ] Remover logicamente categoria/produto conforme operação disponível
  - [ ] Confirmar ações destrutivas na interface e tratar conflitos/erros
- [ ] **T2.4** Tratar validações, upload/imagens disponíveis e erros da API
  - [ ] Mapear erros de validação por campo para mensagens próximas aos controles
  - [ ] Tratar permissões insuficientes, perda de conexão e falhas de servidor
  - [ ] Integrar upload ou seleção de imagem somente se houver endpoint suportado
  - [ ] Exibir imagens somente quando os dados necessários forem fornecidos pela API

## 4. Mesas, salão, garçom e cozinha

- [ ] **T3.1** Implementar gestão de mesas e operações disponíveis para OWNER/MANAGER
  - [ ] Listar mesas com rótulo e estado ativo
  - [ ] Criar mesa e apresentar o link de menu/QR retornado pela API
  - [ ] Desativar mesa e rotacionar credencial QR por ação explícita
  - [ ] Exibir/compartilhar o link QR sem expor token em listas públicas ou logs
- [ ] **T3.2** Implementar visão do salão e operações de mesa suportadas pela API
  - [ ] Apresentar pedidos e informações de mesa/participantes disponíveis no contrato
  - [ ] Organizar visão por status e mesa quando os dados retornados permitirem
  - [ ] Exibir detalhes e snapshots dos itens sem recalcular valores históricos
- [ ] **T3.3** Implementar fila do garçom, aprovação e transições autorizadas
  - [ ] Carregar fila de pedidos pendentes conforme o papel autenticado
  - [ ] Exibir detalhe, mesa, participantes, itens, quantidades e observações disponíveis
  - [ ] Enviar transição para `SENT_TO_KITCHEN` e atualizar fila após sucesso
  - [ ] Permitir entrega de pedidos `READY` e cancelamento apenas nas transições permitidas
  - [ ] Apresentar erros de autorização, conflito de status e pedido fora da fila
- [ ] **T3.4** Implementar KDS para cozinha, com pedidos em preparo/prontos
  - [ ] Carregar fila `SENT_TO_KITCHEN` e `PREPARING` conforme papel
  - [ ] Exibir pedidos em cartões legíveis para tablet e orientação horizontal
  - [ ] Enviar transição para `PREPARING` e depois `READY`
  - [ ] Atualizar/retirar pedidos da fila após transições e tratar conflitos
- [ ] **T3.5** Implementar navegação por papel; a API continua autoridade de autorização
  - [ ] Direcionar usuário após login conforme papel retornado pela API
  - [ ] Exibir somente áreas pertinentes a OWNER, MANAGER, WAITER e KITCHEN
  - [ ] Tratar resposta `403`/`404` sem assumir autorização local
  - [ ] Encerrar sessão e redirecionar ao login após expiração
- [ ] **T3.6** Definir atualização periódica e tratar ciclo de vida/conectividade do app
  - [ ] Definir intervalo de atualização para sessão de mesa e filas operacionais
  - [ ] Pausar/reiniciar consultas conforme app em segundo plano ou retomado
  - [ ] Evitar consultas sobrepostas e interromper atualizações ao sair da tela
  - [ ] Informar conexão indisponível e permitir atualização manual
- [ ] **T3.7** Avaliar QR, impressão térmica e notificações nativas para Android
  - [ ] Definir fluxo de exibição e compartilhamento de QR para mesas
  - [ ] Delimitar requisitos de impressora térmica antes de escolher integração
  - [ ] Definir necessidade e eventos de notificação no app
  - [ ] Registrar decisões e dependências antes de implementar recursos nativos

## 5. Qualidade e entrega Android

- [ ] **T4.1** Testes unitários e de widgets com `flutter_test` + `mocktail`
  - [ ] Testar formatação monetária, validações e mapeamento de estados/erros
  - [ ] Testar providers/repositórios com doubles Mocktail
  - [ ] Testar widgets de carregamento, vazio, erro, conteúdo e ações principais
- [ ] **T4.2** Testes HTTP via Dio com `http_mock_adapter`
  - [ ] Cobrir rotas, headers, query params e corpos de requisição consumidos
  - [ ] Validar parsing das respostas e dos erros documentados
  - [ ] Cobrir Bearer, refresh cookie e `Origin` sem usar API real
- [ ] **T4.3** Testes E2E com `integration_test`
  - [ ] Cobrir entrada por QR, resolução e navegação do cardápio
  - [ ] Cobrir participação, edição de itens e confirmação de sessão compartilhada
  - [ ] Cobrir login e fluxos principais de garçom/cozinha
  - [ ] Definir ambiente e dados controlados para execução E2E
- [ ] **T4.4** Testes de regressão visual com Alchemist
  - [ ] Selecionar telas e estados críticos do cliente e da operação
  - [ ] Gerar goldens para tamanhos representativos de celular e tablet
  - [ ] Revisar e atualizar goldens intencionalmente quando o design mudar
- [ ] **T4.5** Ajustar interfaces para telefones/tablets, acessibilidade e estados de conectividade
  - [ ] Verificar layouts em larguras, orientações e escalas de fonte representativas
  - [ ] Validar contraste, semântica, leitor de tela e alvos de toque
  - [ ] Revisar estados offline, carregamento, vazio, erro e tentativa novamente
  - [ ] Conferir segurança de áreas do sistema e comportamento ao retomar o app
- [ ] **T4.6** Preparar build, assinatura e distribuição do app Android
  - [ ] Definir variantes/configurações de build por ambiente
  - [ ] Configurar assinatura sem incluir chaves ou segredos no repositório
  - [ ] Gerar e revisar artefato de distribuição e instruções de instalação
- [ ] **T4.7** Documentar configuração e operação do app
  - [ ] Documentar pré-requisitos, configuração local e execução
  - [ ] Documentar geração de código, análise e comandos de teste
  - [ ] Documentar configuração de URL/Origin por ambiente e fluxo de release
  - [ ] Atualizar arquitetura e decisões abertas quando forem resolvidas
