import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/top_app_bar.dart';
import 'widgets/bottom_nav_bar.dart';
import 'screens/home_screen.dart';
import 'screens/showtime_screen.dart';
import 'screens/participant_screen.dart';
import 'screens/snacks_screen.dart';
import 'screens/seat_selection_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/ticket_screen.dart';

void main() {
  runApp(const CinematicLensApp());
}

class CinematicLensApp extends StatelessWidget {
  const CinematicLensApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Cinematic Lens',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  // Custom routing state inside the "Cinema" tab flow
  int _cinemaFlowIndex = 0;

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
      if (index == 0) {
        // Reset flow if returning to home
        _cinemaFlowIndex = 0;
      }
    });
  }

  void _advanceCinemaFlow() {
    setState(() {
      _cinemaFlowIndex++;
    });
  }

  void _goBackCinemaFlow() {
    setState(() {
      if (_cinemaFlowIndex > 0) {
        _cinemaFlowIndex--;
      }
    });
  }

  void _showCheckoutSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + kToolbarHeight),
        child: CheckoutScreen(
          onPayNow: () {
            Navigator.pop(context); // Close sheet
            _advanceCinemaFlow(); // Move to ticket confirmation
          },
        ),
      ),
    );
  }

  Widget _buildCurrentBody() {
    if (_currentIndex == 0) {
      // Linear flow within the first tab for demonstration
      switch (_cinemaFlowIndex) {
        case 0:
          return HomeScreen(onBookTickets: _advanceCinemaFlow);
        case 1:
          return ShowtimeScreen(onSelectSeats: _advanceCinemaFlow);
        case 2:
          return ParticipantScreen(onContinue: _advanceCinemaFlow);
        case 3:
          return SeatSelectionScreen(onContinue: _advanceCinemaFlow);
        case 4:
          return SnacksScreen(onCheckout: _showCheckoutSheet);
        case 5:
          return const TicketScreen(); // Final state
        default:
          return HomeScreen(onBookTickets: _advanceCinemaFlow);
      }
    } else {
      // Placeholder for other tabs
      return Center(
        child: Text(
          ['', 'Tickets View', 'Snacks View', 'Profile View'][_currentIndex],
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isRootFlow = _cinemaFlowIndex == 0;
    bool isTicketScreen = _cinemaFlowIndex == 5 && _currentIndex == 0;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: TopAppBar(
        showLocationInfo: isRootFlow && _currentIndex == 0,
        onBackPressed: (!isRootFlow && !isTicketScreen) ? _goBackCinemaFlow : null,
      ),
      body: _buildCurrentBody(),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}
