import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_colors.dart';

class ParticipantScreen extends StatefulWidget {
  final VoidCallback onContinue;

  const ParticipantScreen({super.key, required this.onContinue});

  @override
  State<ParticipantScreen> createState() => _ParticipantScreenState();
}

class _ParticipantScreenState extends State<ParticipantScreen> {
  int _guestCount = 3;
  final double _ticketPrice = 24.00;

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
      child: Stack(
        children: [
          // Background Glow
          Positioned(
            top: MediaQuery.of(context).size.height / 2 - 200,
            left: MediaQuery.of(context).size.width / 2 - 200,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryContainer.withOpacity(0.05),
                boxShadow: [
                  BoxShadow(color: AppColors.primaryContainer.withOpacity(0.05), blurRadius: 120),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Headline Section
                  Text(
                    'RESERVATION STEP 02',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      letterSpacing: 3.0,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Who's going?",
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: -2.0,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Select your party for tonight's premiere",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 64),

                  // Overlapping Avatar Visual
                  SizedBox(
                    height: 120,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildAvatar('https://lh3.googleusercontent.com/aida-public/AB6AXuCorsRYeaFSK7xBgK1Fk0mhVp0221WtQwDBCU2gYxXe4MDCP41OiI04gIv2rRI3z2jjwJAMovBe37T12xLUkIC497iY_fYO6fc3W1T7uSGpzKn0N4Kz5FbWFHw7yg1Ld6LTG9tKML3sMR6xJeqJGCBclK08RT1tKm-Wgx6T4L_0SSYICe12-XPxiC0ic35wZADNch3m4i9mPGy1ydFg4gFekT1hyPw52cQcWGpYG0VZ4K1B95LbP9CjyfRzJVz4I-I2I_uHvcGSceM'),
                        Transform.translate(
                          offset: const Offset(-24, 0),
                          child: _buildAvatar('https://lh3.googleusercontent.com/aida-public/AB6AXuAMtgF7Od4eqpFVITlMV8DC-ujHsBlXB9jNKlgEhUhC5ZU3rFJ0VDTK8AU9PZhkh-gF5K1qTF8KZekbJo07boB04OGMbrw_XPauz_Z77lmIUrOtSwvxwF_YEt51EOQ8dUG5GEdbl4vExA05N_gcsgzxD5pPoY2-VPE_ULiUgdFFj3X710LMB9dlUQQ5cqSuN5uQ2Css_RqxwTRx6gCYkwjJiWbJZ62M01Ex9DLrObW1v90QCEL0dEGDcPhc2DlICXNwGMYJkjFIU0k'),
                        ),
                        Transform.translate(
                          offset: const Offset(-48, 0),
                          child: _buildAvatar('https://lh3.googleusercontent.com/aida-public/AB6AXuD86nqppHt0KzBwjry7FPOvzpPsDFn8lyXHJ_soPwN5O_0fel-GF_gXtUQzBV2JFQpnsxShPqK0L2PCe0gFgNdA0geiDn_1UqAL1Tu16gc5tUbOJ6JTYemQu5AVAjjBqYPmG33c2YMVdSk9uxOCIwxI7OveDBq5gqm16i_RC1WKUnY7zMUAa3XhYFPCt63UW4fwh6_URSCqClRmeDQh0yrNoSmQ52gI6C2PfzLos21uoa1N8hg-ByLlOYFJPi_uGhqnfDhVIyK1lz0'),
                        ),
                        Transform.translate(
                          offset: const Offset(-72, 0),
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.surfaceContainerLow,
                              border: Border.all(color: AppColors.surface, width: 6),
                            ),
                            padding: const EdgeInsets.all(4),
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.outlineVariant, width: 2, style: BorderStyle.none),
                              ),
                              child: const Icon(Icons.add, color: AppColors.outline, size: 32),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 48),

                  // Controls Bento
                  Column(
                    children: [
                      // Ticket Info Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CATEGORY',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.primaryContainer,
                                letterSpacing: 2.0,
                                fontSize: 10,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'VIP Gallery',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Row F, Seat 12-14',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Counter Control
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (_guestCount > 1) {
                                  setState(() => _guestCount--);
                                }
                              },
                              child: Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.remove, size: 32, color: AppColors.primary),
                              ),
                            ),

                            Column(
                              children: [
                                Text(
                                  _guestCount.toString().padLeft(2, '0'),
                                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                    color: AppColors.primaryContainer,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -2.0,
                                    height: 1.0,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'GUESTS',
                                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.onSurfaceVariant,
                                    letterSpacing: 2.0,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),

                            GestureDetector(
                              onTap: () {
                                setState(() => _guestCount++);
                              },
                              child: Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryContainer,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.add, size: 32, color: AppColors.onPrimaryContainer),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 48),

                  // Action Area
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: widget.onContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryContainer,
                        foregroundColor: AppColors.onPrimaryContainer,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'CONTINUE TO PAYMENT',
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: AppColors.onPrimaryContainer,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(Icons.arrow_forward, size: 20),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'PRICING: \$${_ticketPrice.toStringAsFixed(2)} PER TICKET',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      letterSpacing: 2.0,
                      fontSize: 10,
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

  Widget _buildAvatar(String url) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surfaceContainerHigh,
        border: Border.all(color: AppColors.surface, width: 6),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
