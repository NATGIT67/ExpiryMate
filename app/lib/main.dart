import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'models/item.dart';
import 'pages/add_category_page.dart';
import 'pages/add_cosmetic_page.dart';
import 'pages/add_food_page.dart';
import 'pages/add_general_page.dart';
import 'pages/add_subscription_page.dart';
import 'pages/add_warranty_page.dart';
import 'pages/admin/admin_page.dart';
import 'pages/admin/admin_recipes_page.dart';
import 'pages/auth/forgot_password_page.dart';
import 'pages/auth/login_page.dart';
import 'pages/auth/register_page.dart';
import 'pages/calendar_page.dart';
import 'pages/categories_page.dart';
import 'pages/category_form_page.dart';
import 'pages/category_items_page.dart';
import 'pages/change_password_page.dart';
import 'pages/cosmetic_list_page.dart';
import 'pages/edit_profile_page.dart';
import 'pages/food_list_page.dart';
import 'pages/history_page.dart';
import 'pages/home_page.dart';
import 'pages/item_detail_page.dart';
import 'pages/notification_settings_page.dart';
import 'pages/notifications_page.dart';
import 'pages/profile_page.dart';
import 'pages/quick_tools_page.dart';
import 'pages/recipe_detail_page.dart';
import 'pages/recipes_page.dart';
import 'pages/splash_page.dart';
import 'pages/subscription_list_page.dart';
import 'pages/summary_page.dart';
import 'pages/warranty_list_page.dart';
import 'services/mock_data.dart';
import 'utils/app_colors.dart';

void main() => runApp(const LinkPage());

// Read an int from the path, e.g. /item/5 -> 5
int _idOf(GoRouterState state) {
  return int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
}

// /item/:id/edit opens the form that matches the item's category.
Widget _editPageFor(int itemId) {
  final Item? item = MockData.itemById(itemId);
  if (item == null) return const AddGeneralPage();

  final String formType = MockData.categoryById(item.categoryId).formType;
  if (item.categoryId == 1) return AddSubscriptionPage(itemId: itemId);
  if (item.categoryId == 2) return AddFoodPage(itemId: itemId);
  if (formType == 'warranty') return AddWarrantyPage(itemId: itemId);
  if (formType == 'pao') return AddCosmeticPage(itemId: itemId);
  return AddGeneralPage(itemId: itemId);
}

// /category/:key -> the 4 main categories have their own list page,
// "other" and custom categories (number id) share CategoryItemsPage.
Widget _categoryPageFor(String key) {
  if (key == 'subscription') return const SubscriptionListPage();
  if (key == 'food') return const FoodListPage();
  if (key == 'warranty') return const WarrantyListPage();
  if (key == 'cosmetic') return const CosmeticListPage();
  if (key == 'other') return const CategoryItemsPage(categoryId: 5);
  return CategoryItemsPage(categoryId: int.tryParse(key) ?? 5);
}

