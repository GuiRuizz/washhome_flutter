# Wash Home (cliente Flutter)

Aplicativo cliente de lavagem automotiva sob demanda conforme `WASH_HOME_CLIENT_SPEC.md`.
O projeto roda em Android e iOS, usa Material 3, Riverpod 3, go_router e uma camada de
repositórios que fala com a API Go (`../washhome_go`).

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

- Splash, onboarding e autenticação pela API com sessão persistida.
- Home com navegação inferior (Início · Pedidos · Perfil), endereço selecionável,
  pedido ativo, serviços populares e atalhos.
- CRUD de veículos (placa antiga e Mercosul) e de endereços (CEP pela API, geolocator e mapa).
- Catálogo na moeda do país da lavagem. O app não calcula preço: mostra o que a API devolve
  (`/catalog?country=` e `/orders/quote`) e busca de novo ao voltar para o primeiro plano.
- Booking em 5 etapas: veículo → endereço → serviço → data/horário → resumo e pagamento.
- Cupom `BEMVINDO10` (10% de desconto), Pix (só em reais) ou cartão e tela de sucesso animada.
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
    auth/               login, cadastro e recuperação
    home/               home e bottom navigation
    vehicles/           CRUD de veículos
    addresses/          CRUD de endereços, CEP e mapa
    services/           catálogo, países e preços da API
    booking/            fluxo de pedido, pagamento e sucesso
    orders/             histórico, detalhe, avaliação e streams
    tracking/           acompanhamento e cancelamento
    profile/            perfil, tema e preferências
  l10n/                 ARB e localizações geradas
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

2. Copie `.env.example` para `.env` (fora do git), preencha `API_BASE_URL` e `GOOGLE_CLIENT_ID` e rode:

```bash
flutter run
```

O `.env` é lido pelo `flutter_dotenv` ao abrir o app, sem flags (vale também para `flutter build`). Ele é um
asset: sem o arquivo, o build falha. Depois de alterá-lo, pare o app e rode `flutter run` de novo.
Os valores vão dentro do app gerado: não coloque segredos nele. Sem `API_BASE_URL`, o app usa
`http://localhost:8080/api/v1`. No emulador Android use
`http://10.0.2.2:8080/api/v1`. Não há mais modo demo offline: para demonstrar, use as contas
de seed da API (`demo@washhome.com` / `123456`).

### Login com Google (clientes)

O botão só aparece com `GOOGLE_CLIENT_ID` no `.env` (client ID "Aplicativo da Web"), o mesmo
que o web usa em `VITE_GOOGLE_CLIENT_ID` e que precisa estar em `GOOGLE_CLIENT_IDS` da API.

- **Web**: autorize a origem do app (ex.: `http://localhost:3020`) no client ID.
- **Android**: crie também um client ID "Android" com o pacote e o SHA-1 da chave de assinatura;
  o app pede o token para o client web (`serverClientId`), então a API não muda.
- **iOS**: crie um client ID "iOS" e adicione `GIDClientID` e o URL scheme invertido no
  `ios/Runner/Info.plist` (veja o README do pacote `google_sign_in`).

## Dados e integrações

Todos os dados vêm da API. Sessão, tema e notificações são persistidos localmente.
As implementações ficam em `lib/features/*/data/api_*.dart` e são selecionadas em
`lib/core/providers.dart`.

O mapa usa OpenStreetMap via `flutter_map`. É necessária conexão para carregar os tiles;
a lógica do app continua funcionando sem eles.
