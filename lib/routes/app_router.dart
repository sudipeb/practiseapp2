

import 'package:auto_route/auto_route.dart';
import 'package:practiseapp2/screens/navbar.dart';
part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter{
  @override
   List<AutoRoute> get routes => [
    AutoRoute(page: TransitionRoute.page, initial: true),
    AutoRoute(page: Categories.page, ),
  ];
}