final GoRouter _router = GoRouter(
  initialLocation: '/splash',
  routes: <RouteBase>[
    GoRoute(
      path: '/splash',
      builder: (BuildContext context, GoRouterState state) {
        return const SplashPage();
      },
    ),
    // ---------- auth ----------
    GoRoute(
      path: '/login',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginPage();
      },
    ),
    GoRoute(
      path: '/register',
      builder: (BuildContext context, GoRouterState state) {
        return const RegisterPage();
      },
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (BuildContext context, GoRouterState state) {
        return const ForgotPasswordPage();
      },
    ),
    // ---------- 5 bottom tabs ----------
    GoRoute(
      path: '/home',
      builder: (BuildContext context, GoRouterState state) {
        return const HomePage();
      },
    ),
    GoRoute(
      path: '/calendar',
      builder: (BuildContext context, GoRouterState state) {
        return const CalendarPage();
      },
    ),
    GoRoute(
      path: '/add',
      builder: (BuildContext context, GoRouterState state) {
        return const AddCategoryPage();
      },
    ),
    GoRoute(
      path: '/notifications',
      builder: (BuildContext context, GoRouterState state) {
        return const NotificationsPage();
      },
    ),
    GoRoute(
      path: '/profile',
      builder: (BuildContext context, GoRouterState state) {
        return const ProfilePage();
      },
    ),
    // ---------- add forms ----------
    GoRoute(
      path: '/add/subscription',
      builder: (BuildContext context, GoRouterState state) {
        return AddSubscriptionPage(sub: state.uri.queryParameters['sub']);
      },
    ),
    GoRoute(
      path: '/add/food',
      builder: (BuildContext context, GoRouterState state) {
        return const AddFoodPage();
      },
    ),
    GoRoute(
      path: '/add/warranty',
      builder: (BuildContext context, GoRouterState state) {
        return const AddWarrantyPage();
      },
    ),
    GoRoute(
      path: '/add/cosmetic',
      builder: (BuildContext context, GoRouterState state) {
        return const AddCosmeticPage();
      },
    ),
    GoRoute(
      path: '/add/general',
      builder: (BuildContext context, GoRouterState state) {
        final int categoryId =
            int.tryParse(state.uri.queryParameters['category'] ?? '') ?? 5;
        return AddGeneralPage(categoryId: categoryId);
      },
    ),
    // ---------- lists + detail ----------
    GoRoute(
      path: '/category/:key',
      builder: (BuildContext context, GoRouterState state) {
        return _categoryPageFor(state.pathParameters['key'] ?? 'other');
      },
    ),
    GoRoute(
      path: '/item/:id',
      builder: (BuildContext context, GoRouterState state) {
        return ItemDetailPage(itemId: _idOf(state));
      },
    ),
    GoRoute(
      path: '/item/:id/edit',
      builder: (BuildContext context, GoRouterState state) {
        return _editPageFor(_idOf(state));
      },
    ),
    // ---------- recipes ----------
    GoRoute(
      path: '/recipes',
      builder: (BuildContext context, GoRouterState state) {
        return const RecipesPage();
      },
    ),
    GoRoute(
      path: '/recipes/:id',
      builder: (BuildContext context, GoRouterState state) {
        return RecipeDetailPage(recipeId: _idOf(state));
      },
    ),
    // ---------- profile / settings ----------
    GoRoute(
      path: '/settings/notifications',
      builder: (BuildContext context, GoRouterState state) {
        return const NotificationSettingsPage();
      },
    ),
    GoRoute(
      path: '/summary',
      builder: (BuildContext context, GoRouterState state) {
        return const SummaryPage();
      },
    ),
    GoRoute(
      path: '/profile/edit',
      builder: (BuildContext context, GoRouterState state) {
        return const EditProfilePage();
      },
    ),
    GoRoute(
      path: '/profile/password',
      builder: (BuildContext context, GoRouterState state) {
        return const ChangePasswordPage();
      },
    ),
    GoRoute(
      path: '/categories',
      builder: (BuildContext context, GoRouterState state) {
        return const CategoriesPage();
      },
    ),
    GoRoute(
      path: '/categories/new',
      builder: (BuildContext context, GoRouterState state) {
        return const CategoryFormPage();
      },
    ),
    GoRoute(
      path: '/categories/:id/edit',
      builder: (BuildContext context, GoRouterState state) {
        return CategoryFormPage(categoryId: _idOf(state));
      },
    ),
    GoRoute(
      path: '/history',
      builder: (BuildContext context, GoRouterState state) {
        return const HistoryPage();
      },
    ),
    GoRoute(
      path: '/quick-tools',
      builder: (BuildContext context, GoRouterState state) {
        return const QuickToolsPage();
      },
    ),
    // ---------- admin ----------
    GoRoute(
      path: '/admin',
      builder: (BuildContext context, GoRouterState state) {
        return const AdminPage(tabIndex: 0);
      },
    ),
    GoRoute(
      path: '/admin/users',
      builder: (BuildContext context, GoRouterState state) {
        return const AdminPage(tabIndex: 1);
      },
    ),
    GoRoute(
      path: '/admin/recipes',
      builder: (BuildContext context, GoRouterState state) {
        return const AdminRecipesPage();
      },
    ),
  ],
  errorBuilder: (context, state) => const Scaffold(
    body: Center(child: Text('404 - Page Not Found')),
  ),
);

class LinkPage extends StatelessWidget {
  const LinkPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ExpiryMate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'IBMPlexSansThaiLooped',
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      routerConfig: _router,
    );
  }
}
