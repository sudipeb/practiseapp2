

import 'package:auto_route/auto_route.dart';

import 'package:practiseapp2/screens/categories.dart';
import 'package:practiseapp2/screens/navbar.dart';
import 'package:practiseapp2/screens/navbarcrousel.dart';
import 'package:practiseapp2/screens/rating_bar.dart';
import 'package:practiseapp2/screens/refresh.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter{
  @override
   List<AutoRoute> get routes => [
    AutoRoute(page: TransitionRoute.page, initial: true),
    AutoRoute(page: CategoriesRoute.page),
    AutoRoute(page: OnRefreshIndicatorRoute.page)
  ];
}