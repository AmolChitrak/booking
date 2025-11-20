import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _searchBar(),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Categories",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                Text("View all",
                    style: TextStyle(fontSize: 14, color: Colors.blue)),
              ],
            ),

            const SizedBox(height: 12),
            _categoriesList(),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Referred services",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                Text("View all", style: TextStyle(color: Colors.blue)),
              ],
            ),
            const SizedBox(height: 12),
            _referredCard(),

            const SizedBox(height: 20),

            const Text("Recent booking",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _recentBookingCard(),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      title: const Text(""),
      leading: const SizedBox(),
    );
  }

  Widget _searchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: "Find services",
        prefixIcon: const Icon(Icons.search),
        suffixIcon: const Icon(Icons.location_on_outlined),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _categoriesList() {
    List<String> titles = [
      "Physiotherapy",
      "Chiropractic",
      "Massage"
    ];

    List<String> images = [
      "assets/images/image8.png",
      "assets/images/image2.png",
      "assets/images/image3.png",
    ];

    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: titles.length,
        itemBuilder: (context, index) {
          return Container(
            width: 135,
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(3, 4),
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TITLE — aligned top-left
                Text(
                  titles[index],
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const Spacer(),

                /// IMAGE — bottom aligned
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    images[index],
                    height: 80,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }


  Widget _referredCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5D6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text("New", style: TextStyle(color: Colors.orange)),
          ),
          const SizedBox(height: 10),
          const Text("Advanced hip assessment",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage("assets/images/Media.png"),
              ),
              const SizedBox(width: 12),
              const Text("Dr. Jane Smith"),
              const Spacer(),
              const Text("Book now"),
            ],
          )

        ],
      ),
    );
  }

  Widget _recentBookingCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
          children: [
            const CircleAvatar(
              radius: 26,
              backgroundImage: AssetImage("assets/images/Media.png"),
            ),
            const SizedBox(width: 12),
            const Text("Dr. Adam Johnson"),
          ]

      ),
    );
  }
}
