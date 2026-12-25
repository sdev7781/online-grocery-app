
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../customize_screen.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {

  double spicyValue = 0.3;
  int portion = 2;

  final double price = 4.12;

  double get totalPrice {
    return price * portion;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F8),

      // AppBar with Back Navigation
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8F8),
        elevation: 0,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.search,
              color: Colors.black,
            ),
          ),
        ],
      ),

      // Main Body
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Burger Image
            Center(
              child: Image.asset(
                'assets/images/burger.png',
                height: 260,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 15),

            // Product Name
            Text(
              "Cheeseburger Wendy's Burger",
              style: GoogleFonts.roboto(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF30201D),
              ),
            ),

            const SizedBox(height: 8),

            // Rating and Delivery Time
            Row(
              children: [

                const Icon(
                  Icons.star,
                  color: Colors.orange,
                  size: 19,
                ),

                const SizedBox(width: 5),

                Text(
                  '4.9',
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(width: 8),

                const Text(
                  '•',
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(width: 8),

                Text(
                  '26 mins',
                  style: GoogleFonts.roboto(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Description
            Text(
              "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",

              style: GoogleFonts.roboto(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF777777),
                height: 1.6,
              ),
            ),

            const SizedBox(height: 25),

            // Spicy and Portion
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Spicy Slider
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        'Spicy',
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Slider(
                        value: spicyValue,
                        min: 0,
                        max: 1,
                        activeColor: const Color(0xFFEF2A39),
                        inactiveColor: Colors.grey.shade300,

                        onChanged: (value) {
                          setState(() {
                            spicyValue = value;
                          });
                        },
                      ),

                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [

                          Text(
                            'Mild',
                            style: GoogleFonts.roboto(
                              fontSize: 11,
                              color: Colors.green,
                            ),
                          ),

                          Text(
                            'Hot',
                            style: GoogleFonts.roboto(
                              fontSize: 11,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 20),

                // Portion Counter
                Column(
                  children: [

                    Text(
                      'Portion',
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [

                        quantityButton(
                          Icons.remove,
                              () {
                            if (portion > 1) {
                              setState(() {
                                portion--;
                              });
                            }
                          },
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                          ),
                          child: Text(
                            '$portion',
                            style: GoogleFonts.roboto(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        quantityButton(
                          Icons.add,
                              () {
                            setState(() {
                              portion++;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),

      // Bottom Price and Order Button
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          color: const Color(0xFFFFF8F8),

          child: Row(
            children: [

              // Price
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 17,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xFFEF2A39),
                  borderRadius: BorderRadius.circular(14),
                ),

                child: Text(
                  '\$${totalPrice.toStringAsFixed(2)}',
                  style: GoogleFonts.roboto(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(width: 14),

              // Order Button
              Expanded(
                child: ElevatedButton(
                  onPressed: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        const CustomizeScreen(),
                      ),
                    );

                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF30201D),
                    foregroundColor: Colors.white,

                    padding: const EdgeInsets.symmetric(
                      vertical: 18,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  child: Text(
                    'ORDER NOW',
                    style: GoogleFonts.roboto(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Quantity Button
  Widget quantityButton(
      IconData icon,
      VoidCallback onPressed,
      ) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(8),

      child: Container(
        padding: const EdgeInsets.all(9),

        decoration: BoxDecoration(
          color: const Color(0xFFEF2A39),
          borderRadius: BorderRadius.circular(8),
        ),

        child: Icon(
          icon,
          color: Colors.white,
          size: 18,
        ),
      ),
    );
  }
}
