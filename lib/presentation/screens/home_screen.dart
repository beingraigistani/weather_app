// ==========================================
// lib/presentation/screens/home_screen.dart
// ==========================================
import 'package:flutter/material.dart';
import '../../../config/routes.dart';
import '../widgets/weather_card.dart';
import '../widgets/forecast_tile.dart';
import '../widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<String> _cities = [
    'New York',
    'London',
    'Tokyo',
    'Paris',
    'Dubai',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.pushNamed(context, Routes.search);
            },
            tooltip: 'Search cities',
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Notifications'),
                  content: const Text('No new weather alerts'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.pushNamed(context, Routes.settings);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Page indicators with swipe hint
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.swipe, size: 16, color: Colors.grey.shade600),
                const SizedBox(width: 8),
                Text(
                  'Swipe to change city',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 16),
                Row(
                  children: List.generate(
                    _cities.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: _currentPage == index ? 10 : 8,
                      height: _currentPage == index ? 10 : 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index
                            ? Colors.blue
                            : Colors.grey.shade300,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // PageView for swipeable cities
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: _cities.length,
              itemBuilder: (context, pageIndex) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // City name badge
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _cities[pageIndex],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.blue.shade700,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Current Weather Card
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, Routes.details);
                        },
                        child: const WeatherCard(),
                      ),
                      const SizedBox(height: 24),

                      // Today's Forecast
                      SectionHeader(
                        title: "Today's Forecast",
                        onSeeAll: () {
                          Navigator.pushNamed(context, Routes.details);
                        },
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 140,
                        child: ListView.builder(
                          shrinkWrap: true, // 👈 Add this
                          physics:
                              const ClampingScrollPhysics(), // 👈 or NeverScrollableScrollPhysics
                          scrollDirection: Axis.horizontal,
                          itemCount: 8,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.only(
                                right: index < 7 ? 12 : 0,
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(context, Routes.details);
                                },
                                child: const ForecastTile(),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Favorite Cities Preview
                      SectionHeader(
                        title: 'Favorite Cities',
                        onSeeAll: () {
                          Navigator.pushNamed(context, Routes.favorites);
                        },
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 400,
                        child: ListView.builder(
                          shrinkWrap: true, // 👈 important
                          physics: const ClampingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemCount: 3,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.only(
                                right: index < 2 ? 12 : 0,
                              ),
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width * 0.85,
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      Routes.details,
                                    );
                                  },
                                  child: const WeatherCard(),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, Routes.search);
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add_location_alt),
        tooltip: 'Add new city',
      ),
    );
  }
}
