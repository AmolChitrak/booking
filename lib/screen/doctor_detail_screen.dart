import 'package:flutter/material.dart';

import 'all_services_screen.dart';

class DoctorDetailScreen extends StatelessWidget {
  const DoctorDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            automaticallyImplyLeading: false,
            backgroundColor: Colors.white,

            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(26),
                      bottomRight: Radius.circular(26),
                    ),
                    child: Image.asset(
                      "assets/images/Image.png",
                      height: 300,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Positioned(
                    top: 50,
                    left: 20,
                    child: _roundBtn(Icons.arrow_back, () {
                      Navigator.pop(context);
                    }),
                  ),

                  Positioned(
                    top: 50,
                    right: 20,
                    child: _roundBtn(Icons.share),
                  ),

                  Positioned(
                    bottom: 15,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        "1/8",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("Isabela Rocha",
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      Text("1.5 km",
                          style: TextStyle(fontSize: 14, color: Colors.grey)),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: const [
                      Text("5.0", style: TextStyle(fontSize: 16)),
                      SizedBox(width: 6),
                      Icon(Icons.star, color: Colors.orange, size: 20),
                      Icon(Icons.star, color: Colors.orange, size: 20),
                      Icon(Icons.star, color: Colors.orange, size: 20),
                      Icon(Icons.star, color: Colors.orange, size: 20),
                      Icon(Icons.star, color: Colors.orange, size: 20),
                    ],
                  ),

                  const SizedBox(height: 10),

                  _tag("Physiotherapist"),

                  const SizedBox(height: 20),

                  const Text("Apex Spinal Health",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  const Text("4381 Rue Saint-Denis, Montréal, QC",
                      style: TextStyle(color: Colors.grey)),

                  const SizedBox(height: 20),

                  const Divider(),

                  const SizedBox(height: 14),

                  const Text("Select service",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 14),

                  _serviceItem( context, "Service Name", "30 min - 60 min", "\$129"),
                  const Divider(),

                  _serviceItem(context, "Service Name", "30 min - 60 min", "\$149"),
                  const Divider(),

                  _serviceItem(context, "Service Name", "30 min - 60 min", "\$149"),

                  const SizedBox(height: 20),

                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      "See all services",
                      style: TextStyle(color: Colors.blue, fontSize: 16),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _roundBtn(IconData icon, [VoidCallback? onTap]) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 22),
      ),
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12)),
    );
  }

  Widget _serviceItem(
      BuildContext context,
      String name,
      String time,
      String price,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// LEFT SECTION (Text Data)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),

              Text(
                time,
                style: const TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 4),

              Text(
                "from $price",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          OutlinedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AllServicesScreen(),
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text("Book now"),
          ),
        ],
      ),
    );
  }

}
