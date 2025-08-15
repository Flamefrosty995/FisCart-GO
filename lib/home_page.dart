import 'package:flutter/material.dart';
import 'product_detail_page.dart';
import 'models/product.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int halamanAktif = 0;

  final List<String> namaProduk = [
    'Kaos Keren',
    'Celana Jeans',
    'Sepatu Sport',
    'Tas Sekolah',
    'Jaket Hoodie',
    'Jam Tangan',
  ];

  final List<String> id = ['1', '2', '3', '4', '5', '6'];

  final List<String> hargaProduk = [
    'Rp 50.000',
    'Rp 150.000',
    'Rp 200.000',
    'Rp 75.000',
    'Rp 125.000',
    'Rp 35.000',
  ];

  final List<String> gambarProduk = [
    'assets/img/tshirt.jpg',
    'assets/img/jeans.jpg',
    'assets/img/shoes.jpg',
    'assets/img/bag.jpg',
    'assets/img/hoodie.jpg',
    'assets/img/watch.jpg',
  ];

  late List<double> hargaDouble;
  late List<Product> products;

  @override
  void initState() {
    super.initState();
    hargaDouble = hargaProduk.map((priceString) {
      return double.parse(
        priceString.replaceAll('Rp ', '').replaceAll('.', ''),
      );
    }).toList();

    products = List.generate(namaProduk.length, (index) {
      return Product(
        id: id[index],
        name: namaProduk[index],
        price: hargaDouble[index],
        image: gambarProduk[index],
        rating: 4.5,
        description: 'Produk berkualitas tinggi dengan bahan premium',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FisCart GO', style: TextStyle(color: Colors.white)),
        centerTitle: false,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange[700]!, Colors.orange[400]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {}
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Promo Card
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: const EdgeInsets.only(bottom: 16.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16.0),
                  alignment: Alignment.center,
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '🎉 Promo Spesial Minggu Ini! 🎉',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Dapatkan diskon hingga 50% untuk produk pilihan kami. Jangan lewatkan kesempatan ini!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ),

              const Text(
                'Produk Terpopuler',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: namaProduk.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductDetailPage(product: products[index]),
                          ),
                        );
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              child: Image.asset(
                                gambarProduk[index],
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.broken_image,
                                    size: 60,
                                  );
                                },
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  namaProduk[index],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  hargaProduk[index],
                                  style: const TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(top: 12), // add top/bottom padding
        color: Colors.orange[600],
        child: BottomNavigationBar(
          backgroundColor: Colors.orange[600],
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          currentIndex: halamanAktif,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          onTap: (index) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            setState(() {
              halamanAktif = index;
            });

            if (index == 0) {
            } else if (index == 1) {
              Navigator.pushNamed(context, '/cart');
            } else if (index == 2) {
              Navigator.pushNamed(context, '/chat-List');
            } else if (index == 3) {
              Navigator.pushNamed(context, '/fav');
            } else if (index == 4) {
              Navigator.pushNamed(context, '/profile');
            }
          },
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home, color: Colors.white,),
              label: 'Beranda',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart, color: Colors.white,),
              label: 'Cart'
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.chat, color: Colors.white,),
              label: 'Chat'
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.favorite, color: Colors.white,),
              label: 'Favorit',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person , color: Colors.white,),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
