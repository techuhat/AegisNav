import 'package:flutter/material.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final background = isDark ? const Color(0xFF0D1117) : const Color(0xFFF2F4F7);
    final cardColor = isDark ? const Color(0xFF161B22) : Colors.white;
    final textPrimary = isDark ? Colors.white : const Color(0xFF1F2937);
    final textSecondary = isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563);

    final metrics = <_MetricInfo>[
      _MetricInfo(Icons.analytics_outlined, 'Active Sensors', '48', 'units'),
      _MetricInfo(Icons.warning_amber_outlined, 'Alerts Today', '12', 'events'),
      _MetricInfo(Icons.speed, 'Average Speed', '57', 'km/h'),
      _MetricInfo(Icons.shield_outlined, 'Safety Score', '92', 'percent'),
    ];

    final vehicles = _sampleFleet();

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text('Analytics'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: metrics
                  .map(
                    (metric) => Card(
                      color: cardColor,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(metric.icon, size: 32, color: textSecondary),
                            const SizedBox(height: 12),
                            Text(
                              metric.label,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: textSecondary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              metric.value,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                                color: textPrimary,
                              ),
                            ),
                            Text(
                              metric.unit,
                              style: TextStyle(color: textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
            Text(
              'Recent Performance',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: cardColor,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Weekly Collision Trend',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Number of collision warnings triggered by the fleet during the past week.',
                      style: TextStyle(color: textSecondary, fontSize: 13),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 160,
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF111827)
                            : const Color(0xFFE5E7EB),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text('Line chart placeholder'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Active Fleet',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            ...vehicles.map((vehicle) {
              return Card(
                color: cardColor,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(Icons.directions_car),
                  title: Text(
                    vehicle.id,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: textPrimary,
                    ),
                  ),
                  subtitle: Text(
                    '${vehicle.status} - Safety ${vehicle.safetyScore.toStringAsFixed(1)}%',
                    style: TextStyle(color: textSecondary),
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        vehicle.location,
                        style: TextStyle(color: textSecondary),
                      ),
                      Text(
                        '${vehicle.hoursSinceLastEvent}h since last alert',
                        style: TextStyle(color: textSecondary, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  List<_FleetItem> _sampleFleet() {
    return [
      _FleetItem(
        id: 'AV-2045',
        status: 'Active',
        safetyScore: 92.6,
        hoursSinceLastEvent: 5,
        location: 'Sector 7G',
      ),
      _FleetItem(
        id: 'AV-1789',
        status: 'Monitoring',
        safetyScore: 88.3,
        hoursSinceLastEvent: 8,
        location: 'Sector 3B',
      ),
      _FleetItem(
        id: 'AV-1532',
        status: 'Active',
        safetyScore: 95.1,
        hoursSinceLastEvent: 2,
        location: 'Sector 9A',
      ),
      _FleetItem(
        id: 'AV-1620',
        status: 'Alert',
        safetyScore: 78.4,
        hoursSinceLastEvent: 1,
        location: 'Sector 4C',
      ),
    ];
  }
}

class _FleetItem {
  final String id;
  final String status;
  final double safetyScore;
  final int hoursSinceLastEvent;
  final String location;

  const _FleetItem({
    required this.id,
    required this.status,
    required this.safetyScore,
    required this.hoursSinceLastEvent,
    required this.location,
  });
}

class _MetricInfo {
  final IconData icon;
  final String label;
  final String value;
  final String unit;

  const _MetricInfo(this.icon, this.label, this.value, this.unit);
}
