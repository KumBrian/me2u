import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_colors.dart';

class SnacksScreen extends StatefulWidget {
  final VoidCallback onCheckout;

  const SnacksScreen({super.key, required this.onCheckout});

  @override
  State<SnacksScreen> createState() => _SnacksScreenState();
}

class _SnacksScreenState extends State<SnacksScreen> {
  int _selectedFilter = 0;

  // Item counters
  int _trufflePopcorn = 1;
  int _noirCacao = 0;
  int _artesianSparkle = 0;
  int _barrelIpa = 0;
  int _midnightGlaze = 2;

  final List<String> _filters = ['All Items', 'Popcorn', 'Sweets', 'Beverages'];

  int get _totalItems => _trufflePopcorn + _noirCacao + _artesianSparkle + _barrelIpa + _midnightGlaze;
  double get _totalPrice => (_trufflePopcorn * 14.0) + (_noirCacao * 12.5) + (_artesianSparkle * 6.0) + (_barrelIpa * 9.0) + (_midnightGlaze * 11.0);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.only(top: 100, bottom: 120, left: 24, right: 24),
          children: [
            // Editorial Header Section
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CONCESSIONS',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.primaryContainer,
                    letterSpacing: 2.0,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 8),
                RichText(
                  text: TextSpan(
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.0,
                      height: 1.1,
                    ),
                    children: [
                      const TextSpan(text: 'Curated\n'),
                      TextSpan(
                        text: 'Refreshments',
                        style: TextStyle(
                          color: AppColors.onSurfaceVariant.withOpacity(0.4),
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Filters
                SizedBox(
                  height: 36,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _filters.length,
                    itemBuilder: (context, index) {
                      final isSelected = index == _selectedFilter;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedFilter = index;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primaryContainer : AppColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            _filters[index].toUpperCase(),
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: isSelected ? AppColors.onPrimaryContainer : AppColors.onSurfaceVariant,
                              letterSpacing: 1.5,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Bento Grid

            // Snack Card 1: Large Feature
            _buildFeatureCard(
              title: 'Truffle Gold Popcorn',
              desc: 'Hand-harvested sea salt, white truffle oil infusion, and edible gold leaf dust.',
              price: '\$14.00',
              category: 'SIGNATURE',
              imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDAsZx-4idix9wns1lbkylyr3Y_5ssf5k9cS_MTbv20xz_LIo8K8csMi7pCZ9IyTv_1lME4J3L9FsW-USq4egLPT0srOneMQ3_leZMrZHZVMVw-2MEsuRJC7e_btiNFHWOwcfPd89-egT25oDJY8bTAUCeg76M-5DNegXqGPf7QRjWv14PML3L5fpC1XKTrPEIwHwdtB2TXwregBH5EpxhoCZ_uc83aqsGc0QrPr4bU350vV0VrWxw4KH_G7-BErdyX24L1zZiTJm8',
              count: _trufflePopcorn,
              onDecrement: () => setState(() { if (_trufflePopcorn > 0) _trufflePopcorn--; }),
              onIncrement: () => setState(() => _trufflePopcorn++),
            ),

            const SizedBox(height: 24),

            // Snack Cards 2 & 3
            Row(
              children: [
                Expanded(
                  child: _buildStandardCard(
                    title: 'Noir Cacao Box',
                    desc: '70% dark chocolate truffles with sea salt caramel.',
                    price: '\$12.50',
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAuVKa8v8elV72N3PZm60mR6m8P1hIA7JNEGfBnIRPhlBSLCXUX1XNnVrT8-rkecgSZfDuJL_tSbYDfsKQ29iqBiNjVcwzlm9TmyisxruhdPXyq80g7QPSVAGEOUsOz5WWghya1HRa8o_E64l-bju_rb6yjuLvVJDDVPIEd7L7MWidQ-Hkjtm_ebW2Ye05C0msO62ZKSITxkTjNXCJnodFB0DWsFXMFq1ZI_BGz0Ijbfgh1cyeOosbb0ZqaHvbJxQGlGCqOYiQENfI',
                    count: _noirCacao,
                    onDecrement: () => setState(() { if (_noirCacao > 0) _noirCacao--; }),
                    onIncrement: () => setState(() => _noirCacao++),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStandardCard(
                    title: 'Artesian Sparkle',
                    desc: 'Sparkling mineral water with organic citrus.',
                    price: '\$6.00',
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCPWYqKrn8Lp4LWZ_qm7XckTOIW1LJ3nSdZU0YaoObGJvTvn3r8NnaDxD5kHF9apbS95aWID6TDnlutVO2ZR1zXd-yoAWX6GznY6KD3uNPN_yWo6pSgHj2VA8GacuOHkeF0INcrY6lkvL5JbwsZ6wdKyybBUFiv2KtZ-MW7PFF53liS8HAKCnaguHkNCXO_Bab4CraM-hTtA3ESLmo_GEuO0_U57c9hQxPg5PyXC4yurysInnXb6T9djnWqGP-WoYO41SdEg8K8HtE',
                    count: _artesianSparkle,
                    onDecrement: () => setState(() { if (_artesianSparkle > 0) _artesianSparkle--; }),
                    onIncrement: () => setState(() => _artesianSparkle++),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Snack Card 5: Long Layout
            _buildLongCard(
              title: 'Midnight Glaze Trio',
              desc: 'Three artisanal donuts: Madagascar vanilla, dark cocoa, espresso bean.',
              price: '\$11.00',
              imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCwzYSW255DHy_f0_uwDsTvs1Vr9FaXrGtl4Bh92ODJmRp9ymvPnQfSJgXrbSCAifwN6mVxLJZDZ3GkOaWttJG2IUKumjzpRSee2vVl9m3WUElKfwTiVxES_V2sXjxJO6XWxnWA-3EyaPONwT5Vmx12EqbH32biB2H5q7PJSNPY3SMjKPOk2TZsNRVQ7Nb3XjVSvky5O6eRAyC9FgAF8oPU05uaVULE1VRBTxXDaT8uwcuDwNyLBSN0nB6MsSgyZSF_0Mh9lnfJvfU',
              count: _midnightGlaze,
              onDecrement: () => setState(() { if (_midnightGlaze > 0) _midnightGlaze--; }),
              onIncrement: () => setState(() => _midnightGlaze++),
            ),

            const SizedBox(height: 60), // Space for FAB
          ],
        ),

        // Floating Action Bar Overlay
        if (_totalItems > 0)
          Positioned(
            bottom: 32,
            left: 24,
            right: 24,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHighest.withOpacity(0.9),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20, offset: const Offset(0, 10))
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ColorFilter.mode(Colors.black.withOpacity(0.1), BlendMode.srcOver),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$_totalItems ITEMS SELECTED',
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: AppColors.onSurfaceVariant,
                              letterSpacing: 1.5,
                              fontSize: 10,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '\$${_totalPrice.toStringAsFixed(2)}',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: AppColors.primaryContainer,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: widget.onCheckout,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryContainer,
                          foregroundColor: AppColors.onPrimaryContainer,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 10,
                          shadowColor: AppColors.primaryContainer.withOpacity(0.2),
                        ),
                        child: Row(
                          children: [
                            Text(
                              'CHECKOUT',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.onPrimaryContainer,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward, size: 16),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required String desc,
    required String price,
    required String category,
    required String imageUrl,
    required int count,
    required VoidCallback onDecrement,
    required VoidCallback onIncrement,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          SizedBox(
            height: 200,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [AppColors.surfaceContainerLow, Colors.transparent],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      category,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.primaryContainer,
                        letterSpacing: 2.0,
                        fontSize: 10,
                      ),
                    ),
                    Text(
                      price,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.primaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  title.toUpperCase(),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  desc,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    _buildCounter(count, onDecrement, onIncrement),
                    const SizedBox(width: 24),
                    if (count > 0)
                      Text(
                        'IN CART',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.onSurfaceVariant.withOpacity(0.6),
                          letterSpacing: 2.0,
                          fontSize: 10,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStandardCard({
    required String title,
    required String desc,
    required String price,
    required String imageUrl,
    required int count,
    required VoidCallback onDecrement,
    required VoidCallback onIncrement,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 140,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.surface.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      price,
                      style: const TextStyle(
                        color: AppColors.primaryContainer,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  desc,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 10,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),
                _buildCounter(count, onDecrement, onIncrement, isSmall: true),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildLongCard({
    required String title,
    required String desc,
    required String price,
    required String imageUrl,
    required int count,
    required VoidCallback onDecrement,
    required VoidCallback onIncrement,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          SizedBox(
            height: 160,
            width: double.infinity,
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title.toUpperCase(),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                    Text(
                      price,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  desc,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                _buildCounter(count, onDecrement, onIncrement),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCounter(int count, VoidCallback onDecrement, VoidCallback onIncrement, {bool isSmall = false}) {
    final size = isSmall ? 32.0 : 40.0;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: onDecrement,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: Colors.transparent,
              ),
              child: Icon(Icons.remove, size: isSmall ? 16 : 20, color: AppColors.primaryContainer),
            ),
          ),
          SizedBox(
            width: isSmall ? 32 : 48,
            child: Text(
              count.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: isSmall ? 14 : 18,
              ),
            ),
          ),
          GestureDetector(
            onTap: onIncrement,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: Colors.transparent,
              ),
              child: Icon(Icons.add, size: isSmall ? 16 : 20, color: AppColors.primaryContainer),
            ),
          ),
        ],
      ),
    );
  }
}
