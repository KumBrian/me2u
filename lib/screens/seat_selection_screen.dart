import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class SeatSelectionScreen extends StatefulWidget {
  final VoidCallback onContinue;

  const SeatSelectionScreen({super.key, required this.onContinue});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  final Set<String> _selectedSeats = {'B7', 'B8'}; // Default selected from design

  // Seat grid structure: row letter -> list of seat status (0 = available, 1 = booked, 2 = aisle/space)
  final Map<String, List<int>> _seatMap = {
    'A': [0, 0, 1, 1, 0, 2, 0, 0, 0, 0, 0],
    'B': [0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0], // Index 6, 7 selected conceptually as B7, B8
    'C': [0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0],
    'D': [1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 1],
    'E': [0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0],
    'F': [0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0],
    'G': [0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0],
    'H': [0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0],
  };

  void _toggleSeat(String row, int seatIndex) {
    final seatId = '$row${seatIndex + 1}'; // Visual 1-based indexing
    setState(() {
      if (_selectedSeats.contains(seatId)) {
        _selectedSeats.remove(seatId);
      } else {
        _selectedSeats.add(seatId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 100, bottom: 160), // Extra bottom padding for floating card
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Movie Header Info
                Text(
                  'NOW SCREENING',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                    letterSpacing: 2.0,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'DUNE: PART TWO',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.0,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'MAX THEATRE 04 • 19:30 PM',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.onSurfaceVariant.withOpacity(0.7),
                    letterSpacing: 1.5,
                    fontSize: 10,
                  ),
                ),

                const SizedBox(height: 48),

                // Cinema Screen Graphic
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Container(
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColors.primaryContainer.withOpacity(0.1),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      CustomPaint(
                        size: const Size(double.infinity, 60),
                        painter: ScreenCurvePainter(),
                      ),
                      Positioned(
                        bottom: 0,
                        child: Text(
                          'STAGE SCREEN',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.outlineVariant,
                            letterSpacing: 4.0,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 48),

                // Seat Grid
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: _seatMap.entries.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 20,
                                child: Text(
                                  entry.key,
                                  style: const TextStyle(
                                    color: AppColors.outlineVariant,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              ...List.generate(entry.value.length, (index) {
                                final status = entry.value[index];
                                final seatId = '${entry.key}${index + 1}';
                                final isSelected = _selectedSeats.contains(seatId);

                                if (status == 2) {
                                  return const SizedBox(width: 24); // Aisle
                                }

                                return GestureDetector(
                                  onTap: status == 0 ? () => _toggleSeat(entry.key, index) : null,
                                  child: Container(
                                    width: 24,
                                    height: 24,
                                    margin: const EdgeInsets.symmetric(horizontal: 4),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      color: isSelected
                                          ? AppColors.primaryContainer
                                          : (status == 1 ? AppColors.surfaceContainerLow.withOpacity(0.5) : Colors.transparent),
                                      border: Border.all(
                                        color: isSelected
                                            ? AppColors.primaryContainer
                                            : (status == 1 ? Colors.transparent : AppColors.outlineVariant.withOpacity(0.3)),
                                      ),
                                      boxShadow: isSelected ? [
                                        BoxShadow(
                                          color: AppColors.primaryContainer.withOpacity(0.4),
                                          blurRadius: 10,
                                        )
                                      ] : [],
                                    ),
                                  ),
                                );
                              }),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                const SizedBox(height: 48),

                // Legend
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildLegendItem('AVAILABLE', Colors.transparent, true),
                    const SizedBox(width: 24),
                    _buildLegendItem('SELECTED', AppColors.primaryContainer, false),
                    const SizedBox(width: 24),
                    _buildLegendItem('BOOKED', AppColors.surfaceContainerLow.withOpacity(0.5), false),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color, bool hasBorder) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: hasBorder ? Border.all(color: AppColors.outlineVariant.withOpacity(0.3)) : null,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
            color: color == AppColors.primaryContainer ? AppColors.primaryContainer : AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

// Custom Painter for the curved cinema screen
class ScreenCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryContainer
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(0, size.height);
    path.quadraticBezierTo(size.width / 2, 0, size.width, size.height);

    canvas.drawPath(path, paint);

    // Add glow
    final glowPaint = Paint()
      ..color = AppColors.primaryContainer.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    canvas.drawPath(path, glowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
