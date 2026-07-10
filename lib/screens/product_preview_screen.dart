import 'package:app_remake/screens/material3_gallery_screen.dart';
import 'package:flutter/material.dart';

class ProductPreviewScreen extends StatefulWidget {
  const ProductPreviewScreen({super.key});

  @override
  State<ProductPreviewScreen> createState() => _ProductPreviewScreenState();
}

class _ProductPreviewScreenState extends State<ProductPreviewScreen> {
  int _selectedIndex = 0;

  static const _destinations = [
    _PreviewDestination('Home', Icons.home_outlined, Icons.home),
    _PreviewDestination(
      'Products',
      Icons.inventory_2_outlined,
      Icons.inventory_2,
    ),
    _PreviewDestination(
      'Orders',
      Icons.receipt_long_outlined,
      Icons.receipt_long,
    ),
    _PreviewDestination('Profile', Icons.person_outline, Icons.person),
    _PreviewDestination('Components', Icons.widgets_outlined, Icons.widgets),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: Text(_destinations[_selectedIndex].label),
        actions: [
          IconButton(
            tooltip: 'Search',
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {},
            icon: const Badge(
              label: Text('3'),
              child: Icon(Icons.notifications_outlined),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Row(
        children: [
          if (isWide)
            NavigationRail(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (value) {
                setState(() => _selectedIndex = value);
              },
              labelType: NavigationRailLabelType.all,
              leading: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: FloatingActionButton.small(
                  onPressed: () {},
                  child: const Icon(Icons.add),
                ),
              ),
              destinations: [
                for (final destination in _destinations)
                  NavigationRailDestination(
                    icon: Icon(destination.icon),
                    selectedIcon: Icon(destination.selectedIcon),
                    label: Text(destination.label),
                  ),
              ],
            ),
          Expanded(
            child: IndexedStack(
              index: _selectedIndex,
              children: const [
                _HomePage(),
                _ProductsPage(),
                _OrdersPage(),
                _ProfilePage(),
                Material3GalleryScreen(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (value) {
                setState(() => _selectedIndex = value);
              },
              destinations: [
                for (final destination in _destinations)
                  NavigationDestination(
                    icon: Icon(destination.icon),
                    selectedIcon: Icon(destination.selectedIcon),
                    label: destination.label,
                  ),
              ],
            ),
      floatingActionButton: isWide
          ? null
          : FloatingActionButton.extended(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('New order'),
            ),
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return _PageScaffold(
      children: [
        Card.filled(
          clipBehavior: Clip.antiAlias,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorScheme.primaryContainer,
                  colorScheme.tertiaryContainer,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Product dashboard',
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Track stock, orders, and customer activity from one Material 3 workspace.',
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      FilledButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add_shopping_cart),
                        label: const Text('Create order'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.download_outlined),
                        label: const Text('Export report'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const _MetricGrid(),
        _SectionCard(
          title: 'Today',
          trailing: TextButton(onPressed: () {}, child: const Text('View all')),
          child: const Column(
            children: [
              _ActivityTile(
                icon: Icons.check_circle_outline,
                title: '14 orders fulfilled',
                subtitle: 'Average processing time is 18 minutes.',
              ),
              _ActivityTile(
                icon: Icons.warning_amber_outlined,
                title: '3 products need restock',
                subtitle: 'Wireless charger, travel pouch, and cable kit.',
              ),
              _ActivityTile(
                icon: Icons.trending_up,
                title: 'Revenue up 12%',
                subtitle: 'Compared with the previous 7-day window.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProductsPage extends StatelessWidget {
  const _ProductsPage();

  @override
  Widget build(BuildContext context) {
    return _PageScaffold(
      children: [
        const SearchBar(
          leading: Icon(Icons.search),
          hintText: 'Search products',
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            FilterChip(
              label: Text('In stock'),
              selected: true,
              onSelected: null,
            ),
            FilterChip(
              label: Text('Featured'),
              selected: false,
              onSelected: null,
            ),
            FilterChip(
              label: Text('Low stock'),
              selected: false,
              onSelected: null,
            ),
            FilterChip(
              label: Text('Archived'),
              selected: false,
              onSelected: null,
            ),
          ],
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 900
                ? 3
                : constraints.maxWidth >= 560
                ? 2
                : 1;

            return GridView.count(
              crossAxisCount: columns,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: columns == 1 ? 2.4 : 1.35,
              children: const [
                _ProductCard(
                  icon: Icons.headphones,
                  name: 'Studio Headphones',
                  price: '\$249',
                  stock: '128 in stock',
                  status: 'Top seller',
                ),
                _ProductCard(
                  icon: Icons.watch_outlined,
                  name: 'Fitness Watch',
                  price: '\$189',
                  stock: '64 in stock',
                  status: 'Featured',
                ),
                _ProductCard(
                  icon: Icons.backpack_outlined,
                  name: 'Travel Pack',
                  price: '\$96',
                  stock: '12 in stock',
                  status: 'Low stock',
                ),
                _ProductCard(
                  icon: Icons.speaker_outlined,
                  name: 'Portable Speaker',
                  price: '\$79',
                  stock: '203 in stock',
                  status: 'New',
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _OrdersPage extends StatelessWidget {
  const _OrdersPage();

  @override
  Widget build(BuildContext context) {
    return _PageScaffold(
      children: [
        _SectionCard(
          title: 'Active orders',
          trailing: FilledButton.tonal(
            onPressed: () {},
            child: const Text('Batch update'),
          ),
          child: const Column(
            children: [
              _OrderTile(
                order: '#1048',
                customer: 'Avery Chen',
                total: '\$428.00',
                status: 'Packed',
              ),
              _OrderTile(
                order: '#1049',
                customer: 'Mina Garcia',
                total: '\$96.00',
                status: 'Pending',
              ),
              _OrderTile(
                order: '#1050',
                customer: 'Owen Patel',
                total: '\$189.00',
                status: 'Shipped',
              ),
              _OrderTile(
                order: '#1051',
                customer: 'Sam Wilson',
                total: '\$328.00',
                status: 'Processing',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return _PageScaffold(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  child: Text('AR', style: theme.textTheme.titleLarge),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Alex Rivera', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text('Store manager', style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
                FilledButton.tonal(onPressed: () {}, child: const Text('Edit')),
              ],
            ),
          ),
        ),
        _SectionCard(
          title: 'Settings',
          child: const Column(
            children: [
              SwitchListTile(
                value: true,
                onChanged: null,
                title: Text('Inventory alerts'),
                subtitle: Text('Notify when product counts fall below target.'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.lock_outline),
                title: Text('Security'),
                subtitle: Text('Password, sessions, and two-factor options.'),
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                leading: Icon(Icons.palette_outlined),
                title: Text('Appearance'),
                subtitle: Text('Uses system light or dark Material theme.'),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PageScaffold extends StatelessWidget {
  const _PageScaffold({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final child in children) ...[
              child,
              const SizedBox(height: 20),
            ],
          ],
        ),
      ],
    );
  }
}

class _MetricGrid extends StatelessWidget {
  const _MetricGrid();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 720 ? 4 : 2;

        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: columns == 4 ? 1.45 : 1.25,
          children: const [
            _MetricCard(
              label: 'Revenue',
              value: '\$18.4k',
              icon: Icons.payments_outlined,
            ),
            _MetricCard(
              label: 'Orders',
              value: '248',
              icon: Icons.shopping_bag_outlined,
            ),
            _MetricCard(
              label: 'Products',
              value: '1,284',
              icon: Icons.inventory_2_outlined,
            ),
            _MetricCard(
              label: 'Rating',
              value: '4.8',
              icon: Icons.star_outline,
            ),
          ],
        );
      },
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: colorScheme.primary),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: theme.textTheme.headlineSmall),
                Text(label, style: theme.textTheme.bodyMedium),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child, this.trailing});

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.icon,
    required this.name,
    required this.price,
    required this.stock,
    required this.status,
  });

  final IconData icon;
  final String name;
  final String price;
  final String stock;
  final String status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: colorScheme.secondaryContainer,
                  foregroundColor: colorScheme.onSecondaryContainer,
                  child: Icon(icon),
                ),
                const Spacer(),
                Chip(label: Text(status)),
              ],
            ),
            const Spacer(),
            Text(name, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(stock, style: theme.textTheme.bodySmall),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(price, style: theme.textTheme.headlineSmall),
                const Spacer(),
                IconButton.filledTonal(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}

class _OrderTile extends StatelessWidget {
  const _OrderTile({
    required this.order,
    required this.customer,
    required this.total,
    required this.status,
  });

  final String order;
  final String customer;
  final String total;
  final String status;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(child: Icon(Icons.receipt_long)),
      title: Text('$order · $customer'),
      subtitle: Text(status),
      trailing: Text(total, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}

class _PreviewDestination {
  const _PreviewDestination(this.label, this.icon, this.selectedIcon);

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}
