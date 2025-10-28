import 'package:flutter/material.dart';
import 'all_events_page.dart';
import 'create_event_page.dart';
import 'admin_profile_page.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  int _selectedIndex = 0;

  // ✅ Shared event list across all admin tabs
  List<Map<String, String>> _events = [];

  // ✅ Add Event (used by CreateEventPage)
  void _addEvent(Map<String, String> newEvent) {
    setState(() {
      _events.insert(0, newEvent); // Newest event appears on top
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("✅ Event added successfully!"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // ✅ Delete Event (used by AllEventsPage)
  void _deleteEvent(int index) {
    final deletedEvent = _events[index];
    setState(() {
      _events.removeAt(index);
    });

    // Optional undo snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("🗑️ Event deleted"),
        action: SnackBarAction(
          label: "Undo",
          onPressed: () {
            setState(() {
              _events.insert(index, deletedEvent);
            });
          },
        ),
      ),
    );
  }

  // ✅ Edit Event (used by AllEventsPage)
  void _editEvent(int index, Map<String, String> updatedEvent) {
    setState(() {
      _events[index] = updatedEvent;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("✏️ Event updated successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Pages with all required arguments passed
    final List<Widget> pages = [
      AllEventsPage(
        events: _events,
        onDelete: _deleteEvent,
        onEdit: _editEvent,
      ),
      CreateEventPage(
        onAddEvent: _addEvent,
      ),
      const AdminProfilePage(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: const Color(0xFFE50914), // BookMyShow red
        unselectedItemColor: Colors.black54,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.event_note_outlined),
            label: 'All Events',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Create Event',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
