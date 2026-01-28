import 'package:flutter/material.dart';
import '../screens/main_screen.dart';
import '../screens/contact_detail_screen.dart';
import '../screens/contact_history_screen.dart';
import '../models/contact.dart';

class AppRoutes {
  // Route names
  static const String main = '/';
  static const String details = '/details';
  static const String history = '/history';

  // Routes map
  static Map<String, WidgetBuilder> routes = {
    main: (context) => const MainScreen(),
    history: (context) => const ContactHistoryScreen(contacts: []),
  };

  // Dynamic routes (with arguments)
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case details:
        final args = settings.arguments;
        if (args is Contact) {
          return MaterialPageRoute(
            builder: (_) => ContactDetailScreen(contact: args),
          );
        }
        return _errorRoute();

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) =>
          const Scaffold(body: Center(child: Text('Route not found'))),
    );
  }
}
