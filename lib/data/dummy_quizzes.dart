import '../models/quiz.dart';
import '../models/quiz_option.dart';

class _QuizSeed {
  const _QuizSeed({
    required this.id,
    required this.knowledgeId,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String knowledgeId;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

const _quizSeeds = <_QuizSeed>[
  _QuizSeed(
    id: 'q_001',
    knowledgeId: 'k_001',
    question: 'Mengapa langit tampak biru pada siang hari?',
    options: [
      'Laut memantulkan warna biru',
      'Udara menghamburkan cahaya biru',
      'Awan memancarkan cahaya biru',
      'Mata menyaring warna merah',
    ],
    correctIndex: 1,
    explanation: 'Molekul udara lebih efektif menghamburkan cahaya biru daripada cahaya dengan panjang gelombang lebih besar.',
  ),
  _QuizSeed(
    id: 'q_002',
    knowledgeId: 'k_001',
    question:
        'Warna cahaya Matahari mana yang lebih banyak tersebar oleh atmosfer?',
    options: ['Merah', 'Jingga', 'Biru', 'Merah tua'],
    correctIndex: 2,
    explanation: 'Cahaya biru memiliki panjang gelombang lebih pendek dan lebih banyak dihamburkan oleh molekul udara.',
  ),
  _QuizSeed(
    id: 'q_003',
    knowledgeId: 'k_002',
    question: 'Mengapa es dapat mengapung di atas air?',
    options: [
      'Es lebih ringan untuk semua ukuran',
      'Es memiliki massa jenis lebih rendah',
      'Air mendorong es dengan magnet',
      'Es tidak memiliki massa',
    ],
    correctIndex: 1,
    explanation: 'Untuk volume yang sama, es memiliki massa lebih kecil karena massa jenisnya lebih rendah daripada air cair.',
  ),
  _QuizSeed(
    id: 'q_004',
    knowledgeId: 'k_002',
    question: 'Apa yang terjadi pada susunan air ketika membeku?',
    options: [
      'Molekul air membentuk struktur yang lebih renggang',
      'Molekul air berubah menjadi udara',
      'Semua molekul air menghilang',
      'Air berubah menjadi logam',
    ],
    correctIndex: 0,
    explanation: 'Struktur kristal es membuat molekul tersusun lebih renggang dibandingkan pada air cair.',
  ),
  _QuizSeed(
    id: 'q_005',
    knowledgeId: 'k_003',
    question: 'Apa fungsi utama DNA bagi makhluk hidup?',
    options: [
      'Menyimpan informasi genetik',
      'Menghasilkan cahaya',
      'Mengangkut oksigen di udara',
      'Mencerna semua makanan',
    ],
    correctIndex: 0,
    explanation: 'DNA menyimpan informasi genetik yang berperan dalam perkembangan dan fungsi organisme.',
  ),
  _QuizSeed(
    id: 'q_006',
    knowledgeId: 'k_003',
    question: 'Bahan penyusun berulang DNA disebut ...',
    options: ['Asam amino', 'Nukleotida', 'Sel darah', 'Klorofil'],
    correctIndex: 1,
    explanation: 'DNA tersusun dari unit berulang yang disebut nukleotida.',
  ),
  _QuizSeed(
    id: 'q_007',
    knowledgeId: 'k_004',
    question: 'Sumber energi utama fotosintesis adalah ...',
    options: ['Bunyi', 'Cahaya', 'Angin', 'Gravitasi'],
    correctIndex: 1,
    explanation: 'Fotosintesis menggunakan energi cahaya untuk membantu pembentukan gula.',
  ),
  _QuizSeed(
    id: 'q_008',
    knowledgeId: 'k_004',
    question: 'Gas apa yang dihasilkan tumbuhan dalam fotosintesis?',
    options: ['Helium', 'Oksigen', 'Metana', 'Neon'],
    correctIndex: 1,
    explanation: 'Oksigen dilepaskan sebagai salah satu hasil fotosintesis.',
  ),
  _QuizSeed(
    id: 'q_009',
    knowledgeId: 'k_005',
    question: 'Kira-kira berapa lama cahaya Matahari mencapai Bumi?',
    options: ['Delapan detik', 'Delapan menit', 'Delapan jam', 'Delapan hari'],
    correctIndex: 1,
    explanation:
        'Cahaya menempuh jarak Matahari–Bumi dalam sekitar delapan menit.',
  ),
  _QuizSeed(
    id: 'q_010',
    knowledgeId: 'k_005',
    question: 'Mengapa cahaya Matahari membutuhkan waktu untuk sampai ke Bumi?',
    options: [
      'Jarak Matahari–Bumi sangat jauh',
      'Cahaya berhenti setiap malam',
      'Bumi menahan cahaya',
      'Matahari bergerak mengitari Bumi',
    ],
    correctIndex: 0,
    explanation: 'Walaupun cahaya sangat cepat, jarak antarbenda langit membuat perjalanan tetap memerlukan waktu.',
  ),
  _QuizSeed(
    id: 'q_011',
    knowledgeId: 'k_006',
    question: 'Apa yang unik tentang rotasi Venus dibanding revolusinya?',
    options: [
      'Rotasinya lebih lama daripada revolusinya',
      'Venus tidak mengorbit Matahari',
      'Rotasi Venus berlangsung satu jam',
      'Venus selalu berhenti berputar',
    ],
    correctIndex: 0,
    explanation: 'Venus berotasi sangat lambat; satu rotasinya berlangsung lebih lama daripada satu revolusi mengelilingi Matahari.',
  ),
  _QuizSeed(
    id: 'q_012',
    knowledgeId: 'k_006',
    question: 'Apa arti rotasi sebuah planet?',
    options: [
      'Planet berputar pada porosnya',
      'Planet berpindah ke galaksi lain',
      'Planet menghilang dari orbit',
      'Planet menghasilkan satelit',
    ],
    correctIndex: 0,
    explanation: 'Rotasi adalah perputaran benda pada porosnya sendiri.',
  ),
  _QuizSeed(
    id: 'q_013',
    knowledgeId: 'k_007',
    question: 'Selain penentuan posisi, layanan GPS juga mendukung ...',
    options: [
      'Sinkronisasi waktu yang akurat',
      'Pengendalian cuaca',
      'Pengisian baterai jarak jauh',
      'Pengiriman foto dari satelit',
    ],
    correctIndex: 0,
    explanation: 'GPS menyediakan ketepatan waktu yang digunakan untuk menyinkronkan jaringan komunikasi dan sistem keuangan.',
  ),
  _QuizSeed(
    id: 'q_014',
    knowledgeId: 'k_007',
    question: 'Jaringan apa yang memanfaatkan GPS untuk sinkronisasi waktu?',
    options: [
      'Jaringan komunikasi dan sistem keuangan',
      'Sistem pengairan tanaman saja',
      'Pemutar musik tanpa koneksi',
      'Lampu rumah tanpa jam',
    ],
    correctIndex: 0,
    explanation: 'Jaringan komunikasi, perbankan, dan pasar keuangan mengandalkan GPS untuk ketepatan waktu dan sinkronisasi.',
  ),
  _QuizSeed(
    id: 'q_015',
    knowledgeId: 'k_008',
    question: 'QR Code menyimpan informasi dalam pola ...',
    options: [
      'Dua dimensi',
      'Suara analog',
      'Gelombang laut',
      'Satu garis lurus saja',
    ],
    correctIndex: 0,
    explanation:
        'QR Code menyandikan data dalam pola yang tersusun pada dua dimensi.',
  ),
  _QuizSeed(
    id: 'q_016',
    knowledgeId: 'k_008',
    question: 'Apa salah satu fungsi pola penanda besar pada QR Code?',
    options: [
      'Membantu pembaca mengenali orientasi kode',
      'Mengisi baterai ponsel',
      'Menyimpan foto berwarna',
      'Menghubungkan ponsel ke satelit',
    ],
    correctIndex: 0,
    explanation: 'Pola penanda membantu pembaca menemukan dan menentukan orientasi QR Code.',
  ),
  _QuizSeed(
    id: 'q_017',
    knowledgeId: 'k_009',
    question: 'Kapan Proklamasi Kemerdekaan Indonesia dibacakan?',
    options: [
      '17 Agustus 1945',
      '10 November 1945',
      '1 Juni 1945',
      '20 Mei 1908',
    ],
    correctIndex: 0,
    explanation:
        'Proklamasi Kemerdekaan Indonesia dibacakan pada 17 Agustus 1945.',
  ),
  _QuizSeed(
    id: 'q_018',
    knowledgeId: 'k_009',
    question: 'Siapa yang membacakan teks proklamasi?',
    options: [
      'Soekarno',
      'Ki Hajar Dewantara',
      'Cut Nyak Dien',
      'Sutan Sjahrir',
    ],
    correctIndex: 0,
    explanation: 'Soekarno membacakan teks proklamasi dengan Mohammad Hatta mendampingi.',
  ),
  _QuizSeed(
    id: 'q_019',
    knowledgeId: 'k_010',
    question:
        'Borobudur dikenal sebagai monumen yang berkaitan dengan agama ...',
    options: ['Buddha', 'Yunani kuno', 'Mesir kuno', 'Romawi'],
    correctIndex: 0,
    explanation: 'Borobudur merupakan monumen Buddha dengan stupa dan relief.',
  ),
  _QuizSeed(
    id: 'q_020',
    knowledgeId: 'k_010',
    question: 'Apa yang dapat ditemukan pada kompleks Borobudur?',
    options: [
      'Relief dan stupa',
      'Piramida kaca modern',
      'Amfiteater Romawi',
      'Menara jam digital',
    ],
    correctIndex: 0,
    explanation:
        'Kompleks Borobudur memiliki relief dan stupa pada susunan tingkatnya.',
  ),
  _QuizSeed(
    id: 'q_021',
    knowledgeId: 'k_011',
    question: 'Berapa zona waktu resmi yang digunakan di Indonesia?',
    options: ['Satu', 'Dua', 'Tiga', 'Lima'],
    correctIndex: 2,
    explanation: 'Indonesia menggunakan WIB, WITA, dan WIT.',
  ),
  _QuizSeed(
    id: 'q_022',
    knowledgeId: 'k_011',
    question: 'Manakah nama zona waktu Indonesia?',
    options: ['WIB', 'WAKT', 'GMTI', 'WINA'],
    correctIndex: 0,
    explanation: 'WIB adalah singkatan dari Waktu Indonesia Barat.',
  ),
  _QuizSeed(
    id: 'q_023',
    knowledgeId: 'k_012',
    question: 'Di samudra mana Palung Mariana berada?',
    options: [
      'Samudra Pasifik',
      'Samudra Atlantik',
      'Samudra Arktik',
      'Samudra Selatan',
    ],
    correctIndex: 0,
    explanation: 'Palung Mariana berada di bagian barat Samudra Pasifik.',
  ),
  _QuizSeed(
    id: 'q_024',
    knowledgeId: 'k_012',
    question: 'Proses geologi apa yang berperan dalam pembentukan palung laut?',
    options: [
      'Pertemuan dan penunjaman lempeng',
      'Penguapan air hujan',
      'Pembekuan awan',
      'Gerhana Matahari',
    ],
    correctIndex: 0,
    explanation:
        'Palung Mariana terbentuk di wilayah konvergensi lempeng tektonik.',
  ),
  _QuizSeed(
    id: 'q_025',
    knowledgeId: 'k_013',
    question: 'Apa yang digambarkan oleh kurva lupa?',
    options: [
      'Perubahan retensi ingatan seiring waktu',
      'Pertumbuhan tinggi badan',
      'Perubahan suhu harian',
      'Jumlah planet di tata surya',
    ],
    correctIndex: 0,
    explanation: 'Kurva lupa menggambarkan retensi ingatan yang dapat menurun seiring waktu tanpa pengulangan.',
  ),
  _QuizSeed(
    id: 'q_026',
    knowledgeId: 'k_013',
    question: 'Siapa yang dikenal melalui penelitian awal tentang kurva lupa?',
    options: [
      'Hermann Ebbinghaus',
      'Isaac Newton',
      'Louis Pasteur',
      'Nikola Tesla',
    ],
    correctIndex: 0,
    explanation: 'Hermann Ebbinghaus meneliti ingatan dan retensi menggunakan suku kata tak bermakna.',
  ),
  _QuizSeed(
    id: 'q_027',
    knowledgeId: 'k_014',
    question: 'Apa yang dimaksud dengan plasebo?',
    options: [
      'Perlakuan tanpa bahan aktif spesifik yang diuji',
      'Obat yang selalu menyembuhkan',
      'Nama lain untuk antibiotik',
      'Alat pengukur suhu',
    ],
    correctIndex: 0,
    explanation: 'Plasebo tidak mengandung bahan aktif spesifik yang sedang diuji; konteks perawatan tetap dapat memengaruhi pengalaman pasien.',
  ),
  _QuizSeed(
    id: 'q_028',
    knowledgeId: 'k_014',
    question: 'Apakah plasebo menggantikan terapi medis yang terbukti?',
    options: [
      'Tidak',
      'Ya, untuk semua kondisi',
      'Hanya saat malam hari',
      'Ya, tanpa konsultasi',
    ],
    correctIndex: 0,
    explanation: 'Respons plasebo bukan pengganti terapi yang terbukti dan sesuai anjuran tenaga kesehatan.',
  ),
  _QuizSeed(
    id: 'q_029',
    knowledgeId: 'k_015',
    question: 'Mengapa permukaan apel yang dipotong dapat berubah cokelat?',
    options: [
      'Terjadi reaksi enzimatis saat terkena udara',
      'Apel menyerap warna meja',
      'Apel berubah menjadi kayu',
      'Gula langsung membeku',
    ],
    correctIndex: 0,
    explanation: 'Kerusakan jaringan memungkinkan reaksi enzimatis yang menyebabkan pencokelatan.',
  ),
  _QuizSeed(
    id: 'q_030',
    knowledgeId: 'k_015',
    question: 'Enzim apa yang berperan dalam pencokelatan apel?',
    options: ['Polifenol oksidase', 'Amilase saliva', 'Laktase', 'Pepsin'],
    correctIndex: 0,
    explanation: 'Polifenol oksidase berperan dalam oksidasi senyawa fenolik pada apel yang terluka.',
  ),
  _QuizSeed(
    id: 'q_031',
    knowledgeId: 'k_016',
    question: 'Apa yang dapat memicu mata berair saat bawang dipotong?',
    options: [
      'Senyawa volatil yang mengiritasi mata',
      'Gula yang membeku',
      'Cahaya dari bawang',
      'Air yang berubah menjadi garam',
    ],
    correctIndex: 0,
    explanation: 'Senyawa volatil dari bawang dapat mengiritasi mata dan memicu produksi air mata.',
  ),
  _QuizSeed(
    id: 'q_032',
    knowledgeId: 'k_016',
    question: 'Apa yang terjadi pada sel bawang saat dipotong?',
    options: [
      'Kerusakan sel memicu reaksi kimia',
      'Sel berubah menjadi plastik',
      'Semua air menghilang seketika',
      'Bawang menghasilkan cahaya',
    ],
    correctIndex: 0,
    explanation: 'Kerusakan sel bawang memicu reaksi yang menghasilkan senyawa mudah menguap.',
  ),
];

final dummyQuizzes = [
  for (final seed in _quizSeeds)
    Quiz(id: seed.id, knowledgeId: seed.knowledgeId, question: seed.question),
];

final dummyQuizOptions = [
  for (var quizIndex = 0; quizIndex < _quizSeeds.length; quizIndex++)
    for (
      var optionIndex = 0;
      optionIndex < _quizSeeds[quizIndex].options.length;
      optionIndex++
    )
      QuizOption(
        id: 'o_${(quizIndex * 4 + optionIndex + 1).toString().padLeft(3, '0')}',
        quizId: _quizSeeds[quizIndex].id,
        optionText: _quizSeeds[quizIndex].options[optionIndex],
        isCorrect: optionIndex == _quizSeeds[quizIndex].correctIndex,
        explanation: _quizSeeds[quizIndex].explanation,
      ),
];
