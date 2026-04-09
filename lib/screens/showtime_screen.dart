import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_colors.dart';

class ShowtimeScreen extends StatefulWidget {
  final VoidCallback onSelectSeats;

  const ShowtimeScreen({super.key, required this.onSelectSeats});

  @override
  State<ShowtimeScreen> createState() => _ShowtimeScreenState();
}

class _ShowtimeScreenState extends State<ShowtimeScreen> {
  int _selectedDateIndex = 0;
  String? _selectedTime;

  final List<Map<String, String>> _dates = [
    {'day': 'WED', 'date': '12'},
    {'day': 'THU', 'date': '13'},
    {'day': 'FRI', 'date': '14'},
    {'day': 'SAT', 'date': '15'},
    {'day': 'SUN', 'date': '16'},
    {'day': 'MON', 'date': '17'},
  ];

  final List<Map<String, dynamic>> _imaxTimes = [
    {'time': '11:00 AM', 'available': true},
    {'time': '02:30 PM', 'available': true},
    {'time': '05:45 PM', 'available': false},
    {'time': '09:15 PM', 'available': true},
  ];

  final List<Map<String, dynamic>> _standardTimes = [
    {'time': '10:15 AM', 'available': true},
    {'time': '01:00 PM', 'available': false},
    {'time': '04:30 PM', 'available': true},
    {'time': '07:00 PM', 'available': true},
    {'time': '08:45 PM', 'available': true},
    {'time': '11:30 PM', 'available': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background vignette
        Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 1.5,
              colors: [
                AppColors.surfaceContainerLow,
                AppColors.surface,
              ],
            ),
          ),
        ),

        ListView(
          padding: const EdgeInsets.only(top: 100, bottom: 120, left: 24, right: 24),
          children: [
            // Hero Movie Context
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      width: 140,
                      height: 210,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          )
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CachedNetworkImage(
                              imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCBp5Oh8MFGTU-fdO3Is_BEejnePVPr4ReGPTsy2_Fm-b-3qos8UqSCOWxkpzWSbNd1cC6FMZ6jQG-5-Y74AVlxk_0QuOusBJ-5pIhwgswzss1pDWU_G-TzwCdnZ6paEoZhxjTiD-Mm08G90bro_Rgag-2TfK-lnUnyv2ffexv-WNyoAOic3PM_GOHr5-_6wXyMM4iHWUcjUa4L9bHwd58AKuZd9ds6j4U20tpWZ_PNYLTe2RGpkzK2nGZA__pCVRDBLq7saKpMgaQ',
                              fit: BoxFit.cover,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    AppColors.surface.withOpacity(0.8),
                                    Colors.transparent,
                                  ],
                                  stops: const [0.0, 0.5],
                                )
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'NOW SHOWING',
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: AppColors.primaryContainer,
                              letterSpacing: 1.5,
                              fontSize: 10,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'THE MIDNIGHT EMBASSY',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w900,
                              letterSpacing: -1.0,
                              height: 1.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text('THRILLER / NOIR', style: _metaStyle(context)),
                    _dot(),
                    Text('124 MIN', style: _metaStyle(context)),
                    _dot(),
                    Text('RATING: PG-13', style: _metaStyle(context)),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'A high-stakes political intrigue set in the neon-drenched streets of a futuristic Berlin. Where silence is the only currency that matters.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.onSurfaceVariant.withOpacity(0.8),
                    height: 1.5,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Date Picker
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'SELECT DATE',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    letterSpacing: 1.5,
                    fontSize: 12,
                  ),
                ),
                Text(
                  'FEBRUARY 2024',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    letterSpacing: 2.0,
                    fontSize: 10,
                    color: AppColors.onSurfaceVariant.withOpacity(0.6),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 96,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _dates.length,
                itemBuilder: (context, index) {
                  final isSelected = index == _selectedDateIndex;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDateIndex = index;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 72,
                      margin: const EdgeInsets.only(right: 16),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.surfaceContainerHigh : AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                        border: isSelected ? Border.all(color: AppColors.primaryContainer.withOpacity(0.4)) : null,
                        boxShadow: isSelected ? [
                          BoxShadow(
                            color: AppColors.primaryContainer.withOpacity(0.1),
                            blurRadius: 10,
                            spreadRadius: 1,
                          )
                        ] : [],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _dates[index]['day']!,
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: isSelected ? AppColors.primaryContainer : AppColors.onSurfaceVariant,
                              letterSpacing: 1.5,
                              fontSize: 10,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _dates[index]['date']!,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: isSelected ? AppColors.primaryContainer : AppColors.onSurface,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 40),

            // IMAX Experience Showtimes
            _buildShowtimeSection('IMAX EXPERIENCE', _imaxTimes),

            const SizedBox(height: 32),

            // Standard Theater Showtimes
            _buildShowtimeSection('STANDARD THEATER', _standardTimes),
          ],
        ),

        // Proceed Button Overlay
        Positioned(
          bottom: 32,
          left: 24,
          right: 24,
          child: AnimatedOpacity(
            opacity: _selectedTime != null ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 300),
            child: ElevatedButton(
              onPressed: _selectedTime != null ? widget.onSelectSeats : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryContainer,
                foregroundColor: AppColors.onPrimaryContainer,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 10,
                shadowColor: AppColors.primaryContainer.withOpacity(0.5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'SELECT SEATS',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.onPrimaryContainer,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2.0,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.chevron_right, size: 20),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShowtimeSection(String title, List<Map<String, dynamic>> times) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, AppColors.outlineVariant.withOpacity(0.3)])))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text(
                title,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.onSurfaceVariant,
                  letterSpacing: 1.5,
                  fontSize: 10,
                ),
              ),
            ),
            Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [AppColors.outlineVariant.withOpacity(0.3), Colors.transparent])))),
          ],
        ),
        const SizedBox(height: 24),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 2.5,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: times.length,
          itemBuilder: (context, index) {
            final time = times[index]['time'];
            final isAvailable = times[index]['available'];
            final isSelected = _selectedTime == time;

            return GestureDetector(
              onTap: isAvailable ? () {
                setState(() {
                  _selectedTime = time;
                });
              } : null,
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.surfaceContainerHigh
                      : (isAvailable ? AppColors.surfaceContainerLow : AppColors.surfaceContainerLow),
                  borderRadius: BorderRadius.circular(8),
                  border: isSelected
                      ? Border.all(color: AppColors.primaryContainer.withOpacity(0.3), width: 2)
                      : Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
                  boxShadow: isSelected ? [
                    BoxShadow(
                      color: AppColors.primaryContainer.withOpacity(0.3),
                      blurRadius: 15,
                      spreadRadius: -3,
                    )
                  ] : [],
                ),
                alignment: Alignment.center,
                child: Text(
                  time,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isSelected
                        ? AppColors.primaryContainer
                        : (isAvailable ? AppColors.onSurface : AppColors.onSurface.withOpacity(0.3)),
                    decoration: isAvailable ? TextDecoration.none : TextDecoration.lineThrough,
                  ),
                ),
              ),
            );
          },
        )
      ],
    );
  }

  TextStyle _metaStyle(BuildContext context) {
    return Theme.of(context).textTheme.labelSmall!.copyWith(
      color: AppColors.onSurfaceVariant,
      letterSpacing: 1.5,
      fontSize: 10,
    );
  }

  Widget _dot() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.0),
      child: Text('•', style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 10)),
    );
  }
}
