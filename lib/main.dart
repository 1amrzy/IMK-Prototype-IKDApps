import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

const blue = Color(0xFF3378D7);
const pale = Color(0xFFE2F3FD);
const ink = Color(0xFF202C40);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  runApp(const IkdApp());
}

class IkdApp extends StatelessWidget {
  const IkdApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'IKD • Prototipe IMK',
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: blue),
      scaffoldBackgroundColor: const Color(0xFFFAF9FB),
      fontFamily: 'Poppins',
      appBarTheme: const AppBarTheme(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFD5DFEA)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    ),
    home: const Demo(),
  );
}

class Demo extends StatefulWidget {
  const Demo({super.key});
  @override
  State<Demo> createState() => _DemoState();
}

class _DemoState extends State<Demo> {
  bool welcome = true, locked = false, visible = false, biometric = false;
  int intro = 0, tab = 0;
  String pin = '123456', email = 'penduduk@contoh.test', phone = '080000000000';
  final history = <String>['Masuk ke aplikasi demo'];
  void record(String value) => setState(() => history.insert(0, value));
  void notify(String value) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(value)));
  void open(String title, Widget body) {
    record('Membuka $title');
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: body,
            ),
          ),
        ),
      ),
    );
  }

  Widget heading(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 18),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: ink,
      ),
    ),
  );
  Widget note(String text) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: pale,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      text,
      style: const TextStyle(color: Color(0xFF45607C), height: 1.6),
    ),
  );

  @override
  Widget build(BuildContext context) {
    if (welcome) return onboarding();
    if (locked) return login();
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF397FE0), Color(0xFF2862BB)],
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.account_balance,
                    color: Color(0xFFF9D45F),
                    size: 34,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'IDENTITAS KEPENDUDUKAN DIGITAL',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Tentang prototipe',
                    onPressed: about,
                    icon: const Icon(Icons.info_outline, color: Colors.white),
                  ),
                ],
              ),
            ),
            Expanded(child: tab == 1 ? settings() : home()),
          ],
        ),
      ),
      bottomNavigationBar: bottomBar(),
    );
  }

  Widget onboarding() {
    const titles = [
      'Selamat datang di\nIdentitas Kependudukan\nDigital',
      'Semuanya dalam satu\naplikasi',
      'Data pribadi dalam\nkendali Anda',
      'Akses dengan\nlebih mudah',
    ];
    const texts = [
      'Bentuk informasi elektronik yang digunakan untuk merepresentasikan dokumen kependudukan dalam aplikasi digital.',
      'Akses biodata, data keluarga, dan dokumen kependudukan Anda dalam satu aplikasi.',
      'Lihat identitas dan kelola akses dokumen kependudukan Anda.',
      'Jelajahi prototipe dengan data contoh. Semua interaksi berjalan lokal tanpa database.',
    ];
    return Scaffold(
      backgroundColor: blue,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(right: -70, top: 90, child: bubble(230)),
            Positioned(left: -80, bottom: 40, child: bubble(220)),
            scrollFill(
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.account_balance, color: Colors.white),
                        const Spacer(),
                        ...List.generate(
                          4,
                          (i) => Container(
                            margin: const EdgeInsets.all(4),
                            width: intro == i ? 27 : 9,
                            height: 9,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(
                                alpha: intro == i ? 1 : .35,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () => setState(() => welcome = false),
                          child: const Text(
                            'Lewati',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      width: 160,
                      height: 220,
                      decoration: BoxDecoration(
                        color: const Color(0xFF389AF1),
                        border: Border.all(
                          color: const Color(0xFF243D58),
                          width: 7,
                        ),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.badge_outlined,
                            size: 65,
                            color: Colors.white,
                          ),
                          FittedBox(
                            child: Text(
                              'IKD',
                              style: TextStyle(
                                fontFamily: 'serif',
                                fontSize: 52,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 36),
                    Text(
                      titles[intro],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      texts[intro],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        height: 1.7,
                      ),
                    ),
                    const Spacer(),
                    const Text(
                      'PROTOTIPE IMK • BUKAN APLIKASI RESMI',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 18),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: blue,
                      ),
                      onPressed: () => setState(() {
                        if (intro < 3) {
                          intro++;
                        } else {
                          welcome = false;
                        }
                      }),
                      child: Text(intro == 3 ? 'Mulai demo' : 'Lanjut'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget scrollFill(Widget child) => LayoutBuilder(
    builder: (context, size) => SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: size.maxHeight),
        child: IntrinsicHeight(child: child),
      ),
    ),
  );

  Widget bubble(double size) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white.withValues(alpha: .1),
    ),
  );

  Widget home() => ListView(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
    children: [
      identityCard(),
      heading('Menu'),
      GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 14,
        crossAxisSpacing: 8,
        mainAxisExtent: 132,
        children: [
          menu(Icons.badge, 'Biodata', biodata),
          menu(Icons.family_restroom, 'Data Keluarga', family),
          menu(Icons.folder_copy, 'Dokumenku', documents),
          menu(Icons.credit_card, 'Kartu Tanda\nPenduduk', ktp),
          menu(Icons.history, 'Histori\nAktivitas', activities),
          menu(Icons.apartment, 'Kantor\nDukcapil', offices),
          menu(Icons.person_search, 'Pencarian Jumlah\nNama', nameSearch),
        ],
      ),
      heading('Layanan Dukcapil'),
      Row(
        children: [
          Expanded(child: service('Pelayanan', Icons.assignment_outlined)),
          const SizedBox(width: 12),
          Expanded(child: service('Pemantauan', Icons.fact_check_outlined)),
        ],
      ),
      const SizedBox(height: 20),
      note(
        'Mode demonstrasi • Seluruh identitas dan dokumen merupakan data fiktif untuk tugas IMK.',
      ),
    ],
  );

  Widget identityCard({bool full = false}) => Container(
    margin: const EdgeInsets.only(top: 12),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFFCEE8F7), Color(0xFFB5DAED)],
      ),
      border: Border.all(color: Colors.white, width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (full) ...[
          const Center(
            child: Text(
              'KARTU TANDA PENDUDUK\nCONTOH • TIDAK BERLAKU',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, height: 1.5),
            ),
          ),
          const Divider(),
        ],
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text('NIK', style: TextStyle(fontSize: 12)),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () => setState(() => visible = !visible),
                        child: Icon(
                          visible ? Icons.visibility_off : Icons.visibility,
                          size: 20,
                          color: ink,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    visible || full ? '0000000000000001' : '••••••••••••••••',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text('Nama Lengkap', style: TextStyle(fontSize: 12)),
                  Text(
                    visible || full ? 'PENDUDUK CONTOH' : '••••••••••••••••••',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  const Text('Jenis Kelamin', style: TextStyle(fontSize: 12)),
                  Text(
                    visible || full ? 'LAKI-LAKI' : '••••••••',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Container(
              width: 70,
              height: 94,
              color: const Color(0xFFD76666),
              child: const Icon(Icons.person, size: 65, color: Colors.white70),
            ),
          ],
        ),
        if (full) ...[
          const Divider(),
          const Text(
            'Tempat/Tgl Lahir : KOTA CONTOH, 01-01-2000\nAlamat : JL. CONTOH NO. 1\nAgama : ISLAM\nStatus Perkawinan : BELUM KAWIN\nPekerjaan : PELAJAR/MAHASISWA\nKewarganegaraan : WNI',
            style: TextStyle(fontSize: 11, height: 1.8),
          ),
        ],
      ],
    ),
  );

  Widget menu(IconData icon, String title, VoidCallback onTap) => InkWell(
    borderRadius: BorderRadius.circular(14),
    onTap: onTap,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFC5E4FB),
              ),
              child: Icon(icon, size: 31, color: const Color(0xFF0868BC)),
            ),
            Positioned(
              right: 2,
              bottom: 3,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3C23C),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, color: ink, height: 1.25),
        ),
      ],
    ),
  );

  Widget service(String title, IconData icon) => OutlinedButton(
    onPressed: () => open(
      title,
      Column(
        children: [
          note('Simulasi layanan administrasi kependudukan.'),
          const SizedBox(height: 16),
          tile(
            Icons.description_outlined,
            title == 'Pelayanan'
                ? 'Permohonan dokumen'
                : 'Permohonan demo #001',
            title == 'Pelayanan'
                ? 'Ajukan permohonan contoh'
                : 'Selesai • Dokumen contoh tersedia',
            () => open(
              'Detail $title',
              Column(
                children: [
                  note('Kartu Keluarga • Data contoh'),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () {
                      record('Simulasi permohonan dokumen');
                      notify('Permohonan demo berhasil dibuat');
                    },
                    child: const Text('Simulasikan permohonan'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
    style: OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    child: Column(
      children: [Icon(icon), const SizedBox(height: 8), Text(title)],
    ),
  );

  Widget bottomBar() => SafeArea(
    top: false,
    child: Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        boxShadow: [BoxShadow(color: Color(0x22000000), blurRadius: 10)],
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          nav(Icons.home, 'Beranda', 0),
          nav(Icons.settings, 'Pengaturan', 1),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -14),
              child: IconButton.filled(
                style: IconButton.styleFrom(
                  backgroundColor: blue,
                  padding: const EdgeInsets.all(18),
                  side: const BorderSide(color: Colors.white, width: 4),
                ),
                onPressed: qr,
                tooltip: 'Kode QR',
                icon: const Icon(Icons.qr_code_scanner, size: 28),
              ),
            ),
          ),
          nav(Icons.credit_card, 'KTP', 2),
          nav(Icons.lock, 'Kunci', 3),
        ],
      ),
    ),
  );
  Widget nav(IconData icon, String label, int index) => Expanded(
    child: InkWell(
      onTap: () {
        if (index == 2) {
          ktp();
        } else if (index == 3) {
          setState(() => locked = true);
        } else {
          setState(() => tab = index);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: tab == index ? blue : Colors.grey),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: tab == index ? blue : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget tile(IconData icon, String title, String subtitle, VoidCallback tap) =>
      Card(
        color: pale,
        elevation: 0,
        margin: const EdgeInsets.only(bottom: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          leading: CircleAvatar(
            backgroundColor: const Color(0xFFC0E2FA),
            child: Icon(icon, color: const Color(0xFF1479CA)),
          ),
          title: Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(subtitle, style: const TextStyle(fontSize: 12)),
          ),
          trailing: const Icon(Icons.arrow_circle_right, color: blue),
          onTap: tap,
        ),
      );

  Widget settings() => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Center(
        child: Text(
          'Pengaturan',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      const Divider(height: 30),
      heading('Info Kontak'),
      tile(
        Icons.alternate_email,
        'Ubah Email',
        email,
        () => edit(
          'Ubah Email',
          'Email baru',
          email,
          (v) => setState(() => email = v),
          type: TextInputType.emailAddress,
        ),
      ),
      tile(
        Icons.phone_outlined,
        'Ubah Nomor Telepon',
        phone,
        () => edit(
          'Ubah Nomor Telepon',
          'Nomor telepon baru',
          phone,
          (v) => setState(() => phone = v),
          type: TextInputType.phone,
        ),
      ),
      heading('Keamanan'),
      tile(Icons.password, 'Ubah PIN', 'Ubah PIN demo Anda', changePin),
      SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        secondary: const Icon(Icons.fingerprint, color: blue),
        title: const Text(
          'Login Dengan Biometrik',
          style: TextStyle(fontSize: 15),
        ),
        subtitle: const Text(
          'Simulasi biometrik',
          style: TextStyle(fontSize: 12),
        ),
        value: biometric,
        onChanged: (v) => setState(() => biometric = v),
      ),
      heading('Akun & Perangkat'),
      tile(
        Icons.phonelink_erase,
        'Lepas Perangkat',
        'Lepas perangkat demo ini',
        () => reset('Lepas perangkat'),
      ),
      tile(
        Icons.person_remove_outlined,
        'Hapus Akun',
        'Hapus sesi dan perubahan demo',
        () => reset('Hapus akun'),
      ),
      tile(
        Icons.info_outline,
        'Tentang Aplikasi',
        'Prototipe tugas Interaksi Manusia Komputer',
        about,
      ),
    ],
  );

  void biodata() => open(
    'Biodata',
    Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        note('BIODATA PENDUDUK • DATA CONTOH'),
        ...{
          'NIK': '0000000000000001',
          'Nama Lengkap': 'PENDUDUK CONTOH',
          'Tempat, Tanggal Lahir': 'KOTA CONTOH, 01 Januari 2000',
          'Jenis Kelamin': 'Laki-laki',
          'Golongan Darah': 'O',
          'Alamat': 'Jl. Contoh No. 1, RT 001 / RW 001',
          'Kelurahan / Desa': 'Kelurahan Contoh',
          'Kecamatan': 'Kecamatan Contoh',
          'Agama': 'Islam',
          'Status Perkawinan': 'Belum Kawin',
          'Pekerjaan': 'Pelajar / Mahasiswa',
          'Kewarganegaraan': 'WNI',
        }.entries.map(
          (e) => ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              e.key,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            subtitle: Text(
              e.value,
              style: const TextStyle(fontSize: 14, color: ink),
            ),
          ),
        ),
      ],
    ),
  );
  void family() => open(
    'Data Keluarga',
    Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        note('Nomor KK: 0000000000000000\nKeluarga fiktif untuk demonstrasi'),
        const SizedBox(height: 20),
        ...[
          'Penduduk Contoh|Kepala Keluarga',
          'Anggota Contoh|Istri',
          'Anak Contoh|Anak',
        ].map(
          (s) => tile(
            Icons.person_outline,
            s.split('|')[0],
            s.split('|')[1],
            () => open(
              'Detail Anggota Keluarga',
              note(
                '${s.split('|')[0]}\nHubungan: ${s.split('|')[1]}\nStatus: Data contoh\nAlamat: Jl. Contoh No. 1',
              ),
            ),
          ),
        ),
      ],
    ),
  );
  void documents() => open(
    'Dokumenku',
    DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            tabs: [
              Tab(text: 'Kependudukan'),
              Tab(text: 'Lainnya'),
            ],
          ),
          SizedBox(
            height: 420,
            child: TabBarView(
              children: [
                ListView(
                  children: [
                    const SizedBox(height: 20),
                    ...['Kartu Keluarga', 'Akta Kelahiran'].map(
                      (d) => tile(
                        Icons.description,
                        d,
                        'Dokumen contoh • Tersedia',
                        () => document(d),
                      ),
                    ),
                  ],
                ),
                Center(
                  child: note('Belum ada dokumen lainnya pada sesi demo.'),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
  void document(String title) => open(
    title,
    Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.black12),
          ),
          child: Column(
            children: [
              const Icon(Icons.account_balance, size: 36, color: blue),
              const SizedBox(height: 20),
              Text(
                title.toUpperCase(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const Divider(height: 40),
              const Text(
                'CONTOH DOKUMEN\nTIDAK BERLAKU\n\nPenduduk Contoh\n0000000000000001',
                textAlign: TextAlign.center,
                style: TextStyle(height: 2),
              ),
              const SizedBox(height: 30),
              const Icon(Icons.qr_code_2, size: 100),
              const Text(
                'Penanda visual demo • bukan QR identitas',
                style: TextStyle(fontSize: 10),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () {
            record('Simulasi cetak $title');
            notify(
              'Simulasi cetak selesai. Tidak ada dokumen resmi yang diterbitkan.',
            );
          },
          icon: const Icon(Icons.print_outlined),
          label: const Text('Simulasi cetak dokumen'),
        ),
      ],
    ),
  );
  void ktp() => open(
    'Kartu Tanda Penduduk',
    Column(
      children: [
        identityCard(full: true),
        const SizedBox(height: 20),
        note(
          'Kartu ini berisi data fiktif dan tidak berlaku sebagai identitas.',
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: qr,
          icon: const Icon(Icons.qr_code),
          label: const Text('Tampilkan kode QR demo'),
        ),
      ],
    ),
  );
  void qr() => open(
    'Kode QR',
    Column(
      children: [
        note('QR demonstrasi • Tidak memuat identitas penduduk'),
        const SizedBox(height: 36),
        Container(
          padding: const EdgeInsets.all(24),
          color: Colors.white,
          child: const Icon(Icons.qr_code_2, size: 230, color: ink),
        ),
        const SizedBox(height: 24),
        const Text(
          'PENDUDUK CONTOH',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: () => open(
            'Pindai QR',
            Column(
              children: [
                Container(
                  height: 280,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: ink,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.qr_code_scanner,
                    size: 130,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                note('Simulasi pemindaian tanpa akses kamera.'),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    record('Simulasi pindai QR');
                    notify('QR demo berhasil dipindai');
                  },
                  child: const Text('Simulasikan hasil pindai'),
                ),
              ],
            ),
          ),
          icon: const Icon(Icons.qr_code_scanner),
          label: const Text('Pindai QR demo'),
        ),
      ],
    ),
  );
  void activities() => open(
    'Histori Aktivitas',
    Column(
      children: history
          .map(
            (h) =>
                tile(Icons.history, h, 'Sesi demo saat ini', () => notify(h)),
          )
          .toList(),
    ),
  );
  void offices() => open(
    'Kantor Dukcapil',
    Column(
      children: [
        note(
          'Daftar lokasi contoh untuk simulasi. Tidak menggunakan lokasi perangkat.',
        ),
        const SizedBox(height: 20),
        ...['Jakarta Selatan', 'Kota Bandung', 'Kota Yogyakarta'].map(
          (city) => tile(
            Icons.apartment,
            'Disdukcapil $city',
            'Lihat informasi kantor',
            () => open(
              'Informasi Kantor',
              Column(
                children: [
                  const Icon(Icons.location_city, size: 90, color: blue),
                  heading('Disdukcapil $city'),
                  note(
                    'Informasi alamat dan peta belum dihubungkan pada prototipe offline.\n\nJam layanan contoh: Senin–Jumat, 08.00–15.00',
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
  void nameSearch() => open('Pencarian Jumlah Nama', const NameSearch());
  void about() => open(
    'Tentang Prototipe',
    note(
      'Identitas Kependudukan Digital\nPrototipe tugas IMK • 2026\n\nDibuat untuk demonstrasi antarmuka. Bukan aplikasi resmi Ditjen Dukcapil dan tidak terhubung ke layanan pemerintah.\n\nData hanya disimpan dalam memori selama aplikasi berjalan. PIN awal demo: 123456.',
    ),
  );

  void edit(
    String title,
    String label,
    String initial,
    ValueChanged<String> save, {
    TextInputType type = TextInputType.text,
  }) {
    final controller = TextEditingController(text: initial);
    final route = DialogRoute<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          keyboardType: type,
          decoration: InputDecoration(labelText: label),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              final value = controller.text.trim();
              if (value.isEmpty ||
                  (type == TextInputType.emailAddress &&
                      !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value)) ||
                  (type == TextInputType.phone &&
                      !RegExp(r'^\+?[0-9]{10,15}$').hasMatch(value))) {
                notify('Masukkan $label yang valid');
                return;
              }
              save(value);
              record(title);
              Navigator.pop(ctx);
              notify('Perubahan demo disimpan');
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    Navigator.of(context).push(route);
    route.completed.then((_) => controller.dispose());
  }

  void changePin() {
    final old = TextEditingController(), next = TextEditingController();
    final route = DialogRoute<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ubah PIN'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: old,
              obscureText: true,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'PIN saat ini'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: next,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'PIN baru (6 angka)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              if (old.text != pin || !RegExp(r'^\d{6}$').hasMatch(next.text)) {
                notify('PIN saat ini salah atau PIN baru belum 6 angka');
                return;
              }
              setState(() => pin = next.text);
              Navigator.pop(ctx);
              record('Ubah PIN');
              notify('PIN demo berhasil diubah');
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    Navigator.of(context).push(route);
    route.completed.then((_) {
      old.dispose();
      next.dispose();
    });
  }

  void reset(String title) => showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text('$title?'),
      content: const Text(
        'Sesi dan perubahan lokal akan direset ke data contoh awal.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Batal'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(ctx);
            setState(() {
              welcome = true;
              intro = 0;
              tab = 0;
              locked = false;
              visible = false;
              biometric = false;
              pin = '123456';
              email = 'penduduk@contoh.test';
              phone = '080000000000';
              history.clear();
            });
          },
          child: const Text('Reset demo'),
        ),
      ],
    ),
  );
  Widget login() => PinScreen(
    onUnlock: (value) {
      if (value == pin) {
        setState(() => locked = false);
        record('Membuka kunci aplikasi');
      } else {
        notify('PIN demo salah');
      }
    },
    onForgot: () => notify(
      'PIN demo awal: 123456. Jika sudah diubah, gunakan PIN sesi Anda.',
    ),
    biometric: biometric,
    onBiometric: () {
      setState(() => locked = false);
      record('Simulasi biometrik');
    },
  );
}

class PinScreen extends StatefulWidget {
  const PinScreen({
    super.key,
    required this.onUnlock,
    required this.onForgot,
    required this.biometric,
    required this.onBiometric,
  });
  final ValueChanged<String> onUnlock;
  final VoidCallback onForgot, onBiometric;
  final bool biometric;
  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Aplikasi Terkunci')),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            children: [
              const Icon(Icons.lock_outline, color: blue, size: 72),
              const SizedBox(height: 24),
              const Text(
                'Masukkan PIN Anda',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text('PIN awal demo: 123456'),
              const SizedBox(height: 28),
              TextField(
                controller: controller,
                obscureText: true,
                maxLength: 6,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(labelText: 'PIN demo'),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  widget.onUnlock(controller.text);
                  controller.clear();
                },
                child: const Text('Buka kunci'),
              ),
              TextButton(
                onPressed: widget.onForgot,
                child: const Text('Lupa PIN?'),
              ),
              if (widget.biometric)
                TextButton.icon(
                  onPressed: widget.onBiometric,
                  icon: const Icon(Icons.fingerprint),
                  label: const Text('Simulasi biometrik'),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

class NameSearch extends StatefulWidget {
  const NameSearch({super.key});
  @override
  State<NameSearch> createState() => _NameSearchState();
}

class _NameSearchState extends State<NameSearch> {
  final controller = TextEditingController();
  String? result;
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Text(
        'Cari jumlah nama',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 12),
      const Text('Hasil merupakan ilustrasi dari daftar contoh lokal.'),
      const SizedBox(height: 24),
      TextField(
        controller: controller,
        decoration: const InputDecoration(
          labelText: 'Nama',
          prefixIcon: Icon(Icons.person_search),
        ),
      ),
      const SizedBox(height: 16),
      FilledButton(
        onPressed: () {
          final query = controller.text.trim().toLowerCase();
          setState(
            () => result = query.isEmpty
                ? 'Masukkan nama terlebih dahulu.'
                : '${['Penduduk Contoh', 'Anggota Contoh', 'Anak Contoh'].where((n) => n.toLowerCase().contains(query)).length} nama ditemukan dalam 3 data contoh.',
          );
        },
        child: const Text('Cari'),
      ),
      if (result != null)
        Padding(
          padding: const EdgeInsets.only(top: 24),
          child: Text(result!, textAlign: TextAlign.center),
        ),
    ],
  );
}
