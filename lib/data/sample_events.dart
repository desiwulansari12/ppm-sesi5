import '../models/event_item.dart';

/// Daftar kategori untuk filter. "Semua" ditambahkan di widget filter.
const List<String> eventCategories = ['AI', 'Mobile', 'IoT', 'Cybersecurity'];

/// Membuat URL gambar poster (rasio potret 3:4) dari ID foto Unsplash.
String _poster(String photoId) =>
    'https://images.unsplash.com/$photoId?auto=format&fit=crop&w=600&h=800&q=80';

final List<EventItem> sampleEvents = [
  EventItem(
    id: 1,
    title: 'Memanfaatkan Generative AI untuk Produktivitas',
    category: 'AI',
    description:
        'Pelajari cara memakai tools Generative AI untuk menulis, merangkum, '
        'dan membantu pekerjaan harian dengan lebih efisien dan bertanggung jawab.',
    poster: _poster('photo-1677442136019-21780ecad995'),
    speaker: 'Dr. Rina Kusumawati, M.Kom.',
    date: DateTime(2026, 12, 12),
    time: '09.00 - 12.00 WIB',
    location: 'Auditorium Utama, Gedung A',
    availableTickets: 45,
  ),
  EventItem(
    id: 2,
    title: 'Membangun Aplikasi Android Modern dengan Flutter',
    category: 'Mobile',
    description:
        'Workshop praktik langsung membuat aplikasi Android dari nol: '
        'layout Material 3, navigasi, hingga mengelola state aplikasi.',
    poster: _poster('photo-1511707171634-5f897ff02aa9'),
    speaker: 'Bima Aditya Pratama, S.T.',
    date: DateTime(2026, 12, 14),
    time: '13.00 - 16.00 WIB',
    location: 'Lab Komputer 3, Gedung B',
    availableTickets: 30,
  ),
  EventItem(
    id: 3,
    title: 'IoT untuk Smart City',
    category: 'IoT',
    description:
        'Eksplorasi teknologi IoT dalam mewujudkan kota pintar: sensor, '
        'konektivitas, dan studi kasus pemantauan lalu lintas serta lingkungan.',
    poster: _poster('photo-1518770660439-4636190af475'),
    speaker: 'Ir. Hendra Wijaya, M.T.',
    date: DateTime(2026, 12, 19),
    time: '09.00 - 11.30 WIB',
    location: 'Ruang Workshop B',
    availableTickets: 25,
  ),
  EventItem(
    id: 4,
    title: 'Cybersecurity di Era Digital',
    category: 'Cybersecurity',
    description:
        'Strategi dan tools untuk melindungi sistem serta data pribadi dari '
        'ancaman siber seperti phishing, malware, dan kebocoran data.',
    poster: _poster('photo-1550751827-4bd374c3f58b'),
    speaker: 'Sari Anggraini, M.Sc.',
    date: DateTime(2026, 12, 20),
    time: '10.00 - 12.00 WIB',
    location: 'Aula Fakultas Teknik',
    availableTickets: 0, // sengaja habis, untuk menguji status tiket
  ),
  EventItem(
    id: 5,
    title: 'Machine Learning untuk Pemula: Dari Data ke Model',
    category: 'AI',
    description:
        'Mengenal alur dasar machine learning, mulai dari menyiapkan dataset '
        'sampai melatih dan mengevaluasi model sederhana dengan Python.',
    poster: _poster('photo-1485827404703-89b55fcc595e'),
    speaker: 'Fajar Nugroho, M.T.',
    date: DateTime(2027, 1, 9),
    time: '13.00 - 16.30 WIB',
    location: 'Lab AI, Gedung C',
    availableTickets: 20,
  ),
  EventItem(
    id: 6,
    title: 'UI/UX untuk Aplikasi Mobile yang Ramah Pengguna',
    category: 'Mobile',
    description:
        'Prinsip desain antarmuka mobile, mulai dari hierarki visual, warna, '
        'sampai menguji kemudahan penggunaan dengan pengguna nyata.',
    poster: _poster('photo-1551288049-bebda4e38f71'),
    speaker: 'Nadia Safitri, S.Des.',
    date: DateTime(2027, 1, 16),
    time: '09.00 - 12.00 WIB',
    location: 'Ruang Kreatif, Gedung B',
    availableTickets: 35,
  ),
  EventItem(
    id: 7,
    title: 'Workshop ESP32: Sensor untuk Rumah Pintar',
    category: 'IoT',
    description:
        'Praktik merangkai ESP32 dengan sensor suhu dan gerak, lalu '
        'mengirim datanya ke dashboard sederhana lewat WiFi.',
    poster: _poster('photo-1531297484001-80022131f5a1'),
    speaker: 'Rizky Ramadhan, S.T.',
    date: DateTime(2027, 1, 23),
    time: '08.30 - 15.00 WIB',
    location: 'Lab IoT, Gedung C',
    availableTickets: 15,
  ),
  EventItem(
    id: 8,
    title: 'Ethical Hacking Dasar: Mengenal Celah Keamanan Web',
    category: 'Cybersecurity',
    description:
        'Memahami celah umum pada aplikasi web seperti SQL Injection dan XSS, '
        'serta cara mencegahnya dalam lingkungan latihan yang aman.',
    poster: _poster('photo-1526374965328-7f61d4dc18c5'),
    speaker: 'Dimas Prakoso, M.Kom.',
    date: DateTime(2027, 1, 30),
    time: '13.00 - 16.00 WIB',
    location: 'Lab Jaringan, Gedung A',
    availableTickets: 28,
  ),
];
