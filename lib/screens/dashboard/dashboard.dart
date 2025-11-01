import 'package:flutter/material.dart';

import '../../core/widgets/radar_view.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  static const List<RadarContact> _radarContacts = [
    RadarContact(distanceRatio: 0.18, bearingDegrees: 6, critical: true, signalStrength: 0.95),
    RadarContact(distanceRatio: 0.34, bearingDegrees: 48, critical: true, signalStrength: 0.8),
    RadarContact(distanceRatio: 0.62, bearingDegrees: 140, signalStrength: 0.6),
    RadarContact(distanceRatio: 0.78, bearingDegrees: 212, signalStrength: 0.45),
    RadarContact(distanceRatio: 0.52, bearingDegrees: 312, signalStrength: 0.7),
  ];

  static const List<_VehicleAlert> _proximityAlerts = [
    _VehicleAlert(
      vehicleId: 'AX-204',
      distance: '3.6 m',
      relativeSpeed: '+22 km/h',
      approachVector: 'Left flank',
      critical: true,
    ),
    _VehicleAlert(
      vehicleId: 'TX-988',
      distance: '7.9 m',
      relativeSpeed: '+12 km/h',
      approachVector: 'Rear quarter',
    ),
    _VehicleAlert(
      vehicleId: 'MK-321',
      distance: '12.4 m',
      relativeSpeed: '-4 km/h',
      approachVector: 'Ahead',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark ? const Color(0xFF0D1117) : const Color(0xFFF3F4F6);
    final cardColor = isDark ? const Color(0xFF161B22) : Colors.white;

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF00D9FF),
          labelColor: const Color(0xFF00D9FF),
          unselectedLabelColor: isDark ? Colors.white60 : Colors.black54,
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Vehicles'),
            Tab(text: 'Map'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOverviewTab(isDark, background, cardColor),
          _buildVehiclesTab(isDark, cardColor),
          _buildMapTab(isDark, cardColor),
        ],
      ),
    );
  }

  Widget _buildOverviewTab(bool isDark, Color background, Color cardColor) {
    final textPrimary = isDark ? Colors.white : const Color(0xFF1F2937);
    final textSecondary = isDark ? const Color(0xFFA1A1AA) : const Color(0xFF4B5563);
    return Container(
      color: background,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              const spacing = 12.0;
              final maxWidth = constraints.maxWidth;
              final columns = maxWidth < 360
                  ? 1
                  : maxWidth < 540
                      ? 2
                      : 3;
              final tileWidth = (maxWidth - spacing * (columns - 1)) / columns;
              final tiles = <Widget>[
                const _StatusTile(
                  icon: Icons.gps_fixed,
                  title: 'GPS',
                  value: 'Locked',
                  valueColor: Color(0xFF00D9FF),
                ),
                const _StatusTile(
                  icon: Icons.wifi,
                  title: 'Connectivity',
                  value: 'Ultra-Stable',
                  valueColor: Color(0xFF34C759),
                ),
                const _StatusTile(
                  icon: Icons.hub,
                  title: 'Active Nodes',
                  value: '5 / 6',
                ),
              ];

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: tiles
                    .map((tile) => SizedBox(width: tileWidth, child: tile))
                    .toList(),
              );
            },
          ),
          const SizedBox(height: 16),
          Card(
            color: cardColor,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 26),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Critical Collision Warning',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: textPrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Immediate braking required. Vehicle AX-204 converging at +22 km/h on left flank.',
                              style: TextStyle(color: textSecondary, fontSize: 13),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(Icons.timer, size: 14, color: textSecondary.withValues(alpha: 0.8)),
                                const SizedBox(width: 6),
                                Text(
                                  'Impact window: 1.8s - 3.4s',
                                  style: TextStyle(fontSize: 12, color: textSecondary),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Chip(
                        label: Text(
                          'Auto-brake armed',
                          style: TextStyle(color: textPrimary, fontWeight: FontWeight.w600),
                        ),
                        backgroundColor: Colors.orange.withValues(alpha: 0.18),
                      ),
                      const SizedBox(width: 12),
                      Chip(
                        label: Text(
                          'Voice alert dispatched',
                          style: TextStyle(color: textPrimary, fontWeight: FontWeight.w600),
                        ),
                        backgroundColor: Colors.orange.withValues(alpha: 0.18),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: cardColor,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.blue.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.directions_car, color: Colors.blue, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Self Vehicle Status',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                color: textPrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 12,
                              runSpacing: 6,
                              children: [
                                _StatusMetric(label: 'Speed', value: '58 km/h'),
                                _StatusMetric(label: 'Heading', value: 'NW'),
                                _StatusMetric(label: 'Elevation', value: '142 m'),
                                _StatusMetric(label: 'Nearest vehicle', value: '3.6 m', valueColor: Colors.redAccent),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: RadarView(
                      size: 220,
                      contacts: _radarContacts,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Threat Detections',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ..._proximityAlerts.map(
                        (alert) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Icon(
                                alert.critical ? Icons.rss_feed : Icons.sensors,
                                size: 18,
                                color: alert.critical ? Colors.redAccent : textSecondary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${alert.vehicleId} • ${alert.distance} • ${alert.approachVector}',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: alert.critical ? Colors.redAccent : textSecondary,
                                    fontWeight: alert.critical ? FontWeight.w600 : FontWeight.w500,
                                  ),
                                ),
                              ),
                              Text(
                                alert.relativeSpeed,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: alert.critical ? Colors.redAccent : textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVehiclesTab(bool isDark, Color cardColor) {
    final textPrimary = isDark ? Colors.white : const Color(0xFF1F2937);
    
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      children: [
        _VehicleCard(
          cardColor: cardColor,
          textPrimary: textPrimary,
          vehicleId: 'AX-204',
          distance: '3.6 m',
          relativeSpeed: '+22 km/h',
          approach: 'Left flank',
          status: 'Danger',
          statusColor: Colors.redAccent,
          advisory: 'Initiating evasive lane shift in 1.2s',
        ),
        const SizedBox(height: 14),
        _VehicleCard(
          cardColor: cardColor,
          textPrimary: textPrimary,
          vehicleId: 'TX-988',
          distance: '7.9 m',
          relativeSpeed: '+12 km/h',
          approach: 'Rear quarter',
          status: 'Advisory',
          statusColor: Colors.amber,
          advisory: 'Driver prompt issued: widen following gap',
        ),
        const SizedBox(height: 14),
        _VehicleCard(
          cardColor: cardColor,
          textPrimary: textPrimary,
          vehicleId: 'MK-321',
          distance: '12.4 m',
          relativeSpeed: '-4 km/h',
          approach: 'Ahead',
          status: 'Normal',
          statusColor: Colors.green,
        ),
      ],
    );
  }

  Widget _buildMapTab(bool isDark, Color cardColor) {
    return Container(
      color: isDark ? const Color(0xFF0D1117) : const Color(0xFFF3F4F6),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.map_outlined,
              size: 80,
              color: isDark ? Colors.white24 : Colors.black26,
            ),
            const SizedBox(height: 16),
            Text(
              'Map View',
              style: TextStyle(
                fontSize: 18,
                color: isDark ? Colors.white54 : Colors.black54,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'GPS integration coming soon',
              style: TextStyle(
                fontSize: 14,
                color: isDark ? Colors.white38 : Colors.black38,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VehicleCard extends StatelessWidget {
  final Color cardColor;
  final Color textPrimary;
  final String vehicleId;
  final String distance;
  final String relativeSpeed;
  final String approach;
  final String status;
  final Color statusColor;
  final String? advisory;

  const _VehicleCard({
    required this.cardColor,
    required this.textPrimary,
    required this.vehicleId,
    required this.distance,
    required this.relativeSpeed,
    required this.approach,
    required this.status,
    required this.statusColor,
    this.advisory,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: cardColor,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.directions_car_filled, color: statusColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          vehicleId,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          status,
                          style: TextStyle(
                            color: statusColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    runSpacing: 6,
                    children: [
                      _StatusChip(icon: Icons.social_distance, label: 'Range', value: distance),
                      _StatusChip(icon: Icons.speed, label: 'Δ Speed', value: relativeSpeed),
                      _StatusChip(icon: Icons.navigation, label: 'Vector', value: approach),
                    ],
                  ),
                  if (advisory != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      advisory!,
                      style: TextStyle(fontSize: 12.5, color: statusColor, fontWeight: FontWeight.w600),
                    ),
                  ] else
                    const SizedBox(height: 2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color? valueColor;

  const _StatusTile({
    required this.icon,
    required this.title,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF1F2937) : Colors.white;
    final titleColor = isDark ? Colors.white70 : const Color(0xFF334155);
    final valueStyle = TextStyle(
      fontSize: 10.8,
      fontWeight: FontWeight.w600,
      color: valueColor ?? (isDark ? Colors.white : const Color(0xFF0F172A)),
      height: 1.2,
      letterSpacing: 0.1,
    );

    return Card(
      color: cardColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: (valueColor ?? theme.colorScheme.primary).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: valueColor ?? theme.colorScheme.primary),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.2,
                      color: titleColor,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    value,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: valueStyle,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusMetric extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _StatusMetric({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
  final borderColor = (isDark ? Colors.white : Colors.black).withValues(alpha: 0.08);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
        color: (isDark ? const Color(0xFF1F2937) : const Color(0xFFF8FAFC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: (isDark ? Colors.white : Colors.black).withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: valueColor ?? (isDark ? Colors.white : const Color(0xFF0F172A)),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatusChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: (isDark ? const Color(0xFF1F2937) : const Color(0xFFF1F5F9)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.primary.withValues(alpha: 0.8)),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10.5,
                  color: (isDark ? Colors.white70 : const Color(0xFF475569)),
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _VehicleAlert {
  final String vehicleId;
  final String distance;
  final String relativeSpeed;
  final String approachVector;
  final bool critical;

  const _VehicleAlert({
    required this.vehicleId,
    required this.distance,
    required this.relativeSpeed,
    required this.approachVector,
    this.critical = false,
  });
}
