import 'package:flutter/material.dart';

void main() {
  runApp(const SkyKomputerApp());
}

/// Aplikasi pemesanan sederhana untuk toko Skykomputer.
/// Semua kode diletakkan dalam satu file agar mudah dipelajari.
class SkyKomputerApp extends StatelessWidget {
  const SkyKomputerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Skykomputer',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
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
    icon: Icons.laptop_mac,
    color: Colors.blue,
  ),
  Product(
    id: 2,
    name: 'Laptop Lenovo IdeaPad Slim 3',
    category: 'Laptop',
    description: 'AMD Ryzen 5, RAM 8 GB, SSD 512 GB',
    price: 6999000,
    stock: 10,
    icon: Icons.laptop,
    color: Colors.indigo,
  ),
  Product(
    id: 3,
    name: 'PC Gaming Rakitan Sky Pro',
    category: 'Komputer',
    description: 'Intel Core i5, RTX 4060, RAM 16 GB, SSD 1 TB',
    price: 12499000,
    stock: 4,
    icon: Icons.desktop_windows,
    color: Colors.deepPurple,
  ),
  Product(
    id: 4,
    name: 'Monitor LED 24 Inch Full HD',
    category: 'Elektronik',
    description: 'IPS, 100 Hz, HDMI dan DisplayPort',
    price: 1599000,
    stock: 15,
    icon: Icons.monitor,
    color: Colors.teal,
  ),
  Product(
    id: 5,
    name: 'Keyboard Mechanical RGB',
    category: 'Aksesoris',
    description: 'Switch blue, lampu RGB, kabel USB-C',
    price: 449000,
    stock: 25,
    icon: Icons.keyboard,
    color: Colors.orange,
  ),
  Product(
    id: 6,
    name: 'Mouse Wireless Silent',
    category: 'Aksesoris',
    description: '1600 DPI, baterai tahan lama, klik senyap',
    price: 149000,
    stock: 40,
    icon: Icons.mouse,
    color: Colors.green,
  ),
  Product(
    id: 7,
    name: 'SSD NVMe 512 GB',
    category: 'Komputer',
    description: 'PCIe Gen 4, kecepatan baca hingga 5000 MB/s',
    price: 649000,
    stock: 20,
    icon: Icons.storage,
    color: Colors.cyan,
  ),
  Product(
    id: 8,
    name: 'Headset Gaming 7.1',
    category: 'Aksesoris',
    description: 'Mikrofon jernih dan suara surround 7.1',
    price: 399000,
    stock: 18,
    icon: Icons.headset,
    color: Colors.pink,
  ),
  Product(
    id: 9,
    name: 'Printer Ink Tank Warna',
    category: 'Elektronik',
    description: 'Cetak, scan, dan fotokopi dengan Wi-Fi',
    price: 2299000,
    stock: 6,
    icon: Icons.print,
    color: Colors.brown,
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

/// Halaman utama yang berisi daftar produk.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _selectedCategory = 'Semua';
  String _searchKeyword = '';

  // Keranjang disimpan sebagai pasangan id produk dan jumlahnya.
  // Contoh: {1: 2} artinya produk id 1 dipesan sebanyak 2.
  final Map<int, int> _cart = {};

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
      final bool matchesSearch = product.name.toLowerCase().contains(
        _searchKeyword.toLowerCase(),
      );
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _addToCart(Product product) {
    setState(() {
      _cart[product.id] = (_cart[product.id] ?? 0) + 1;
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

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final int columnCount = screenWidth >= 1000
        ? 4
        : screenWidth >= 700
        ? 3
        : screenWidth >= 450
        ? 2
        : 1;
    final double horizontalPadding = screenWidth >= 900 ? 40 : 16;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.computer),
            SizedBox(width: 10),
            Text(
              'Skykomputer',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Keranjang belanja',
            onPressed: _openCart,
            icon: Badge(
              isLabelVisible: _cartCount > 0,
              label: Text('$_cartCount'),
              child: const Icon(Icons.shopping_cart),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Selamat datang di Skykomputer',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Pesan laptop, komputer, dan elektronik lainnya dengan mudah.',
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                TextField(
                  onChanged: (String value) {
                    setState(() {
                      _searchKeyword = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Cari laptop, mouse, monitor...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories.map((String category) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(category),
                          selected: _selectedCategory == category,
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
                const SizedBox(height: 16),
                const Text(
                  'Produk Pilihan',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: _filteredProducts.isEmpty
                      ? const Center(
                          child: Text('Produk yang dicari tidak ditemukan.'),
                        )
                      : GridView.builder(
                          padding: const EdgeInsets.only(bottom: 24),
                          itemCount: _filteredProducts.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: columnCount,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                mainAxisExtent: 345,
                              ),
                          itemBuilder: (BuildContext context, int index) {
                            final Product product = _filteredProducts[index];
                            return ProductCard(
                              product: product,
                              onAddToCart: () => _addToCart(product),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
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
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 105,
              width: double.infinity,
              decoration: BoxDecoration(
                color: product.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(product.icon, size: 64, color: product.color),
            ),
            const SizedBox(height: 12),
            Text(
              product.category,
              style: TextStyle(
                color: product.color,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              product.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              product.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.black54),
            ),
            const Spacer(),
            Text(
              formatRupiah(product.price),
              style: const TextStyle(
                color: Color(0xFF1565C0),
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              'Stok: ${product.stock}',
              style: const TextStyle(color: Colors.black54, fontSize: 13),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onAddToCart,
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Tambah ke Keranjang'),
              ),
            ),
          ],
        ),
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
    setState(() {
      final int newQuantity = (widget.cart[product.id] ?? 0) + change;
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
          icon: const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 52,
          ),
          title: const Text('Pesanan Berhasil!'),
          content: Text(
            'Terima kasih, ${_nameController.text}.\n\n'
            'Pesanan kamu di Skykomputer sudah kami terima.\n'
            'Metode pembayaran: $_paymentMethod\n'
            'Total pembayaran: ${formatRupiah(_totalPrice)}',
          ),
          actions: [
            ElevatedButton(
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
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: const Text('Keranjang & Pemesanan'),
      ),
      body: _cartProducts.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 72,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 14),
                  Text(
                    'Keranjang masih kosong',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text('Silakan pilih produk terlebih dahulu.'),
                ],
              ),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: ListView(
                  padding: const EdgeInsets.all(18),
                  children: [
                    const Text(
                      'Produk yang Dipesan',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ..._cartProducts.map((Product product) {
                      final int quantity = widget.cart[product.id] ?? 0;
                      return Card(
                        color: Colors.white,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: product.color.withValues(alpha: 0.14),
                            child: Icon(product.icon, color: product.color),
                          ),
                          title: Text(
                            product.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            '${formatRupiah(product.price)} x $quantity = '
                            '${formatRupiah(product.price * quantity)}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'Kurangi',
                                onPressed: () => _changeQuantity(product, -1),
                                icon: const Icon(Icons.remove_circle_outline),
                              ),
                              Text(
                                '$quantity',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              IconButton(
                                tooltip: 'Tambah',
                                onPressed: () => _changeQuantity(product, 1),
                                icon: const Icon(Icons.add_circle_outline),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 22),
                    const Text(
                      'Data Pemesan',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _nameController,
                                decoration: const InputDecoration(
                                  labelText: 'Nama lengkap',
                                  prefixIcon: Icon(Icons.person),
                                  border: OutlineInputBorder(),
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
                                  prefixIcon: Icon(Icons.phone),
                                  border: OutlineInputBorder(),
                                ),
                                validator: (String? value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Nomor WhatsApp wajib diisi';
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
                                  prefixIcon: Icon(Icons.location_on),
                                  border: OutlineInputBorder(),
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
                                  prefixIcon: Icon(Icons.payment),
                                  border: OutlineInputBorder(),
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
                    ),
                    const SizedBox(height: 18),
                    Card(
                      color: const Color(0xFFE3F2FD),
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total Pembayaran',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              formatRupiah(_totalPrice),
                              style: const TextStyle(
                                color: Color(0xFF1565C0),
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _checkout,
                        icon: const Icon(Icons.shopping_bag),
                        label: const Text(
                          'Pesan Sekarang',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }
}
