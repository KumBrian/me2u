import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_colors.dart';

class TicketScreen extends StatelessWidget {
  const TicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: ListView(
        padding: const EdgeInsets.only(top: 100, bottom: 120, left: 24, right: 24),
        children: [
          // Ticket Success Message
          Column(
            children: [
              Text(
                'BOOKING CONFIRMED',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.primaryContainer,
                  letterSpacing: 2.0,
                  fontSize: 10,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Enjoy the Show',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.0,
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          // The Cinematic Ticket
          Center(
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 320),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  )
                ],
              ),
              child: Column(
                children: [
                  // Top Half: Movie Poster Art
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: SizedBox(
                      height: 380,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CachedNetworkImage(
                            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuA_TyDXh30wtRMyPpJEyUkdoUxvJRhrTZLI69Sz7A4NoAzhqHaJRr5BudwgD4Fw3BwLDRzPt0xJN40tebYf63ypuB5KQr5lJ8DZPak6aJmgidbQOPuuyA_wKTXzIXE9j1Ijq0C9Zt55QrCtxxO3E2_rh94V6pwJTxzTkuYKNcrKOtmdT-hiBXCcGi-DL5xL0SqJASkM59BO4rkqI4FP4pFXVClIyxVouuC_SB679GpGJ4XSM9NrJW2hMTLzfLZIkS-dD2JngLVchSY',
                            fit: BoxFit.cover,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Colors.black.withOpacity(0.9),
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.3),
                                ],
                                stops: const [0.0, 0.6, 1.0],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 24,
                            left: 24,
                            right: 24,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'NOW PLAYING',
                                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.primaryContainer,
                                    letterSpacing: 2.0,
                                    fontSize: 10,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'NEON GENESIS: THE LAST PROTOCOL',
                                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    height: 1.1,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    const Icon(Icons.calendar_today, color: Colors.white70, size: 14),
                                    const SizedBox(width: 4),
                                    const Text('Oct 24, 2023', style: TextStyle(color: Colors.white70, fontSize: 12)),
                                    const SizedBox(width: 16),
                                    const Icon(Icons.schedule, color: Colors.white70, size: 14),
                                    const SizedBox(width: 4),
                                    const Text('19:45 PM', style: TextStyle(color: Colors.white70, fontSize: 12)),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Tear Line
                  Container(
                    height: 24,
                    color: const Color(0xFFe5e2e1),
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 24,
                          decoration: const BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.horizontal(right: Radius.circular(12)),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: CustomPaint(
                              painter: TicketDashedLinePainter(),
                            ),
                          ),
                        ),
                        Container(
                          width: 12,
                          height: 24,
                          decoration: const BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.horizontal(left: Radius.circular(12)),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Bottom Half: Details & QR
                  Container(
                    padding: const EdgeInsets.fromLTRB(32, 16, 32, 32),
                    decoration: const BoxDecoration(
                      color: Color(0xFFe5e2e1),
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('SCREEN', style: TextStyle(color: Colors.black54, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2.0)),
                                const SizedBox(height: 4),
                                Text('IMAX 04', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.background, fontWeight: FontWeight.w900)),
                                const SizedBox(height: 16),
                                const Text('SEATS', style: TextStyle(color: Colors.black54, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2.0)),
                                const SizedBox(height: 4),
                                Text('14, 15', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.background, fontWeight: FontWeight.w900)),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const Text('ROW', style: TextStyle(color: Colors.black54, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2.0)),
                                const SizedBox(height: 4),
                                Text('H', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.background, fontWeight: FontWeight.w900)),
                                const SizedBox(height: 16),
                                const Text('ORDER ID', style: TextStyle(color: Colors.black54, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2.0)),
                                const SizedBox(height: 4),
                                Text('#CL-882910', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.background, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 32),

                        // QR Code Placeholder
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.black.withOpacity(0.05)),
                          ),
                          child: Icon(Icons.qr_code_2, size: 100, color: AppColors.background),
                        ),
                        const SizedBox(height: 12),
                        const Text('SCAN AT ENTRANCE', style: TextStyle(color: Colors.black38, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 3.0)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 48),

          // Action Buttons
          Center(
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 320),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryContainer,
                        foregroundColor: AppColors.onPrimaryContainer,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        elevation: 10,
                        shadowColor: AppColors.primaryContainer.withOpacity(0.2),
                      ),
                      child: const Text(
                        'ADD TO APPLE WALLET',
                        style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: BorderSide(color: AppColors.outlineVariant.withOpacity(0.5)),
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text(
                        'DOWNLOAD PDF',
                        style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TicketDashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = AppColors.background.withOpacity(0.1)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    var dashWidth = 8.0;
    var dashSpace = 4.0;
    var startX = 0.0;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(startX + dashWidth, size.height / 2),
        paint
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
