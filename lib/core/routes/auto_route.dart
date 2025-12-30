import 'package:admin/features/main_page/presentation/pages/billing_page/presentation/billing_page.dart';
import 'package:admin/features/main_page/presentation/pages/employee_page/presentation/employee_page.dart';
import 'package:admin/features/main_page/presentation/pages/products_page/presentation/meal_add_page/presentation/meal_add_page.dart';
import 'package:admin/features/main_page/presentation/pages/products_page/presentation/product_page.dart';
import 'package:admin/features/main_page/presentation/pages/products_page/presentation/type_add/presentation/type_add_page.dart';
import 'package:admin/features/main_page/presentation/pages/work_page/presentation/work_page.dart';
import 'package:admin/features/main_page/presentation/ui/main_page.dart';
import 'package:auto_route/auto_route.dart';

part 'auto_route.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: MainRoute.page, path: "/MainRoute", initial: true),
  ];
}
