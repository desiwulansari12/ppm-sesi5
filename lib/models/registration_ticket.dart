/// Model data untuk tiket hasil pendaftaran seminar.
class RegistrationTicket {
  final String ticketId; // contoh: NEH-2026-0001
  final int eventId;
  final String eventTitle;
  final String participantName;
  final String nim;
  final String email;
  final String whatsapp;
  final String participantType; // Mahasiswa / Umum / Dosen
  final DateTime attendanceDate;
  final String seminarKit; // Basic Kit / Premium Kit / Tanpa Seminar Kit
  final bool donation;
  final DateTime registrationDate;
  final String ticketStatus; // contoh: "Aktif"

  const RegistrationTicket({
    required this.ticketId,
    required this.eventId,
    required this.eventTitle,
    required this.participantName,
    required this.nim,
    required this.email,
    required this.whatsapp,
    required this.participantType,
    required this.attendanceDate,
    required this.seminarKit,
    required this.donation,
    required this.registrationDate,
    required this.ticketStatus,
  });
}
