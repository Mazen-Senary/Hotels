
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List hotels = [];
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    fetchHotels();
  }

  Future<void> fetchHotels() async {
    final response = await http.get(
      Uri.parse('https://mock-api.net/api/HotelsApi/hotels'),
    );

    if (response.statusCode == 200) {
      setState(() {
        hotels = json.decode(response.body);
      });
    } else {
      throw Exception('Failed to fetch data');
    }
  }

  void nextHotel() {
    setState(() {
      currentIndex = (currentIndex + 1) % hotels.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (hotels.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final Map<String,dynamic>hotel = hotels[currentIndex];

    return Scaffold(
      body: ListView(
        children: [
          // Image
          Image.network(
            hotel['imageUrl'],
            height: 240,
            width: double.infinity,
            fit: BoxFit.cover,
          ),


          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hotel['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        hotel['address'],
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.star, color: Colors.red),
                Text('${hotel['rating']}'),
              ],
            ),
          ),

          // Button Section
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildButton(Icons.call, 'CALL'),
                _buildButton(Icons.near_me, 'ROUTE'),
                _buildButton(Icons.share, 'SHARE'),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              hotel['description'],
              softWrap: true,
            ),
          ),
        ],
      ),

      // Floating Next Button
      floatingActionButton: FloatingActionButton(
        onPressed: nextHotel,
        backgroundColor: Colors.blue,
        child: const Icon(Icons.arrow_forward),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildButton(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.blue)),
      ],
    );
  }
}
