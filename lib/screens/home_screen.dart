import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_colors.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onBookTickets;

  const HomeScreen({super.key, required this.onBookTickets});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.6, initialPage: 1);
  int _currentPage = 1;

  final List<Map<String, String>> _movies = [
    {
      'title': 'DUNE',
      'poster': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBrluZ0fx4sP6RJp0uHFbukSSU2Hkb2b8Djww9hMGfKPsV-FPRKSX58ZneBSoZA3ue6ON1yJwd5jUJM_e7iHOw14XaqAEIMaDjxXfMmygBNHMAIPaJoxKAl0X9iXDncVcQ3SR1Oys7eu2dxGyGrW5b83QO23A9Osr8YvXsU79pihvxOH4sh_NZ1zACXiAjQT-MrJ_OWTIsnOb_f3wMoyQZdxtz_vw3BaRsUlw3efsDVmcE_uW5N8it6XZHqE-Ki3lI25HRD_3YoYyE',
      'genre': 'Sci-Fi • Epic',
      'duration': '2h 35m',
      'format': 'IMAX 70mm',
      'desc': '"A visual masterpiece that redefines the boundaries of space exploration..."'
    },
    {
      'title': 'THE GRAND ODYSSEY',
      'poster': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBlDM3bnOQKcT8tBsCJrtLND81fwn33prELn6DWnlTlMveyf0RQ1dNKF5OpG-Q8mVY7Ce9v6KRK2TEcvFosA6UBym3aQDurQEJ_wD_giZu2y_7kKVC_2OcUjtZ5vhIIRIjJZQ6Cimv4scnbuRd3_29RXLA-JPIPTThgcwwUI3CgN3TfFAtdTrG4k9UEAlIHatLYRkfq-WrUSnWMKY8P80KIy3WJmOc_o4pA9DuEcLmsOJJFmyKwWOyLxnxRDqemhZ664HjP-5Oy5Tc',
      'genre': 'Sci-Fi • Adventure',
      'duration': '2h 45m',
      'format': 'IMAX 3D',
      'desc': '"A visual masterpiece that redefines the boundaries of space exploration and human resilience."'
    },
    {
      'title': 'NEON NIGHTS',
      'poster': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBItvCKUq579hoaU-eIh90O_hWB-NigYFESPQa_hgzk5HpF1eZYZLaNV0JA3akObL4_OpKwVhRFWeIm18Lw9tNx4B4vxB9lXIkQoc1pP4dpNRSJ9mGVemzQOm62TSe3hBKW6g7zYAGkwGdvteY_dJezpwWtIf3o1b8iX0NHIgrHcN5ya-Unf2BV840H8SaPQBEm_Gh8nrflIqXeIlgN2CSaP1hpqmotJanri6RVFVM_gbBgLDDUaKRoaU-D3UIr8LB4Y6fdGe7P-w0',
      'genre': 'Thriller • Noir',
      'duration': '1h 55m',
      'format': 'Standard',
      'desc': '"A gripping tale of neon-soaked streets and hidden agendas."'
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: 100, bottom: 120),
      children: [
        // Spotlight Section
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SPOTLIGHT',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.onSurfaceVariant,
                  letterSpacing: 2.0,
                  fontSize: 10,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'NOW SHOWING',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.0,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Carousel
        SizedBox(
          height: 380,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: _movies.length,
            itemBuilder: (context, index) {
              final isCentered = index == _currentPage;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: isCentered ? 0 : 40,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: AppColors.surfaceContainerHigh,
                  boxShadow: isCentered ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 30,
                      offset: const Offset(0, 20),
                    )
                  ] : [],
                  border: isCentered ? Border.all(color: AppColors.outlineVariant.withOpacity(0.5)) : null,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Opacity(
                        opacity: isCentered ? 1.0 : 0.4,
                        child: CachedNetworkImage(
                          imageUrl: _movies[index]['poster']!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(color: AppColors.surfaceContainerHigh),
                          errorWidget: (context, url, error) => const Icon(Icons.movie),
                        ),
                      ),
                      if (isCentered)
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                AppColors.surface.withOpacity(0.8),
                                Colors.transparent,
                              ],
                              stops: const [0.0, 0.4],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        // Active Movie Details
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Padding(
            key: ValueKey<int>(_currentPage),
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
            child: Column(
              children: [
                Text(
                  _movies[_currentPage]['title']!,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.0,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _movies[_currentPage]['genre']!.toUpperCase(),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 10, letterSpacing: 1.5),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Icon(Icons.circle, size: 4, color: AppColors.outlineVariant),
                    ),
                    Text(
                      _movies[_currentPage]['duration']!.toUpperCase(),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 10, letterSpacing: 1.5),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Icon(Icons.circle, size: 4, color: AppColors.outlineVariant),
                    ),
                    Text(
                      _movies[_currentPage]['format']!.toUpperCase(),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 10, letterSpacing: 1.5),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  _movies[_currentPage]['desc']!,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.onSurfaceVariant.withOpacity(0.8),
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: widget.onBookTickets,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.onPrimaryContainer,
                    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 10,
                    shadowColor: AppColors.primaryContainer.withOpacity(0.5),
                  ),
                  child: const Text(
                    'BOOK TICKETS',
                    style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2.0),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Cinemas Section
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'NEARBY EXPERIENCE',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.onSurfaceVariant,
                          letterSpacing: 2.0,
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'PREMIUM CINEMAS',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'SEE ALL',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.primaryContainer,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.arrow_forward, size: 16, color: AppColors.primaryContainer),
                    ],
                  )
                ],
              ),
              const SizedBox(height: 16),

              // Cinema Cards
              _buildCinemaCard(
                name: 'Grand Cinema Downtown',
                desc: '450 Broadway, New York. Featuring Dolby Atmos & IMAX.',
                distance: '0.8 MILES',
                type: 'LUXURY',
                icon: Icons.star,
                iconColor: AppColors.primaryContainer,
                borderColor: AppColors.primaryContainer,
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAQygPLE_Uu5otgaKvbuBjEMzKRHtfH5qQkyzYvfekB7IdbEzy0HwBthhz-2lqC-AaJ8QO6xS5Ro5qX0fT5ZKGudoKd-xq__p-AX902mlLrn92zwmMOA6TcOI0Y8QuPeA6br5295z1QjWW8XoxTL9bVXu06lb0wgIiZpdQBDcwDALht8MCxNjuhj_h-foNmFf6TsW3omMtdoVVSyCvaZjbBSk92cAuzCX5Yo4hf6fABfZhUHaoGvoxKTHl-fTtrNmZglcOjh6JRA2o',
              ),
              const SizedBox(height: 16),
              _buildCinemaCard(
                name: 'The Lens Art House',
                desc: '121 West 19th St. Vintage projectors & indie vibes.',
                distance: '1.4 MILES',
                type: 'BOUTIQUE',
                icon: Icons.videocam,
                iconColor: AppColors.onSurfaceVariant,
                borderColor: AppColors.outlineVariant,
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCw51TFd9rs9S7IIFQ9WVgSreCbi7m4gZrQo6C2usx3tIX9bgy8gUXJ0wykyECyoqSSfGPilDnPLuh-cRu67NSo9wJjyB4MCxsQ-enC80vimEgGVLpmU7wfj2P5NZY0er5Op-z7Cqn86RcgXbuaRNrqY6M_e9IFKiVxmLYAQkQkt-LzqnXheUzzzdSQHrFbYNa3q_HktjN6XstDe4PT5iGXjcBeCnuK85HcUQc1CumEeqG_ilOJVEQ_1ebh9TbF1jpZusRwJH7bRwY',
              ),
            ],
          ),
        ),

        const SizedBox(height: 32),

        // Promotional Banner
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Container(
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppColors.surfaceContainerHighest,
              image: const DecorationImage(
                image: CachedNetworkImageProvider('https://lh3.googleusercontent.com/aida-public/AB6AXuDirNkFf8Bv1w8eFRgq_y8gwLxmVbpLyuzZ-frB6jzF7G0QfZUNJ84z6GTTt0ldc4QYYqNeV_hMKfxJsUlRqqkp7b-CJFffH9l1VwpfDhDXZBbdGJpftlgaK7Vqx8QubfIXC-rm59QHy6h82ctDDsydzhFJidaJWxi7vpwhG4HL1eUc70f-5Lm0jAGS2MHY46dvIBvEs-Pm3UUnhv3sIiDOsSBW8DhIHlIFhsC3WLsQDEe-zPTtj-ROBYLTYRL53pEj4NbeBMRFtlc'),
                fit: BoxFit.cover,
                opacity: 0.3,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [AppColors.surfaceContainerLow, Colors.transparent],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              ),
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'UNLIMITED SNACKS',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.primaryContainer,
                      fontWeight: FontWeight.w900,
                      fontStyle: FontStyle.italic,
                      letterSpacing: -1.0,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'UPGRADE TO GOLD MEMBERSHIP',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      letterSpacing: 2.0,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.only(bottom: 2),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: AppColors.primaryContainer))
                    ),
                    child: Text(
                      'LEARN MORE',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.primaryContainer,
                        letterSpacing: 2.0,
                        fontSize: 10,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCinemaCard({
    required String name,
    required String desc,
    required String distance,
    required String type,
    required IconData icon,
    required Color iconColor,
    required Color borderColor,
    required String imageUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: borderColor, width: 2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: iconColor, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: -0.5),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  desc,
                  style: const TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        distance,
                        style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        type,
                        style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(width: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 64,
              height: 64,
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(color: AppColors.surfaceContainerHigh),
                errorWidget: (context, url, error) => Container(color: AppColors.surfaceContainerHigh, child: const Icon(Icons.error)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
