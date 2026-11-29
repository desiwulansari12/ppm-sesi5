import 'package:flutter/material.dart';

import '../models/registration_ticket.dart';
import '../theme/app_theme.dart';
import '../utils/event_helpers.dart';
import '../widgets/screen_header.dart';

/// Tab 3: daftar tiket yang sudah didaftarkan.
class RegisteredTicketsScreen extends StatelessWidget {
  final List<RegistrationTicket> tickets;

  /// Dipanggil setelah pengguna MENGONFIRMASI pembatalan.
  final ValueChanged<RegistrationTicket> onCancel;

  /// Dipanggil dari tombol di tampilan kosong (pindah ke tab seminar).
  final VoidCallback onBrowseEvents;

  const RegisteredTicketsScreen({
    super.key,
    required this.tickets,
    required this.onCancel,
    required this.onBrowseEvents,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ScreenHeader(
          title: 'Tiket Terdaftar',
          subtitle: 'Lihat dan kelola tiket seminar yang sudah kamu daftarkan.',
        ),
        if (tickets.isEmpty)
          Expanded(child: _EmptyState(onBrowseEvents: onBrowseEvents))
        else ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Row(
              children: [
                const Icon(
                  Icons.keyboard_double_arrow_left,
                  size: 18,
                  color: AppColors.muted,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${tickets.length} tiket aktif • geser kartu ke kiri untuk membatalkan',
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              itemCount: tickets.length,
              itemBuilder: (context, index) {
                final ticket = tickets[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: Dismissible(
                    key: ValueKey(ticket.ticketId),
                    direction: DismissDirection.endToStart,
                    background: const _CancelBackground(),
                    // Tanya dulu, jangan langsung dihapus.
                    confirmDismiss: (direction) =>
                        _confirmCancel(context, ticket),
                    // Dipanggil hanya jika confirmDismiss mengembalikan true.
                    onDismissed: (direction) {
                      onCancel(ticket);
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: Text(
                              'Tiket ${ticket.ticketId} berhasil dibatalkan',
                            ),
                          ),
                        );
                    },
                    child: _TicketCard(ticket: ticket),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}

/// Dialog konfirmasi. Mengembalikan true hanya jika pengguna menekan
/// "Ya, Batalkan".
Future<bool?> _confirmCancel(BuildContext context, RegistrationTicket ticket) {
  return showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      icon: const Icon(
        Icons.warning_amber_rounded,
        color: AppColors.coral,
        size: 36,
      ),
      title: const Text('Batalkan tiket?'),
      content: Text(
        'Tiket ${ticket.ticketId} untuk "${ticket.eventTitle}" akan dihapus '
        'dari daftar tiket aktif.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          style: TextButton.styleFrom(foregroundColor: AppColors.wine),
          child: const Text('Kembali'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
          child: const Text('Ya, Batalkan'),
        ),
      ],
    ),
  );
}

/// Latar merah yang muncul saat kartu digeser.
class _CancelBackground extends StatelessWidget {
  const _CancelBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 24),
      decoration: BoxDecoration(
        color: AppColors.coral,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Batalkan',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          SizedBox(width: 8),
          Icon(Icons.delete_outline, color: Colors.white),
        ],
      ),
    );
  }
}

class _TicketCard extends StatelessWidget {
  final RegistrationTicket ticket;

  const _TicketCard({required this.ticket});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Bagian atas: kode tiket + status
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            decoration: const BoxDecoration(
              gradient: AppColors.accentGradient,
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.confirmation_number_outlined,
                  color: Colors.white,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'KODE TIKET',
                        style: TextStyle(
                          color: Color(0xCCFFFFFF),
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                      Text(
                        ticket.ticketId,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                _StatusPill(status: ticket.ticketStatus),
              ],
            ),
          ),
          // Bagian tengah: seminar + peserta
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ticket.eventTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 14),
                _TicketField(
                  icon: Icons.person_outline,
                  label: 'Nama Peserta',
                  value: ticket.participantName,
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _TicketField(
                        icon: Icons.calendar_today_outlined,
                        label: 'Tanggal Kehadiran',
                        value: formatDate(ticket.attendanceDate),
                      ),
                    ),
                    Expanded(
                      child: _TicketField(
                        icon: Icons.badge_outlined,
                        label: 'Tipe Peserta',
                        value: ticket.participantType,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const _DashedDivider(),
          // Bagian bawah: seminar kit + donasi
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _TicketField(
                    icon: Icons.inventory_2_outlined,
                    label: 'Paket Seminar Kit',
                    value: ticket.seminarKit,
                  ),
                ),
                Expanded(
                  child: _TicketField(
                    icon: Icons.volunteer_activism_outlined,
                    label: 'Donasi',
                    value: ticket.donation ? 'Ya' : 'Tidak',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String status;

  const _StatusPill({required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: const TextStyle(
          color: Color(0xFF1F7A4D),
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _TicketField extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _TicketField({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.coral),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: AppColors.muted, fontSize: 11),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Garis putus-putus pemisah bagian tiket.
class _DashedDivider extends StatelessWidget {
  const _DashedDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const dashWidth = 6.0;
          const gap = 4.0;
          final count = (constraints.maxWidth / (dashWidth + gap)).floor();
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              count,
              (index) => const SizedBox(
                width: dashWidth,
                height: 1.5,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: AppColors.pastelPink),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onBrowseEvents;

  const _EmptyState({required this.onBrowseEvents});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.pastelPink, Color(0xFFFFB8C8)],
                ),
              ),
              child: const Icon(
                Icons.confirmation_number_outlined,
                size: 56,
                color: AppColors.coral,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Belum ada tiket aktif',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Daftar ke seminar favoritmu, lalu tiketnya akan muncul di sini.',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onBrowseEvents,
              icon: const Icon(Icons.search_rounded),
              label: const Text('Cari Seminar'),
            ),
          ],
        ),
      ),
    );
  }
}
