import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/auth_controller.dart';
import '../../core/domain/entities/order.dart';
import '../../core/domain/entities/user.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/booking/presentation/pages/booking_page.dart';
import '../../features/booking/presentation/pages/booking_success_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/addresses/presentation/pages/addresses_page.dart';
import '../../features/addresses/presentation/pages/address_form_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/home/presentation/widgets/main_shell.dart';
import '../../features/orders/presentation/pages/order_detail_page.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/services/presentation/pages/services_page.dart';
import '../../features/vehicles/presentation/pages/vehicles_page.dart';
import '../../features/vehicles/presentation/pages/vehicle_form_page.dart';
import '../../features/onboarding/presentation/onboarding_controller.dart';
import '../../features/onboarding/presentation/onboarding_page.dart';
import '../../features/profile/presentation/pages/info_page.dart';
import '../../features/profile/presentation/pages/profile_edit_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/splash/presentation/splash_controller.dart';
import '../../features/splash/presentation/splash_page.dart';
import '../../features/tracking/presentation/pages/tracking_page.dart';
import '../../features/detail/detail_shop_page.dart';
import '../../features/store/presentation/pages/cart_page.dart';
import '../../features/store/presentation/pages/checkout_page.dart';
import '../../features/store/presentation/pages/product_page.dart';
import '../../features/store/presentation/pages/store_order_page.dart';
import '../../features/store/presentation/pages/store_orders_page.dart';
import '../../features/store/presentation/pages/store_page.dart';
import '../../features/washer/presentation/pages/goals_page.dart';
import '../../features/washer/presentation/pages/wallet_page.dart';
import '../../features/washer/presentation/pages/washer_home_page.dart';
import '../../features/tutorial/tutorial.dart';
import '../../features/washer/presentation/pages/washer_job_page.dart';
import '../features/feature_flags.dart';
import '../widgets/placeholder_page.dart';

/// Notifies GoRouter when auth/onboarding state changes.
class RouterRefresh extends ChangeNotifier {
  RouterRefresh(this._ref) {
    // Only what redirect() reads: a profile edit (name, photo) must not
    // re-run routing, or it races with the page closing itself.
    _authSub = _ref.listen(
      authControllerProvider.select((a) => (a.isLoading, a.value?.id, a.value?.isWasher)),
      (_, _) => notifyListeners(),
    );
    _onboardingSub =
        _ref.listen(onboardingControllerProvider, (_, _) => notifyListeners());
    _splashSub =
        _ref.listen(splashControllerProvider, (_, _) => notifyListeners());
    _featuresSub =
        _ref.listen(featureFlagsProvider.select((f) => f.value), (_, _) => notifyListeners());
  }

  final Ref _ref;
  ProviderSubscription<dynamic>? _authSub;
  ProviderSubscription<dynamic>? _onboardingSub;
  ProviderSubscription<dynamic>? _splashSub;
  ProviderSubscription<dynamic>? _featuresSub;

  @override
  void dispose() {
    _authSub?.close();
    _onboardingSub?.close();
    _splashSub?.close();
    _featuresSub?.close();
    super.dispose();
  }
}

final routerRefreshProvider = Provider<RouterRefresh>((ref) => RouterRefresh(ref));

