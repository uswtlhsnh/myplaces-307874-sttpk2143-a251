import 'package:flutter/material.dart';
import 'place.dart';

class DetailPage extends StatelessWidget {
  final Place place;
  const DetailPage({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color.fromARGB(255, 246, 246, 246),
            size: 28,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: const Color.fromARGB(255, 8, 54, 114),
        title: Text(
          place.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 246, 246, 246),
          ),
        ),
      ),

      backgroundColor: const Color.fromARGB(255, 188, 213, 246),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                place.imageUrl,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,

                // Error handling
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: 250,
                    color: Colors.grey[200],
                    child: const Icon(
                      Icons.image_not_supported,
                      size: 100,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            Text(
              place.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text("${place.state} • ${place.category}"),
            const SizedBox(height: 8),
            Text(
              'Rating: ${place.rating.toString()} / 5',
              style: const TextStyle(fontSize: 18),
            ),
            const Divider(height: 32),

            //description
            const Text(
              "Description",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(place.description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 24),

            //contact
            const Text(
              "Contact",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(place.contact, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 24),

            //location
            const Text(
              "Location (Latitude & Longitude)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Lat: ${place.latitude}, Lng: ${place.longitude}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),

            // LinkGMaps
            SelectableText(
              "Google Maps Link:\nhttp://maps.google.com/maps?q=${place.latitude},${place.longitude}",
              style: const TextStyle(fontSize: 16, color: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
}
