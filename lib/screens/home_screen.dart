import 'package:app_remake/screens/company_login_screen.dart';
import 'package:app_remake/screens/kpi/kpi_dashboard_screen.dart';
import 'package:app_remake/screens/kpi/kpi_routes.dart';
import 'package:app_remake/screens/material3_gallery_screen.dart';
import 'package:app_remake/screens/shop_detail_screen.dart';
import 'package:app_remake/screens/theme_color_screen.dart';
import 'package:app_remake/screens/typography_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('App Preview')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: const [
          _HomeNavigationTile(
            title: 'home (KPI Dashboard)',
            icon: Icons.insights_outlined,
            destination: KpiDashboardScreen(),
            routeBuilder: _kpiDashboardRoute,
          ),
          _HomeNavigationTile(
            title: 'Theme Color',
            icon: Icons.palette_outlined,
            destination: ThemeColorScreen(),
          ),
          _HomeNavigationTile(
            title: 'Components',
            icon: Icons.widgets_outlined,
            destination: Material3GalleryScreen(),
          ),
          _HomeNavigationTile(
            title: 'Typography',
            icon: Icons.text_fields,
            destination: TypographyScreen(),
          ),
          _HomeNavigationTile(
            title: 'Login Page',
            icon: Icons.login,
            destination: CompanyLoginScreen(),
          ),
          _HomeNavigationTile(
            title: 'Shop Detail Page',
            icon: Icons.storefront_outlined,
            destination: ShopDetailScreen(),
          ),
        ],
      ),
    );
  }
}

PageRouteBuilder<void> _kpiDashboardRoute({required Widget page}) {
  return KpiSlideRoute(
    page: page,
    settings: const RouteSettings(name: KpiRouteNames.dashboard),
  );
}

class _HomeNavigationTile extends StatelessWidget {
  const _HomeNavigationTile({
    required this.title,
    required this.icon,
    required this.destination,
    this.routeBuilder,
  });

  final String title;
  final IconData icon;
  final Widget destination;
  final PageRouteBuilder<void> Function({required Widget page})? routeBuilder;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 12,
        ),
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          final navigator = Navigator.of(context);
          if (routeBuilder != null) {
            navigator.push(routeBuilder!(page: destination));
            return;
          }
          navigator.push(
            MaterialPageRoute<void>(builder: (context) => destination),
          );
        },
      ),
    );
  }
}
