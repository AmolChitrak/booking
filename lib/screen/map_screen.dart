import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'doctor_detail_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController mapController;

  final LatLng center = const LatLng(45.5019, -73.5674);

  Set<Marker> markers = {
    Marker(
      markerId: const MarkerId("1"),
      position: LatLng(45.51, -73.57),
      infoWindow: const InfoWindow(title: "4.9"),
    ),
    Marker(
      markerId: const MarkerId("2"),
      position: LatLng(45.50, -73.56),
      infoWindow: const InfoWindow(title: "5.0"),
    ),
    Marker(
      markerId: const MarkerId("3"),
      position: LatLng(45.505, -73.59),
      infoWindow: const InfoWindow(title: "4.7"),
    ),
  };

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          /// MAP VIEW
          Positioned.fill(
            child: GestureDetector(
              onTap: () {},
              child: AbsorbPointer(
                absorbing: false,
                child: GoogleMap(
                  onMapCreated: _onMapCreated,
                  initialCameraPosition: CameraPosition(
                    target: center,
                    zoom: 12,
                  ),
                  markers: markers,
                  zoomControlsEnabled: false,
                ),
              ),
            ),
          ),

          Positioned(
            top: 40,
            left: 20,
            right: 20,
            child: _buildSearchBar(),
          ),

          Positioned(
            bottom: 180,
            right: 20,
            child: FloatingActionButton(
              backgroundColor: Colors.white,
              onPressed: () {},
              child: const Icon(Icons.my_location, color: Colors.blue),
            ),
          ),

          _buildBottomDetailSheet(),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: const [
          Icon(Icons.search, size: 26),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Find services",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text("Current location",
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          Spacer(),
          Icon(Icons.list),
        ],
      ),
    );
  }

  Widget _buildBottomDetailSheet() {
    return DraggableScrollableSheet(
      initialChildSize: 0.13, // collapsed height
      minChildSize: 0.13,
      maxChildSize: 0.90, // expanded height
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, -2),
              )
            ],
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// DRAG HANDLE
                Center(
                  child: Container(
                    height: 5,
                    width: 45,
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _chip(Icons.computer, "Virtual"),
                      const SizedBox(width: 10),
                      _chip(Icons.straighten, "Distance"),
                      const SizedBox(width: 10),
                      _chip(Icons.calendar_month, "Days"),
                      const SizedBox(width: 10),
                      _chip(Icons.sort, "Sort"),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  "Showing 9 locations nearby",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),

                const SizedBox(height: 16),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const DoctorDetailScreen()),
                    );
                  },
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          "assets/images/Image.png",
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      // (rest of the card content remains same)
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text("Isabela Rocha",
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
                    Text("1.5 km",
                        style: TextStyle(
                            fontSize: 14, color: Colors.grey)),
                  ],
                ),

                const SizedBox(height: 6),

                Row(
                  children: const [
                    Icon(Icons.star, color: Colors.orange, size: 20),
                    SizedBox(width: 4),
                    Text("5.0"),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    _tag("Physiotherapist"),
                    const SizedBox(width: 8),
                    _tag("Chiropractor"),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  "Apex Spinal Health",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const Text(
                  "4381 Rue Saint-Denis, Montréal, QC",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),

                const SizedBox(height: 18),

                /// SERVICE LIST
                _serviceItem("Service Name", "30 min • 60 min", "\$149"),
                const SizedBox(height: 14),
                _serviceItem("Service Name", "30 min • 60 min", "\$149"),
                const SizedBox(height: 14),
                _serviceItem("Service Name", "30 min • 60 min", "\$149"),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _chip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 6),
          Text(text),
        ],
      ),
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12)),
    );
  }


  Widget _serviceItem(String name, String time, String price) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(name,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(time, style: const TextStyle(color: Colors.grey)),
            Text("from $price",
                style:
                const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }
}
