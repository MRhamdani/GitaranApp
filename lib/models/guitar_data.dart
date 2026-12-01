class GuitarItem {
  final String name;
  final String type; // 'Chord' atau 'Scale'
  final String difficulty;
  final String notes;
  final String description;
  final List<List<int>> fretPositions;

  const GuitarItem({
    required this.name,
    required this.type,
    required this.difficulty,
    required this.notes,
    required this.description,
    required this.fretPositions,
  });
}

const List<GuitarItem> guitarCatalog = [
  GuitarItem(
    name: 'C Major (C)',
    type: 'Chord',
    difficulty: 'Pemula',
    notes: 'C - E - G',
    description:
        'Chord dasar wajib dengan karakter suara cerah dan stabil. Cocok untuk progresi pop, folk, dan lagu akustik.',
    fretPositions: [
      [-1],
      [3],
      [2],
      [0],
      [1],
      [0],
    ],
  ),
  GuitarItem(
    name: 'A Minor 7 (Am7)',
    type: 'Chord',
    difficulty: 'Pemula',
    notes: 'A - C - E - G',
    description:
        'Variasi chord A Minor yang terdengar lebih hangat dan melankolis. Sangat sering dipakai pada lagu indie dan balada.',
    fretPositions: [
      [-1],
      [0],
      [2],
      [0],
      [1],
      [0],
    ],
  ),
  GuitarItem(
    name: 'F Major 7 (Fmaj7)',
    type: 'Chord',
    difficulty: 'Pemula',
    notes: 'F - A - C - E',
    description:
        'Alternatif chord F tanpa teknik palang (barre) yang memberikan nuansa dreamy dan emosional.',
    fretPositions: [
      [-1],
      [-1],
      [3],
      [2],
      [1],
      [0],
    ],
  ),
  GuitarItem(
    name: 'E Minor (Em)',
    type: 'Chord',
    difficulty: 'Pemula',
    notes: 'E - G - B',
    description:
        'Chord minor paling mudah dimainkan dengan resonansi penuh dari enam senar. Cocok untuk iringan rock maupun akustik.',
    fretPositions: [
      [0],
      [2],
      [2],
      [0],
      [0],
      [0],
    ],
  ),
  GuitarItem(
    name: 'A Minor Pentatonic (Posisi 1)',
    type: 'Scale',
    difficulty: 'Menengah',
    notes: 'A - C - D - E - G',
    description:
        'Tangga nada paling populer untuk solo gitar rock, blues, dan pop. Dimulai dari fret ke-5 pada senar ke-6.',
    fretPositions: [
      [5, 8],
      [5, 7],
      [5, 7],
      [5, 7],
      [5, 8],
      [5, 8],
    ],
  ),
  GuitarItem(
    name: 'E Minor Blues Scale',
    type: 'Scale',
    difficulty: 'Menengah',
    notes: 'E - G - A - Bb - B - D',
    description:
        'Tangga nada pentatonik dengan tambahan nada biru (Bb) yang memberikan karakter ekspresif untuk riff blues dan rock.',
    fretPositions: [
      [0, 3],
      [0, 1, 2],
      [0, 2],
      [0, 2, 3],
      [0, 3],
      [0, 3],
    ],
  ),
];

const Map<String, String> fallbackJammingIdeas = {
  'Rock Riff': '''1. PROGRESI CHORD:
Em - G - A - C - B7
Pola strumming: Down - Down - Up - Down (aksen kuat di ketukan 1 dan 3, gunakan palm mute ringan).

2. SARAN SCALE & IMPROVISASI:
E Minor Pentatonic (Posisi 1 di fret 12 atau open position). Mainkan teknik hammer-on di senar 4 dan 3 untuk mengisi jeda antar chord.

3. PEMANTIK LIRIK (4 BARIS):
Lampu kota berpendar di ujung jalan
Deru mesin memecah sunyi malam
Langkah kaki tak lagi ragu melaju
Menjemput mimpi yang sempat tertunda

[Catatan: Server Gemini AI sedang padat (503), menampilkan rekomendasi cadangan terkurasi]''',

  'Blues Santai': '''1. PROGRESI CHORD:
A7 - D7 - A7 - E7 - D7 - A7
Pola strumming: Shuffle rhythm (ayunan santai Down - Up dengan jeda).

2. SARAN SCALE & IMPROVISASI:
A Minor Blues Scale (mulai dari fret 5 senar 6). Tambahkan bending setengah nada pada senar 3 fret 7 untuk nuansa blues klasik.

3. PEMANTIK LIRIK (4 BARIS):
Secangkir kopi dingin di atas meja
Menemani senar tua yang bercerita
Tak perlu terburu mengejar waktu
Biarkan nada mengalir apa adanya

[Catatan: Server Gemini AI sedang padat (503), menampilkan rekomendasi cadangan terkurasi]''',

  'Pop Akustik': '''1. PROGRESI CHORD:
C - G/B - Am7 - Fmaj7
Pola strumming: Down - Down - Up - Up - Down - Up (tempo sedang dan ringan).

2. SARAN SCALE & IMPROVISASI:
C Major Scale / A Minor Pentatonic. Petik nada melodi tinggi di senar 1 dan 2 saat berpindah dari Am7 ke Fmaj7.

3. PEMANTIK LIRIK (4 BARIS):
Pagi datang membawa cerita baru
Senyum hangatmu menyapa langkahku
Semua terasa mudah saat bersama
Menulis kisah di bawah langit biru

[Catatan: Server Gemini AI sedang padat (503), menampilkan rekomendasi cadangan terkurasi]''',

  'Metal / Heavy': '''1. PROGRESI CHORD:
E5 - G5 - F5 - E5 - Bb5 - A5
Pola strumming: Downstroke cepat dengan palm mute rapat pada senar 6.

2. SARAN SCALE & IMPROVISASI:
E Phrygian Dominant atau E Minor Blues Scale. Fokus pada perpindahan cepat antara fret 0, 1, dan 3 di senar bas.

3. PEMANTIK LIRIK (4 BARIS):
Bayang gelap berdiri di balik dinding
Suara bising menggema dalam kepala
Takkan tunduk meski badai menerjang
Bangkit melawan batas yang mengurung

[Catatan: Server Gemini AI sedang padat (503), menampilkan rekomendasi cadangan terkurasi]''',

  'Indie Melankolis': '''1. PROGRESI CHORD:
Am7 - Fmaj7 - C - G
Pola strumming: Down - Down - Up - Up - Down - Up (petik ringan dengan tempo lambat).

2. SARAN SCALE & IMPROVISASI:
A Minor Pentatonic (Posisi 1 di fret 5). Gunakan teknik slide lembut dari fret 5 ke 7 pada senar 3 untuk memberi nuansa melankolis.

3. PEMANTIK LIRIK (4 BARIS):
Hujan turun perlahan di kaca jendela
Mengulang kenangan yang belum usai
Kita pernah berjalan di arah yang sama
Sebelum waktu memilihkan jalan berbeda

[Catatan: Server Gemini AI sedang padat (503), menampilkan rekomendasi cadangan terkurasi]''',
};

String getFallbackJammingIdea(String mood) {
  return fallbackJammingIdeas[mood] ??
      fallbackJammingIdeas['Indie Melankolis']!;
}