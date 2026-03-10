import 'package:flutter/material.dart';
import 'package:whatsapp_messenger/feature/home/pages/home_page.dart';

class Routes {
  static const String home = '/home';


  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return _pageRoute( HomePage());
      default:
        return _pageRoute(
          const Scaffold(
            body: Center(
              child: Text('No Page Route Provided'),
            ),
          ),
        );
    }
  }

  static MaterialPageRoute _pageRoute(Widget page) {
    return MaterialPageRoute(builder: (_) => page);
  }
}
