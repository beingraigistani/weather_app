import 'package:flutter/material.dart';
import '../widgets/weather_card.dart';
import '../widgets/daily_forecast_card.dart';
import '../widgets/section_header.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('New York'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Current Weather
            const SectionHeader(title: 'Current Weather'),
            const SizedBox(height: 12),
            const WeatherCard(),
            const SizedBox(height: 24),

            // Additional Details Grid
            Row(
              children: [
                Expanded(
                  child: _buildDetailCard('UV Index', '5', Icons.wb_sunny, Colors.orange),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDetailCard('Visibility', '10 km', Icons.visibility, Colors.blue),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildDetailCard('Pressure', '1013 mb', Icons.speed, Colors.purple),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDetailCard('Wind Dir', 'NE', Icons.navigation, Colors.green),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 5-Day Forecast
            const SectionHeader(title: '5-Day Forecast'),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) {
                return const DailyForecastCard();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(icon, size: 32, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
