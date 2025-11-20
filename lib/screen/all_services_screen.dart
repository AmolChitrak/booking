import 'package:flutter/material.dart';

import 'SelectTimeScreen.dart';

class AllServicesScreen extends StatefulWidget {
  const AllServicesScreen({super.key});

  @override
  State<AllServicesScreen> createState() => _AllServicesScreenState();
}

class _AllServicesScreenState extends State<AllServicesScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        "All services",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: Image.asset(
                            "assets/images/Image.png",
                            height: 55,
                            width: 55,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Isabela Rocha",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: const [
                                Icon(Icons.star,
                                    size: 16, color: Colors.orange),
                                SizedBox(width: 4),
                                Text("5.0"),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                "Physiotherapist",
                                style: TextStyle(fontSize: 12),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _chip("Discipline", selected: true),
                        const SizedBox(width: 10),
                        _chip("Discipline"),
                        const SizedBox(width: 10),
                        _chip("Discipline"),
                        const SizedBox(width: 10),
                        _chip("Discipline"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    "Service name one goes here",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Lorem ipsum sem malesuada magna mollis euismod. "
                        "Aenean eu leo quam. Pellentesque ornare sem lacinia quam "
                        "venenatis vestibulum.",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  _serviceOption(
                    index: 0,
                    title: "Service Name",
                    time: "60 min",
                    price: "\$169",
                  ),
                  _serviceOption(
                    index: 1,
                    title: "Service Name",
                    time: "45 min",
                    price: "\$149",
                  ),
                  _serviceOption(
                    index: 2,
                    title: "Service Name",
                    time: "30 min",
                    price: "\$129",
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "Service name two goes here",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Lorem ipsum sem malesuada magna mollis euismod. "
                        "Aenean eu leo quam. Pellentesque ornare sem lacinia.",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  _serviceOption(
                    index: 3,
                    title: "Service Name",
                    time: "45 min",
                    price: "\$149",
                  ),
                  _serviceOption(
                    index: 4,
                    title: "Service Name",
                    time: "30 min",
                    price: "\$129",
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),

            // BOTTOM FIXED BAR
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _bottomBar(),
            ),
          ],
        ),
      ),
    );
  }

  // CHIP STYLE
  Widget _chip(String text, {bool selected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : Colors.black,
          fontSize: 14,
        ),
      ),
    );
  }

  // EACH SERVICE OPTION
  Widget _serviceOption({
    required int index,
    required String title,
    required String time,
    required String price,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Radio(
              value: index,
              groupValue: selectedIndex,
              activeColor: Colors.blue,
              onChanged: (val) {
                setState(() {
                  selectedIndex = val!;
                });
              },
            ),

            // TEXTS
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 3),
                  Text(time,
                      style: const TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ),

            // PRICE
            Text(
              price,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // BOTTOM BAR
  Widget _bottomBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // SELECTED SERVICE
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("Service Name goes here",
                  style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height: 2),
              Text("60 min", style: TextStyle(color: Colors.grey)),
            ],
          ),


          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SelectTimeScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              "Continue",
              style: TextStyle(color: Colors.white),
            ),
          )


        ],
      ),
    );
  }
}
