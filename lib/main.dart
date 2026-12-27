import 'package:flutter/material.dart';

void main() {
  runApp(const SkyKomputerApp());
}

/// Warna identitas Skykomputer.
/// Basis terang cyan pucat, teal sebagai warna utama, navy untuk judul
/// dan panel besar. Pola visualnya mengikuti acuan kejarnip.id.
class SkyColors {
  static const Color background = Color(0xFFEEF6F7);
  static const Color surface = Colors.white;
  static const Color mint = Color(0xFFE3F2F2);
  static const Color teal = Color(0xFF0E7C8C);
  static const Color tealLight = Color(0xFF14919B);
  static const Color navy = Color(0xFF0A2E4A);
  static const Color sky = Color(0xFF6BB8CC);
  static const Color border = Color(0xFFDCE9EC);
  static const Color muted = Color(0xFF4A6572);
  static const Color green = Color(0xFF1E8E5A);
  static const Color amber = Color(0xFFB7791F);
}

/// Aplikasi pemesanan sederhana untuk toko Skykomputer.
/// Semua kode diletakkan dalam satu file agar mudah dipelajari.
class SkyKomputerApp extends StatelessWidget {
  const SkyKomputerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme =
        ColorScheme.fromSeed(seedColor: SkyColors.teal).copyWith(
      primary: SkyColors.teal,
      onPrimary: Colors.white,
      surface: SkyColors.surface,
      onSurface: SkyColors.navy,
      surfaceContainerLow: SkyColors.background,
      outlineVariant: SkyColors.border,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Skykomputer',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: SkyColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: SkyColors.surface,
          foregroundColor: SkyColors.navy,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: SkyColors.navy,
            fontSize: 19,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: SkyColors.teal,
            foregroundColor: Colors.white,
            minimumSize: const Size(0, 48),
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
            shape: const StadiumBorder(),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF4FAFB),
          labelStyle: const TextStyle(color: SkyColors.muted),
          prefixIconColor: SkyColors.teal,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: SkyColors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: SkyColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: SkyColors.teal, width: 1.6),
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: SkyColors.navy,
          contentTextStyle: const TextStyle(color: Colors.white),
          actionTextColor: SkyColors.sky,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

/// Model data produk.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.stock,
    required this.icon,
    required this.color,
  });

  final int id;
  final String name;
  final String category;
  final String description;
  final int price;
  final int stock;
  final IconData icon;
  final Color color;
}

/// Data produk contoh. Nama, harga, dan stok bisa diganti sesuai kebutuhan.
const List<Product> products = [
  Product(
    id: 1,
    name: 'Laptop ASUS Vivobook 14',
    category: 'Laptop',
    description: 'Intel Core i5, RAM 16 GB, SSD 512 GB',
    price: 8499000,
    stock: 8,
    icon: Icons.laptop_mac_outlined,
    color: SkyColors.teal,
  ),
  Product(
    id: 2,
    name: 'Laptop Lenovo IdeaPad Slim 3',
    category: 'Laptop',
    description: 'AMD Ryzen 5, RAM 8 GB, SSD 512 GB',
    price: 6999000,
    stock: 10,
    icon: Icons.laptop_outlined,
    color: Color(0xFF2F6F9F),
  ),
  Product(
    id: 3,
    name: 'PC Gaming Rakitan Sky Pro',
    category: 'Komputer',
    description: 'Intel Core i5, RTX 4060, RAM 16 GB, SSD 1 TB',
    price: 12499000,
    stock: 4,
    icon: Icons.desktop_windows_outlined,
    color: Color(0xFF5B5BD6),
  ),
  Product(
    id: 4,
    name: 'Monitor LED 24 Inch Full HD',
    category: 'Elektronik',
    description: 'IPS, 100 Hz, HDMI dan DisplayPort',
    price: 1599000,
    stock: 15,
    icon: Icons.monitor_outlined,
    color: SkyColors.tealLight,
  ),
  Product(
    id: 5,
    name: 'Keyboard Mechanical RGB',
    category: 'Aksesoris',
    description: 'Switch blue, lampu RGB, kabel USB-C',
    price: 449000,
    stock: 25,
    icon: Icons.keyboard_outlined,
    color: Color(0xFFC2691E),
  ),
  Product(
    id: 6,
    name: 'Mouse Wireless Silent',
    category: 'Aksesoris',
    description: '1600 DPI, baterai tahan lama, klik senyap',
    price: 149000,
    stock: 40,
    icon: Icons.mouse_outlined,
    color: SkyColors.green,
  ),
  Product(
    id: 7,
    name: 'SSD NVMe 512 GB',
    category: 'Komputer',
    description: 'PCIe Gen 4, kecepatan baca hingga 5000 MB/s',
    price: 649000,
    stock: 20,
    icon: Icons.storage_outlined,
    color: Color(0xFF1B8CA8),
  ),
  Product(
    id: 8,
    name: 'Headset Gaming 7.1',
    category: 'Aksesoris',
    description: 'Mikrofon jernih dan suara surround 7.1',
    price: 399000,
    stock: 18,
    icon: Icons.headset_outlined,
    color: Color(0xFFB84A7A),
  ),
  Product(
    id: 9,
    name: 'Printer Ink Tank Warna',
    category: 'Elektronik',
    description: 'Cetak, scan, dan fotokopi dengan Wi-Fi',
    price: 2299000,
    stock: 6,
    icon: Icons.print_outlined,
    color: Color(0xFF7A5A3A),
  ),
];

