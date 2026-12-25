
import 'package:flutter/material.dart';

class CustomizeScreen extends StatefulWidget {
  const CustomizeScreen({super.key});

  @override
  State<CustomizeScreen> createState() => _CustomizeScreenState();
}

class _CustomizeScreenState extends State<CustomizeScreen> {

  double spicyValue = 0.7;
  int portion = 2;

  final List<Map<String, dynamic>> toppings = [
    {
      'name': 'Tomato',
      'icon': Icons.eco,
      'color': Colors.redAccent,
      'price': 1.0,
    },
    {
      'name': 'Onions',
      'icon': Icons.eco,
      'color': Colors.purpleAccent,
      'price': 0.5,
    },
    {
      'name': 'Pickles',
      'icon': Icons.eco,
      'color': Colors.lightGreen,
      'price': 0.75,
    },
    {
      'name': 'Bacons',
      'icon': Icons.eco,
      'color': Colors.redAccent,
      'price': 1.5,
    },
  ];

  final List<Map<String, dynamic>> sideOptions = [
    {
      'name': 'Fries',
      'icon': Icons.fastfood,
      'color': Colors.amber,
      'price': 2.0,
    },
    {
      'name': 'Coleslaw',
      'icon': Icons.rice_bowl,
      'color': Colors.white,
      'price': 1.5,
    },
    {
      'name': 'Salad',
      'icon': Icons.eco,
      'color': Colors.green,
      'price': 1.0,
    },
    {
      'name': 'Onion',
      'icon': Icons.fastfood,
      'color': Colors.orange,
      'price': 1.0,
    },
  ];

  final List<String> selectedToppings = [];
  final List<String> selectedSides = [];

  final double burgerPrice = 6.49;

  double get totalPrice {
    double toppingsPrice = 0;
    double sidesPrice = 0;

    for (var item in toppings) {
      if (selectedToppings.contains(item['name'])) {
        toppingsPrice += item['price'];
      }
    }

    for (var item in sideOptions) {
      if (selectedSides.contains(item['name'])) {
        sidesPrice += item['price'];
      }
    }

    return (burgerPrice + toppingsPrice + sidesPrice) * portion;
  }

  void toggleSelection(
      List<String> selectedList,
      String name,
      ) {
    setState(() {
      if (selectedList.contains(name)) {
        selectedList.remove(name);
      } else {
        selectedList.add(name);
      }
    });
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),

      child: Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.bold,
          color: Color(0xFF30201D),
        ),
      ),
    );
  }

  Widget optionCard(
      Map<String, dynamic> item,
      List<String> selectedList,
      ) {
    bool isSelected = selectedList.contains(item['name']);

    return GestureDetector(
      onTap: () {
        toggleSelection(selectedList, item['name']);
      },

      child: Container(
        width: 76,
        padding: const EdgeInsets.all(8),

        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFFFE4E1)
              : const Color(0xFF49312C),

          borderRadius: BorderRadius.circular(12),

          border: Border.all(
            color: isSelected ? Colors.red : Colors.transparent,
            width: 1.5,
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),

        child: Column(
          children: [

            Icon(
              item['icon'],
              color: isSelected ? Colors.red : item['color'],
              size: 30,
            ),

            const SizedBox(height: 8),

            Text(
              item['name'],
              style: TextStyle(
                color: isSelected ? Colors.red : Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 5),

            Icon(
              isSelected ? Icons.check_circle : Icons.add_circle,
              color: isSelected ? Colors.red : Colors.white,
              size: 17,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F8),

      // AppBar with Back Navigation
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8F8),
        elevation: 0,

        title: const Text(
          'Customize Burger',
          style: TextStyle(
            color: Color(0xFF30201D),
            fontWeight: FontWeight.bold,
          ),
        ),

        // Back to ProductScreen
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

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // Burger Image and Controls
            Container(
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Row(
                children: [

                  Expanded(
                    flex: 5,

                    child: Image.asset(
                      'assets/images/burger.png',
                      height: 145,
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    flex: 6,

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        const Text(
                          'Customize Your Burger',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          'Spicy',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Slider(
                          value: spicyValue,
                          activeColor: Colors.red,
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

                          children: const [

                            Text(
                              'Mild',
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 11,
                              ),
                            ),

                            Text(
                              'Hot',
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          'Portion',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,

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

                            Text(
                              '$portion',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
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
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Toppings
            sectionTitle('Toppings'),

            SizedBox(
              height: 112,

              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: toppings.length,

                separatorBuilder: (context, index) =>
                const SizedBox(width: 12),

                itemBuilder: (context, index) {
                  return optionCard(
                    toppings[index],
                    selectedToppings,
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // Side Options
            sectionTitle('Side Options'),

            SizedBox(
              height: 112,

              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: sideOptions.length,

                separatorBuilder: (context, index) =>
                const SizedBox(width: 12),

                itemBuilder: (context, index) {
                  return optionCard(
                    sideOptions[index],
                    selectedSides,
                  );
                },
              ),
            ),

            const SizedBox(height: 35),

            // Total Price and Order Button
            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      const Text(
                        'Total Price',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        '\$${totalPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF30201D),
                        ),
                      ),
                    ],
                  ),

                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Order placed successfully!'),
                        ),
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEF4141),
                      foregroundColor: Colors.white,

                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 14,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),

                    child: const Text(
                      'ORDER NOW',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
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
        padding: const EdgeInsets.all(7),

        decoration: BoxDecoration(
          color: const Color(0xFFEF4141),
          borderRadius: BorderRadius.circular(8),
        ),

        child: Icon(
          icon,
          color: Colors.white,
          size: 17,
        ),
      ),
    );
  }
}
