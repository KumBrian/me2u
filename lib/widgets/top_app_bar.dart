import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_colors.dart';

class TopAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onBackPressed;
  final bool showLocationInfo;

  const TopAppBar({
    super.key,
    this.onBackPressed,
    this.showLocationInfo = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background.withOpacity(0.6),
      child: ClipRRect(
        child: BackdropFilter(
          filter: ColorFilter.mode(
            Colors.black.withOpacity(0.2),
            BlendMode.srcOver
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (showLocationInfo)
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: AppColors.primaryContainer, size: 20),
                        const SizedBox(width: 4),
                        Text(
                          'NEW YORK',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.primaryContainer,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.keyboard_arrow_down, color: AppColors.onSurfaceVariant, size: 16),
                      ],
                    )
                  else if (onBackPressed != null)
                    GestureDetector(
                      onTap: onBackPressed,
                      child: const Icon(Icons.arrow_back, color: AppColors.primaryContainer),
                    )
                  else
                    const SizedBox(width: 24), // Spacer

                  if (!showLocationInfo)
                    Text(
                      'THE CINEMATIC LENS',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primaryContainer,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    )
                  else
                    Text(
                      'THE CINEMATIC LENS',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primaryContainer,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),

                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: CachedNetworkImage(
                      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBkUSWk0WWPf8ZZt7aGKuyniyvtHVTYRUs-j0OEeSWwYXupQ8pi2MLVjzZ4CFwtGLwxzlBQ3cbQSiantHTbjfiRe8WUfsnUBH0RQEVnCQXWs3pf8_Jg86SRb8Y72DNfR7u0sey4mlsblJVWWsykPtQuTQRWYG_WugG-bwlU8_JfPSBmNYoKflS7dVZ0ODTptXTTs0dpTuUPg_nEoH4ogxb1qzxhs07SIV4iFgnLb3nHNjaOBZuzbmtdW_1uLFUolql5AP5URHc9q68',
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(color: AppColors.surfaceContainerHigh),
                      errorWidget: (context, url, error) => const Icon(Icons.person),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 20); // Accounting for padding
}
