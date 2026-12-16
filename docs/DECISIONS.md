# Decisões técnicas

Registro das decisões tomadas onde a especificação permitia mais de uma opção.

## Projeto existente

O diretório de trabalho já continha um projeto Flutter criado com o nome `washhome_flutter`
(incluindo pastas Android/iOS). Para evitar dois projetos concorrentes, a aplicação foi
implementada nesse projeto raiz em vez de criar uma pasta aninhada `wash_home`.
O nome exibido (`appName`) e a identidade visual seguem a especificação.

## Gerenciamento de estado

Riverpod 3 é usado com `Notifier`/`NotifierProvider` escritos manualmente. O pacote
`riverpod_annotation` está incluído para permitir a migração futura para código gerado,
mas os providers manuais reduzem a dependência de `build_runner` na lógica de estado.

## Modelos

`freezed` + `json_serializable` são usados nos modelos de domínio, conforme a especificação.
Os arquivos `.freezed.dart`/`.g.dart` são gerados por `dart run build_runner build`.

## Dados

Os repositórios são expostos via providers Riverpod e implementados sobre a API Go.
Preferências e sessão são persistidas em `shared_preferences`; os tokens vão em
`flutter_secure_storage`. O catálogo de serviços vem de `GET /catalog`.

## Localização

`flutter_localizations` + `intl` com `flutter gen-l10n` e ARB pt-BR como idioma base.
Textos de telas muito específicas permanecem em português diretamente no widget,
mas a infraestrutura para novos idiomas já existe (`lib/l10n`).

## Mapa

`flutter_map` com OpenStreetMap. Em ambientes sem rede, o mapa apresenta fundo neutro;
a lógica de escolha de ponto e simulação do lavador não depende do carregamento dos tiles.

## Booking e sucesso

O fluxo mantém um único `BookingController` com o estado dos 5 passos. A confirmação
cria o pedido pela API, invalida a stream de pedidos e navega para
`/booking/success/:orderId`. A tela de sucesso usa animações implícitas do próprio
Flutter (sem dependência extra) e redireciona automaticamente para o tracking após
alguns segundos, mantendo botões explícitos para os casos em que o usuário queira
pular essa espera.

## Tracking e pedidos

`liveOrderProvider` combina a consulta inicial com a stream do repositório para que
o status exibido acompanhe a simulação de evolução do mock. O mapa de acompanhamento
usa um marcador para o endereço e outro para a posição simulada do lavador.
A avaliação fica em um bottom sheet reutilizável e o botão "Repetir pedido" pré-preenche
o `BookingController` com os dados do pedido anterior via `GoRouter` `extra`.

## Ícones Phosphor

O pacote original `phosphor_flutter` 2.1.0 não compila com Flutter 3.50 porque estende
`IconData`, que passou a ser `final`. A aplicação foi migrada para `phosphoricons_flutter`,
que mantém os mesmos nomes de ícones em getters (`PhosphorIcons.car`, por exemplo) e é
compatível com Dart 3.x. A mudança foi necessária para que `flutter test` compilasse a
suíte de widget tests.

## Redirecionamento do splash

O `RouterRefresh` do go_router passou a escutar também `splashControllerProvider`. Antes,
ele reagia apenas a auth e onboarding; no Chrome esses providers podiam resolver antes do
timer de 1,8 s do splash e o redirect nunca era reavaliado, deixando o app preso na tela
inicial. Agora qualquer mudança no estado do splash notifica o roteador.

## Integração com washhome_go

Foi adicionada uma camada `ApiClient` baseada em Dio (`lib/core/network`) e repositórios `api_*` por feature.
A URL vem de `API_BASE_URL` no `.env`, lido com `flutter_dotenv` (padrão `http://localhost:8080/api/v1`). Os
repositórios mock foram removidos: o app fala só com a API Go (`/api/v1`, envelope `{data: ...}`),
como o web, para não manter duas versões de cada regra.
Tokens de acesso/refresh ficam no `flutter_secure_storage`; o client tenta refresh automático em 401.

## Carro 3D na etapa de serviços

O carro é o mesmo do site (Three.js), mostrado em uma WebView (`ServiceCarViewer`), para não manter
dois modelos. A página `assets/service_car/viewer.html` é gerada: não edite. Para atualizar, rode
`npm run build:flutter` no `washhome_react`. É só um carro por tela, fixo fora da área que rola, porque
ele captura os arrastes. Na web, no desktop ou se a página falhar, ele some e os cards seguem normais.

## Tela temporária removida

A rota `/design-system` e o arquivo `design_system_page.dart` foram removidos ao final,
conforme solicitado no plano de execução. Os componentes continuam disponíveis em
`lib/core/widgets` e são usados pelas telas reais.
