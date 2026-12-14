# Wash Home (cliente Flutter)

Aplicativo cliente de lavagem automotiva sob demanda conforme `WASH_HOME_CLIENT_SPEC.md`.
O projeto roda em Android e iOS, usa Material 3, Riverpod 3, go_router e uma camada de
repositórios mock que pode ser substituída por uma API real sem alterar a UI.

## Requisitos

- Flutter stable (projeto validado com Flutter 3.50 / Dart 3.13)
- Xcode (somente para iOS/macOS)
- Android SDK (somente para Android)

## Instalação

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
```

> Os arquivos gerados (`*.freezed.dart`, `*.g.dart` e `lib/l10n/app_localizations*.dart`)
> já estão versionados neste workspace. Os comandos acima só são necessários após alterar
> modelos ou o ARB.

## Executando

```bash
flutter run
```

Credenciais de demonstração:

```text
E-mail: demo@washhome.com
Senha:  123456
```

Também é possível criar uma conta pelo fluxo de cadastro; os dados ficam apenas no dispositivo.

## Fluxos implementados

- Splash, onboarding e autenticação mock com sessão persistida.
- Home com navegação inferior (Início · Pedidos · Perfil), endereço selecionável,
  pedido ativo, serviços populares e atalhos.
- CRUD de veículos (placa antiga e Mercosul) e de endereços (CEP mock, geolocator e mapa).
- Catálogo de serviços com multiplicadores por tipo de veículo e adicionais.
- Booking em 5 etapas: veículo → serviço → endereço → data/horário → resumo e pagamento.
- Cupom `BEMVINDO10` (10% de desconto), Pix/cartão/dinheiro e tela de sucesso animada.
- Tracking com statuses simulados a cada ~10 s, posição do lavador a cada ~3 s,
  linha do tempo, chamada/chat visuais e cancelamento com confirmação.
- Histórico com abas Ativos · Concluídos · Cancelados, detalhe/recibo, repetir pedido
  e avaliação por estrelas com tags rápidas.
- Perfil com edição de dados e foto local, tema (Sistema/Claro/Escuro), notificações,
  ajuda, termos, privacidade e logout.

## Comandos úteis

```bash
flutter analyze       # análise estática
flutter test          # testes unitários e de widget
flutter build apk --release
flutter build ios --release
```

## Estrutura principal

```text
lib/
  core/                 theme, design system, storage, roteamento, providers e entidades
  features/
    auth/               login, cadastro e recuperação (mock)
    home/               home e bottom navigation
    vehicles/           CRUD de veículos
    addresses/          CRUD de endereços, CEP e mapa
    services/           catálogo e cálculo de preço
    booking/            fluxo de pedido, pagamento e sucesso
    orders/             histórico, detalhe, avaliação e streams
    tracking/           acompanhamento e cancelamento
    profile/            perfil, tema e preferências
  l10n/                 ARB e localizações geradas
assets/mock/            catálogo de serviços e imagens de demonstração
test/                   testes unitários e de widget
docs/DECISIONS.md       decisões técnicas
```

## Integração com API (washhome_go)

O app suporta o backend Go do repositório irmão `../washhome_go`.

1. Suba a API:

```bash
cd ../washhome_go
go run ./cmd/api
```

2. Rode o Flutter apontando para a API:

```bash
flutter run --dart-define=API_BASE_URL=http://localhost:8080/api/v1
```

Quando `API_BASE_URL` não é informado, o app usa os repositórios mock locais (modo demo).
Com a API ativa, auth/veículos/endereços/catálogo/cupom/pedidos/tracking passam a usar HTTP.

## Dados e integrações

No modo demo, pedidos, lavador, cupom, CEP e evolução de status vivem em memória durante a
execução do app. Sessão, tema e notificações são persistidos localmente.
As implementações reais ficam em `lib/features/*/data/api_*.dart` e são selecionadas em
`lib/core/providers.dart`.

O mapa usa OpenStreetMap via `flutter_map`. É necessária conexão para carregar os tiles;
a lógica do app continua funcionando sem eles.
