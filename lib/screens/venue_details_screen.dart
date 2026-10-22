import 'package:flutter/material.dart';

import '../models/venue.dart';
import '../services/app_storage.dart';
import '../theme/app_theme.dart';
import 'booking_screen.dart';

class VenueDetailsScreen extends StatelessWidget {
  final Venue venue;
  final AppStorage storage;

  const VenueDetailsScreen({
    super.key,
    required this.venue,
    required this.storage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Venue details',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Added to favourites')),
              );
            },
            icon: const Icon(Icons.favorite_border),
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            height: 250,
            color: Color(venue.colorValue),
            child: Stack(
              children: [
                Positioned(
                  left: 20,
                  bottom: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      venue.category,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
                const Positioned(
                  right: 12,
                  bottom: -20,
                  child: Icon(
                    Icons.celebration_rounded,
                    size: 190,
                    color: Colors.white24,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  venue.name,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.ink,
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 18,
                      color: AppTheme.muted,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        venue.location,
                        style: const TextStyle(color: AppTheme.muted),
                      ),
                    ),
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFE4A33B),
                    ),
                    Text(
                      '${venue.rating}',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  venue.description,
                  style: const TextStyle(
                    color: AppTheme.muted,
                    height: 1.5,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'Venue information',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _info(
                      Icons.people_alt_outlined,
                      'Capacity',
                      '${venue.capacity} guests',
                    ),
                    _info(
                      Icons.currency_rupee,
                      'Starting from',
                      '₹${venue.price}',
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                const Text(
                  'Amenities',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: venue.amenities
                      .map(
                        (amenity) => Chip(
                          label: Text(amenity),
                          avatar: const Icon(
                            Icons.check_circle_outline,
                            size: 17,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
          child: SizedBox(
            height: 54,
            child: FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookingScreen(
                      venue: venue,
                      storage: storage,
                    ),
                  ),
                );
              },
              child: const Text(
                'Book this venue',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _info(IconData icon, String title, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppTheme.line),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.accent),
            const SizedBox(width: 9),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.muted,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}