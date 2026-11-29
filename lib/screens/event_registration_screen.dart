import 'package:flutter/material.dart';

import '../models/event_item.dart';
import '../models/registration_ticket.dart';
import '../theme/app_theme.dart';
import '../utils/event_helpers.dart';
import '../widgets/poster_image.dart';

/// Formulir pendaftaran seminar.
/// Ketika berhasil, halaman ini ditutup dan mengembalikan [RegistrationTicket].
class EventRegistrationScreen extends StatefulWidget {
  final EventItem event;

  const EventRegistrationScreen({super.key, required this.event});

  @override
  State<EventRegistrationScreen> createState() =>
      _EventRegistrationScreenState();
}

class _EventRegistrationScreenState extends State<EventRegistrationScreen> {
  // ---------- Aturan validasi (ubah di sini kalau format berbeda) ----------
  static final RegExp _nimPattern = RegExp(r'^\d{8,12}$');
  static final RegExp _emailPattern = RegExp(
    r'^[\w.+\-]+@([\w\-]+\.)+[A-Za-z]{2,}$',
  );
  static final RegExp _phonePattern = RegExp(r'^(\+62|62|0)8[1-9][0-9]{7,10}$');
  static const Color _errorColor = Color(0xFFD32F2F);

  static const List<String> _participantTypes = ['Mahasiswa', 'Umum', 'Dosen'];

  static const List<_KitOptionData> _kitOptions = [
    _KitOptionData(
      title: 'Basic Kit',
      description: 'Sertifikat digital dan modul seminar.',
      icon: Icons.inventory_2_outlined,
    ),
    _KitOptionData(
      title: 'Premium Kit',
      description: 'Basic Kit ditambah tote bag dan stiker eksklusif.',
      icon: Icons.card_giftcard_outlined,
    ),
    _KitOptionData(
      title: 'Tanpa Seminar Kit',
      description: 'Hanya akses mengikuti seminar.',
      icon: Icons.do_not_disturb_alt_outlined,
    ),
  ];

  // ---------- State ----------
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _whatsappController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  String? _participantType;
  DateTime? _attendanceDate;
  String _seminarKit = 'Basic Kit';
  bool _donation = false;
  bool _isLoading = false;
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;

  // Seminar berlangsung 1 hari, jadi tanggal yang bisa dipilih hanya hari acara.
  DateTime get _firstDate => DateUtils.dateOnly(widget.event.date);
  DateTime get _lastDate => DateUtils.dateOnly(widget.event.date);

  @override
  void dispose() {
    _nameController.dispose();
    _nimController.dispose();
    _emailController.dispose();
    _whatsappController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  // ---------- Validator ----------
  String? _validateName(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Nama tidak boleh kosong';
    if (text.length < 3) return 'Nama minimal 3 karakter';
    return null;
  }

  String? _validateNim(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'NIM tidak boleh kosong';
    if (!_nimPattern.hasMatch(text)) {
      return 'Format NIM tidak valid (harus 8-12 digit angka)';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Email tidak boleh kosong';
    if (!_emailPattern.hasMatch(text)) {
      return 'Format email tidak valid (contoh: nama@email.com)';
    }
    return null;
  }

  String? _validateWhatsapp(String? value) {
    final text = (value ?? '').replaceAll(RegExp(r'[\s\-]'), '');
    if (text.isEmpty) return 'Nomor WhatsApp tidak boleh kosong';
    if (!_phonePattern.hasMatch(text)) {
      return 'Nomor tidak valid (contoh: 081234567890 atau +6281234567890)';
    }
    return null;
  }

  // ---------- Aksi ----------
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _attendanceDate ?? _firstDate,
      firstDate: _firstDate,
      lastDate: _lastDate,
      helpText: 'Pilih tanggal kehadiran',
    );
    if (picked != null) {
      setState(() {
        _attendanceDate = picked;
        _dateController.text = formatDate(picked);
      });
    }
  }

