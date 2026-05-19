import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentBanner = 0;
  int _selectedNavIndex = 0;

  final List<String> _tabs = ['Semua', 'Elektronik', 'Fashion', 'Rumah', 'Beauty'];

  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.phone_android, 'label': 'Elektronik'},
    {'icon': Icons.checkroom, 'label': 'Fashion'},
    {'icon': Icons.home, 'label': 'Rumah'},
    {'icon': Icons.face_retouching_natural, 'label': 'Beauty'},
    {'icon': Icons.sports_soccer, 'label': 'Sport'},
    {'icon': Icons.fastfood, 'label': 'Makanan'},
  ];

  final List<Color> _bannerColors = [
    const Color(0xFFEE4D2D),
    const Color(0xFF1A73E8),
    const Color(0xFF34A853),
  ];

  final List<String> _bannerTexts = [
    '🔥 Flash Sale — Diskon hingga 90%!',
    '🎉 Gratis Ongkir ke seluruh Indonesia',
    '💚 Belanja Hemat, Voucher s/d Rp100rb',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Product> get _filteredProducts {
    final tab = _tabs[_tabController.index];
    if (tab == 'Semua') return dummyProducts;
    return dummyProducts.where((p) => p.category == tab).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      // ── AppBar ──────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: const Color(0xFFEE4D2D),
        elevation: 0,
        title: Container(
          height: 36,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'Cari produk...',
              hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
              prefixIcon: Icon(Icons.search, size: 20, color: Colors.grey),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 8),
            ),
          ),
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined,
                    color: Colors.white),
                onPressed: () {},
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Colors.yellow,
                    shape: BoxShape.circle,
                  ),
                  child: const Text('2',
                      style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ],
      ),

      // ── Body ────────────────────────────────────────────
      body: Column(
        children: [
          // TabBar
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: const Color(0xFFEE4D2D),
              unselectedLabelColor: Colors.grey,
              indicatorColor: const Color(0xFFEE4D2D),
              labelStyle: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.bold),
              unselectedLabelStyle: const TextStyle(fontSize: 13),
              tabs: _tabs.map((t) => Tab(text: t)).toList(),
            ),
          ),

          // Konten yang bisa scroll
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 8),

                  // ── Banner Promo ──────────────────────
                  _buildBanner(),
                  const SizedBox(height: 8),

                  // ── Kategori ─────────────────────────
                  _buildCategories(),
                  const SizedBox(height: 8),

                  // ── Grid Produk ───────────────────────
                  _buildProductGrid(),
                ],
              ),
            ),
          ),
        ],
      ),

      // ── Bottom Navigation ────────────────────────────────
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedNavIndex,
        onTap: (i) => setState(() => _selectedNavIndex = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFEE4D2D),
        unselectedItemColor: Colors.grey,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cari'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Saya'),
        ],
      ),
    );
  }

  // ── Widget Banner ──────────────────────────────────────
  Widget _buildBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      height: 140,
      child: PageView.builder(
        itemCount: _bannerColors.length,
        onPageChanged: (i) => setState(() => _currentBanner = i),
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: _bannerColors[index],
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Text(
              _bannerTexts[index],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          );
        },
      ),
    );
  }

  // ── Widget Kategori ────────────────────────────────────
  Widget _buildCategories() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 12, bottom: 8),
            child: Text('Kategori',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ),
          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFEDE8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(cat['icon'] as IconData,
                            color: const Color(0xFFEE4D2D), size: 24),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        cat['label'] as String,
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ── Widget Grid Produk ─────────────────────────────────
  Widget _buildProductGrid() {
    final products = _filteredProducts;
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 4, bottom: 8),
            child: Text('Produk Untukmu',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ),
          products.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: Text('Tidak ada produk di kategori ini',
                        style: TextStyle(color: Colors.grey)),
                  ),
                )
              : GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.72,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    return ProductCard(product: products[index]);
                  },
                ),
        ],
      ),
    );
  }
}