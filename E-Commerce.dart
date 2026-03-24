import 'package:flutter/material.dart';

void main() {
  runApp(EcommerceApp());
}

class EcommerceApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  final List products = [
    {
      "name": "Shoes",
      "price": "₹1999",
      "image":
          "https://tiimg.tistatic.com/fp/1/007/684/sturdy-construction-slip-resistance-red-black-white-casual-wear-mens-sneaker-shoes-290.jpg",
    },
    {
      "name": "Watch",
      "price": "₹2999",
      "image":
          "https://i5.walmartimages.com/seo/POEDAGAR-Men-Watch-Top-Brand-Luxury-Waterproof-Luminous-Men-Stainless-Quartz-Wristwatch-Sport-Man-Watch-Date-Week-Business-Clock_d34c8383-bdf1-44f5-ae97-16cf7ce6cb13.13c5303b27ce40c81309ab2a6e75c80d.jpeg",
    },
    {
      "name": "Headphone",
      "price": "₹1499",
      "image":
          "https://m.media-amazon.com/images/I/610ub5kytVL.jpg",
    },
    {
      "name": "Bag",
      "price": "₹999",
      "image":
          "https://skybags.co.in/cdn/shop/files/SkybagsGRAD04.png?v=1705665469",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("E-Commerce UI"), centerTitle: true),

      body: GridView.builder(
        padding: EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),

            child: Column(
              children: [
                Expanded(
                  child: Image.network(
                    products[index]["image"],
                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  products[index]["name"],
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                Text(
                  products[index]["price"],
                  style: TextStyle(color: Colors.green, fontSize: 16),
                ),

                ElevatedButton(onPressed: () {}, child: Text("Add to Cart")),

                SizedBox(height: 5),
              ],
            ),
          );
        },
      ),
    );
  }
}
