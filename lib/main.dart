import 'package:flutter/material.dart';

void main() => runApp(const CoffeeOrderApp());

class CoffeeOrderApp extends StatelessWidget {
  const CoffeeOrderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Order',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFFF5F5DC),
      ),
      home: const CoffeeListPage(),
    );
  }
}

// Model Data Coffee
class CoffeeItem {
  final IconData icon;
  final String name;
  final String description;
  final int price;
  final Color color;

  const CoffeeItem({
    required this.icon,
    required this.name,
    required this.description,
    required this.price,
    required this.color,
  });
}

class CoffeeListPage extends StatefulWidget {
  const CoffeeListPage({super.key});

  @override
  State<CoffeeListPage> createState() => _CoffeeListPageState();
}

class _CoffeeListPageState extends State<CoffeeListPage> {
  // Data list kopi
  final List<CoffeeItem> coffees = const [
    CoffeeItem(
      icon: Icons.local_cafe,
      name: "Espresso",
      description: "Kopi hitam pekat dengan rasa strong dan bold",
      price: 15000,
      color: Colors.brown,
    ),
    CoffeeItem(
      icon: Icons.coffee,
      name: "Cappuccino",
      description: "Espresso dengan susu steamed dan foam lembut",
      price: 22000,
      color: Colors.orange,
    ),
    CoffeeItem(
      icon: Icons.emoji_food_beverage,
      name: "Kopi Susu Gula Aren",
      description: "Kopi susu dengan gula aren asli yang manis",
      price: 18000,
      color: Colors.amber,
    ),
    CoffeeItem(
      icon: Icons.icecream,
      name: "Affogato",
      description: "Espresso dituang di atas es krim vanilla",
      price: 25000,
      color: Colors.purple,
    ),
    CoffeeItem(
      icon: Icons.coffee_maker,
      name: "Americano",
      description: "Espresso dengan air panas, rasa clean & strong",
      price: 17000,
      color: Colors.redAccent,
    ),
    CoffeeItem(
      icon: Icons.local_drink,
      name: "Cold Brew",
      description: "Kopi seduh dingin selama 12 jam, smooth & less acid",
      price: 20000,
      color: Colors.blue,
    ),
  ];

  int totalOrder = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("☕ Pesan Kopi"),
        centerTitle: true,
        backgroundColor: Colors.brown[700],
        actions: [
          // Badge total pesanan
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "$totalOrder Pesanan",
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Header dengan search
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.brown[100],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Cari kopi favoritmu...",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.filter_list),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // List kopi
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: coffees.length,
              itemBuilder: (context, index) {
                return _buildCoffeeCard(coffees[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  // Widget Card untuk setiap item kopi
  Widget _buildCoffeeCard(CoffeeItem coffee) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Icon 
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: coffee.color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              coffee.icon,
              size: 35,
              color: coffee.color,
            ),
          ),
          
          const SizedBox(width: 16),
          
          // 2. Judul & Deskripsi (Tengah - Expanded)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  coffee.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  coffee.description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  "Rp ${coffee.price.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
          
          // 3. Spacer & Tombol Pesan (Kanan)
          const Spacer(),
          Column(
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    totalOrder++;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${coffee.name} ditambahkan ke pesanan"),
                      backgroundColor: Colors.green,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                icon: const Icon(Icons.add_shopping_cart),
                color: Colors.brown[700],
                style: IconButton.styleFrom(
                  backgroundColor: Colors.brown[100],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Pesan",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.brown[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}