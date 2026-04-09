import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_colors.dart';

class CheckoutScreen extends StatelessWidget {
  final VoidCallback onPayNow;

  const CheckoutScreen({super.key, required this.onPayNow});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag Handle
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 16),
              width: 48,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.outlineVariant.withOpacity(0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(32, 0, 32, 48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Order Summary',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Review your cinematic experience',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.close, color: AppColors.onSurfaceVariant),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // Receipt Card
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ]
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Movie Art
                          SizedBox(
                            width: 100,
                            height: 150,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16)),
                              child: CachedNetworkImage(
                                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAXwhq3Um1_HH_eh4HuJLdTNAIkXikW_5siMToDzTQn_16G6IL76Z9Ue2ws2cBELiD-BDsVSwzOpuRCbdPb6H-iHREqzP-cHMxE7G1BDkJVqOyiTBud6nToZfV6gQbAQ2zqam5tZIAkyhHIvxK8nkvTFgx7aElsKxiPlzCrsoH8TVo39y_U34ozHHUtbJvgC-IRZIKAGoees7Srg_tPbg0N05mzC-LJWESkFVdE8TA6v20YD5V6YXoVAnPPb7rhpfW6O5VwVk8JXIo',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          // Content Section
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'NEON NOCTURNE',
                                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                            fontWeight: FontWeight.w900,
                                            letterSpacing: -0.5,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryContainer.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(4),
                                          border: Border.all(color: AppColors.primaryContainer.withOpacity(0.2)),
                                        ),
                                        child: const Text(
                                          'IMAX 4K',
                                          style: TextStyle(color: AppColors.primaryContainer, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'THE GRAND LENS CINEMA • HALL 04',
                                    style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 10, fontWeight: FontWeight.w500, letterSpacing: 1.0),
                                  ),

                                  const SizedBox(height: 16),

                                  // Metadata Grid
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text('DATE', style: TextStyle(color: AppColors.outline, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                                          const SizedBox(height: 2),
                                          const Text('Oct 24, 2023', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                          const SizedBox(height: 8),
                                          const Text('SEATS', style: TextStyle(color: AppColors.outline, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                                          const SizedBox(height: 2),
                                          const Text('Row G, 12-13', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text('TIME', style: TextStyle(color: AppColors.outline, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                                          const SizedBox(height: 2),
                                          const Text('20:45 PM', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                          const SizedBox(height: 8),
                                          const Text('TICKETS', style: TextStyle(color: AppColors.outline, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                                          const SizedBox(height: 2),
                                          const Text('02 Adult', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Decorative Perforation Line
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          children: [
                            Container(
                              width: 16,
                              height: 16,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.surfaceContainerLow,
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 1,
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: AppColors.outlineVariant.withOpacity(0.4),
                                      style: BorderStyle.none,
                                    ),
                                  ),
                                ),
                                child: CustomPaint(
                                  painter: DashedLinePainter(color: AppColors.outlineVariant.withOpacity(0.4)),
                                ),
                              ),
                            ),
                            Container(
                              width: 16,
                              height: 16,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.surfaceContainerLow,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Snacks Section
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('CONCESSIONS', style: TextStyle(color: AppColors.outline, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('1x Large Truffle Popcorn', style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12, fontStyle: FontStyle.italic)),
                                const Text('\$14.00', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('2x Artisanal Soda', style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12, fontStyle: FontStyle.italic)),
                                const Text('\$12.00', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Jagged Bottom (Simplified with custom painter or image)
                      SizedBox(
                        height: 16,
                        width: double.infinity,
                        child: CustomPaint(
                          painter: JaggedBottomPainter(color: AppColors.surfaceContainerHighest),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Footer / Action Area
                Container(
                  padding: const EdgeInsets.only(top: 24),
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: AppColors.outlineVariant.withOpacity(0.2))),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Amount', style: TextStyle(color: AppColors.onSurfaceVariant, fontWeight: FontWeight.w500)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '\$58.00',
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  color: AppColors.primaryContainer,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -1.0,
                                ),
                              ),
                              const Text('INCLUSIVE OF ALL TAXES', style: TextStyle(color: AppColors.outline, fontSize: 8, letterSpacing: 1.0)),
                            ],
                          )
                        ],
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: onPayNow,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryContainer,
                            foregroundColor: AppColors.onPrimaryContainer,
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            elevation: 10,
                            shadowColor: AppColors.primaryContainer.withOpacity(0.2),
                          ),
                          child: const Text(
                            'PAY NOW',
                            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 2.0),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.lock, size: 12, color: AppColors.outline),
                          SizedBox(width: 4),
                          Text('Secure Encrypted Transaction', style: TextStyle(color: AppColors.outline, fontSize: 10)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Color color;

  DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = color
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    var dashWidth = 5.0;
    var dashSpace = 5.0;
    var startX = 0.0;

    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class JaggedBottomPainter extends CustomPainter {
  final Color color;

  JaggedBottomPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();

    path.moveTo(0, 0);
    path.lineTo(size.width, 0);

    int teeth = 20;
    double toothWidth = size.width / teeth;

    path.lineTo(size.width, size.height - 8);

    for (int i = teeth; i >= 0; i--) {
      path.lineTo(i * toothWidth, (i % 2 == 0) ? size.height - 8 : size.height);
    }

    path.lineTo(0, size.height - 8);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
