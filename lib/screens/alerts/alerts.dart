import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    const primaryColor = Color(0xFF00E0FF);
    const criticalColor = Color(0xFFDC2626);
    const surfaceLight = Color(0xFFFFFFFF);
    const surfaceDark = Color(0xFF161B22);
    const borderLight = Color(0xFFD1D5DB);
    const borderDark = Color(0xFF30363D);
    const textPrimaryLight = Color(0xFF1F2937);
    const textPrimaryDark = Color(0xFFE6EDF3);
    const textSecondaryLight = Color(0xFF6B7280);
    const textSecondaryDark = Color(0xFF8B949E);

    final surface = isDark ? surfaceDark : surfaceLight;
    final border = isDark ? borderDark : borderLight;
    final textPrimary = isDark ? textPrimaryDark : textPrimaryLight;
    final textSecondary = isDark ? textSecondaryDark : textSecondaryLight;

    final alerts = [
      {
        'icon': Icons.error_outline,
        'color': criticalColor,
        'title': 'Critical Collision Alert',
        'subtitle': 'Intersection of Main St. & Oak Ave.',
        'time': '2024-05-23 14:35:12 UTC',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuCqAxXJi8BuKzV0y7vnHn7Kd5JmkUL2Bj2j0NjfeUbYqmRst5jRjg5jxqiuvzMgnpERKj5cjMLpUnyAUT0XEzvXKvHViMiew7ffnx1bMVHHSBzQj514ejMz_A5tX4bJnGm_YTL7FNyyQYn8-pa_rOvAmMPRGxfyejMX20KVT2Kv-6lN_vUxdLGaCH7dl1z1jDbnxvBpqigSvdizTF6TEwWKZSm-Nixf8ERHkGZNtuqFhRtgndKPAADA2Jqz_0ECDMI096T1klY0Yg',
      },
      {
        'icon': Icons.shield_outlined,
        'color': primaryColor,
        'title': 'Near-Miss Warning',
        'subtitle': 'Highway 101 Northbound, Exit 43',
        'time': '2024-05-23 14:28:05 UTC',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuC9vcgvx9RzlqKqYwq9n-ZAgUcNTSRS0fxc1TIS1aRWrXDGY14xdINnEzKEFsuSoRdYKL89EiAvXzFwDbO80E5FkJ3LIp2d15bZJNfc1g127OzwhzoCD8TUvM4JuQmJ_oEyKfymojB_RLhh6ZUUwl0gRRkGLbXyaFa_fud8_3xPk115TUT2t5ciVwuPgxQTdPpHlffdSpDFbGihX5sh7UCeVPZCaK9-aH5T1PdUogHkOwYUOulO0V8MtOB2xwVqmMgGYk_Hnign-w',
      },
      {
        'icon': Icons.error_outline,
        'color': criticalColor,
        'title': 'Critical Collision Alert',
        'subtitle': 'Downtown City Center, 5th Ave.',
        'time': '2024-05-23 13:59:40 UTC',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuBHLSyuopqkEARalid3qxU84_eJZNsde3osj5wSR6WXUXK0OVuweWWWggJ3er4mc8L3AXFjnZcgk43gO3vTEc35Gpz58vB8kqSfPn92iubscqTImYuDgOw9-TvyW2nA296khkkmsdJ8Rd307HH_hTUkNGdM2J54tIu75jNYZ8L2Ulj2PceL6e5UO7nUMC4k3VHy4tRTFS7HcBLhngb9EUwvjWwI2Gj335_xy9TcDha-E3NbF3p5jmv5fb3ufA_ZojST3czmZbDAlg',
      },
    ];

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D1117) : const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: Text(
          'Alerts',
          style: GoogleFonts.orbitron(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: surface,
                border: Border.all(color: border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.center,
                      child: const Text(
                        'All',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        'Critical',
                        style: TextStyle(
                          color: textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        'Resolved',
                        style: TextStyle(
                          color: textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: alerts.length,
                itemBuilder: (context, index) {
                  final alert = alerts[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: border),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(alert['icon'] as IconData,
                            color: alert['color'] as Color, size: 32),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                alert['title'].toString(),
                                style: TextStyle(
                                  color: textPrimary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                alert['subtitle'].toString(),
                                style: TextStyle(
                                  color: textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                alert['time'].toString(),
                                style: TextStyle(
                                  color: textSecondary,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.network(
                            alert['image'].toString(),
                            width: 48,
                            height: 48,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Icon(Icons.chevron_right),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
    );
  }
}