const List<String> categories = [
  'Semua',
  'Laptop',
  'Komputer',
  'Aksesoris',
  'Elektronik',
];

/// Mengubah angka menjadi format Rupiah, contoh: Rp 1.599.000
String formatRupiah(int value) {
  final String text = value.toString();
  final String formatted = text.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (Match match) => '.',
  );
  return 'Rp $formatted';
}

/// Label kecil uppercase teal di atas judul section.
class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: SkyColors.teal,
        fontSize: 12,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.4,
      ),
    );
  }
}

/// Judul section: eyebrow + judul navy tebal.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Eyebrow(eyebrow),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  color: SkyColors.navy,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null)
          Text(
            trailing!,
            style: const TextStyle(
              color: SkyColors.muted,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}

/// Dekorasi kartu standar: putih, radius 20, border pucat, bayangan lembut.
BoxDecoration skyCardDecoration({double radius = 20}) {
  return BoxDecoration(
    color: SkyColors.surface,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: SkyColors.border),
    boxShadow: [
      BoxShadow(
        color: SkyColors.navy.withValues(alpha: 0.05),
        blurRadius: 18,
        offset: const Offset(0, 6),
      ),
    ],
  );
}

/// Halaman utama yang berisi daftar produk.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _selectedCategory = 'Semua';
  String _searchKeyword = '';
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _catalogKey = GlobalKey();

  // Keranjang disimpan sebagai pasangan id produk dan jumlahnya.
  // Contoh: {1: 2} artinya produk id 1 dipesan sebanyak 2.
  final Map<int, int> _cart = {};

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  int get _cartCount {
    return _cart.values.fold(0, (int total, int quantity) {
      return total + quantity;
    });
  }

  List<Product> get _filteredProducts {
    return products.where((Product product) {
      final bool matchesCategory =
          _selectedCategory == 'Semua' ||
          product.category == _selectedCategory;
      final String keyword = _searchKeyword.toLowerCase();
      final bool matchesSearch =
          product.name.toLowerCase().contains(keyword) ||
          product.category.toLowerCase().contains(keyword) ||
          product.description.toLowerCase().contains(keyword);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _addToCart(Product product) {
    final int currentQuantity = _cart[product.id] ?? 0;
    if (currentQuantity >= product.stock) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Stok ${product.name} hanya ${product.stock} unit',
          ),
        ),
      );
      return;
    }

    setState(() {
      _cart[product.id] = currentQuantity + 1;
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} masuk ke keranjang'),
        action: SnackBarAction(
          label: 'Lihat Keranjang',
          onPressed: _openCart,
        ),
      ),
    );
  }

  Future<void> _openCart() async {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) {
          return CartPage(cart: _cart);
        },
      ),
    );

    // Perbarui angka pada ikon keranjang setelah kembali dari halaman cart.
    if (mounted) {
      setState(() {});
    }
  }

  void _scrollToCatalog() {
    final BuildContext? catalogContext = _catalogKey.currentContext;
    if (catalogContext != null) {
      Scrollable.ensureVisible(
        catalogContext,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOut,
        alignment: 0.02,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final bool isDesktop = screenWidth >= 1000;
    final int columnCount = isDesktop
        ? 4
        : screenWidth >= 700
        ? 3
        : 2;
    final double horizontalPadding = screenWidth >= 900 ? 40 : 16;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [SkyColors.teal, SkyColors.tealLight],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.computer_outlined,
                color: Colors.white,
                size: 21,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Skykomputer'),
                Text(
                  'Toko komputer & elektronik',
                  style: TextStyle(
                    color: SkyColors.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: SkyColors.mint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: IconButton(
              tooltip: 'Keranjang belanja',
              onPressed: _openCart,
              icon: Badge(
                isLabelVisible: _cartCount > 0,
                backgroundColor: SkyColors.teal,
                label: Text('$_cartCount'),
                child: const Icon(
                  Icons.shopping_cart_outlined,
                  color: SkyColors.navy,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: ListView(
            controller: _scrollController,
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              18,
              horizontalPadding,
              28,
            ),
            children: [
              _HeroPanel(
                isWide: screenWidth >= 700,
                onSeeCatalog: _scrollToCatalog,
                onOpenCart: _openCart,
              ),
              const SizedBox(height: 16),
              const _FeatureRow(),
              const SizedBox(height: 24),
              TextField(
                onChanged: (String value) {
                  setState(() {
                    _searchKeyword = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Cari laptop, mouse, monitor...',
                  hintStyle: const TextStyle(color: SkyColors.muted),
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: SkyColors.surface,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(999),
                    borderSide: const BorderSide(color: SkyColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(999),
                    borderSide: const BorderSide(color: SkyColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(999),
                    borderSide: const BorderSide(
                      color: SkyColors.teal,
                      width: 1.6,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 26),
              const SectionHeader(eyebrow: 'KATEGORI', title: 'Pilih kategori'),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((String category) {
                    final bool selected = _selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: selected,
                        showCheckmark: false,
                        backgroundColor: SkyColors.surface,
                        selectedColor: SkyColors.teal,
                        side: BorderSide(
                          color: selected
                              ? SkyColors.teal
                              : SkyColors.border,
                        ),
                        shape: const StadiumBorder(),
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : SkyColors.navy,
                          fontWeight: FontWeight.w700,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        onSelected: (_) {
                          setState(() {
                            _selectedCategory = category;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 26),
              SectionHeader(
                key: _catalogKey,
                eyebrow: 'KATALOG',
                title: 'Produk pilihan',
                trailing: '${_filteredProducts.length} produk',
              ),
              const SizedBox(height: 14),
              if (_filteredProducts.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: skyCardDecoration(),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.search_off_outlined,
                        size: 44,
                        color: SkyColors.teal,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Produk yang dicari tidak ditemukan.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: SkyColors.navy,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Coba kata kunci atau kategori lain.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: SkyColors.muted),
                      ),
                    ],
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _filteredProducts.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columnCount,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: screenWidth < 450 ? 332 : 344,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    final Product product = _filteredProducts[index];
                    return ProductCard(
                      product: product,
                      onAddToCart: () => _addToCart(product),
                    );
                  },
                ),
              const SizedBox(height: 22),
              const Text(
                'Data produk pada aplikasi ini adalah data contoh '
                'untuk keperluan tugas.',
                textAlign: TextAlign.center,
                style: TextStyle(color: SkyColors.muted, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Panel hero gradasi navy-teal dengan headline dan CTA putih.
class _HeroPanel extends StatelessWidget {
  const _HeroPanel({
    required this.isWide,
    required this.onSeeCatalog,
    required this.onOpenCart,
  });

  final bool isWide;
  final VoidCallback onSeeCatalog;
  final VoidCallback onOpenCart;

  @override
  Widget build(BuildContext context) {
    final Widget textContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.25),
            ),
          ),
          child: const Text(
            'TOKO KOMPUTER & ELEKTRONIK',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 16),
        RichText(
          text: const TextSpan(
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              height: 1.15,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
            children: [
              TextSpan(text: 'Laptop & PC impian,\n'),
              TextSpan(
                text: 'lebih mudah',
                style: TextStyle(color: SkyColors.sky),
              ),
              TextSpan(text: ' dipesan.'),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Pilih produk, masukkan ke keranjang, lalu checkout '
          'langsung dari aplikasi Skykomputer.',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.82),
            fontSize: 15,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            FilledButton(
              onPressed: onSeeCatalog,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: SkyColors.navy,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 14,
                ),
              ),
              child: const Text('Lihat Katalog'),
            ),
            OutlinedButton(
              onPressed: onOpenCart,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(
                  color: Colors.white.withValues(alpha: 0.55),
                ),
                minimumSize: const Size(0, 48),
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 14,
                ),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: const Text('Keranjang'),
            ),
          ],
        ),
      ],
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [SkyColors.navy, SkyColors.teal],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: SkyColors.navy.withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: isWide
          ? Row(
              children: [
                Expanded(child: textContent),
                const SizedBox(width: 28),
                Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.20),
                    ),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.laptop_mac_outlined,
                        size: 84,
                        color: Colors.white,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Laptop • PC • Aksesoris',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          : textContent,
    );
  }
}

/// Baris fitur aplikasi: label generik, tanpa klaim angka.
class _FeatureRow extends StatelessWidget {
  const _FeatureRow();

  @override
  Widget build(BuildContext context) {
    const List<(IconData, String, String)> features = [
      (Icons.grid_view_outlined, 'Katalog lengkap', 'Laptop sampai aksesoris'),
      (Icons.shopping_bag_outlined, 'Checkout mudah', 'Form singkat, langsung pesan'),
      (Icons.payments_outlined, 'Pilihan pembayaran', 'Transfer, e-wallet, di toko'),
    ];

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth < 560) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: features.map((feature) {
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: SizedBox(
                    width: 224,
                    child: _FeatureCard(feature: feature),
                  ),
                );
              }).toList(),
            ),
          );
        }
        return Row(
          children: features.map((feature) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: feature == features.last ? 0 : 12,
                ),
                child: _FeatureCard(feature: feature),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.feature});

  final (IconData, String, String) feature;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: skyCardDecoration(),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: SkyColors.mint,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(feature.$1, color: SkyColors.teal),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  feature.$2,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: SkyColors.navy,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  feature.$3,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: SkyColors.muted,
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Kartu tampilan untuk satu produk.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  final Product product;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    final bool lowStock = product.stock <= 5;
    final Color stockColor = lowStock ? SkyColors.amber : SkyColors.green;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: skyCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 86,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  product.color.withValues(alpha: 0.14),
                  SkyColors.mint,
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(product.icon, size: 52, color: product.color),
          ),
          const SizedBox(height: 12),
          Text(
            product.category.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: SkyColors.teal,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            product.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: SkyColors.navy,
              fontSize: 15,
              height: 1.25,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            product.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: SkyColors.muted,
              fontSize: 12.5,
              height: 1.35,
            ),
          ),
          const Spacer(),
          Text(
            formatRupiah(product.price),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: SkyColors.navy,
              fontSize: 16,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: stockColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: stockColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    lowStock
                        ? 'Stok menipis: ${product.stock}'
                        : 'Stok tersedia: ${product.stock}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: stockColor,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onAddToCart,
              icon: const Icon(Icons.add_shopping_cart_outlined, size: 18),
              label: const Text(
                '+ Keranjang',
                maxLines: 1,
                style: TextStyle(fontSize: 14),
              ),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Halaman keranjang dan formulir pemesanan.
class CartPage extends StatefulWidget {
  const CartPage({super.key, required this.cart});

  final Map<int, int> cart;

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  String _paymentMethod = 'Transfer Bank';

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  List<Product> get _cartProducts {
    return products
        .where((Product product) => widget.cart.containsKey(product.id))
        .toList();
  }

  int get _totalPrice {
    int total = 0;
    for (final Product product in _cartProducts) {
      total += product.price * (widget.cart[product.id] ?? 0);
    }
    return total;
  }

  void _changeQuantity(Product product, int change) {
    final int newQuantity = (widget.cart[product.id] ?? 0) + change;
    if (newQuantity > product.stock) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Stok ${product.name} hanya ${product.stock} unit',
          ),
        ),
      );
      return;
    }
    setState(() {
      if (newQuantity <= 0) {
        widget.cart.remove(product.id);
      } else {
        widget.cart[product.id] = newQuantity;
      }
    });
  }

  Future<void> _checkout() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    bool orderConfirmed = false;

    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          icon: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: SkyColors.green.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_outline,
              color: SkyColors.green,
              size: 42,
            ),
          ),
          title: const Text(
            'Pesanan Berhasil!',
            style: TextStyle(
              color: SkyColors.navy,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: Text(
            'Terima kasih, ${_nameController.text}.\n\n'
            'Pesanan kamu di Skykomputer sudah kami terima.\n'
            'Metode pembayaran: $_paymentMethod\n'
            'Total pembayaran: ${formatRupiah(_totalPrice)}',
            style: const TextStyle(color: SkyColors.muted, height: 1.45),
          ),
          actions: [
            FilledButton(
              onPressed: () {
                orderConfirmed = true;
                Navigator.pop(dialogContext);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    if (orderConfirmed && mounted) {
      setState(() {
        widget.cart.clear();
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang & Pemesanan')),
      body: _cartProducts.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 420),
                  padding: const EdgeInsets.all(28),
                  decoration: skyCardDecoration(),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 76,
                        height: 76,
                        decoration: const BoxDecoration(
                          color: SkyColors.mint,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.shopping_cart_outlined,
                          size: 38,
                          color: SkyColors.teal,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Keranjang masih kosong',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: SkyColors.navy,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Silakan pilih produk terlebih dahulu.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: SkyColors.muted),
                      ),
                      const SizedBox(height: 18),
                      FilledButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Lihat Katalog'),
                      ),
                    ],
                  ),
                ),
              ),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
                  children: [
                    const SectionHeader(
                      eyebrow: 'KERANJANG',
                      title: 'Produk yang dipesan',
                    ),
                    const SizedBox(height: 14),
                    ..._cartProducts.map((Product product) {
                      final int quantity = widget.cart[product.id] ?? 0;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: skyCardDecoration(),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 52,
                                    height: 52,
                                    decoration: BoxDecoration(
                                      color: SkyColors.mint,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      product.icon,
                                      color: product.color,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.name,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            color: SkyColors.navy,
                                            fontWeight: FontWeight.w800,
                                            height: 1.25,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          formatRupiah(product.price),
                                          style: const TextStyle(
                                            color: SkyColors.muted,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    formatRupiah(product.price * quantity),
                                    style: const TextStyle(
                                      color: SkyColors.navy,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Jumlah',
                                    style: TextStyle(
                                      color: SkyColors.muted,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: SkyColors.background,
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: SkyColors.border,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          tooltip: 'Kurangi',
                                          constraints: const BoxConstraints(
                                            minWidth: 44,
                                            minHeight: 44,
                                          ),
                                          onPressed: () =>
                                              _changeQuantity(product, -1),
                                          icon: const Icon(
                                            Icons.remove,
                                            color: SkyColors.teal,
                                          ),
                                        ),
                                        Text(
                                          '$quantity',
                                          style: const TextStyle(
                                            color: SkyColors.navy,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        IconButton(
                                          tooltip: 'Tambah',
                                          constraints: const BoxConstraints(
                                            minWidth: 44,
                                            minHeight: 44,
                                          ),
                                          onPressed: () =>
                                              _changeQuantity(product, 1),
                                          icon: const Icon(
                                            Icons.add,
                                            color: SkyColors.teal,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 14),
                    const SectionHeader(
                      eyebrow: 'CHECKOUT',
                      title: 'Data pemesan',
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: skyCardDecoration(),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _nameController,
                              decoration: const InputDecoration(
                                labelText: 'Nama lengkap',
                                prefixIcon: Icon(Icons.person_outline),
                              ),
                              validator: (String? value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Nama wajib diisi';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              decoration: const InputDecoration(
                                labelText: 'Nomor WhatsApp',
                                prefixIcon: Icon(Icons.phone_outlined),
                              ),
                              validator: (String? value) {
                                final String phone = (value ?? '')
                                    .replaceAll(RegExp(r'[\s-]'), '');
                                if (phone.isEmpty) {
                                  return 'Nomor WhatsApp wajib diisi';
                                }
                                if (!RegExp(r'^\+?[0-9]{9,15}$')
                                    .hasMatch(phone)) {
                                  return 'Nomor WhatsApp tidak valid '
                                      '(9-15 digit angka)';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _addressController,
                              maxLines: 3,
                              decoration: const InputDecoration(
                                labelText: 'Alamat pengiriman',
                                prefixIcon: Icon(Icons.location_on_outlined),
                              ),
                              validator: (String? value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Alamat wajib diisi';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 14),
                            DropdownButtonFormField<String>(
                              initialValue: _paymentMethod,
                              decoration: const InputDecoration(
                                labelText: 'Metode pembayaran',
                                prefixIcon: Icon(Icons.payment_outlined),
                              ),
                              items: const [
                                DropdownMenuItem(
                                  value: 'Transfer Bank',
                                  child: Text('Transfer Bank'),
                                ),
                                DropdownMenuItem(
                                  value: 'E-Wallet',
                                  child: Text('E-Wallet'),
                                ),
                                DropdownMenuItem(
                                  value: 'Bayar di Toko',
                                  child: Text('Bayar di Toko'),
                                ),
                              ],
                              onChanged: (String? value) {
                                if (value != null) {
                                  setState(() {
                                    _paymentMethod = value;
                                  });
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [SkyColors.navy, SkyColors.teal],
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'TOTAL PEMBAYARAN',
                                  style: TextStyle(
                                    color: SkyColors.sky,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Sudah termasuk semua produk di keranjang',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Flexible(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerRight,
                              child: Text(
                                formatRupiah(_totalPrice),
                                maxLines: 1,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 21,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.4,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 54,
                      child: FilledButton.icon(
                        onPressed: _checkout,
                        icon: const Icon(Icons.shopping_bag_outlined),
                        label: const Text(
                          'Pesan Sekarang',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
