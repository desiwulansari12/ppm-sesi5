/// Model data untuk satu seminar / workshop.
class EventItem {
  final int id;
  final String title;
  final String category; // AI, Mobile, IoT, atau Cybersecurity
  final String description;
  final String poster; // URL gambar poster
  final String speaker;
  final DateTime date;
  final String time; // contoh: "09.00 - 12.00 WIB"
  final String location;
  final int availableTickets;

  const EventItem({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.poster,
    required this.speaker,
    required this.date,
    required this.time,
    required this.location,
    required this.availableTickets,
  });

  /// True kalau masih ada sisa tiket.
  bool get isAvailable => availableTickets > 0;
}
