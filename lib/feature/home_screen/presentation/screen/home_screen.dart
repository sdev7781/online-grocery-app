
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../product/presentation/screens/product1.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      'All',
      'Combos',
      'Sliders',
      'Classic',
    ];

    final burgers = [
      {
        'name': 'Cheeseburger',
        'sub': "Wendy's Burger",
        'rate': '4.9',
        'image': 'assets/images/burger.png',
      },
      {
        'name': 'Veggie Burger',
        'sub': 'Fresh Vegetable Burger',
        'rate': '4.8',
        'image': 'assets/images/burger.png',
      },
      {
        'name': 'Chicken Burger',
        'sub': 'Crispy Chicken Burger',
        'rate': '4.6',
        'image': 'assets/images/burger.png',
      },
      {
        'name': 'Classic Burger',
        'sub': 'Traditional Burger',
        'rate': '4.5',
        'image': 'assets/images/burger.png',
      },
      {
        'name': 'Double Burger',
        'sub': 'Double Cheese Burger',
        'rate': '4.9',
        'image': 'assets/images/burger.png',
      },
      {
        'name': 'Spicy Burger',
        'sub': 'Hot and Spicy Burger',
        'rate': '4.7',
        'image': 'assets/images/burger.png',
      },
      {
        'name': 'Crispy Burger',
        'sub': 'Crunchy Chicken Burger',
        'rate': '4.8',
        'image': 'assets/images/burger.png',
      },
      {
        'name': 'Special Burger',
        'sub': 'Chef Special Burger',
        'rate': '4.9',
        'image': 'assets/images/burger.png',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FC),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Header
                ListTile(
                  contentPadding: EdgeInsets.zero,

                  title: Text(
                    'Foodgo',
                    style: GoogleFonts.lobster(
                      fontSize: 38,
                    ),
                  ),

                  subtitle: Text(
                    'Order your favourite food!',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                    ),
                  ),

                  trailing: const CircleAvatar(
                    radius: 22,
                    backgroundColor: Color(0xFFEEDFFF),
                    child: Icon(
                      Icons.person,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // Search Bar
                Row(
                  children: [

                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search',
                          prefixIcon: const Icon(Icons.search),

                          filled: true,
                          fillColor: Colors.white,

                          contentPadding:
                          const EdgeInsets.symmetric(vertical: 12),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Container(
                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: const Icon(
                        Icons.tune,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // Categories
                SizedBox(
                  height: 40,

                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,

                    itemBuilder: (context, i) {

                      return Padding(
                        padding: const EdgeInsets.only(right: 8),

                        child: Chip(
                          label: Text(categories[i]),

                          backgroundColor: i == 0
                              ? Colors.red
                              : Colors.grey.shade200,

                          labelStyle: TextStyle(
                            color: i == 0
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 18),

                // Section Heading
                Text(
                  'Popular Burgers',
                  style: GoogleFonts.poppins(
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                // Burger Grid
                GridView.builder(
                  shrinkWrap: true,

                  physics:
                  const NeverScrollableScrollPhysics(),

                  itemCount: burgers.length,

                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.82,
                  ),

                  itemBuilder: (context, i) {

                    return InkWell(
                      borderRadius: BorderRadius.circular(14),

                      // Navigate to ProductScreen
                      onTap: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                            const ProductScreen(),
                          ),
                        );

                      },

                      child: Card(
                        elevation: 2,
                        color: const Color(0xFFFFF7FF),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),

                        child: Padding(
                          padding: const EdgeInsets.all(10),

                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                              // Burger Image
                              Expanded(
                                child: Center(
                                  child: Image.asset(
                                    burgers[i]['image']!,
                                    width: double.infinity,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 5),

                              // Burger Name
                              Text(
                                burgers[i]['name']!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,

                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              // Description
                              Text(
                                burgers[i]['sub']!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,

                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey,
                                ),
                              ),

                              const SizedBox(height: 5),

                              // Rating and Favorite
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,

                                children: [

                                  Text(
                                    '⭐ ${burgers[i]['rate']}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                    ),
                                  ),

                                  const Icon(
                                    Icons.favorite_border,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),

      // Floating Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.red,

        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),

      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerDocked,

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.red,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        showSelectedLabels: false,
        showUnselectedLabels: false,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chat',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Saved',
          ),
        ],
      ),
    );
  }
}
