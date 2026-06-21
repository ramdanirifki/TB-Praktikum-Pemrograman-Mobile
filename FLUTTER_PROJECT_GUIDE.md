# Flutter Project Guide — Educational Ticketing App

A modern Flutter mobile application for event ticket booking, built against the Educational Ticketing API.

---

## Table of Contents

- [Flutter Project Guide — Educational Ticketing App](#flutter-project-guide--educational-ticketing-app)
  - [Table of Contents](#table-of-contents)
  - [Development Phases](#development-phases)
    - [Phase 0: Environment Setup](#phase-0-environment-setup)
    - [Phase 1: Project Init \& Core Layer](#phase-1-project-init--core-layer)
    - [Phase 2: Auth Feature](#phase-2-auth-feature)
    - [Phase 3: Navigation \& Shell](#phase-3-navigation--shell)
    - [Phase 4: Catalogue (Home \& Event Detail)](#phase-4-catalogue-home--event-detail)
    - [Phase 5: Orders \& Payments](#phase-5-orders--payments)
    - [Phase 6: Tickets \& Profile](#phase-6-tickets--profile)
    - [Phase 7: Polish \& QA](#phase-7-polish--qa)
  - [1. Project Scaffolding](#1-project-scaffolding)
  - [2. Project Structure](#2-project-structure)
  - [3. Dependencies](#3-dependencies)
  - [4. Architecture Overview](#4-architecture-overview)
  - [5. API Client Layer](#5-api-client-layer)
    - [5.1 ApiClient (Dio wrapper)](#51-apiclient-dio-wrapper)
    - [5.2 API Service Classes](#52-api-service-classes)
  - [6. Models](#6-models)
  - [7. State Management (Riverpod)](#7-state-management-riverpod)
  - [8. Routing (GoRouter)](#8-routing-gorouter)
  - [9. Theme \& Design System](#9-theme--design-system)
  - [10. Feature Modules](#10-feature-modules)
    - [10.1 Auth (Register / Login / Logout)](#101-auth-register--login--logout)
    - [10.2 Profile](#102-profile)
    - [10.3 Catalogue (Events \& Categories)](#103-catalogue-events--categories)
    - [10.4 Orders](#104-orders)
    - [10.5 Payments](#105-payments)
    - [10.6 Tickets](#106-tickets)
  - [11. Environment Configuration](#11-environment-configuration)
  - [12. Running the App](#12-running-the-app)

---

## Development Phases

The project is broken into 8 incremental phases. Complete them in order.

### Phase 0: Environment Setup

| Step | Action |
|------|--------|
| 0.1 | Install Flutter SDK (≥3.22) — `flutter doctor` must pass |
| 0.2 | Install an IDE (VS Code with Flutter extension, or Android Studio) |
| 0.3 | Set up an Android emulator or physical device |
| 0.4 | Verify the Educational Ticketing API is reachable at `http://35.255.129.123:8080/docs` |
| 0.5 | Create the project: `flutter create --org com.ticketing --project-name ticketing_app .` |

**Deliverable:** `flutter run` shows a default Flutter counter app.

---

### Phase 1: Project Init & Core Layer

| Step | File(s) | What to do |
|------|---------|------------|
| 1.1 | `pubspec.yaml` | Add all dependencies from [Section 3](#3-dependencies), run `flutter pub get` |
| 1.2 | `lib/core/config/env.dart` | Define `baseUrl` pointing to the API server |
| 1.3 | `lib/core/network/api_client.dart` | Create Dio wrapper with base config & logging interceptor |
| 1.4 | `lib/core/network/auth_interceptor.dart` | Add interceptor that reads token from secure storage and attaches `Authorization: Bearer <token>` header |
| 1.5 | `lib/core/network/api_exceptions.dart` | Map HTTP errors to domain exceptions |
| 1.6 | `lib/core/theme/app_colors.dart`, `app_dimensions.dart`, `app_typography.dart`, `app_theme.dart` | Build the design system (Material 3, Google Fonts, spacing scale) |
| 1.7 | `lib/core/constants/api_constants.dart` | Store all endpoint path strings |

**Deliverable:** Core layer compiles with `dart analyze` — no UI yet.

---

### Phase 2: Auth Feature

| Step | File(s) | What to do |
|------|---------|------------|
| 2.1 | `lib/data/models/user.dart`, `auth_result.dart` | Freezed models for `User` & `AuthResult` |
| 2.2 | `lib/data/enums/` | Define any enum types needed |
| 2.3 | `lib/services/auth_service.dart` | Retrofit service for register/login/logout |
| 2.4 | `lib/data/repositories/auth_repository.dart` | Wrap service: call API, store/retrieve token via `FlutterSecureStorage` |
| 2.5 | Run `dart run build_runner build --delete-conflicting-outputs` | Generate `.g.dart` and `.freezed.dart` files |
| 2.6 | `lib/features/auth/providers/auth_provider.dart` | Auth state management (Riverpod `AsyncNotifier`) |
| 2.7 | `lib/features/auth/providers/login_provider.dart` | Login form state & validation |
| 2.8 | `lib/features/auth/providers/register_provider.dart` | Register form state & validation |
| 2.9 | `lib/features/auth/widgets/auth_form_field.dart` | Reusable styled text field |
| 2.10 | `lib/features/auth/screens/login_screen.dart` | Login UI with email/password fields |
| 2.11 | `lib/features/auth/screens/register_screen.dart` | Register UI with name/email/password fields |

**Deliverable:** User can register, login, and have the token persisted.

---

### Phase 3: Navigation & Shell

| Step | File(s) | What to do |
|------|---------|------------|
| 3.1 | `lib/features/splash/splash_screen.dart` | Splash screen that checks stored token, redirects to `/login` or `/` |
| 3.2 | `lib/core/router/app_router.dart` | GoRouter with all routes and auth redirect guard |
| 3.3 | `lib/app.dart` | MaterialApp.router with theme and GoRouter |
| 3.4 | `lib/main.dart` | Entry point: `ProviderScope` wrapping `App` |
| 3.5 | `lib/features/home/screens/home_screen.dart` | Shell with `BottomNavigationBar` (Home, Orders, Tickets, Profile) |

**Deliverable:** App navigates between auth flow and main shell based on login state.

---

### Phase 4: Catalogue (Home & Event Detail)

| Step | File(s) | What to do |
|------|---------|------------|
| 4.1 | `lib/data/models/category.dart`, `event.dart`, `venue.dart`, `ticket_type.dart`, `pagination_meta.dart` | Freezed models |
| 4.2 | `lib/services/catalogue_service.dart` | Retrofit service for categories & events |
| 4.3 | `lib/data/repositories/catalogue_repository.dart` | Wrap service, handle errors |
| 4.4 | `lib/features/home/providers/home_provider.dart` | Event list & category list providers with pagination |
| 4.5 | `lib/features/home/widgets/event_card.dart` | Event card with poster, title, date, price |
| 4.6 | `lib/features/home/widgets/category_chip.dart` | Filter chips for categories |
| 4.7 | `lib/features/home/widgets/search_bar.dart` | Search input with debounce |
| 4.8 | `lib/features/event_detail/providers/event_detail_provider.dart` | Single event detail provider |
| 4.9 | `lib/features/event_detail/widgets/ticket_type_card.dart` | Ticket type selection card |
| 4.10 | `lib/features/event_detail/widgets/venue_card.dart` | Venue info card |
| 4.11 | `lib/features/event_detail/screens/event_detail_screen.dart` | Event detail with description, venue map, ticket type list, "Buy" button |

**Deliverable:** User browses events, filters by category, searches, views event detail, and selects ticket types.

---

### Phase 5: Orders & Payments

| Step | File(s) | What to do |
|------|---------|------------|
| 5.1 | `lib/data/models/order.dart`, `order_item.dart`, `pay_order_result.dart` | Freezed models |
| 5.2 | `lib/data/enums/order_status.dart`, `payment_method.dart` | Enum definitions |
| 5.3 | `lib/services/order_service.dart`, `lib/services/payment_service.dart` | Retrofit services |
| 5.4 | `lib/data/repositories/order_repository.dart` | Wrap order & payment services |
| 5.5 | `lib/features/orders/providers/order_list_provider.dart` | Paginated order list |
| 5.6 | `lib/features/orders/providers/order_detail_provider.dart` | Single order detail |
| 5.7 | `lib/features/orders/widgets/order_card.dart` | Order summary card with status badge |
| 5.8 | `lib/features/orders/screens/order_list_screen.dart` | List user's orders with pull-to-refresh |
| 5.9 | `lib/features/orders/screens/order_detail_screen.dart` | Order detail with items, total, "Pay" / "Cancel" buttons |
| 5.10 | `lib/features/payment/providers/payment_provider.dart` | Payment processing state |
| 5.11 | `lib/features/payment/widgets/payment_method_card.dart` | Payment method selection card |
| 5.12 | `lib/features/payment/screens/payment_screen.dart` | Choose payment method (bank_transfer, e_wallet, virtual_account), submit, show result |

**Deliverable:** User creates orders, views them, cancels pending orders, and pays for them.

---

### Phase 6: Tickets & Profile

| Step | File(s) | What to do |
|------|---------|------------|
| 6.1 | `lib/data/models/ticket.dart` | Freezed models for `TicketListItem` & `TicketDetail` |
| 6.2 | `lib/data/enums/ticket_status.dart` | Enum: `active`, `used`, `cancelled` |
| 6.3 | `lib/services/ticket_service.dart` | Retrofit service |
| 6.4 | `lib/data/repositories/ticket_repository.dart` | Wrap service |
| 6.5 | `lib/features/tickets/providers/ticket_list_provider.dart` | Ticket list state |
| 6.6 | `lib/features/tickets/providers/ticket_detail_provider.dart` | Single ticket detail |
| 6.7 | `lib/features/tickets/widgets/ticket_card.dart` | Ticket card with event info & status |
| 6.8 | `lib/features/tickets/screens/ticket_list_screen.dart` | List user's tickets |
| 6.9 | `lib/features/tickets/screens/ticket_detail_screen.dart` | Full ticket with QR code, holder info, event details |
| 6.10 | `lib/features/profile/providers/profile_provider.dart` | Get & update profile state |
| 6.11 | `lib/features/profile/screens/profile_screen.dart` | Display user info, Edit & Logout buttons |
| 6.12 | `lib/features/profile/screens/edit_profile_screen.dart` | Edit name form |

**Deliverable:** User views tickets with QR codes, manages profile, and logs out.

---

### Phase 7: Polish & QA

| Step | Action |
|------|--------|
| 7.1 | Add shimmer loading skeletons to all list screens |
| 7.2 | Add error states (retry buttons, empty state illustrations) |
| 7.3 | Add pull-to-refresh on all list screens |
| 7.4 | Add input validation feedback (email format, password length, etc.) |
| 7.5 | Run `dart analyze` and fix all warnings/errors |
| 7.6 | Test all flows: Register → Browse → Buy → Pay → View Ticket |
| 7.7 | Test edge cases: expired order, cancel order, empty search results |
| 7.8 | Run `flutter build apk --debug` and verify on emulator/device |

**Deliverable:** Production-ready app with smooth UX.

---

## 1. Project Scaffolding

```bash
flutter create --org com.ticketing --project-name ticketing_app .
```

> Run this from inside your project root (e.g., `TB/`).

---

## 2. Project Structure

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── config/
│   │   └── env.dart                  # Base URL, timeouts
│   ├── constants/
│   │   └── api_constants.dart        # Endpoint paths
│   ├── network/
│   │   ├── api_client.dart           # Dio instance
│   │   ├── auth_interceptor.dart     # Bearer token injection
│   │   └── api_exceptions.dart       # Error mapping
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   ├── app_typography.dart
│   │   └── app_dimensions.dart
│   ├── router/
│   │   └── app_router.dart           # GoRouter
│   └── utils/
│       ├── validators.dart
│       └── formatters.dart
├── data/
│   ├── models/
│   │   ├── user.dart
│   │   ├── auth_result.dart
│   │   ├── category.dart
│   │   ├── event.dart
│   │   ├── venue.dart
│   │   ├── ticket_type.dart
│   │   ├── order.dart
│   │   ├── order_item.dart
│   │   ├── pay_order_result.dart
│   │   ├── ticket.dart
│   │   └── pagination_meta.dart
│   ├── enums/
│   │   ├── event_status.dart
│   │   ├── order_status.dart
│   │   ├── payment_method.dart
│   │   └── ticket_status.dart
│   └── repositories/
│       ├── auth_repository.dart
│       ├── profile_repository.dart
│       ├── catalogue_repository.dart
│       ├── order_repository.dart
│       └── ticket_repository.dart
├── services/
│   ├── auth_service.dart
│   ├── profile_service.dart
│   ├── catalogue_service.dart
│   ├── order_service.dart
│   └── ticket_service.dart
└── features/
    ├── splash/
    │   └── splash_screen.dart
    ├── auth/
    │   ├── providers/
    │   │   ├── auth_provider.dart
    │   │   └── login_provider.dart
    │   │   └── register_provider.dart
    │   ├── screens/
    │   │   ├── login_screen.dart
    │   │   └── register_screen.dart
    │   └── widgets/
    │       └── auth_form_field.dart
    ├── home/
    │   ├── providers/
    │   │   └── home_provider.dart
    │   ├── screens/
    │   │   └── home_screen.dart
    │   └── widgets/
    │       ├── event_card.dart
    │       ├── category_chip.dart
    │       └── search_bar.dart
    ├── profile/
    │   ├── providers/
    │   │   └── profile_provider.dart
    │   ├── screens/
    │   │   ├── profile_screen.dart
    │   │   └── edit_profile_screen.dart
    │   └── widgets/
    ├── event_detail/
    │   ├── providers/
    │   │   └── event_detail_provider.dart
    │   ├── screens/
    │   │   └── event_detail_screen.dart
    │   └── widgets/
    │       ├── ticket_type_card.dart
    │       └── venue_card.dart
    ├── orders/
    │   ├── providers/
    │   │   ├── order_list_provider.dart
    │   │   └── order_detail_provider.dart
    │   ├── screens/
    │   │   ├── order_list_screen.dart
    │   │   └── order_detail_screen.dart
    │   └── widgets/
    │       └── order_card.dart
    ├── payment/
    │   ├── providers/
    │   │   └── payment_provider.dart
    │   ├── screens/
    │   │   └── payment_screen.dart
    │   └── widgets/
    │       └── payment_method_card.dart
    └── tickets/
        ├── providers/
        │   ├── ticket_list_provider.dart
        │   └── ticket_detail_provider.dart
        ├── screens/
        │   ├── ticket_list_screen.dart
        │   └── ticket_detail_screen.dart
        └── widgets/
            └── ticket_card.dart
```

---

## 3. Dependencies

Add to `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter

  # Networking
  dio: ^5.4.0
  retrofit: ^4.1.0
  json_annotation: ^4.9.0

  # State Management
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5

  # Routing
  go_router: ^14.2.0

  # Local Storage
  flutter_secure_storage: ^9.2.2
  shared_preferences: ^2.3.0

  # UI
  google_fonts: ^6.2.1
  shimmer: ^3.0.0
  cached_network_image: ^3.4.0
  flutter_svg: ^2.0.10+1
  intl: ^0.19.0
  lottie: ^3.1.2
  flutter_native_splash: ^2.4.0

  # Utilities
  freezed_annotation: ^2.4.1
  dartz: ^0.10.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
  build_runner: ^2.4.9
  json_serializable: ^6.8.0
  retrofit_generator: ^8.1.1
  freezed: ^2.5.2
  riverpod_generator: ^2.4.0
  mockito: ^5.4.4
  mocktail: ^1.0.3
```

Then run:

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

---

## 4. Architecture Overview

**Pattern:** Clean Architecture-lite layered with feature-first folders.

```
UI (Screens / Widgets)
    ↕ Providers (Riverpod)
    ↕ Repositories
    ↕ Services (Retrofit API calls)
    ↕ Dio Http Client
```

- **Services** — define Retrofit abstract classes; one per API tag.
- **Repositories** — wrap services, handle token storage, map errors, return `Either<Failure, T>`.
- **Providers** — expose state to UI using `AsyncNotifier` / `FutureProvider`.
- **Screens** — consume providers, render widgets.

---

## 5. API Client Layer

### 5.1 ApiClient (Dio wrapper)

```dart
// lib/core/network/api_client.dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../config/env.dart';

class ApiClient {
  late final Dio dio;

  ApiClient() {
    dio = Dio(BaseOptions(
      baseUrl: Env.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ));

    if (!kReleaseMode) {
      dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
      ));
    }
  }
}
```

### 5.2 API Service Classes

Create one Retrofit service per OpenAPI tag group.

**AuthService** (`/api/v1/auth/register`, `/api/v1/auth/login`, `/api/v1/auth/logout`):

```dart
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_service.g.dart';

@RestApi()
abstract class AuthService {
  factory AuthService(Dio dio, {String baseUrl}) = _AuthService;

  @POST('/api/v1/auth/register')
  Future<AuthEnvelope> register(@Body() RegisterRequest body);

  @POST('/api/v1/auth/login')
  Future<AuthEnvelope> login(@Body() LoginRequest body);

  @POST('/api/v1/auth/logout')
  Future<NullEnvelope> logout();
}
```

**ProfileService** (`/api/v1/me`):

```dart
@RestApi()
abstract class ProfileService {
  factory ProfileService(Dio dio, {String baseUrl}) = _ProfileService;

  @GET('/api/v1/me')
  Future<UserEnvelope> getProfile();

  @PATCH('/api/v1/me')
  Future<UserEnvelope> updateProfile(@Body() UpdateProfileRequest body);
}
```

**CatalogueService** (`/api/v1/categories`, `/api/v1/events`):

```dart
@RestApi()
abstract class CatalogueService {
  factory CatalogueService(Dio dio, {String baseUrl}) = _CatalogueService;

  @GET('/api/v1/categories')
  Future<CategoryListEnvelope> getCategories();

  @GET('/api/v1/events')
  Future<EventListEnvelope> getEvents({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
    @Query('search') String? search,
    @Query('category_id') int? categoryId,
    @Query('city') String? city,
    @Query('sort') String? sort,
  });

  @GET('/api/v1/events/{id}')
  Future<EventDetailEnvelope> getEventDetail(@Path('id') int id);
}
```

**OrderService** (`/api/v1/orders`):

```dart
@RestApi()
abstract class OrderService {
  factory OrderService(Dio dio, {String baseUrl}) = _OrderService;

  @POST('/api/v1/orders')
  Future<OrderEnvelope> createOrder(@Body() CreateOrderRequest body);

  @GET('/api/v1/orders')
  Future<OrderListEnvelope> getOrders({
    @Query('page') int? page,
    @Query('per_page') int? perPage,
  });

  @GET('/api/v1/orders/{id}')
  Future<OrderEnvelope> getOrderDetail(@Path('id') int id);

  @POST('/api/v1/orders/{id}/cancel')
  Future<OrderEnvelope> cancelOrder(@Path('id') int id);
}
```

**PaymentService** (`/api/v1/orders/{id}/pay`):

```dart
@RestApi()
abstract class PaymentService {
  factory PaymentService(Dio dio, {String baseUrl}) = _PaymentService;

  @POST('/api/v1/orders/{id}/pay')
  Future<PayOrderEnvelope> payOrder(
    @Path('id') int orderId,
    @Body() PayOrderRequest body,
  );
}
```

**TicketService** (`/api/v1/tickets`):

```dart
@RestApi()
abstract class TicketService {
  factory TicketService(Dio dio, {String baseUrl}) = _TicketService;

  @GET('/api/v1/tickets')
  Future<TicketListEnvelope> getTickets();

  @GET('/api/v1/tickets/{id}')
  Future<TicketDetailEnvelope> getTicketDetail(@Path('id') int id);
}
```

---

## 6. Models

Use `json_serializable` + `freezed` for immutable data classes.

**User:**

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
    required int id,
    required String name,
    required String email,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
```

**EventListItem:**

```dart
@freezed
class EventListItem with _$EventListItem {
  const factory EventListItem({
    required int id,
    required String title,
    required String slug,
    String? posterUrl,
    required CategoryRef category,
    required VenueListRef venue,
    required DateTime eventAt,
    double? minPrice,
    required bool isAvailable,
  }) = _EventListItem;

  factory EventListItem.fromJson(Map<String, dynamic> json) =>
      _$EventListItemFromJson(json);
}
```

Create the remaining models matching the OpenAPI schemas:

| OpenAPI Schema          | Dart Model            |
|-------------------------|-----------------------|
| `AuthResult`            | `AuthResult`          |
| `CategoryDetail`        | `Category`            |
| `CategoryRef`           | `CategoryRef`         |
| `VenueListRef`          | `VenueListRef`        |
| `VenueDetail`           | `VenueDetail`         |
| `EventListItem`         | `EventListItem`       |
| `EventDetail`           | `EventDetail`         |
| `TicketTypeDetail`      | `TicketTypeDetail`    |
| `OrderItem`             | `OrderItem`           |
| `Order`                 | `Order`               |
| `PayOrderResult`        | `PayOrderResult`      |
| `TicketListItem`        | `TicketListItem`      |
| `TicketDetail`          | `TicketDetail`        |
| `PaginationMeta`        | `PaginationMeta`      |

And envelope wrappers:

- `AuthEnvelope` → `data: AuthResult`
- `UserEnvelope` → `data: User`
- `EventListEnvelope` → `data: List<EventListItem>`, `meta: PaginationMeta`
- `EventDetailEnvelope` → `data: EventDetail`
- `OrderEnvelope` → `data: Order`
- `PayOrderEnvelope` → `data: PayOrderResult`
- `TicketListEnvelope` → `data: List<TicketListItem>`
- `TicketDetailEnvelope` → `data: TicketDetail`

---

## 7. State Management (Riverpod)

**Auth Provider:**

```dart
// lib/features/auth/providers/auth_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../data/models/user.dart';
import '../../../data/repositories/auth_repository.dart';

part 'auth_provider.g.dart';

@riverpod
class Auth extends _$Auth {
  @override
  Future<User?> build() async {
    // Try to restore session from stored token
    final token = await ref.read(authRepositoryProvider).getStoredToken();
    if (token == null) return null;
    return ref.read(authRepositoryProvider).getCurrentUser();
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() =>
        ref.read(authRepositoryProvider).login(email, password));
  }

  Future<void> register(String name, String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() =>
        ref.read(authRepositoryProvider).register(name, email, password));
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    state = const AsyncData(null);
  }
}
```

**Event List Provider:**

```dart
@riverpod
class EventList extends _$EventList {
  int _page = 1;
  bool _hasMore = true;

  @override
  Future<List<EventListItem>> build() async {
    _page = 1;
    _hasMore = true;
    return _fetchPage();
  }

  Future<List<EventListItem>> _fetchPage() async {
    final response = await ref.read(catalogueRepositoryProvider).getEvents(
          page: _page,
          perPage: 10,
        );
    _hasMore = _page < response.meta.totalPages;
    return response.data;
  }

  Future<void> loadMore() async {
    if (!_hasMore) return;
    _page++;
    final newItems = await _fetchPage();
    state = AsyncData([...state.value ?? [], ...newItems]);
  }
}
```

---

## 8. Routing (GoRouter)

```dart
// lib/core/router/app_router.dart
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/event_detail/screens/event_detail_screen.dart';
import '../../features/orders/screens/order_list_screen.dart';
import '../../features/orders/screens/order_detail_screen.dart';
import '../../features/payment/screens/payment_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/profile/screens/edit_profile_screen.dart';
import '../../features/tickets/screens/ticket_list_screen.dart';
import '../../features/tickets/screens/ticket_detail_screen.dart';
import '../../features/splash/splash_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isAuthRoute = state.matchedLocation.startsWith('/login') ||
          state.matchedLocation.startsWith('/register') ||
          state.matchedLocation == '/splash';

      if (!isLoggedIn && !isAuthRoute) return '/login';
      if (isLoggedIn && isAuthRoute && state.matchedLocation != '/splash') {
        return '/';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, __) => const SplashScreen()),
      GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/register', builder: (_, __) => const RegisterScreen()),
      GoRoute(
        path: '/',
        builder: (_, __) => const HomeScreen(),
      ),
      GoRoute(
        path: '/events/:id',
        builder: (_, state) => EventDetailScreen(
          eventId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(path: '/orders', builder: (_, __) => const OrderListScreen()),
      GoRoute(
        path: '/orders/:id',
        builder: (_, state) => OrderDetailScreen(
          orderId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/orders/:id/pay',
        builder: (_, state) => PaymentScreen(
          orderId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
      GoRoute(
        path: '/profile/edit',
        builder: (_, __) => const EditProfileScreen(),
      ),
      GoRoute(path: '/tickets', builder: (_, __) => const TicketListScreen()),
      GoRoute(
        path: '/tickets/:id',
        builder: (_, state) => TicketDetailScreen(
          ticketId: int.parse(state.pathParameters['id']!),
        ),
      ),
    ],
  );
});
```

---

## 9. Theme & Design System

**Modern design approach:**

```dart
// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
      textTheme: GoogleFonts.interTextTheme(),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      cardTheme: CardTheme(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        ),
        clipBehavior: Clip.antiAlias,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }

  static ThemeData dark() {
    final theme = light();
    return theme.copyWith(
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
      ),
    );
  }
}
```

**Color Palette:**

```dart
// lib/core/theme/app_colors.dart
import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF6C63FF);
  static const Color secondary = Color(0xFF03DAC6);
  static const Color error = Color(0xFFB00020);
  static const Color surface = Color(0xFFF5F5F5);
  static const Color onPrimary = Colors.white;
  static const Color onSurface = Color(0xFF1C1C1E);
  static const Color cardBackground = Colors.white;
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);
}
```

**Dimensions:**

```dart
// lib/core/theme/app_dimensions.dart
class AppDimensions {
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 24;

  static const double paddingXs = 4;
  static const double paddingSm = 8;
  static const double paddingMd = 16;
  static const double paddingLg = 24;
  static const double paddingXl = 32;

  static const double iconSm = 16;
  static const double iconMd = 24;
  static const double iconLg = 32;
}
```

---

## 10. Feature Modules

### 10.1 Auth (Register / Login / Logout)

**Screens:**

| Screen              | Route          | API Call                     |
|---------------------|----------------|------------------------------|
| `LoginScreen`       | `/login`       | `POST /api/v1/auth/login`    |
| `RegisterScreen`    | `/register`    | `POST /api/v1/auth/register` |
| (button in Profile) | —              | `POST /api/v1/auth/logout`   |

**Request bodies:**

- **Register:** `{ "name": "...", "email": "...", "password": "..." }`  
  Validation: name 2–100 chars, email valid format, password 8–72 chars.
- **Login:** `{ "email": "...", "password": "..." }`

**Response envelope (`AuthEnvelope`):**

```json
{
  "data": {
    "access_token": "eyJhbGci...",
    "token_type": "Bearer",
    "expires_in": 86400,
    "user": { ... }
  },
  "message": "success"
}
```

After login/register, store `access_token` in `FlutterSecureStorage` and attach to all subsequent requests via `AuthInterceptor`.

### 10.2 Profile

| Screen               | Route          | API Call                     |
|-----------------------|----------------|------------------------------|
| `ProfileScreen`       | `/profile`     | `GET /api/v1/me`             |
| `EditProfileScreen`   | `/profile/edit`| `PATCH /api/v1/me`           |

**Update request:** `{ "name": "..." }`

### 10.3 Catalogue (Events & Categories)

**Screens:**

| Screen                 | Route        | API Call                        |
|------------------------|--------------|----------------------------------|
| `HomeScreen`           | `/`          | `GET /api/v1/categories`<br>`GET /api/v1/events?page=&per_page=&search=&category_id=&city=&sort=` |
| `EventDetailScreen`    | `/events/:id` | `GET /api/v1/events/{id}`       |

**Event list query parameters:**

| Parameter     | Type    | Description                      |
|---------------|---------|----------------------------------|
| `page`        | int     | Page number (default 1)          |
| `per_page`    | int     | Items per page (default 10, max 50) |
| `search`      | string  | Search by title                  |
| `category_id` | int64   | Filter by category               |
| `city`        | string  | Filter by city                   |
| `sort`        | enum    | `event_at_asc`, `event_at_desc`, `price_asc`, `price_desc` |

### 10.4 Orders

**Screens:**

| Screen               | Route          | API Call                                  |
|-----------------------|----------------|-------------------------------------------|
| `OrderListScreen`     | `/orders`      | `GET /api/v1/orders?page=&per_page=`      |
| `OrderDetailScreen`   | `/orders/:id`  | `GET /api/v1/orders/{id}`                 |
| Create order (dialog) | —              | `POST /api/v1/orders`                     |
| Cancel order (button) | —              | `POST /api/v1/orders/{id}/cancel`         |

**Create order request:** `{ "ticket_type_id": 1, "quantity": 2 }`

**Order statuses:** `pending`, `paid`, `cancelled`, `expired`

### 10.5 Payments

**Screen:**

| Screen           | Route             | API Call                         |
|------------------|-------------------|----------------------------------|
| `PaymentScreen`  | `/orders/:id/pay` | `POST /api/v1/orders/{id}/pay`   |

**Pay order request:**

```json
{
  "payment_method": "bank_transfer"
}
```

**Valid payment methods:** `bank_transfer`, `e_wallet`, `virtual_account`

**Response:** Returns payment code, status, and number of generated tickets.

### 10.6 Tickets

**Screens:**

| Screen               | Route           | API Call                    |
|-----------------------|-----------------|-----------------------------|
| `TicketListScreen`    | `/tickets`      | `GET /api/v1/tickets`       |
| `TicketDetailScreen`  | `/tickets/:id`  | `GET /api/v1/tickets/{id}`  |

**Ticket statuses:** `active`, `used`, `cancelled`

**QR code value** included in ticket detail for on-site scanning.

---

## 11. Environment Configuration

```dart
// lib/core/config/env.dart
class Env {
  static const String baseUrl = 'http://localhost:8080';

  // For Android emulator accessing host machine:
  // static const String baseUrl = 'http://10.0.2.2:8080';

  // For physical device on same network:
  // static const String baseUrl = 'http://192.168.x.x:8080';
}
```

---

## 12. Running the App

```bash
# Ensure the API server is running at http://localhost:8080

# Generate code (models, retrofit, riverpod, freezed)
dart run build_runner build --delete-conflicting-outputs

# Run in debug mode
flutter run

# Build for release
flutter build apk --release
flutter build ios --release    # macOS only
```

---

## API Reference

Full OpenAPI 3.0.3 spec available at:

```
http://35.255.129.123:8080/docs
```

| Method   | Endpoint                         | Auth Required | Tag        |
|----------|----------------------------------|---------------|------------|
| `GET`    | `/health`                        | No            | Health     |
| `POST`   | `/api/v1/auth/register`          | No            | Auth       |
| `POST`   | `/api/v1/auth/login`             | No            | Auth       |
| `POST`   | `/api/v1/auth/logout`            | Yes           | Auth       |
| `GET`    | `/api/v1/me`                     | Yes           | Profile    |
| `PATCH`  | `/api/v1/me`                     | Yes           | Profile    |
| `GET`    | `/api/v1/categories`             | No            | Catalogue  |
| `GET`    | `/api/v1/events`                 | No            | Catalogue  |
| `GET`    | `/api/v1/events/{id}`            | No            | Catalogue  |
| `POST`   | `/api/v1/orders`                 | Yes           | Orders     |
| `GET`    | `/api/v1/orders`                 | Yes           | Orders     |
| `GET`    | `/api/v1/orders/{id}`            | Yes           | Orders     |
| `POST`   | `/api/v1/orders/{id}/cancel`     | Yes           | Orders     |
| `POST`   | `/api/v1/orders/{id}/pay`        | Yes           | Payments   |
| `GET`    | `/api/v1/tickets`                | Yes           | Tickets    |
| `GET`    | `/api/v1/tickets/{id}`           | Yes           | Tickets    |

---

*Generated from Educational Ticketing API v1.0.0*
