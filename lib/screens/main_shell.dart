import 'package:flutter/material.dart';

import '../data/sample_events.dart';
import '../models/event_item.dart';
import '../models/registration_ticket.dart';
import '../theme/app_theme.dart';
import 'event_registration_screen.dart';
import 'gallery_venue_screen.dart';
import 'home_events_screen.dart';
import 'registered_tickets_screen.dart';

/// Kerangka utama aplikasi: 3 tab dengan Bottom Navigation Bar.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  /// Penyimpanan tiket selama aplikasi berjalan.
  final List<RegistrationTicket> _tickets = [];

  Future<void> _openRegistration(EventItem event) async {
    final ticket = await Navigator.of(context).push<RegistrationTicket>(
      MaterialPageRoute<RegistrationTicket>(
        builder: (context) => EventRegistrationScreen(event: event),
      ),
    );

    if (ticket == null || !mounted) return;

    setState(() {
      _tickets.insert(0, ticket);
      _currentIndex = 2;
    });
  }

  void _cancelTicket(RegistrationTicket ticket) {
    setState(() {
      _tickets.removeWhere((item) => item.ticketId == ticket.ticketId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeEventsScreen(events: sampleEvents, onRegister: _openRegistration),
          const GalleryVenueScreen(),
          RegisteredTicketsScreen(
            tickets: _tickets,
            onCancel: _cancelTicket,
            onBrowseEvents: () {
              setState(() => _currentIndex = 0);
            },
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.event_note_outlined),
            activeIcon: Icon(Icons.event_note),
            label: 'Seminar',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.photo_library_outlined),
            activeIcon: Icon(Icons.photo_library),
            label: 'Galeri & Denah',
          ),
          BottomNavigationBarItem(
            icon: Badge.count(
              count: _tickets.length,
              isLabelVisible: _tickets.isNotEmpty,
              backgroundColor: AppColors.wine,
              child: const Icon(Icons.confirmation_number_outlined),
            ),
            activeIcon: Badge.count(
              count: _tickets.length,
              isLabelVisible: _tickets.isNotEmpty,
              backgroundColor: AppColors.wine,
              child: const Icon(Icons.confirmation_number),
            ),
            label: 'Tiket Saya',
          ),
        ],
      ),
    );
  }
}