final appRouterProvider = Provider<GoRouter>((ref) {
  final refresh = ref.read(routerRefreshProvider);

  String? redirect(BuildContext context, GoRouterState state) {
    final location = state.matchedLocation;
    final splashReady = ref.read(splashControllerProvider);
    final onboarding = ref.read(onboardingControllerProvider);
    final auth = ref.read(authControllerProvider);
    String home() => auth.value?.isWasher == true ? '/washer' : '/home';

    if (location == '/splash') {
      if (!splashReady || onboarding.isLoading || auth.isLoading) return null;
      if (onboarding.value != true) return '/onboarding';
      return auth.value == null ? '/auth/login' : home();
    }

    if (onboarding.isLoading || auth.isLoading) return '/splash';
    if (onboarding.value != true) {
      return location == '/onboarding' ? null : '/onboarding';
    }
    if (location == '/onboarding') {
      return auth.value == null ? '/auth/login' : home();
    }

    final isAuthRoute = location.startsWith('/auth');
    final switchedOff = featureRedirect(
      location,
      (f) => ref.read(featureOnProvider(f)),
      auth.value == null ? '/auth/login' : home(),
    );
    if (switchedOff != null) return switchedOff;
    if (auth.value == null) return isAuthRoute ? null : '/auth/login';
    if (isAuthRoute) return home();
    // Washers only see their area and the profile; customers never see it.
    final washerRoute = location.startsWith('/washer');
    // Washers also buy in the store, which needs a delivery address.
    final shared = ['/profile', '/info', '/store', '/addresses'].any(location.startsWith);
    if (auth.value!.isWasher) return washerRoute || shared ? null : '/washer';
    return washerRoute ? '/home' : null;
  }

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refresh,
    redirect: redirect,
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => const SplashPage()),
      GoRoute(path: '/onboarding', builder: (context, state) => const OnboardingPage()),
      GoRoute(path: '/auth/login', builder: (context, state) => const LoginPage()),
      GoRoute(path: '/auth/register', builder: (context, state) => const RegisterPage()),
      GoRoute(path: '/auth/forgot', builder: (context, state) => const ForgotPasswordPage()),
      GoRoute(
        path: '/orders/:orderId',
        builder: (context, state) => OrderDetailPage(
          orderId: state.pathParameters['orderId']!,
        ),
      ),
      GoRoute(
        path: '/profile/edit',
        builder: (context, state) => const ProfileEditPage(),
      ),
      GoRoute(
        path: '/info/:kind',
        builder: (context, state) {
          final kind = state.pathParameters['kind']!;
          return InfoPage(title: _infoTitle(kind), sections: _infoSections(kind));
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/orders',
                builder: (context, state) => const OrdersPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
          // Tabs shown by role in MainShell (MainShell.tabsFor).
          StatefulShellBranch(
            routes: [GoRoute(path: '/store', builder: (context, state) => const StorePage())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/washer', builder: (context, state) => const WasherHomePage())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/washer/wallet', builder: (context, state) => const WalletPage())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/washer/tutorials', builder: (context, state) => const TutorialsPage())],
          ),
        ],
      ),
      GoRoute(path: '/washer/goals', builder: (context, state) => const GoalsPage()),
      GoRoute(
        path: '/washer/jobs/:orderId',
        builder: (context, state) => WasherJobPage(orderId: state.pathParameters['orderId']!),
      ),
      GoRoute(
        path: '/store/products/:slug',
        builder: (context, state) => ProductPage(slug: state.pathParameters['slug']!),
      ),
      GoRoute(path: '/store/cart', builder: (context, state) => const CartPage()),
      GoRoute(path: '/store/checkout', builder: (context, state) => const CheckoutPage()),
      GoRoute(path: '/store/orders', builder: (context, state) => const StoreOrdersPage()),
      GoRoute(
        path: '/store/orders/:orderId',
        builder: (context, state) => StoreOrderPage(orderId: state.pathParameters['orderId']!),
      ),
      GoRoute(
        path: '/vehicles',
        builder: (context, state) => const VehiclesPage(),
      ),
      GoRoute(
        path: '/vehicles/new',
        builder: (context, state) => const VehicleFormPage(),
      ),
      GoRoute(
        path: '/vehicles/:id/edit',
        builder: (context, state) =>
            VehicleFormPage(vehicleId: state.pathParameters['id']),
      ),
      GoRoute(
        path: '/addresses',
        builder: (context, state) => const AddressesPage(),
      ),
      GoRoute(
        path: '/addresses/new',
        builder: (context, state) => AddressFormPage(
          addressId: state.uri.queryParameters['edit'],
          returnTo: state.uri.queryParameters['returnTo'],
        ),
      ),
      GoRoute(
        path: '/services',
        builder: (context, state) => const ServicesPage(),
      ),
      GoRoute(
        path: '/booking',
        builder: (context, state) => BookingPage(
          repeatOrder: state.extra is Order ? state.extra as Order : null,
          detail: state.uri.queryParameters['service'] == 'detail',
        ),
      ),
      GoRoute(
        path: '/booking/success/:orderId',
        builder: (context, state) => BookingSuccessPage(
          orderId: state.pathParameters['orderId']!,
        ),
      ),
      GoRoute(path: '/washer/shop', builder: (context, state) => const DetailShopPage()),
      GoRoute(
        path: '/tracking/:orderId',
        builder: (context, state) => TrackingPage(
          orderId: state.pathParameters['orderId']!,
        ),
      ),
    ],
    errorBuilder: (context, state) => PlaceholderPage(title: state.error?.toString() ?? 'Página não encontrada'),
  );
});

String _infoTitle(String kind) => switch (kind) {
      'payments' => 'Formas de pagamento',
      'terms' => 'Termos de uso',
      'privacy' => 'Política de privacidade',
      _ => 'Ajuda e suporte',
    };

List<InfoSection> _infoSections(String kind) => switch (kind) {
      'payments' => const [
          InfoSection(
            'Pix',
            'Pagamento instantâneo. Você recebe a confirmação na hora e pode pagar antecipadamente ou no atendimento.',
          ),
          InfoSection(
            'Cartão de crédito',
            'Cadastro visual para demonstração. Nenhuma integração real é feita nesta versão.',
          ),
          InfoSection(
            'Dinheiro / Pix na hora',
            'Combine o pagamento diretamente com o lavador ao final do atendimento.',
          ),
        ],
      'terms' => const [
          InfoSection(
            'Uso do aplicativo',
            'O Wash Home é uma demonstração de aplicativo de agendamento de lavagem automotiva. Os pedidos, pagamentos e lavadores são simulados.',
          ),
          InfoSection(
            'Responsabilidade',
            'Os dados exibidos são apenas para fins de demonstração e não representam um serviço real.',
          ),
        ],
      'privacy' => const [
          InfoSection(
            'Dados locais',
            'Sessão, preferências de tema e configurações são armazenadas apenas neste dispositivo.',
          ),
          InfoSection(
            'Compartilhamento',
            'Nesta versão não há envio de dados pessoais para servidores externos.',
          ),
        ],
      _ => const [
          InfoSection(
            'Como funciona',
            'Cadastre seu veículo e endereço, escolha o serviço, o horário e acompanhe o lavador pelo mapa.',
          ),
          InfoSection(
            'Precisa de ajuda?',
            'Esta é uma versão demonstrativa. Para suporte, use o botão de chat na tela de acompanhamento.',
          ),
        ],
    };
