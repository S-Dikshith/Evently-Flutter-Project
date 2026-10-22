import 'package:flutter/material.dart';

import '../models/venue.dart';
import '../services/app_storage.dart';
import '../theme/app_theme.dart';
import '../widgets/venue_card.dart';
import 'bookings_screen.dart';
import 'profile_screen.dart';
import 'venue_details_screen.dart';

class HomeScreen extends StatefulWidget {
  final AppStorage storage;

  const HomeScreen({
    super.key,
    required this.storage,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  String category = 'All';
  String query = '';

  @override
  Widget build(BuildContext context) {
    final categories = [
      'All',
      'Wedding',
      'Birthday',
      'Engagement',
      'Corporate',
      'Reception',
      'Outdoor',
    ];

    final filteredVenues = venues.where((venue) {
      final matchesCategory =
          category == 'All' || venue.category == category;
      final searchText = query.toLowerCase();
      final matchesSearch = searchText.isEmpty ||
          venue.name.toLowerCase().contains(searchText) ||
          venue.location.toLowerCase().contains(searchText);

      return matchesCategory && matchesSearch;
    }).toList();

    final pages = [
      _homeBody(filteredVenues, categories),
      BookingsScreen(storage: widget.storage),
      ProfileScreen(storage: widget.storage),
    ];

    return Scaffold(
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (index) => setState(() => tab = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _homeBody(List<Venue> venueList, List<String> categories) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppTheme.ink,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(
                        Icons.auto_awesome,
                        color: AppTheme.accent,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'evently',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.ink,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('You have no new notifications'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.notifications_none_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                const Text(
                  'Make your next event\nfeel effortless.',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    height: 1.05,
                    color: AppTheme.ink,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Discover beautiful venues and book everything in one place.',
                  style: TextStyle(color: AppTheme.muted, fontSize: 15, height: 1.4),
                ),
                const SizedBox(height: 18),
                TextField(
                  onChanged: (value) => setState(() => query = value),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search venues or locations',
                    suffixIcon: Icon(Icons.tune_rounded),
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  height: 42,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final item = categories[index];
                      final isSelected = category == item;

                      return ChoiceChip(
                        label: Text(item),
                        selected: isSelected,
                        onSelected: (_) => setState(() => category = item),
                        selectedColor: AppTheme.ink,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : AppTheme.ink,
                          fontWeight: FontWeight.w600,
                        ),
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                          side: const BorderSide(color: AppTheme.line),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Text(
                  'Popular spaces',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.ink,
                  ),
                ),
                const Spacer(),
                Text(
                  '${venueList.length} found',
                  style: const TextStyle(color: AppTheme.muted),
                ),
              ],
            ),
          ),
        ),
        if (venueList.isEmpty)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: Text('No venues match your search.')),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final venue = venueList[index];
                  return VenueCard(
                    venue: venue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => VenueDetailsScreen(
                            venue: venue,
                            storage: widget.storage,
                          ),
                        ),
                      );
                    },
                  );
                },
                childCount: venueList.length,
              ),
            ),
          ),
      ],
    );
  }
}
