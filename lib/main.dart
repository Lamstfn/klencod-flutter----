
import 'package:flutter/material.dart';

void main() {
  runApp(const LamsetFanApp());
}

const Color cream = Color(0xFFF7F3EB);
const Color beige = Color(0xFFE8DDCC);
const Color gold = Color(0xFFB69A65);
const Color charcoal = Color(0xFF252525);
const Color olive = Color(0xFF72745B);

class LamsetFanApp extends StatelessWidget {
  const LamsetFanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'لمسة فن',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        fontFamily: 'Cairo',
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          surface: cream,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTab = 0;
  String selectedCategory = 'الكل';

  final List<Map<String, dynamic>> categories = [
    {'name': 'الكل', 'icon': Icons.grid_view_rounded},
    {'name': 'غرف النوم', 'icon': Icons.bed_outlined},
    {'name': 'الدواليب', 'icon': Icons.door_sliding_outlined},
    {'name': 'الطاولات', 'icon': Icons.table_restaurant_outlined},
    {'name': 'التسريحات', 'icon': Icons.desk_outlined},
    {'name': 'الديكورات', 'icon': Icons.chair_outlined},
    {'name': 'كوش المناسبات', 'icon': Icons.local_florist_outlined},
    {'name': 'الحديد والخشب', 'icon': Icons.handyman_outlined},
  ];

  final List<Map<String, dynamic>> products = [
    {'name': 'غرف نوم عصرية', 'category': 'غرف النوم', 'icon': Icons.bed},
    {'name': 'دواليب مودرن', 'category': 'الدواليب', 'icon': Icons.door_sliding},
    {'name': 'طاولات استقبال', 'category': 'الطاولات', 'icon': Icons.table_restaurant},
    {'name': 'تسريحات أنيقة', 'category': 'التسريحات', 'icon': Icons.desk},
    {'name': 'ديكورات منزلية', 'category': 'الديكورات', 'icon': Icons.chair},
    {'name': 'كوش مناسبات', 'category': 'كوش المناسبات', 'icon': Icons.local_florist},
    {'name': 'أعمال الحديد والخشب', 'category': 'الحديد والخشب', 'icon': Icons.handyman},
  ];

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, textAlign: TextAlign.center),
        backgroundColor: charcoal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleProducts = selectedCategory == 'الكل'
        ? products
        : products.where((p) => p['category'] == selectedCategory).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: cream,
          elevation: 0,
          title: Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: gold, width: 1.5),
                ),
                child: const Center(
                  child: Text(
                    'LF',
                    style: TextStyle(
                      color: gold,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'لمسة فن',
                    style: TextStyle(
                      color: charcoal,
                      fontWeight: FontWeight.bold,
                      fontSize: 21,
                    ),
                  ),
                  Text(
                    'للحديد والخشب والديكورات',
                    style: TextStyle(color: olive, fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
        ),
        body: IndexedStack(
          index: selectedTab,
          children: [
            buildHome(visibleProducts),
            buildProducts(visibleProducts),
            buildContact(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color(0xFF258D55),
          foregroundColor: Colors.white,
          onPressed: () => showMessage(
            'للتواصل عبر واتساب: 00967730772670',
          ),
          child: const Icon(Icons.chat, size: 28),
        ),
        bottomNavigationBar: NavigationBar(
          backgroundColor: Colors.white,
          indicatorColor: beige,
          selectedIndex: selectedTab,
          onDestinationSelected: (index) {
            setState(() => selectedTab = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: gold),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.grid_view_outlined),
              selectedIcon: Icon(Icons.grid_view, color: gold),
              label: 'المنتجات',
            ),
            NavigationDestination(
              icon: Icon(Icons.contact_page_outlined),
              selectedIcon: Icon(Icons.contact_page, color: gold),
              label: 'تواصل معنا',
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHome(List<Map<String, dynamic>> visibleProducts) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF34332E), Color(0xFF20201D)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'لمسة فن',
                style: TextStyle(
                  color: Color(0xFFD5BD8B),
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'نصنع الجمال.. ونصمم التفاصيل',
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
              const SizedBox(height: 18),
              OutlinedButton(
                onPressed: () {
                  setState(() => selectedTab = 1);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: gold),
                ),
                child: const Text('اكتشف منتجاتنا'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        sectionTitle('أقسام المنتجات'),
        const SizedBox(height: 13),
        SizedBox(
          height: 105,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final item = categories[index];
              final active = selectedCategory == item['name'];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategory = item['name'];
                    selectedTab = 1;
                  });
                },
                child: Container(
                  width: 88,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: active ? beige : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: active ? gold : const Color(0xFFE7E1D8),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(item['icon'], color: olive, size: 29),
                      const SizedBox(height: 7),
                      Text(
                        item['name'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 25),
        sectionTitle('منتجاتنا المميزة'),
        const SizedBox(height: 13),
        productGrid(visibleProducts),
        const SizedBox(height: 22),
        contactBanner(),
      ],
    );
  }

  Widget buildProducts(List<Map<String, dynamic>> visibleProducts) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        sectionTitle('معرض منتجات لمسة فن'),
        const SizedBox(height: 15),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: categories.map((item) {
            return ChoiceChip(
              label: Text(item['name']),
              selected: selectedCategory == item['name'],
              selectedColor: beige,
              onSelected: (_) {
                setState(() => selectedCategory = item['name']);
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 18),
        productGrid(visibleProducts),
      ],
    );
  }

  Widget productGrid(List<Map<String, dynamic>> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.85,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        final product = items[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: const Color(0xFFE8E0D4)),
          ),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: cream,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(
                    product['icon'],
                    size: 65,
                    color: gold,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  product['name'],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildContact() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        const Icon(Icons.diamond_outlined, color: gold, size: 65),
        const SizedBox(height: 12),
        const Text(
          'تواصل مع لمسة فن',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: charcoal,
          ),
        ),
        const SizedBox(height: 25),
        contactTile(Icons.phone, 'واتساب / اتصال', '00967730772670'),
        contactTile(Icons.camera_alt_outlined, 'Instagram', 'Lamst_fn77'),
        contactTile(Icons.facebook, 'Facebook', 'لمسة فن'),
        contactTile(
          Icons.location_on_outlined,
          'موقعنا',
          'تعز - الحوبان - شارع البريد',
        ),
        const SizedBox(height: 25),
        contactBanner(),
      ],
    );
  }

  Widget contactTile(IconData icon, String title, String value) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: Icon(icon, color: gold, size: 28),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
        trailing: const Icon(Icons.arrow_back_ios_new, size: 15),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 19,
        color: charcoal,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget contactBanner() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: beige,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        children: [
          Text(
            'لمسة فن',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: charcoal,
            ),
          ),
          SizedBox(height: 7),
          Text(
            'للحديد والخشب والديكورات',
            style: TextStyle(color: olive),
          ),
          SizedBox(height: 8),
          Text(
            'تعز - الحوبان - شارع البريد',
            style: TextStyle(fontSize: 12, color: charcoal),
          ),
        ],
      ),
    );
  }
}