  String _generateTicketId(DateTime now) {
    final digits = now.millisecondsSinceEpoch.toString();
    return 'NEH-${digits.substring(digits.length - 6)}';
  }

  Future<void> _submit() async {
    // 1. Jalankan validasi seluruh form.
    final isValid = _formKey.currentState?.validate() ?? false;

    // 2. Kalau ada yang salah, tampilkan pesan dan berhenti.
    if (!isValid) {
      setState(() => _autoValidate = AutovalidateMode.onUserInteraction);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              'Data belum lengkap. Periksa kolom yang berwarna merah.',
            ),
          ),
        );
      return;
    }

    // 3. Data valid: tampilkan loading dan simulasikan proses pendaftaran.
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    // 4. Buat objek tiket.
    final now = DateTime.now();
    final ticket = RegistrationTicket(
      ticketId: _generateTicketId(now),
      eventId: widget.event.id,
      eventTitle: widget.event.title,
      participantName: _nameController.text.trim(),
      nim: _nimController.text.trim(),
      email: _emailController.text.trim(),
      whatsapp: _whatsappController.text.trim(),
      participantType: _participantType!,
      attendanceDate: _attendanceDate!,
      seminarKit: _seminarKit,
      donation: _donation,
      registrationDate: now,
      ticketStatus: 'Aktif',
    );

    // 5. Beri tahu pengguna, lalu tutup halaman dan kirim tiketnya.
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Pendaftaran berhasil! Kode tiket: ${ticket.ticketId}'),
        ),
      );
    Navigator.pop(context, ticket);
  }

  // ---------- Tampilan ----------
  InputDecoration _decoration({
    required String label,
    required IconData icon,
    String? hint,
  }) {
    OutlineInputBorder border(Color color, [double width = 1.5]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: AppColors.coral),
      filled: true,
      fillColor: Colors.white,
      floatingLabelStyle: const TextStyle(color: AppColors.wine),
      errorStyle: const TextStyle(color: _errorColor),
      border: border(AppColors.pastelPink),
      enabledBorder: border(AppColors.pastelPink),
      focusedBorder: border(AppColors.coral, 2),
      errorBorder: border(_errorColor),
      focusedErrorBorder: border(_errorColor, 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_isLoading, // tidak bisa kembali saat loading
      child: Scaffold(
        appBar: AppBar(title: const Text('Daftar Seminar')),
        body: Stack(
          children: [
            SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              child: Form(
                key: _formKey,
                autovalidateMode: _autoValidate,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _EventSummary(event: widget.event),
                    const SizedBox(height: 24),
                    const _SectionTitle('Identitas Peserta'),
                    TextFormField(
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      decoration: _decoration(
                        label: 'Nama Lengkap',
                        icon: Icons.person_outline,
                      ),
                      validator: _validateName,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _nimController,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      decoration: _decoration(
                        label: 'NIM',
                        icon: Icons.numbers,
                        hint: 'Contoh: 2310123456',
                      ),
                      validator: _validateNim,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: _decoration(
                        label: 'Email',
                        icon: Icons.email_outlined,
                        hint: 'nama@email.com',
                      ),
                      validator: _validateEmail,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _whatsappController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.done,
                      decoration: _decoration(
                        label: 'Nomor WhatsApp',
                        icon: Icons.chat_outlined,
                        hint: '081234567890',
                      ),
                      validator: _validateWhatsapp,
                    ),
                    const SizedBox(height: 28),
                    const _SectionTitle('Pilihan Pendaftaran'),
                    DropdownButtonFormField<String>(
                      isExpanded: true,
                      decoration: _decoration(
                        label: 'Tipe Peserta',
                        icon: Icons.badge_outlined,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      dropdownColor: Colors.white,
                      items: [
                        for (final type in _participantTypes)
                          DropdownMenuItem<String>(
                            value: type,
                            child: Text(type),
                          ),
                      ],
                      onChanged: (value) =>
                          setState(() => _participantType = value),
                      validator: (value) =>
                          value == null ? 'Tipe peserta wajib dipilih' : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _dateController,
                      readOnly: true,
                      onTap: _pickDate,
                      decoration: _decoration(
                        label: 'Tanggal Kehadiran',
                        icon: Icons.calendar_today_outlined,
                        hint: 'Ketuk untuk memilih tanggal',
                      ).copyWith(suffixIcon: const Icon(Icons.expand_more)),
                      validator: (_) => _attendanceDate == null
                          ? 'Tanggal kehadiran wajib dipilih'
                          : null,
                    ),
                    const SizedBox(height: 22),
                    const _SubTitle('Paket Seminar Kit'),
                    for (final option in _kitOptions)
                      _KitOption(
                        data: option,
                        selected: _seminarKit == option.title,
                        onTap: () => setState(() => _seminarKit = option.title),
                      ),
                    const SizedBox(height: 10),
                    _CheckboxCard(
                      value: _donation,
                      onChanged: (value) =>
                          setState(() => _donation = value ?? false),
                      title: 'Saya ingin berdonasi',
                      subtitle: 'Donasi bersifat sukarela dan membantu operasional acara.',
                    ),
                    const SizedBox(height: 14),
                    // Checkbox tata tertib (wajib) dengan validasi lewat FormField
                    FormField<bool>(
                      initialValue: false,
                      validator: (value) => value == true
                          ? null
                          : 'Kamu harus menyetujui tata tertib untuk mendaftar',
                      builder: (state) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _CheckboxCard(
                            value: state.value ?? false,
                            onChanged: (value) => state.didChange(value),
                            hasError: state.hasError,
                            title: 'Saya menyetujui tata tertib acara',
                            subtitle: 'Hadir tepat waktu, membawa kode tiket, dan menjaga ketertiban selama acara.',
                          ),
                          if (state.hasError)
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
                              child: Text(
                                state.errorText ?? '',
                                style: const TextStyle(
                                  color: _errorColor,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _isLoading ? null : _submit,
                        icon: const Icon(Icons.how_to_reg),
                        label: const Text('Daftar Seminar'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_isLoading) const _LoadingOverlay(),
          ],
        ),
      ),
    );
  }
}

// ======================= Widget pendukung =======================

class _KitOptionData {
  final String title;
  final String description;
  final IconData icon;

  const _KitOptionData({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class _EventSummary extends StatelessWidget {
  final EventItem event;

  const _EventSummary({required this.event});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              width: 72,
              height: 72,
              child: PosterImage(url: event.poster),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${formatDate(event.date)} • ${event.time}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
                ),
                Text(
                  event.location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(fontWeight: FontWeight.w800, color: AppColors.wine),
      ),
    );
  }
}

class _SubTitle extends StatelessWidget {
  final String text;

  const _SubTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall
            ?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _KitOption extends StatelessWidget {
  final _KitOptionData data;
  final bool selected;
  final VoidCallback onTap;

  const _KitOption({
    required this.data,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(
        color: selected ? AppColors.coral : AppColors.pastelPink,
        width: selected ? 2 : 1.5,
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: selected ? const Color(0xFFFFEEF2) : Colors.white,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(data.icon, color: AppColors.coral),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        data.description,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  selected ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: selected ? AppColors.coral : AppColors.rose,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CheckboxCard extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final String title;
  final String subtitle;
  final bool hasError;

  const _CheckboxCard({
    required this.value,
    required this.onChanged,
    required this.title,
    required this.subtitle,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: hasError ? const Color(0xFFD32F2F) : AppColors.pastelPink,
          width: 1.5,
        ),
      ),
      child: CheckboxListTile(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.coral,
        controlAffinity: ListTileControlAffinity.leading,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: AppColors.muted, fontSize: 12),
        ),
      ),
    );
  }
}

class _LoadingOverlay extends StatelessWidget {
  const _LoadingOverlay();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: const Color(0x803B2128),
        alignment: Alignment.center,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: AppColors.coral),
              SizedBox(height: 16),
              Text(
                'Memproses pendaftaran...',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
