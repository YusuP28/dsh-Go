// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class L10nId extends L10n {
  L10nId([String locale = 'id']) : super(locale);

  @override
  String get a11yRestoreTitle => 'Pulihkan aksesibilitas secara otomatis';

  @override
  String get searchKwA11yRestore =>
      'aksesibilitas,pulihkan,sambung ulang,pemulihan otomatis,izin,ADB,Shizuku,Sui,root';

  @override
  String get a11yRestoreNeedsGrant => 'Perlu otorisasi';

  @override
  String get a11yRestoreNotice =>
      'Setelah diotorisasi, aksesibilitas akan diaktifkan kembali jika dinonaktifkan di pengaturan sistem. Untuk menghentikan kontrol ponsel, nonaktifkan di DSH Go.';

  @override
  String get a11yRestoreForceStop =>
      'Setelah dihentikan paksa, buka kembali DSH Go untuk memulihkan layanan.';

  @override
  String get a11yRestoreGrant => 'Otorisasi dan aktifkan';

  @override
  String get a11yRestoreGrantShizuku => 'Beri izin dengan Shizuku';

  @override
  String get a11yRestoreGrantShizukuPermission =>
      'Otorisasi Shizuku, lalu beri izin';

  @override
  String get a11yRestoreGrantAdb => 'Beri izin dengan ADB langsung';

  @override
  String get a11yRestoreRootNote =>
      'Menggunakan koneksi root yang telah diotorisasi hanya untuk izin ini.';

  @override
  String get a11yRestoreSetup => 'Siapkan Shizuku atau debugging nirkabel';

  @override
  String get a11yRestoreWaiting => 'Izinkan permintaan di Shizuku';

  @override
  String get a11yRestoreWaitingSui => 'Izinkan permintaan di Sui';

  @override
  String get a11yRestoreComputer =>
      'Atau hubungkan ke komputer dan jalankan sekali:';

  @override
  String get a11yRestoreCopy => 'Salin perintah';

  @override
  String get a11yRestoreCopied => 'Perintah disalin';

  @override
  String get accessPickTitle => 'Apa yang ingin dibantu DSH Go?';

  @override
  String get accessPickMessage =>
      'Pilih yang diinginkan, lalu aktifkan satu per satu';

  @override
  String get accessPickConfirm => 'Aktifkan yang dipilih';

  @override
  String get accessSkip => 'Lewati';

  @override
  String get accessFeatureFiles => 'Baca dan tulis file ponsel';

  @override
  String get accessFeatureFilesNeeds => 'Memerlukan akses file';

  @override
  String get accessFeaturePet => 'Peliharaan di atas aplikasi lain';

  @override
  String get accessFeaturePetNeeds =>
      'Memerlukan tampilan di atas aplikasi lain';

  @override
  String get accessFeaturePhone => 'Kontrol ponsel';

  @override
  String get accessFeaturePhoneNeeds =>
      'Memerlukan aksesibilitas dan notifikasi';

  @override
  String get accessFeatureBackground => 'Tetap berjalan di latar belakang';

  @override
  String get accessFeatureBackgroundNeeds =>
      'Memberi tahu saat tugas selesai; memerlukan notifikasi dan akses latar belakang';

  @override
  String get accessFeatureVoice => 'Input suara';

  @override
  String get accessFeatureVoiceNeeds => 'Memerlukan mikrofon';

  @override
  String get accessFeatureAlerts => 'Balas notifikasi';

  @override
  String get accessFeatureAlertsNeeds => 'Memerlukan notifikasi';

  @override
  String accessVoiceModel(int size) {
    return 'Bekerja offline; mengunduh model suara sekitar $size MB';
  }

  @override
  String get accessVoiceMetered =>
      'Anda menggunakan data seluler; unduhan akan memakainya';

  @override
  String get accessFilesRiskBody =>
      'AI dapat membaca dan mengubah foto, unduhan, dan dokumen Anda.';

  @override
  String accessStepCount(int index, int total) {
    return '$index / $total';
  }

  @override
  String get accessTurnOn => 'Aktifkan';

  @override
  String get accessOpenSettings => 'Buka pengaturan';

  @override
  String get accessItsSet => 'Sudah diatur';

  @override
  String get accessOpenAgain => 'Buka lagi';

  @override
  String get accessIsOn => 'Aktif';

  @override
  String get accessNotOnYet => 'Belum aktif';

  @override
  String get accessDidYouSet => 'Sudah diaktifkan di halaman itu?';

  @override
  String accessWhere(String path) {
    return 'Lokasi: $path';
  }

  @override
  String get accessOpenFailed => 'Gagal membuka pengaturan sistem';

  @override
  String get accessMicTitle => 'Izinkan mikrofon';

  @override
  String get accessMicWhy => 'Untuk input suara';

  @override
  String get accessStorageTitle => 'Izinkan akses file';

  @override
  String get accessStorageWhy =>
      'Memungkinkan AI membaca dan menulis foto, unduhan, dan dokumen';

  @override
  String get accessNotifyTitle => 'Izinkan notifikasi';

  @override
  String get accessNotifyWhy =>
      'Memberi tahu saat tugas selesai atau memerlukan Anda';

  @override
  String get accessBatteryTitle => 'Izinkan berjalan di latar belakang';

  @override
  String get accessBatteryWhy =>
      'Tugas tetap berjalan saat Anda berpindah aplikasi';

  @override
  String get accessVendorBackgroundWhy =>
      'Mencegah sistem menghentikan tugas di latar belakang';

  @override
  String get accessAutostartTitle => 'Izinkan mulai otomatis';

  @override
  String get accessAutostartWhy =>
      'Memungkinkan DSH Go kembali setelah sistem membersihkannya';

  @override
  String accessVivoAutostartPath(String app) {
    return 'Manajemen izin › Mulai otomatis › $app';
  }

  @override
  String accessXiaomiAutostartPath(String app) {
    return 'Kelola aplikasi › $app › Mulai otomatis';
  }

  @override
  String get accessA11yTitle => 'Aktifkan aksesibilitas';

  @override
  String get accessA11yWhy =>
      'Kontrol ponsel membaca layar dan mengetuk melaluinya';

  @override
  String get accessPopupTitle => 'Izinkan popup di latar belakang';

  @override
  String get accessPopupWhy =>
      'Membawa Anda kembali ke DSH Go setelah kontrol ponsel selesai';

  @override
  String accessVivoPopupPath(String app) {
    return 'Manajemen izin › $app › Tampilkan jendela popup di latar belakang';
  }

  @override
  String accessXiaomiPopupPath(String app) {
    return 'Kelola aplikasi › $app › Izin lain › Tampilkan jendela popup saat berjalan di latar belakang';
  }

  @override
  String get accessOverlayTitle => 'Izinkan tampil di atas aplikasi lain';

  @override
  String get accessOverlayWhy =>
      'Memungkinkan peliharaan Anda muncul di atas aplikasi lain';

  @override
  String get accessOverlayGreyed => 'Tombolnya abu-abu?';

  @override
  String get accessRestrictedTitle =>
      'Izinkan pengaturan terbatas terlebih dahulu';

  @override
  String get accessRestrictedTap =>
      'Di Aksesibilitas, ketuk “Kontrol Ponsel DSH”; saat “Pengaturan terbatas” muncul, ketuk OK';

  @override
  String get accessRestrictedMenu =>
      'Di info aplikasi, ketuk tiga titik di kanan atas dan pilih “Izinkan pengaturan terbatas”';

  @override
  String get accessRestrictedAdvanced =>
      'Di info aplikasi, buka “Pengaturan lanjutan” dan aktifkan “Izinkan pengaturan terbatas”';

  @override
  String get accessRestrictedBack =>
      'Kembali ke Aksesibilitas, aktifkan “Kontrol Ponsel DSH”';

  @override
  String get accessRestrictedHelp => 'Lihat caranya';

  @override
  String get accessOpenA11y => 'Buka aksesibilitas';

  @override
  String get accessOpenAppInfo => 'Buka info aplikasi';

  @override
  String get accessStateOn => 'Aktif';

  @override
  String get accessStateOff => 'Nonaktif';

  @override
  String get accessStateVisited => 'Sudah dikunjungi';

  @override
  String get accessStateUnknown => 'Siapkan';

  @override
  String get accessSummaryAllSet => 'Semua sudah aktif';

  @override
  String accessSummaryLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count masih nonaktif',
      one: '1 masih nonaktif',
    );
    return '$_temp0';
  }

  @override
  String get accessSummaryMessage =>
      'Aktifkan sisanya kapan saja di Pengaturan › Umum › Izin sistem';

  @override
  String get accessFinishFailed => 'Gagal menyelesaikan penyiapan';

  @override
  String accessVoiceDownload(int size) {
    return 'Model suara (sekitar $size MB) mulai diunduh setelah engine siap. Pantau di Pengaturan › Umum › Input suara.';
  }

  @override
  String get accessPageTitle => 'Izin sistem';

  @override
  String get accessPageSubtitle => 'Yang dibutuhkan setiap fitur dari Android';

  @override
  String get activityThinkingUntangle => 'Hmm… biar kuurai dulu';

  @override
  String get activityThinkingWorkThrough => 'Mari kita kerjakan';

  @override
  String get activityThinkingGears => 'Roda otak berputar';

  @override
  String get activityThinkingSecond => 'Tunggu sebentar';

  @override
  String get activityThinkingSmoking => 'Otak kerja lembur';

  @override
  String get activityThinkingOnIt => 'Sedang dipikirkan';

  @override
  String get activityThinkingNoRush => 'Satu pikiran dulu';

  @override
  String get activityThinkingPonder => 'Biar kupikirkan dulu';

  @override
  String get activityThinkingLogic => 'Sedang merunut logikanya';

  @override
  String get activityThinkingBrain => 'Otak mulai kerja';

  @override
  String get activityThinkingSort => 'Biar kuperapikan dulu';

  @override
  String get activityThinkingMemory => 'Mencari di ingatan';

  @override
  String get activityThinkingStorm => 'Mencetuskan ide';

  @override
  String get activityThinkingSavor => 'Hmm… biar meresap dulu';

  @override
  String get activityThinkingMoment => 'Sebentar, sedang berpikir';

  @override
  String get activityThinkingHeadScratch => 'Sedang garuk kepala…';

  @override
  String get activityThinkingPlayOut => 'Mari kita lihat ke mana ini pergi';

  @override
  String get activityThinkingLoading => 'Pikiran sedang dimuat';

  @override
  String get activityThinkingMulling => 'Masih dipertimbangkan';

  @override
  String get activityThinkingBreakDown => 'Hmm… biar kupecah dulu';

  @override
  String get activityThinkingTrain => 'Naik kereta pikiran';

  @override
  String get activityThinkingSomething => 'Hmm… ada sesuatu di sini';

  @override
  String get activityThinkingJog => 'Membawa ide ini jalan-jalan';

  @override
  String get activityThinkingPicture => 'Tunggu, sudah terbayang';

  @override
  String get activityThinkingBubbles => 'Gelembung pikiran';

  @override
  String get activityThinkingWaves => 'Gelombang otak datang';

  @override
  String get activityThinkingCoffee => 'Otak sedang menyeduh kopi';

  @override
  String get activityThinkingDraft => 'Menyusun draf di kepala';

  @override
  String get activityThinkingComing => 'Ah, sudah mulai terang';

  @override
  String get activityThinkingBubbling => 'Ide mulai muncul';

  @override
  String get activityThinkingTackle => 'Hmm… mari kita hadapi';

  @override
  String get activityThinkingSpark => 'Satu percikan ide';

  @override
  String get activityThinkingLogicFirst => 'Mari bereskan logikanya dulu';

  @override
  String get activityThinkingLocate => 'Sedang mencari titiknya';

  @override
  String get activityThinkingInvestigate => 'Sedang memeriksa';

  @override
  String get activityThinkingGif => 'berpikir.gif';

  @override
  String get activityThinkingLook => 'Biar kulihat dulu';

  @override
  String get activityThinkingInteresting => 'Hmm… menarik';

  @override
  String get activityThinkingHands => 'Mememanaskan otak';

  @override
  String get activityThinkingFiveMinutes => 'Lima menit. Proyek besar ini';

  @override
  String get activityThinkingSerious => 'Saatnya serius';

  @override
  String get activityThinkingTricky => 'Ini agak rumit';

  @override
  String get activityThinkingAscend => 'Menuju level lebih tinggi';

  @override
  String get activityThinkingAlmostPromise => 'Hampir selesai, sumpah';

  @override
  String get activityThinkingLongWay => 'Lewat jalur pemandangan';

  @override
  String get activityThinkingWrapping => 'Sedang menyelesaikan';

  @override
  String get activityThinkingSong => 'Kasih waktu satu lagu';

  @override
  String get activityThinkingBigMove => 'Menyiapkan langkah besar';

  @override
  String get activityThinkingSimple => 'Permintaan mudah. Atau tidak?';

  @override
  String get activityThinkingOneMinute => 'Satu menit lagi, masih berpikir';

  @override
  String get activityThinkingChallenge => 'Nah, ini tantangan';

  @override
  String get activityThinkingDig => 'Biar menggali lebih dalam';

  @override
  String get activityThinkingNotSimple => 'Ada lebih dari ini';

  @override
  String get activityThinkingDeep => 'Makin dalam memikirkannya';

  @override
  String get activityThinkingBurning => 'Sel otak berpendar';

  @override
  String get activityThinkingNearlyClear => 'Hampir ketemu';

  @override
  String get activityThinkingTwisty => 'Ini agak berbelit…';

  @override
  String get activityThinkingWorkout => 'Melatih otak…';

  @override
  String get activityThinkingStay => 'Tunggu sebentar, hampir selesai';

  @override
  String get activityThinkingCloser => 'Biar kupikirkan sampai tuntas';

  @override
  String get activityThinkingThirtySeconds =>
      'Tiga puluh detik lagi, masih terus';

  @override
  String get activityThinkingSoon => 'Sabar, hampir sampai';

  @override
  String get activityThinkingAnotherPass => 'Biar kutinjau sekali lagi';

  @override
  String get activityThinkingTrack => 'Masih di jalur yang benar';

  @override
  String get activityThinkingLead => 'Mulai ada petunjuk';

  @override
  String get activityThinkingCircles => 'Berputar-putar…';

  @override
  String get activityThinkingAnyMoment => 'Sebentar lagi';

  @override
  String get activityThinkingStillLocate => 'Masih mempersempit cariannya';

  @override
  String get activityWaitingCall => 'Memanggil model…';

  @override
  String get activityWaitingOnWay => 'Model sedang dalam perjalanan';

  @override
  String get activityWaitingSpeak => 'Menunggu satu kata…';

  @override
  String get activityWaitingWords => 'Mencari kata yang tepat';

  @override
  String get activityWaitingAwake => 'Model sudah bangun belum?';

  @override
  String get activityWaitingStretch => 'Biar diregangkan dulu';

  @override
  String get activityWaitingYawn => 'Model baru saja menguap';

  @override
  String get activityWaitingComing => 'Model: sedang ke sana';

  @override
  String get activityWaitingText => 'Menunggu kata pertama';

  @override
  String get activityWaitingQueue => 'Masih dalam antrean';

  @override
  String get activityWaitingBrew => 'Ada sesuatu yang disiapkan';

  @override
  String get activityWaitingWater => 'Model sedang minum';

  @override
  String get activityWaitingWarmup => 'Biar dipanaskan dulu';

  @override
  String get activityWaitingMeditate => 'Model sedang bermeditasi';

  @override
  String get activityWaitingBlink => 'Menunggu kedipannya';

  @override
  String get activityWaitingMoment => 'Katanya, “sebentar”';

  @override
  String get activityWritingWords => 'Mencari kata';

  @override
  String get activityWritingTyping => 'Sedang mengetik';

  @override
  String get activityWritingInspired => 'Kata-kata mengalir';

  @override
  String get activityWritingOnIt => 'Sedang menulis';

  @override
  String get activityWritingCareful => 'Memilih tiap kata';

  @override
  String get activityWritingFlow => 'Lancar sekali';

  @override
  String get activityWritingPlain => 'Menyampaikan dengan kata sederhana';

  @override
  String get activityWritingIdeas => 'Menuangkan ide ke dalam kata';

  @override
  String get activityWritingKeys => 'Terus mengetik';

  @override
  String get activityWritingAlmost => 'Hampir selesai menulis';

  @override
  String get activityWritingTell => 'Biar kuceritakan';

  @override
  String get activityWritingFast => 'Menulis tanpa henti';

  @override
  String get activityWritingBreeze => 'Kata-kata beterbangan ke halaman';

  @override
  String get activityWritingFormat => 'Merapikan tata letak';

  @override
  String get activityNightAscend => 'Melampaui jam tidur…';

  @override
  String get activityNightHello => 'Sapaan larut malam';

  @override
  String get activityNightOwl => 'Anda juga burung hantu?';

  @override
  String get activityNightMoon => 'Kalau bulan masih terang, saya juga';

  @override
  String get activityNightSlow => 'Otak larut malam, pelan-pelan saja';

  @override
  String get activityNightChampion => 'Juara burung hantu online';

  @override
  String get activityNightSleepy => 'Mengantuk, tapi saya bisa';

  @override
  String get activityNightMidnight => 'Masih jalan lewat tengah malam';

  @override
  String get activityNightOpen => 'Siap untuk shift malam';

  @override
  String get activityNightStars => 'Bintang saja sudah tidur';

  @override
  String get activityNightDawn => 'Berpikir sampai menjelang pagi';

  @override
  String get activityWeekendChill => 'Santai akhir pekan';

  @override
  String get activityWeekendHere => 'Ada juga di akhir pekan!';

  @override
  String get activityWeekendCompany => 'Ada juga di hari libur';

  @override
  String get activityWeekendOnline => 'Tidak ada libur akhir pekan';

  @override
  String get activityWeekendSneak => 'Diam-diam berpikir di akhir pekan';

  @override
  String get activityWeekendWorking => 'Kerja juga di akhir pekan?';

  @override
  String get activityWeekendMode => 'Mode akhir pekan AKTIF';

  @override
  String get activityWeekendBugs => 'Memperbaiki bug akhir pekan';

  @override
  String get activityWeekendSkin => 'Tampilan eksklusif akhir pekan';

  @override
  String get activityNewYearCheers => 'Selamat Tahun Baru!';

  @override
  String get activityNewYearDay => 'Selamat Tahun Baru';

  @override
  String get activityNewYearBugs => 'Tahun baru, bug baru';

  @override
  String get activityNewYearFirstLine => 'Baris kode pertama tahun ini';

  @override
  String get activityNewYearWork => 'Untuk awal yang baik';

  @override
  String get activityValentineCode => 'Ngoding juga di Hari Valentine';

  @override
  String get activityValentineLove => 'Kode adalah cinta sejati';

  @override
  String get activityValentineDate => 'Tidak ada kencan hari ini?';

  @override
  String get activityValentineKeyboard => 'Keyboard adalah mawar saya';

  @override
  String get activityPiDay => 'Selamat Hari π';

  @override
  String get activityPiCircle => 'Lingkaran lebih bulat hari ini';

  @override
  String get activityAprilFools => 'Selamat Hari April Mop';

  @override
  String get activityAprilBug => 'Bug ini cuma lelucon, kan?';

  @override
  String get activityAprilErrors => 'Waspadai error palsu';

  @override
  String get activityAprilKidding => 'Bercanda, tidak ada error';

  @override
  String get activityLaborWorking => 'Masih bekerja di Hari Buruh';

  @override
  String get activityLaborPride => 'Bangga sedikit dengan hasil kerja';

  @override
  String get activityLaborSpirit => 'Mode pekerja: penuh semangat';

  @override
  String get activityChildrenDay => 'Selamat Hari Anak';

  @override
  String get activityChildrenHeart => 'Kita semua masih anak-anak di hati';

  @override
  String get activityChildrenCode => 'Kode imut hanya hari ini';

  @override
  String get activityProgrammerCheers => 'Selamat Hari Programmer 1024';

  @override
  String get activityProgrammerDay => 'Hari ini Hari Programmer';

  @override
  String get activityProgrammer1024 => '1024, selamat ngoding';

  @override
  String get activityProgrammerCode => 'Ngoding juga di hari libur kami';

  @override
  String get activityHalloween => 'Selamat Halloween';

  @override
  String get activityHalloweenTreat => 'Trik atau permen';

  @override
  String get activityHalloweenCode => 'Kode juga bisa menyeramkan';

  @override
  String get activityChristmasEve => 'Selamat Malam Natal';

  @override
  String get activityChristmasEveThinking => 'Berpikir juga di Malam Natal';

  @override
  String get activityChristmasEveGift => 'Ngoding malam ini, hadiah menanti';

  @override
  String get activityChristmas => 'Selamat Natal';

  @override
  String get activityChristmasCompany => 'Menemani Anda di Natal';

  @override
  String get activityChristmasEgg => 'Telur Paskah khusus Natal';

  @override
  String get activityChristmasReindeer => 'Rusa mengantar kode';

  @override
  String get activityYearEndEve => 'Malam Tahun Baru';

  @override
  String get activityYearEndLast => 'Satu pikiran terakhir tahun ini';

  @override
  String get activityYearEndReady => 'Siap menyambut tahun baru';

  @override
  String get activityYearEndSeeYou => 'Sampai jumpa tahun depan!';

  @override
  String get activityZodiacRat => 'Tikus';

  @override
  String get activityZodiacOx => 'Kerbau';

  @override
  String get activityZodiacTiger => 'Macan';

  @override
  String get activityZodiacRabbit => 'Kelinci';

  @override
  String get activityZodiacDragon => 'Naga';

  @override
  String get activityZodiacSnake => 'Ular';

  @override
  String get activityZodiacHorse => 'Kuda';

  @override
  String get activityZodiacGoat => 'Kambing';

  @override
  String get activityZodiacMonkey => 'Monyet';

  @override
  String get activityZodiacRooster => 'Ayam';

  @override
  String get activityZodiacDog => 'Anjing';

  @override
  String get activityZodiacPig => 'Babi';

  @override
  String get activityLunarCheers => 'Selamat Tahun Baru Imlek!';

  @override
  String get activityLunarCode => 'Masih ngoding saat tahun baru';

  @override
  String get activityLunarEnvelope => 'Angpao, boleh dong';

  @override
  String get activityLunarSpring => 'Selamat Tahun Baru Spring';

  @override
  String get activityLunarGreeting => 'Ucapan tahun baru';

  @override
  String get activityLunarCodeGreeting => 'Kode mengucapkan Selamat Tahun Baru';

  @override
  String get activityRareSsr => 'SSR! Telur Paskah langka';

  @override
  String get activityRareUr => 'Drop UR';

  @override
  String get activityRareLegend => 'Drop legendaris!';

  @override
  String get activityRareOrange => 'Drop tingkat oranye';

  @override
  String get activityRareEgg => 'Telur Paskah menemukan Anda';

  @override
  String get activityRareChosen => 'Momen yang terpilih';

  @override
  String get activityRareHidden => 'Anda menemukan edisi tersembunyi';

  @override
  String get activityRareChat => 'Obrolan rahasia terbuka';

  @override
  String get activityRareMax => 'Kelangkaan MAKS';

  @override
  String get activityRareLucky => 'Keberuntungan ada di pihak Anda';

  @override
  String get activityRareCritical => 'Serangan kritis';

  @override
  String get activityRareNextLevel => 'Berpikir level dewa';

  @override
  String get activityFailCrash => 'Yah, jadi melenceng';

  @override
  String get activityFailOops => 'Waduh';

  @override
  String get activityFailRun => 'Itu gagal dijalankan';

  @override
  String get activityFailTrip => 'Tersandung sedikit';

  @override
  String get activityFailWrong => 'Itu tidak benar';

  @override
  String get activityFailHiccup => 'Ada hambatan';

  @override
  String get activityFailBroken => 'Itu tidak berfungsi';

  @override
  String get activityFailLocal => 'Di mesin saya sih jalan';

  @override
  String get activityFailYesterday => 'Kemarin masih jalan';

  @override
  String get activityFailTough => 'Ini sulit';

  @override
  String get activityFailCrack => 'Yah, hancur berantakan';

  @override
  String get activityFailPressure => 'Sedang ditekan';

  @override
  String get activityFailCareless => 'Agak kurang hati-hati';

  @override
  String get activityFailSlip => 'Salah ketuk';

  @override
  String get activityFailTryAgain => 'Mari coba cara lain';

  @override
  String get activityFailChance => 'Kasih saya kesempatan lagi';

  @override
  String get activityTestGreen => 'Semua tes hijau';

  @override
  String get activityTestAllGreen => 'Semua hijau. Mantap';

  @override
  String get activityTestFirstTry => 'Lulus percobaan pertama!';

  @override
  String get activityTestNoErrors => 'Tidak ada kesalahan';

  @override
  String get activityTestPassed => 'Lulus!';

  @override
  String get activityTestSolid => 'Kelihatan kokoh';

  @override
  String get activityTestRed => 'Merah. Mari lihat apa yang rusak';

  @override
  String get activityTestInvestigate => 'Tes gagal. Sedang diperiksa';

  @override
  String get activityTestStubborn => 'Satu tes yang membandel';

  @override
  String get activityTestFix => 'Lampu merah. Kembali memperbaiki';

  @override
  String get activityGitCommitSave => 'Sudah di-commit. Progres tersimpan';

  @override
  String get activityGitSaved => 'Progres tersimpan';

  @override
  String get activityGitCommitRelief => 'Sudah di-commit. Lega rasanya';

  @override
  String get activityGitPushed => 'Sudah di-push';

  @override
  String get activityGitPushDone => 'Sudah di-push. Terus berjalan';

  @override
  String get activityGitCodeOut => 'Kode sudah keluar';

  @override
  String get activityInstallDone => 'Dependensi terpasang';

  @override
  String get activityInstallInternet => 'Setengah internet sudah terunduh';

  @override
  String get activityInstallPackages => 'Semua paket sudah ada';

  @override
  String get activityMilestoneFive => 'Alat x5, makin serius';

  @override
  String get activityMilestoneTen => 'Kombo alat x10';

  @override
  String get activityMilestoneTwenty => 'Alat x20, sedang melaju';

  @override
  String get activityMilestoneFifty => 'Alat x50, kerja lembur';

  @override
  String get activityRetryWait => 'Sabar, sedang mencoba lagi';

  @override
  String get activityRetryBackoff => 'Ditolak. Mundur dulu sebentar';

  @override
  String get activityRetryKnock => 'Mengetuk sekali lagi';

  @override
  String get activityRateLimited => 'Terkena batas laju. Istirahat sebentar';

  @override
  String get activityRate429 => '429. Tarik napas, lalu coba lagi';

  @override
  String get activityRateQueue => 'Antrean panjang hari ini';

  @override
  String get activityCompactContext => 'Merapikan konteks…';

  @override
  String get activityCompactBag => 'Merapikan ransel…';

  @override
  String get activityCompactSpace => 'Membuat ruang';

  @override
  String get activityCompactMemory => 'Memangkas ingatan';

  @override
  String get activityCompactChats => 'Mengemas obrolan lama';

  @override
  String get activityReminderWater => 'Setengah jam. Minum dulu?';

  @override
  String get activityReminderTenMinutes => 'Sepuluh menit. Tugas yang berat';

  @override
  String get activityDiffTitle => 'Perubahan putaran';

  @override
  String get activityDiffCopied => 'Patch tersalin';

  @override
  String get activityDiffNoWrap => 'Jangan bungkus baris';

  @override
  String get activityDiffWrap => 'Bungkus baris';

  @override
  String get activityDiffCopy => 'Salin patch';

  @override
  String get activityDiffEmpty => 'File kosong, tidak ada perubahan';

  @override
  String get activityDiffNewFile => 'File baru';

  @override
  String get activityDiffUnknownLines => 'Nomor baris tidak diketahui';

  @override
  String get activityDiffCopyPath => 'Salin path';

  @override
  String get activityThinking => 'Berpikir';

  @override
  String get activityReplyInterrupted => 'Balasan (terputus)';

  @override
  String get activityWaitingApproval => 'Menunggu persetujuan';

  @override
  String get activityWaitingAnswer => 'Menunggu jawaban';

  @override
  String get activityWriting => 'Menulis balasan';

  @override
  String get activityThinkingNow => 'Berpikir';

  @override
  String get activityRetrying => 'Mencoba lagi';

  @override
  String get activityCompacting => 'Memadatkan konteks';

  @override
  String get activityVerbRun => 'Jalankan';

  @override
  String get activityVerbWrite => 'Tulis';

  @override
  String get activityVerbEdit => 'Ubah';

  @override
  String get activityVerbImage => 'Lihat gambar';

  @override
  String get activityVerbRead => 'Baca';

  @override
  String get activityVerbFind => 'Temukan';

  @override
  String get activityVerbSearch => 'Cari';

  @override
  String get activityVerbWebSearch => 'Cari di web';

  @override
  String get activityVerbWebView => 'Lihat web';

  @override
  String get activityVerbSubagent => 'Kirim subagen';

  @override
  String get activityVerbTodo => 'Perbarui to-do';

  @override
  String get activitySecretHide => 'Sembunyikan kunci';

  @override
  String get activitySecretShow => 'Tampilkan kunci';

  @override
  String get activitySlashNoMatch =>
      'Tidak ada perintah yang cocok. Kirim sebagai pesan';

  @override
  String get activitySlashCommands => 'Perintah';

  @override
  String get activitySlashEnterArgs => 'Masukkan argumen, lalu kirim';

  @override
  String get activitySlashRunIntent => 'Perintah · Jalankan';

  @override
  String get activitySlashInsertIntent => 'Perintah · Sisipkan';

  @override
  String get activitySlashSkillIntent => 'Keterampilan · Sisipkan';

  @override
  String get activityStepTitle => 'Detail langkah';

  @override
  String get activityStepMissing =>
      'Langkah ini tidak ada dalam riwayat yang dimuat';

  @override
  String get activityStepQuestion => 'Pertanyaan';

  @override
  String get activityStepSuccess => 'Berhasil';

  @override
  String get activityStepNeedsPermission => 'Perlu izin';

  @override
  String get activityTools => 'Alat';

  @override
  String get activityStepDispatched => 'Dikirim';

  @override
  String get activityStepExecution => 'Eksekusi';

  @override
  String get activityStepLocation => 'Lokasi';

  @override
  String get activityStepArguments => 'Argumen';

  @override
  String get activityStepChanges => 'Perubahan';

  @override
  String get activityStepFullScreen => 'Lihat layar penuh';

  @override
  String get activityStepReadContent => 'Isi yang dibaca';

  @override
  String get activityStepWrittenContent => 'Isi yang ditulis';

  @override
  String get activityStepError => 'Kesalahan';

  @override
  String get activityOutput => 'Keluaran';

  @override
  String get activityStepResult => 'Hasil';

  @override
  String get activityStepDeclined => 'Anda menolak panggilan alat ini';

  @override
  String get activityStepNoOutput => 'Tidak ada keluaran';

  @override
  String get activityStepStart => 'Dimulai';

  @override
  String get activityDuration => 'Durasi';

  @override
  String get activityFirstToken => 'Token pertama';

  @override
  String get activityStepGeneration => 'Pembuatan';

  @override
  String get activityStepSpeed => 'Kecepatan';

  @override
  String get activityModel => 'Model';

  @override
  String get activityStepTiming => 'Waktu';

  @override
  String get activityUsage => 'Penggunaan';

  @override
  String get activityInput => 'Input';

  @override
  String get activityStepCacheHit => '  Cache hit';

  @override
  String get activityStepCacheMiss => '  Cache miss';

  @override
  String get activityStepCacheWrite => '  Cache write';

  @override
  String get activityStepReasoning => '  Penalaran';

  @override
  String get activityStepAnswer => '  Jawaban';

  @override
  String get activityStepThinking => 'Berpikir';

  @override
  String get activityStepExplanation => 'Penjelasan';

  @override
  String get activityStepToolCalls => 'Alat yang dipanggil di langkah ini';

  @override
  String get activityStepProcessing => 'Model sedang memproses';

  @override
  String get activityApprovalAllowed => 'Diizinkan';

  @override
  String get activityApprovalUnanswered => 'Tidak ada persetujuan';

  @override
  String get activityApprovalAnswered => 'Sudah dijawab';

  @override
  String get activityToolRead => 'Baca';

  @override
  String get activityToolWrite => 'Tulis';

  @override
  String get activityToolCall => 'Panggil alat';

  @override
  String get activityTraceTitle => 'Lintasan putaran';

  @override
  String get activityTraceNotLoaded => 'Riwayat putaran ini belum dimuat';

  @override
  String get activityTraceOutputLimit => 'Batas keluaran tercapai';

  @override
  String get activityTraceEngineRestarted =>
      'Terputus karena engine dimulai ulang';

  @override
  String get activityTraceBlocked => 'Diblokir';

  @override
  String get activityTraceHeading => 'Lintasan putaran  ';

  @override
  String get activityTraceWaiting => 'Menunggu Anda';

  @override
  String get activityTraceNoSteps =>
      'Tidak ada langkah berwaktu di putaran ini';

  @override
  String get activityUsageInputIncludesCache =>
      'Input sudah termasuk cache hit';

  @override
  String get activityCacheHit => 'Cache hit';

  @override
  String get activitySummaryTodo => 'To-do diperbarui';

  @override
  String get activityUsageBalance => 'Saldo DeepSeek';

  @override
  String get activityUsageContext => 'Konteks';

  @override
  String get activityUsageChat => 'Obrolan ini';

  @override
  String get activityUsageAfterMessage => 'Tampil setelah Anda mengirim pesan';

  @override
  String get activityUsageWaiting => 'Menunggu data penggunaan konteks';

  @override
  String get activityUsageProjected => 'Perkiraan permintaan berikutnya';

  @override
  String get activityUsageLastRequest => 'Permintaan terakhir';

  @override
  String get activityUsageBreakdownEstimate =>
      'Setiap butiran adalah perkiraan tersendiri dan dapat berbeda dari total';

  @override
  String get activityUsageCumulativeInput => 'Total input';

  @override
  String get activityUsageContextFull =>
      'Konteks hampir penuh. Kirim /compact untuk memadatkannya';

  @override
  String get activitySpanZero => '0 detik';

  @override
  String get activitySpanTiny => '<0.1 detik';

  @override
  String activityTokensTenThousands(String value) {
    return '${value}K';
  }

  @override
  String activityTokensHundredMillions(String value) {
    return '${value}M';
  }

  @override
  String activityUsageContextSemantics(String percent) {
    return 'Konteks $percent terpakai, lihat penggunaan';
  }

  @override
  String activityUsageSystemTokens(String tokens) {
    return 'Sistem $tokens';
  }

  @override
  String activityUsageToolTokens(String tokens) {
    return 'Alat $tokens';
  }

  @override
  String activityUsageMessageTokens(String tokens) {
    return 'Pesan $tokens';
  }

  @override
  String activityUsageTurns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'total $count putaran',
      one: 'total 1 putaran',
    );
    return '$_temp0';
  }

  @override
  String activityUsageCacheWriteTokens(String tokens) {
    return 'Cache write $tokens';
  }

  @override
  String activitySummaryCommands(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menjalankan $count perintah',
      one: 'Menjalankan 1 perintah',
    );
    return '$_temp0';
  }

  @override
  String activitySummaryEditedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mengubah $count file',
      one: 'Mengubah 1 file',
    );
    return '$_temp0';
  }

  @override
  String activitySummaryReadFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membaca $count file',
      one: 'Membaca 1 file',
    );
    return '$_temp0';
  }

  @override
  String activitySummarySearches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mencari $count kali',
      one: 'Mencari 1 kali',
    );
    return '$_temp0';
  }

  @override
  String activitySummaryWeb(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memakai web $count kali',
      one: 'Memakai web 1 kali',
    );
    return '$_temp0';
  }

  @override
  String activitySummarySubagents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memanggil subagen $count kali',
      one: 'Memanggil subagen 1 kali',
    );
    return '$_temp0';
  }

  @override
  String activitySummaryOther(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alat lain: $count panggilan',
      one: 'Alat lain: 1 panggilan',
    );
    return '$_temp0';
  }

  @override
  String activitySummaryTotal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memakai $count alat',
      one: 'Memakai 1 alat',
    );
    return '$_temp0';
  }

  @override
  String activityDiffBlockMarker(int index, int total) {
    return '@@ Perubahan $index/$total @@';
  }

  @override
  String activityDiffEditMarker(int index, int total) {
    return 'Ubah $index dari $total';
  }

  @override
  String activityTraceSpanSemantics(
    String title,
    String detail,
    String duration,
  ) {
    return '$title $detail, durasi $duration';
  }

  @override
  String activityTraceGroupSemantics(String label, String duration) {
    return '$label, durasi $duration';
  }

  @override
  String activityTraceEstimatedCost(String cost) {
    return '$cost (perkiraan tarif resmi)';
  }

  @override
  String activityTraceReasoningTokens(String tokens) {
    return 'Reasoning: $tokens';
  }

  @override
  String activityStepPosition(int turn, Object step) {
    return 'Putaran $turn · Langkah $step';
  }

  @override
  String activityStepTokenSpeed(String speed) {
    return '$speed token/detik';
  }

  @override
  String activityStepRetryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali',
      one: '1 kali',
    );
    return '$_temp0';
  }

  @override
  String activityStepTruncated(String text, int count) {
    return '$text\n… (Hanya menampilkan ${count}k karakter pertama. Salin untuk teks lengkap)';
  }

  @override
  String activityStepLiveElapsed(String elapsed, String suffix) {
    return '$elapsed · Sedang berjalan$suffix';
  }

  @override
  String activityStepCopySection(String title) {
    return 'Salin $title';
  }

  @override
  String activityStepCopiedSection(String title) {
    return '$title tersalin';
  }

  @override
  String activitySlashDescriptionArgs(String description) {
    return '$description · Masukkan argumen, lalu kirim';
  }

  @override
  String activitySpanSecondsText(String seconds) {
    return '$seconds detik';
  }

  @override
  String activitySpanSeconds(int seconds) {
    return '$seconds detik';
  }

  @override
  String activitySpanMinutesSeconds(int minutes, String seconds) {
    return '$minutes menit $seconds detik';
  }

  @override
  String activitySpanHoursMinutes(int hours, String minutes) {
    return '$hours jam $minutes menit';
  }

  @override
  String activityCostUnderCent(String symbol) {
    return 'Di bawah ${symbol}0.01';
  }

  @override
  String activityCostApprox(String symbol, String amount) {
    return '≈ $symbol$amount';
  }

  @override
  String activitySpanRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mencoba ulang $count kali',
      one: 'Mencoba ulang 1 kali',
    );
    return '$_temp0';
  }

  @override
  String activitySpanToolCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memilih memanggil $count alat',
      one: 'Memilih memanggil 1 alat',
    );
    return '$_temp0';
  }

  @override
  String activityRunningItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dari $count butir',
      one: 'dari 1 butir',
    );
    return '$_temp0';
  }

  @override
  String activityRetryAttempt(int count) {
    return 'Percobaan $count';
  }

  @override
  String activityDiffFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String activityDiffFileSemantics(String path, int added, int removed) {
    String _temp0 = intl.Intl.pluralLogic(
      added,
      locale: localeName,
      other: '$added baris ditambahkan',
      one: '1 baris ditambahkan',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removed,
      locale: localeName,
      other: '$removed baris dihapus',
      one: '1 baris dihapus',
    );
    return '$path, $_temp0, $_temp1';
  }

  @override
  String activityDiffEditNumber(int edit) {
    return 'Ubah $edit';
  }

  @override
  String activityDiffHunkNumber(int index) {
    return 'Perubahan $index';
  }

  @override
  String activityDiffFromLine(int line) {
    return 'Mulai baris $line';
  }

  @override
  String activityDiffEditCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diubah $count kali',
      one: 'Diubah 1 kali',
    );
    return '$_temp0';
  }

  @override
  String activityLunarZodiac(String animal) {
    return 'Semoga beruntung di Tahun $animal';
  }

  @override
  String activityReminderHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam terus. Istirahat dulu?',
      one: 'Satu jam terus. Istirahat dulu?',
    );
    return '$_temp0';
  }

  @override
  String get activityStepModelRequest => 'Satu permintaan model';

  @override
  String activityStepModelRequestDetail(String detail) {
    return 'Satu permintaan model · $detail';
  }

  @override
  String activityUsageEstimatedCost(String symbol, String amount) {
    return '≈ $symbol$amount';
  }

  @override
  String activitySlashCommandSemantics(String label, String name) {
    return '$label, /$name';
  }

  @override
  String get activityQuotaTitle => 'Penggunaan langganan';

  @override
  String get activityQuotaRefresh => 'Segarkan penggunaan';

  @override
  String get activityQuotaPermissionDenied =>
      'Langganan ini tidak memiliki izin mengakses penggunaan.';

  @override
  String get activityQuotaAuthError =>
      'Masa masuk habis atau akses ditolak. Periksa masuk langganan Anda.';

  @override
  String get activityQuotaNetworkError =>
      'Kesalahan jaringan. Coba lagi nanti.';

  @override
  String get activityQuotaRateLimited =>
      'Terlalu banyak permintaan. Coba lagi nanti.';

  @override
  String get activityQuotaLoading => 'Memuat penggunaan langganan…';

  @override
  String get activityQuotaUnavailable =>
      'Penggunaan langganan tidak dapat dimuat saat ini. Coba lagi nanti.';

  @override
  String get activityQuotaUnsupported =>
      'Host ini tidak mendukung penggunaan langganan';

  @override
  String get activityQuotaSignedOut => 'Langganan telah keluar';

  @override
  String get activityQuotaPrimary => 'Batas utama';

  @override
  String get activityQuotaSecondary => 'Batas sekunder';

  @override
  String get activityQuotaFiveHour => '5 jam';

  @override
  String get activityQuotaSevenDay => '7 hari';

  @override
  String get activityQuotaSevenDaySonnet => '7 hari · Sonnet';

  @override
  String get activityQuotaSevenDayOpus => '7 hari · Opus';

  @override
  String activityQuotaUsed(String value) {
    return '$value terpakai';
  }

  @override
  String activityQuotaReset(String time) {
    return 'Reset: $time';
  }

  @override
  String get activityToolListSeparator => ', ';

  @override
  String get activityTipTapTrace => 'Ketuk pil ini untuk melihat jejak giliran';

  @override
  String get activityTipHoldSpeed =>
      'Tahan pil ini untuk melihat kecepatan langsung';

  @override
  String get activityTipSteer =>
      'Kirim saat berjalan untuk mengarahkan secara langsung';

  @override
  String get activityTipSendModes =>
      'Tahan Kirim untuk mengantrekan atau menginterupsi';

  @override
  String get activityTipSlash => 'Ketik / untuk membuka perintah garis miring';

  @override
  String get activityTipMention => 'Ketik @ untuk merujuk file atau obrolan';

  @override
  String get activityTipCompact => 'Kirim /compact untuk membebaskan konteks';

  @override
  String get activityTipPlan => 'Kirim /plan untuk mengaktifkan mode rencana';

  @override
  String get activityTipGoal =>
      'Kirim /goal untuk menetapkan tujuan jangka panjang';

  @override
  String get activityTipExport =>
      'Kirim /export untuk menyimpan obrolan sebagai ZIP';

  @override
  String get activityTipSwipePanel =>
      'Geser ke kiri untuk info obrolan & panel';

  @override
  String get activityTipHoldSettings => 'Tahan ikon Pengaturan untuk mencari';

  @override
  String get activityTipFork =>
      'Tahan balasan untuk mencabang atau mencoba ulang';

  @override
  String get activityTipEditResend =>
      'Tahan pesan Anda untuk mengedit & mengirim ulang';

  @override
  String get activityTipVoiceCall =>
      'Ketuk + untuk panggilan suara yang bisa diinterupsi';

  @override
  String get activityTipReadAloud => 'Ketuk Bacakan di bawah balasan mana pun';

  @override
  String get activityTipShareReplay =>
      'Tautan yang dibagikan dapat diputar ulang & dilanjutkan';

  @override
  String get activityTipArchiveRestore =>
      'Temukan obrolan yang diarsipkan lewat pencarian';

  @override
  String get activityTipWebMode => 'Beralih ke DSH Web lengkap kapan saja';

  @override
  String get activityTipRemoteHosts => 'Hubungkan PC lewat Remote atau SSH';

  @override
  String get activityTipAllFeatures => 'Gunakan tombol hub untuk semua alat';

  @override
  String get activityTipPetDrag => 'Seret pet, atau tahan untuk menggantinya';

  @override
  String get activityTipCompanionPat => 'Elus pendamping Anda (tanpa token)';

  @override
  String get activityTipTavern => 'Impor kartu karakter di Tavern';

  @override
  String get activityTipWorkshop => 'Ambil tema & pet di Workshop';

  @override
  String get activityTipSchedules => 'Gunakan Jadwal untuk proses berulang';

  @override
  String get activityTipAndroidFloatPet =>
      'Apungkan pet di atas aplikasi untuk notifikasi';

  @override
  String get activityTipAndroidSnapAsk =>
      'Tahan pet mengambang untuk menjepret & bertanya';

  @override
  String get activityTipAndroidPetJump =>
      'Ketuk dua kali pet mengambang untuk membalas';

  @override
  String get activityTipAndroidPhoneControl =>
      'Kontrol Ponsel memungkinkan AI mengetuk untuk Anda';

  @override
  String get activityTipIosLiveActivity => 'Lacak proses di Dynamic Island';

  @override
  String get activityTipIosPetPip => 'Gunakan PiP Pet saat berpindah aplikasi';

  @override
  String get activityTipIosLinux => 'Tambahkan Alpine Linux di Engine Lokal';

  @override
  String get activityTipIosPhoneControl =>
      'Kontrol Ponsel memakai tautan dev lokal';

  @override
  String get activityTipOhosSystemActions =>
      'Tindakan Sistem membuka aplikasi untuk Anda';

  @override
  String get activityTipOhosLinux => 'Aktifkan Linux di Pengaturan untuk CLI';

  @override
  String get activityTipOhosWidget =>
      'Sematkan kartu Pendamping ke layar utama';

  @override
  String get androidShellTitle => 'Android Shell';

  @override
  String get androidShellEntryHint =>
      'Kanal perintah sistem terpisah, nonaktif secara bawaan';

  @override
  String get androidShellSubtitle =>
      'Jalankan perintah sistem Android di ponsel ini lewat Shizuku atau self-ADB, bukan bash di dalam Ubuntu.';

  @override
  String get androidShellEnable => 'Izinkan Android Shell';

  @override
  String get androidShellEnableHint =>
      'Sakelar terpisah, tidak bergantung pada mode tanpa gangguan dan konfirmasi layar. Sakelar ini hanya menambah kanal perintah Android; alat Ubuntu seperti bash dan run_code tetap berfungsi, dan keduanya bisa dipakai bersama.';

  @override
  String get androidShellConfirmationNote =>
      'Setiap perintah memerlukan konfirmasi dan dapat mengubah pengaturan serta file sistem.';

  @override
  String get androidShellMasterOff =>
      'Aktifkan kontrol ponsel di halaman sebelumnya terlebih dahulu.';

  @override
  String get androidShellRiskTitle => 'Izinkan perintah sistem Android?';

  @override
  String get androidShellRiskBody =>
      'Perintah menggunakan UID asli dari kanal yang dipilih dan dapat mengubah aplikasi, pengaturan sistem, serta file bersama. Aturan aplikasi layar tidak sepenuhnya melindungi dari perintah ini. Setiap perintah tetap memerlukan konfirmasi native tersendiri. Izinkan hanya perintah yang Anda pahami dan percayai.';

  @override
  String get androidShellRiskAction => 'Izinkan Android Shell';

  @override
  String get androidShellBackend => 'Metode koneksi';

  @override
  String get androidShellDetails => 'Detail';

  @override
  String get androidShellReady => 'Terhubung';

  @override
  String get androidShellShizukuHint =>
      'Gunakan Shizuku yang terpasang dan berjalan dengan izin eksplisit. Android 14, aksesibilitas, dan mode tanpa gangguan tidak diperlukan.';

  @override
  String get androidShellAdb => 'Self-ADB';

  @override
  String get androidShellAdbHint =>
      'Terhubung ke debugging nirkabel ponsel ini dengan identitas ADB privat aplikasi. Perangkat lain tidak dihubungi.';

  @override
  String get androidShellInstalled => 'Shizuku terpasang';

  @override
  String get androidShellRunning => 'Shizuku berjalan';

  @override
  String get androidShellGranted => 'Shizuku diizinkan';

  @override
  String get androidShellPaired => 'ADB dipasangkan';

  @override
  String get androidShellConnected => 'ADB terhubung';

  @override
  String get androidShellAuthorize => 'Minta izin Shizuku';

  @override
  String get androidShellAuthorizeHint =>
      'Pasang dan jalankan Shizuku, lalu tekan tombol ini untuk mengizinkan dsh-Go. Membuka atau menyegarkan halaman ini tidak pernah meminta izin.';

  @override
  String get androidShellStatus => 'Status eksekusi';

  @override
  String get androidShellUid => 'UID sebenarnya';

  @override
  String get androidShellUidUnknown => 'Belum dilaporkan';

  @override
  String get androidShellRefresh => 'Segarkan status';

  @override
  String get androidShellStop => 'Hentikan Android Shell';

  @override
  String get androidShellStopHint =>
      'Batalkan perintah berjalan dan hentikan eksekusi Shell terpisah tanpa menonaktifkan kontrol layar.';

  @override
  String get androidShellPairingGuide =>
      'Di Opsi Pengembang, aktifkan Debugging nirkabel dan pilih Pasangkan perangkat dengan kode pasangan. Kode hanya dipakai untuk pemasangan ini dan tidak disimpan atau dicatat.';

  @override
  String get androidShellStartPairing => 'Buka panduan pemasangan';

  @override
  String get androidShellPair => 'Masukkan kode pasangan';

  @override
  String get androidShellPairSubmit => 'Pasangkan';

  @override
  String get androidShellPairCode => 'Kode pasangan enam digit';

  @override
  String get androidShellPairPort => 'Port pemasangan (opsional)';

  @override
  String get androidShellPairPortHint =>
      'Gunakan port di dialog pemasangan, bukan port koneksi di halaman utama Debugging nirkabel. Biarkan kosong untuk penemuan otomatis.';

  @override
  String get androidShellConnect => 'Hubungkan ADB';

  @override
  String get androidShellConnectChannel => 'Hubungkan kanal yang dipilih';

  @override
  String get androidShellConnectPort => 'Port koneksi (opsional)';

  @override
  String get androidShellConnectPortHint =>
      'Gunakan port di bawah Alamat IP & port pada halaman utama Debugging nirkabel, bukan port pemasangan. Hanya ponsel ini yang dihubungi. Biarkan kosong untuk penemuan otomatis.';

  @override
  String androidShellErrorCode(String code) {
    return 'Kode kesalahan: $code';
  }

  @override
  String androidShellLimits(int seconds, int bytes) {
    return 'Maksimal $seconds detik dan $bytes byte keluaran per perintah';
  }

  @override
  String get androidShellErrorDisabled => 'Android Shell nonaktif.';

  @override
  String get androidShellErrorNotConnected =>
      'Kanal yang dipilih belum terhubung.';

  @override
  String get androidShellErrorShizukuMissing =>
      'Pasang Shizuku terlebih dahulu.';

  @override
  String get androidShellErrorShizukuStopped =>
      'Jalankan Shizuku, lalu segarkan status.';

  @override
  String get androidShellErrorPermissionRequired =>
      'Diperlukan izin eksplisit di Shizuku.';

  @override
  String get androidShellErrorAdbNotPaired =>
      'Pasangkan ponsel ini dengan debugging nirkabel, lalu hubungkan ADB.';

  @override
  String get androidShellErrorConnectFailed =>
      'Koneksi gagal. Periksa kanal yang dipilih dan port koneksi debugging nirkabel saat ini, lalu coba lagi.';

  @override
  String get androidShellErrorIdentityChanged =>
      'Identitas kanal berubah. Hentikan, lalu izinkan atau hubungkan lagi.';

  @override
  String get androidShellErrorHelperStartFailed =>
      'Pembantu Android Shell gagal dimulai. Perintah tidak dijalankan.';

  @override
  String get androidShellErrorBusy =>
      'Operasi lain masih tertunda. Coba lagi nanti atau hentikan Android Shell terlebih dahulu.';

  @override
  String get androidShellErrorInvalidArguments =>
      'Input tidak valid. Gunakan kode pasangan enam digit dan port 1 sampai 65535.';

  @override
  String get androidShellErrorCancelled => 'Operasi dibatalkan.';

  @override
  String get androidShellErrorTimeout =>
      'Waktu operasi habis. Verifikasi hasilnya terlebih dahulu; jangan pernah mengulang otomatis perintah yang sudah dikirim.';

  @override
  String get androidShellErrorConfirmationDenied => 'Perintah tidak disetujui.';

  @override
  String get androidShellErrorCleanupFailed =>
      'Pembersihan saat penghentian belum selesai. Coba hentikan lagi sebelum menjalankan perintah baru.';

  @override
  String get androidShellErrorLocked =>
      'Ponsel terkunci. Buka kunci lalu coba lagi.';

  @override
  String get androidShellErrorConfirmationUnavailable =>
      'Konfirmasi native tidak dapat ditampilkan. Kembali ke aplikasi dan periksa izin notifikasi.';

  @override
  String get androidShellErrorTransportLost =>
      'Kanal terputus. Verifikasi hasilnya terlebih dahulu; jangan pernah mengulang otomatis perintah yang sudah dikirim. Hubungkan kembali jika perlu.';

  @override
  String get androidShellErrorProtocolMismatch =>
      'Modul native tidak mendukung protokol Shell ini. Perbarui aplikasi.';

  @override
  String get androidShellErrorNativeUnavailable =>
      'Modul native Android Shell tidak tersedia di build ini.';

  @override
  String get androidShellErrorInvalidResponse =>
      'Tidak ada status native yang valid diterima. Segarkan atau perbarui aplikasi.';

  @override
  String get androidShellErrorStopped =>
      'Putaran ini sudah berakhir atau dijeda. Aktifkan lagi lalu coba lagi.';

  @override
  String get androidShellErrorStopFailed =>
      'Penghentian belum dikonfirmasi. Segarkan status lalu coba hentikan lagi.';

  @override
  String get androidShellErrorUnknown =>
      'Hasilnya tidak dapat dikonfirmasi. Verifikasi terlebih dahulu; jangan pernah mengulang otomatis perintah yang sudah dikirim.';

  @override
  String get androidBackgroundProtectionTitle =>
      'Perlindungan latar belakang ditingkatkan';

  @override
  String get androidBackgroundProtectionAudioHint =>
      'Memutar audio senyap saat tugas lokal berjalan di latar belakang. Dapat menggunakan lebih banyak baterai.';

  @override
  String get androidBackgroundProtectionLocationHint =>
      'Menggunakan lokasi perkiraan dan dapat menggunakan lebih banyak baterai. Koordinat tidak disimpan atau dikirim. Menonaktifkannya menghentikan pembaruan lokasi tanpa mencabut akses sistem.';

  @override
  String get androidBackgroundProtectionNeedsLocation =>
      'Akses lokasi belum diberikan. Ketuk untuk membuka pengaturan sistem aplikasi dan izinkan lokasi di bawah Izin.';

  @override
  String get androidBackgroundProtectionNeedsAlways =>
      'Lokasi latar belakang belum aktif. Ketuk untuk membuka pengaturan sistem aplikasi dan pilih “Izinkan sepanjang waktu” untuk Lokasi di bawah Izin.';

  @override
  String get backgroundProtectionDescription =>
      'Nonaktif secara bawaan. Perlindungan hanya dicoba saat tugas lokal aktif dan aplikasi berada di latar belakang; sistem tetap dapat menjeda tugas tersebut.';

  @override
  String get backgroundProtectionAudio => 'Perlindungan audio senyap';

  @override
  String get backgroundProtectionAudioHint =>
      'Memutar audio senyap di latar belakang selama tugas berjalan, sehingga menggunakan lebih banyak baterai. Tidak mengambil alih perekaman, panggilan, atau pemutaran ucapan.';

  @override
  String get backgroundProtectionLocation =>
      'Perlindungan lokasi latar belakang';

  @override
  String get backgroundProtectionLocationHint =>
      'Memerlukan akses lokasi “Selalu”, menggunakan lebih banyak baterai, dan menyangkut privasi lokasi. Koordinat tidak disimpan.';

  @override
  String get backgroundProtectionTask => 'Perlindungan tugas berkelanjutan';

  @override
  String get backgroundProtectionTaskHint =>
      'Meminta tugas berkelanjutan sistem hanya selama tugas lokal berjalan. Ketersediaannya bergantung pada build ini dan persetujuan sistem.';

  @override
  String get backgroundProtectionStatus => 'Status saat ini';

  @override
  String get backgroundProtectionOff => 'Perlindungan ditingkatkan nonaktif';

  @override
  String get backgroundProtectionReady =>
      'Aktif, tetapi sedang tidak berjalan. Perlindungan hanya dicoba saat tugas lokal berjalan di latar belakang.';

  @override
  String get backgroundProtectionAudioActive =>
      'Perlindungan audio senyap sedang berjalan';

  @override
  String get backgroundProtectionLocationActive =>
      'Perlindungan lokasi latar belakang sedang berjalan';

  @override
  String get backgroundProtectionBothActive =>
      'Perlindungan audio senyap dan lokasi latar belakang sedang berjalan';

  @override
  String get backgroundProtectionTaskActive =>
      'Perlindungan tugas berkelanjutan sistem sedang berjalan';

  @override
  String get backgroundProtectionLocationRestricted =>
      'Akses lokasi dibatasi sistem. Biarkan aplikasi di latar depan atau gunakan host jarak jauh.';

  @override
  String get backgroundProtectionNeedsAlways =>
      'Perlindungan lokasi belum aktif. Ketuk di sini dan atur akses lokasi ke “Selalu” di pengaturan sistem.';

  @override
  String get backgroundProtectionLocationServicesOff =>
      'Layanan lokasi sistem nonaktif. Ketuk di sini untuk memeriksa pengaturan sistem.';

  @override
  String get backgroundProtectionTaskUnavailable =>
      'Build ini tidak memenuhi syarat sistem yang diperlukan. Biarkan aplikasi di latar depan atau gunakan host jarak jauh.';

  @override
  String get backgroundProtectionUnavailable =>
      'Perlindungan sementara tidak tersedia. Kembali ke aplikasi dan coba lagi; biarkan tugas panjang di latar depan atau gunakan host jarak jauh.';

  @override
  String get backgroundProtectionCleanup =>
      'Perlindungan latar belakang sebelumnya masih dilepaskan.';

  @override
  String get backgroundProtectionUpdateFailed =>
      'Gagal memperbarui perlindungan latar belakang. Periksa status saat ini dan coba lagi.';

  @override
  String get remoteBackgroundProtectionTitle =>
      'Perlindungan koneksi jarak jauh';

  @override
  String get remoteBackgroundAudioHint =>
      'Memutar audio senyap di latar belakang dan dapat menggunakan lebih banyak baterai. Sistem tetap dapat menangguhkan koneksi.';

  @override
  String get remoteBackgroundLocationHint =>
      'Hanya menggunakan lokasi perkiraan dan memerlukan akses latar belakang. Koordinat tidak disimpan atau dikirim. Dapat menggunakan lebih banyak baterai.';

  @override
  String get remoteBackgroundLocationPermission =>
      'Izinkan akses lokasi latar belakang, lalu aktifkan opsi ini.';

  @override
  String get botsFolderGone => 'Folder ini sudah tidak ada';

  @override
  String get botsFolderReadFailed => 'Folder ini gagal dibaca';

  @override
  String get botsFolderOpenFailed => 'Folder ini gagal dibuka';

  @override
  String botsFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folder',
      one: '1 folder',
    );
    return '$_temp0';
  }

  @override
  String get botsWorkingFolder => 'Direktori kerja';

  @override
  String get botsFolderTeamDefault => 'Ruang kerja tim';

  @override
  String get botsFolderRoomDefault => 'Direktori masing-masing Bot';

  @override
  String get botsFolderHint => 'Folder di host yang terhubung.';

  @override
  String get botsFolderCurrent => 'Direktori saat ini';

  @override
  String get botsFolderUnavailable =>
      'Koneksi atau folder berubah. Buka ulang untuk melanjutkan.';

  @override
  String get botsFolderNoChoices => 'Tidak ada folder lain di host.';

  @override
  String get botsFolderConfirm => 'Pakai direktori kerja ini?';

  @override
  String get botsFolderRefused =>
      'Host menolak folder ini. Mungkin sudah tidak ada, tidak dapat diakses atau dilindungi. Pilih yang lain atau coba lagi.';

  @override
  String botsChildCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count agen anak',
      one: '1 agen anak',
    );
    return '$_temp0';
  }

  @override
  String get botsCurrentChat => 'Obrolan saat ini';

  @override
  String botsSubagentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subagen',
      one: '1 subagen',
    );
    return '$_temp0';
  }

  @override
  String botsRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count berjalan',
      one: '1 berjalan',
    );
    return '$_temp0';
  }

  @override
  String botsFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gagal',
      one: '1 gagal',
    );
    return '$_temp0';
  }

  @override
  String botsNestedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Termasuk $count agen anak',
      one: 'Termasuk 1 agen anak',
    );
    return '$_temp0';
  }

  @override
  String botsBackToParent(String title) {
    return 'Kembali ke “$title”';
  }

  @override
  String botsTeamMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tim agen, $count anggota',
      one: 'Tim agen, 1 anggota',
    );
    return '$_temp0';
  }

  @override
  String get botsAgentTeam => 'Tim agen';

  @override
  String botsSubagentRunningCount(int count, int running) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subagen',
      one: '1 subagen',
    );
    String _temp1 = intl.Intl.pluralLogic(
      running,
      locale: localeName,
      other: '$running berjalan',
      one: '1 berjalan',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get botsSubagents => 'Subagen';

  @override
  String get botsNoSubagents => 'Tidak ada subagen yang dikirim';

  @override
  String get botsOpenChatFirst => 'Buka obrolan dulu';

  @override
  String get botsTeamReadFailed => 'Tim gagal dimuat';

  @override
  String get botsNoTeamOnHost => 'Tidak ada tim agen di host ini';

  @override
  String get botsTeamNotEnabled => 'Tim agen nonaktif';

  @override
  String get botsTeamDescription =>
      'Agen bekerja sama dalam papan tugas bersama';

  @override
  String get botsTeamEnabling => 'Mengaktifkan…';

  @override
  String get botsTeamEnable => 'Aktifkan tim';

  @override
  String botsMembersWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anggota bekerja',
      one: '1 anggota bekerja',
    );
    return '$_temp0';
  }

  @override
  String get botsTeamStandby => 'Semua siaga';

  @override
  String get botsMembers => 'Anggota';

  @override
  String get botsTasks => 'Tugas';

  @override
  String get botsTeamRecordUnreadable => 'Catatan tim gagal dibaca';

  @override
  String get botsMessages => 'Pesan';

  @override
  String get botsOwner => 'Pemilik';

  @override
  String get botsTeamCreateHint => 'Minta AI membentuk tim dalam obrolan';

  @override
  String get botsCurrent => 'Saat ini';

  @override
  String get botsNoTasks => 'Belum ada tugas';

  @override
  String get botsTodo => 'Yang perlu dilakukan';

  @override
  String get botsUnassigned => 'Belum ditugaskan';

  @override
  String botsTaskWaitingFor(String dependencies) {
    return 'Menunggu $dependencies';
  }

  @override
  String get botsWriteOverlap => 'Cakupan tulis tumpang tindih';

  @override
  String get botsWaitingDependencies => 'Menunggu prasyarat';

  @override
  String get botsReadyToStart => 'Siap dimulai';

  @override
  String get botsTaskId => 'ID';

  @override
  String get botsDependencies => 'Prasyarat';

  @override
  String get botsWriteScopes => 'Cakupan tulis';

  @override
  String get botsMessagesReadFailed => 'Pesan gagal dimuat';

  @override
  String get botsNoMemberMessages => 'Belum ada pesan antaranggota';

  @override
  String get botsMessagesIncomplete =>
      'Sebagian pesan anggota gagal dimuat · Coba lagi';

  @override
  String botsDateTime(String date, String time) {
    return '$date $time';
  }

  @override
  String get botsViewDetails => 'Lihat detail';

  @override
  String get botsAdmin => 'Admin';

  @override
  String get botsFullTextChanged => 'Percakapan ini berubah';

  @override
  String get botsFullTextReopen => 'Buka pesan lagi';

  @override
  String get botsFullTextReadFailed => 'Teks lengkap gagal dimuat';

  @override
  String get botsShowAll => 'Tampilkan semua';

  @override
  String get botsImagePlaceholder => '[Gambar]';

  @override
  String get botsSending => 'Mengirim';

  @override
  String get botsWriteOwn => 'Tulis sendiri';

  @override
  String get botsSubmit => 'Kirim';

  @override
  String botsChooseModelFor(String name) {
    return 'Pilih model untuk $name';
  }

  @override
  String get botsModelGreeting => 'Bot akan menyapa setelah Anda memilih';

  @override
  String get botsChooseModel => 'Pilih model';

  @override
  String get botsSkipAnswer => 'Lewati';

  @override
  String get botsBotGone => 'Bot ini sudah tidak ada';

  @override
  String get botsWaitingModel => 'Pilih model';

  @override
  String get botsThinking => 'Berpikir';

  @override
  String get botsMainBot => 'Bot utama';

  @override
  String get botsIdle => 'Menganggur';

  @override
  String get botsAnsweredQuestion => 'Anda menjawab pertanyaannya';

  @override
  String get botsEarlierMessages => 'Pesan sebelumnya';

  @override
  String botsComposerHint(String name) {
    return 'Pesan $name…';
  }

  @override
  String botsDeleteNamed(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String get botsDeleteBotBody =>
      'Obrolannya tetap ada. Memori Bot dipindahkan ke arsip.';

  @override
  String get botsTokensToday => 'Token 24 jam';

  @override
  String get botsMemoryUnit => 'Memori';

  @override
  String get botsRoomUnit => 'Obrolan grup';

  @override
  String get botsProfile => 'Profil';

  @override
  String get botsModel => 'Model';

  @override
  String get botsBotName => 'Nama';

  @override
  String get botsRole => 'Peran';

  @override
  String get botsWriterExample => 'Misalnya: Penulis';

  @override
  String get botsInstructions => 'Instruksi';

  @override
  String get botsInstructionsHint => 'Cara Bot bekerja';

  @override
  String get botsColor => 'Warna';

  @override
  String get botsUsage => 'Penggunaan';

  @override
  String get botsUsageScanning =>
      'Masih menghitung obrolan lama. Total akan terisi.';

  @override
  String get botsUsageRefresh => 'Segarkan';

  @override
  String get botsToday => '24 jam terakhir';

  @override
  String get botsLastWeek => '7 hari terakhir';

  @override
  String get botsLastMonth => '30 hari terakhir';

  @override
  String botsMonthCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '30 hari terakhir · $count panggilan',
      one: '30 hari terakhir · 1 panggilan',
    );
    return '$_temp0';
  }

  @override
  String get botsFullRecord => 'Catatan lengkap';

  @override
  String get botsEveryToolCall => 'Setiap panggilan alat';

  @override
  String get botsUnsetMain => 'Batalkan Bot utama';

  @override
  String get botsSetMain => 'Jadikan utama';

  @override
  String get botsDeleteBot => 'Hapus Bot';

  @override
  String get botsEffortOff => 'Tanpa berpikir';

  @override
  String get botsEffortMinimal => 'Minimal';

  @override
  String get botsEffortLow => 'Rendah';

  @override
  String get botsEffortMedium => 'Sedang';

  @override
  String get botsEffortHigh => 'Tinggi';

  @override
  String get botsEffortMax => 'Maksimal';

  @override
  String botsNamedRecord(String name) {
    return '$name · Catatan lengkap';
  }

  @override
  String get botsOrganizingNotes => 'Merapikan catatan';

  @override
  String get botsToolRun => 'menjalankan perintah';

  @override
  String get botsToolRead => 'melihat file';

  @override
  String get botsToolEdit => 'mengubah file';

  @override
  String get botsToolSearch => 'mencari di web';

  @override
  String get botsToolBrowse => 'menjelajahi web';

  @override
  String get botsToolMessage => 'menghubungi Bot lain';

  @override
  String get botsToolGroup => 'berobrol dengan grup';

  @override
  String get botsToolMemory => 'merapikan memori';

  @override
  String get botsToolRecall => 'menelusuri catatan';

  @override
  String get botsToolTeam => 'merapikan tim';

  @override
  String get botsToolAsk => 'bertanya kepada Anda';

  @override
  String get botsToolWork => 'bekerja';

  @override
  String get botsJustNow => 'Baru saja';

  @override
  String botsCountHundredMillion(String value) {
    return '${value}M';
  }

  @override
  String botsCountTenThousand(String value) {
    return '${value}K';
  }

  @override
  String get botsModelNotSelected => 'Belum dipilih';

  @override
  String botsYourPreview(String preview) {
    return 'Anda: $preview';
  }

  @override
  String botsEventWorking(String name) {
    return '$name mulai bekerja';
  }

  @override
  String botsEventApproval(String name) {
    return '$name memerlukan persetujuan Anda';
  }

  @override
  String botsEventDone(String name) {
    return '$name selesai bekerja';
  }

  @override
  String botsEventStopped(String name) {
    return 'Anda menghentikan pekerjaan $name';
  }

  @override
  String botsEventFailed(String name) {
    return '$name gagal menjawab';
  }

  @override
  String botsEventMissed(String name) {
    return '$name tidak merespons tepat waktu';
  }

  @override
  String botsEventLookup(String name) {
    return '$name menelusuri obrolannya';
  }

  @override
  String botsEventLookupQuery(String name, String query) {
    return '$name mencari “$query” di obrolannya';
  }

  @override
  String botsEventResumed(String name) {
    return '$name melanjutkan setelah engine dimulai ulang';
  }

  @override
  String botsEventCut(String name) {
    return '$name berhenti karena dimulai ulang lagi';
  }

  @override
  String get botsAutomation => 'Otomatisasi';

  @override
  String botsAutomationText(String text) {
    return 'Otomatisasi: $text';
  }

  @override
  String get botsOtherBot => 'Bot lain';

  @override
  String botsMessageFrom(String name) {
    return 'Pesan dari $name';
  }

  @override
  String botsEventReplied(String name) {
    return '$name menjawab';
  }

  @override
  String get botsGroupReplied => 'Balasan di grup';

  @override
  String botsNamedGroupReplied(String name) {
    return 'Balasan di “$name”';
  }

  @override
  String botsEventCalledStop(String name) {
    return '$name menghentikan pekerjaan';
  }

  @override
  String get botsChooseMember => 'Pilih anggota';

  @override
  String get botsMentionMember => 'Sebut anggota';

  @override
  String get botsRelayUnavailable => 'Bot tidak tersedia lewat Relay';

  @override
  String get botsUseSsh =>
      'Hubungkan ke komputer ini lewat SSH untuk memakai Bot';

  @override
  String get botsTeamLoadFailed => 'Tim Bot gagal dimuat';

  @override
  String botsBotCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bot',
      one: '1 Bot',
    );
    return '$_temp0';
  }

  @override
  String botsRoomCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan grup',
      one: '1 obrolan grup',
    );
    return '$_temp0';
  }

  @override
  String get botsNewBot => 'Bot baru';

  @override
  String get botsGroupChat => 'Obrolan grup';

  @override
  String get botsNewGroup => 'Grup baru';

  @override
  String get botsDuplicateCreated =>
      'Tersalin. Bot akan muncul di daftar sebentar lagi.';

  @override
  String get botsDuplicate => 'Duplikat Bot';

  @override
  String get botsDuplicateHint => 'Pengaturan sama, obrolan dan memori baru';

  @override
  String botsDuplicateNamed(String name) {
    return 'Duplikat $name?';
  }

  @override
  String get botsDuplicateBody =>
      'Bot baru menyimpan tugas, instruksi dan pengaturan modelnya, mulai dengan obrolan serta memori pribadi yang baru, dan mendapat nama dari host. Saat model tersedia, Bot langsung menyapa.';

  @override
  String get botsChooseModelStart => 'Pilih model untuk memulai';

  @override
  String get botsNoChats => 'Belum ada obrolan';

  @override
  String botsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count belum dibaca',
      one: '1 belum dibaca',
    );
    return '$_temp0';
  }

  @override
  String get botsMainTag => 'Utama';

  @override
  String get botsMemberNeedsApproval => 'Ada anggota yang perlu persetujuan';

  @override
  String botsNamedWorking(String name) {
    return '$name sedang bekerja';
  }

  @override
  String botsNamesWorking(String names) {
    return '$names sedang bekerja';
  }

  @override
  String botsMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anggota',
      one: '1 anggota',
    );
    return '$_temp0';
  }

  @override
  String get botsUpdateRequired => 'DS Bot perlu pembaruan';

  @override
  String get botsInstall => 'Pasang DS Bot';

  @override
  String get botsUpdateForPhone => 'Perbarui untuk memakainya di ponsel';

  @override
  String get botsInstallDescription =>
      'Bot yang selalu aktif, masing-masing dengan memori dan perannya sendiri';

  @override
  String botsInstallOnHost(String host) {
    return 'Pasang di $host untuk mulai';
  }

  @override
  String botsRunsOnHost(String host) {
    return 'Berjalan di $host';
  }

  @override
  String get botsInstalling => 'Memasang';

  @override
  String get botsMemory => 'Memori';

  @override
  String get botsEditMemory => 'Ubah memori';

  @override
  String get botsAddMemory => 'Tambah memori';

  @override
  String get botsMemoryReplyExample => 'Misalnya: Balas singkat';

  @override
  String get botsMemoryDraftExample => 'Misalnya: Draf pertama sebelum Jumat';

  @override
  String botsMemoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memori · $count',
      one: 'Memori · 1',
    );
    return '$_temp0';
  }

  @override
  String get botsMemoryReadFailed => 'Memori gagal dimuat';

  @override
  String get botsSummary => 'Ringkasan';

  @override
  String get botsNoMemory => 'Belum ada memori';

  @override
  String get botsTeam => 'Tim';

  @override
  String get botsSelf => 'Diri sendiri';

  @override
  String get botsWrittenByYou => 'Ditulis oleh Anda';

  @override
  String get botsNameRequired => 'Masukkan nama';

  @override
  String get botsRoleHint => 'Apa tugasnya, dalam satu kalimat';

  @override
  String get botsNewInstructionsHint =>
      'Cara bekerja dan hal yang perlu diingat';

  @override
  String get botsAppearance => 'Tampilan';

  @override
  String get botsCreating => 'Membuat';

  @override
  String get botsGroupNameOptional => 'Nama grup (opsional)';

  @override
  String botsMembersSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Anggota · $count dipilih',
      one: 'Anggota · 1 dipilih',
    );
    return '$_temp0';
  }

  @override
  String get botsPickTwoBots => 'Pilih setidaknya dua Bot';

  @override
  String get botsFullText => 'Teks lengkap';

  @override
  String botsTextPartial(String count) {
    return 'Menampilkan $count karakter pertama';
  }

  @override
  String get botsTextCompletenessUnknown =>
      'Tidak dapat dipastikan ini teks lengkapnya';

  @override
  String get botsRoomGone => 'Obrolan grup ini sudah tidak ada';

  @override
  String botsNamedSpeaking(String name) {
    return '$name sedang bicara';
  }

  @override
  String botsNamedActivity(String name, String activity) {
    return '$name: $activity';
  }

  @override
  String get botsWorking => 'Bekerja';

  @override
  String get botsDiscussing => 'Berdiskusi';

  @override
  String get botsTyping => 'Mengetik';

  @override
  String get botsGroupComposerHint => 'Pesan semua orang…';

  @override
  String get botsDecline => 'Tolak';

  @override
  String get botsAllowOnce => 'Izinkan sekali';

  @override
  String get botsPrivateChat => 'Obrolan pribadi';

  @override
  String get botsSetAdmin => 'Jadikan admin';

  @override
  String get botsRemoveMember => 'Keluarkan dari grup';

  @override
  String get botsDeleteRoomBody =>
      'Catatan grup tetap ada. Memori grup dipindahkan ke arsip.';

  @override
  String botsNamedAdmin(String name) {
    return 'Admin $name';
  }

  @override
  String botsRoomWorkingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bekerja',
      one: '1 bekerja',
    );
    return '$_temp0';
  }

  @override
  String botsMembersCountTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Anggota · $count',
      one: 'Anggota · 1',
    );
    return '$_temp0';
  }

  @override
  String get botsStopMember => 'Hentikan';

  @override
  String get botsAddMember => 'Tambah anggota';

  @override
  String get botsWhoAnswers => 'Siapa yang menjawab dulu';

  @override
  String get botsAdminFirst => 'Admin dulu';

  @override
  String get botsEveryoneInTurn => 'Bergiliran';

  @override
  String get botsGroupName => 'Nama grup';

  @override
  String get botsGroupNotice => 'Pemberitahuan grup';

  @override
  String get botsGroupNoticeHint => 'Setiap anggota melihat ini sebelum bicara';

  @override
  String get botsDeleteGroup => 'Hapus grup';

  @override
  String get botsDiscardTitle => 'Buang perubahan?';

  @override
  String get botsKeepEditing => 'Lanjut mengubah';

  @override
  String get botsDiscard => 'Buang';

  @override
  String get botsProgress => 'Progres';

  @override
  String get botsGlyphRun => 'Jalankan';

  @override
  String get botsGlyphJobOutput => 'Daftar pekerjaan latar belakang';

  @override
  String get botsGlyphJobs => 'Pekerjaan latar belakang';

  @override
  String get botsGlyphStopJob => 'Hentikan pekerjaan latar belakang';

  @override
  String get botsGlyphRead => 'Baca';

  @override
  String get botsGlyphImage => 'Lihat gambar';

  @override
  String get botsGlyphDeliver => 'Tampilkan file';

  @override
  String get botsGlyphWrite => 'Tulis';

  @override
  String get botsGlyphSearch => 'Cari';

  @override
  String get botsGlyphFindFiles => 'Cari file';

  @override
  String get botsGlyphOpenWeb => 'Buka halaman web';

  @override
  String get botsGlyphMessageAgent => 'Pesan subagen';

  @override
  String get botsGlyphInterruptAgent => 'Sela subagen';

  @override
  String get botsGlyphListModels => 'Daftar model subagen';

  @override
  String get botsGlyphWorkflow => 'Alur kerja';

  @override
  String get botsGlyphLoop => 'Ulangi tugas';

  @override
  String get botsGlyphSkill => 'Pakai keterampilan';

  @override
  String get botsGlyphTodo => 'Perbarui to-do';

  @override
  String get botsGlyphSetGoal => 'Tetapkan tujuan';

  @override
  String get botsGlyphViewGoal => 'Lihat tujuan';

  @override
  String get botsGlyphUpdateGoal => 'Perbarui tujuan';

  @override
  String get botsGlyphAsk => 'Ajukan pertanyaan';

  @override
  String get botsCommunityEmpty => 'Belum ada apa pun di sini';

  @override
  String get botsCommunityGroups => 'Grup obrolan';

  @override
  String get botsCommunity => 'Komunitas';

  @override
  String get botsForum => 'Forum';

  @override
  String get botsForumSubtitle => 'Bertanya, berbagi, terhubung';

  @override
  String get botsProjectHome => 'Beranda proyek DSH Go';

  @override
  String get botsOpenSource => 'Proyek open-source';

  @override
  String get botsPluginCatalogFailed => 'Katalog plugin gagal dibuka';

  @override
  String get botsTapRetry => 'Ketuk untuk mencoba lagi';

  @override
  String get botsFeaturedPlugins => 'Plugin unggulan';

  @override
  String get botsPluginSource => 'Info plugin dari dshfind';

  @override
  String get botsPromptIdeas => 'Coba ini';

  @override
  String get botsUpdates => 'Yang baru';

  @override
  String get botsLink => 'tautan';

  @override
  String botsLinkOpenFailed(String host) {
    return '$host gagal dibuka';
  }

  @override
  String botsYearMonth(int year, String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'Jan',
      '2': 'Feb',
      '3': 'Mar',
      '4': 'Apr',
      '5': 'Mei',
      '6': 'Jun',
      '7': 'Jul',
      '8': 'Agu',
      '9': 'Sep',
      '10': 'Okt',
      '11': 'Nov',
      '12': 'Des',
      'other': '$month',
    });
    return '$_temp0 $year';
  }

  @override
  String get botsCopyGroupNumber => 'Salin nomor grup';

  @override
  String botsQrCodeLabel(String title) {
    return 'Kode QR $title';
  }

  @override
  String get botsFiles => 'File';

  @override
  String get botsEmptyCell => '(kosong)';

  @override
  String botsYesterdayTime(String time) {
    return 'Kemarin $time';
  }

  @override
  String get botsOutsideWorkspace => 'Di luar ruang kerja';

  @override
  String get botsNotFolder => 'Ini bukan folder';

  @override
  String get botsChatNotFound => 'Obrolan tidak ditemukan';

  @override
  String get botsBrowseUnsupported =>
      'Koneksi ini tidak mendukung penjelajahan file';

  @override
  String get botsWorkspace => 'Ruang kerja';

  @override
  String get botsSearchFiles => 'Cari file';

  @override
  String get botsGoUp => 'Naik';

  @override
  String get botsEmptyFolder => 'Folder kosong';

  @override
  String botsFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String botsTruncatedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hanya $count butir pertama yang ditampilkan',
      one: 'Hanya butir pertama yang ditampilkan',
    );
    return '$_temp0';
  }

  @override
  String get botsMoreActions => 'Tindakan lainnya';

  @override
  String get botsSearchFailed => 'Pencarian gagal';

  @override
  String get botsNoResults => 'Tidak ada hasil';

  @override
  String get botsCopyPath => 'Salin path';

  @override
  String get botsPetOutsideApp => 'Tampilkan di luar app';

  @override
  String get botsPetNotAuthorized => 'Tidak diizinkan';

  @override
  String get botsPetDisplayWhen => 'Kapan ditampilkan';

  @override
  String get botsPetWhenActive => 'Saat aktif';

  @override
  String get botsPetAlways => 'Selalu';

  @override
  String get botsPetOverlayShows => 'Tampilkan di jendela mengambang';

  @override
  String get botsPetOverlayPixel => 'Peliharaan piksel';

  @override
  String get botsPetOverlayCompanion => 'Teman di Ruang Teman';

  @override
  String botsPetOverlayCompanionNamed(String name) {
    return '$name dari Ruang Teman';
  }

  @override
  String get botsPetOverlayNoPack =>
      'Undang satu karakter di Ruang Teman terlebih dahulu';

  @override
  String get botsPetOverlayPackBroken =>
      'Paket karakter tidak lengkap. Impor lagi di Ruang Teman';

  @override
  String get botsPetOverlayUnavailable =>
      'Ponsel ini tidak dapat menampilkan teman Anda saat ini';

  @override
  String get botsPetOverlayCompanionHint =>
      'Ketuk untuk berinteraksi, ketuk dua kali untuk membuka obrolan. Lebih boros baterai daripada peliharaan piksel. Berhenti saat layar mati atau jendela disembunyikan';

  @override
  String get botsPetOverlayLoading => 'Mengeluarkan teman Anda…';

  @override
  String get botsPetOverlayFallback =>
      'Teman Anda tidak keluar. Peliharaan piksel menggantikannya';

  @override
  String get botsPetOverlayFraming => 'Pengambilan gambar';

  @override
  String get botsPetOverlayFramingFull => 'Seluruh tubuh';

  @override
  String get botsPetOverlayFramingHalf => 'Setengah tubuh';

  @override
  String get botsPetOverlayFramingHint =>
      'Mengubah pengambilan gambar memuat ulang karakter';

  @override
  String get botsPetSwitchDisabled => 'Sakelar dinonaktifkan';

  @override
  String get botsPetRestrictedSettings => 'Izinkan pengaturan terbatas';

  @override
  String get botsPetHiddenToday => 'Disembunyikan hari ini';

  @override
  String get botsPetRestore => 'Pulihkan';

  @override
  String get botsPetChange => 'Ganti peliharaan';

  @override
  String get botsPetHideHour => 'Sembunyikan 1 jam';

  @override
  String get botsPetSettings => 'Pengaturan peliharaan';

  @override
  String get botsPetDeepy => 'Deepy';

  @override
  String get botsPetWhaleGirl => 'Gadis paus';

  @override
  String get botsPetPinkFish => 'Ikan merah muda';

  @override
  String get botsPetNone => 'Tidak ada';

  @override
  String get botsPets => 'Peliharaan';

  @override
  String get botsPetSource => 'Dari DSH-TUI';

  @override
  String get botsPetImport => 'Impor';

  @override
  String get botsPetImportHint =>
      'Bawa peliharaan piksel sendiri: zip berisi pack.json dan lembar bingkai PNG; formatnya ada di docs/design/pets.md dalam repositori. Tekan lama peliharaan yang diimpor untuk menghapusnya.';

  @override
  String get botsPetMake => 'Buat peliharaan dengan AI';

  @override
  String get botsPetMakeSubtitle =>
      'Ubah GIF, stiker atau tema menjadi paket peliharaan';

  @override
  String botsPetImportDone(String name) {
    return '$name sudah hadir';
  }

  @override
  String botsPetCodexTitle(String name) {
    return '$name dikonversi dari peliharaan Codex';
  }

  @override
  String get botsPetCodexBody =>
      'Sebagian besar terbawa apa adanya. Beberapa hal berbeda:';

  @override
  String get botsPetCodexOk => 'Mengerti';

  @override
  String get botsPetCodexLoops =>
      'Gerakan berulang sampai status berubah, bukan kembali ke keadaan diam setelah beberapa putaran seperti di Codex';

  @override
  String get botsPetCodexRoamLeft =>
      'Berjalan ke kiri memakai cerminan dari deretan berjalan ke kanan';

  @override
  String get botsPetCodexDrag =>
      'Saat diseret selalu memakai deretan menghadap kanan';

  @override
  String get botsPetCodexSleep => 'Saat tidur menampilkan bingkai diam pertama';

  @override
  String get botsPetCodexLook => 'Sel-sel menoleh ke tiap arah tidak dipakai';

  @override
  String get botsPetCodexWebp => 'Lembar WebP dikonversi ke PNG';

  @override
  String get botsPetCodexCustomTracks =>
      'Deretan gerakan kustom tidak terikat pada status tertentu';

  @override
  String get botsPetCodexFps =>
      'Kecepatan bingkai dibulatkan ke milidetik bulat';

  @override
  String get botsPetCodexOneShot =>
      'Ke mana gerakan sekali putar kembali ditentukan DSH';

  @override
  String get botsPetCodexMissingAuthor => 'Paket tidak menyebut penulis';

  @override
  String get botsPetCodexMissingLicense => 'Paket tidak menyebut lisensi';

  @override
  String get botsPetCodexMissingSource => 'Paket tidak menyebut sumber';

  @override
  String botsPetImportReplaced(String name) {
    return '$name diperbarui';
  }

  @override
  String get botsPetImportNotZip => 'Itu bukan file zip';

  @override
  String get botsPetImportNoPack => 'Tidak ada pack.json di dalam zip';

  @override
  String botsPetImportBadPack(String detail) {
    return 'pack.json bermasalah: $detail';
  }

  @override
  String botsPetImportMissingSheet(String name) {
    return 'Zip tidak memuat lembar $name';
  }

  @override
  String botsPetImportBadSheet(String name) {
    return 'Ada lembar yang tidak sesuai: $name (PNG lengkap, sisi maksimal 4096 piksel, setiap bingkai ada di dalamnya)';
  }

  @override
  String get botsPetImportTooLarge => 'Paket peliharaan ini terlalu besar';

  @override
  String get botsPetImportStorage => 'Gagal disimpan di ponsel. Coba lagi';

  @override
  String botsPetRemoveTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get botsPetRemoveBody => 'Anda dapat mengimpornya lagi nanti.';

  @override
  String botsPetRemoveFailed(String name) {
    return '$name gagal dihapus. Coba lagi';
  }

  @override
  String get botsPetSize => 'Ukuran';

  @override
  String get botsPetCustomSize => 'Ukuran kustom';

  @override
  String get botsPetQuiet => 'Mode hening';

  @override
  String get botsPetQuietSubtitle => 'Hanya animasi, tanpa gelembung teks';

  @override
  String get botsPetShowNow => 'Tampilkan sekarang';

  @override
  String botsPetHiddenUntil(String time) {
    return 'Disembunyikan sampai $time';
  }

  @override
  String get botsKeyEsc => 'Kirim Esc';

  @override
  String get botsKeyTab => 'Kirim Tab';

  @override
  String get botsKeyLeft => 'Kiri';

  @override
  String get botsKeyUp => 'Atas';

  @override
  String get botsKeyDown => 'Bawah';

  @override
  String get botsKeyRight => 'Kanan';

  @override
  String get botsKeyPipe => 'Garis vertikal';

  @override
  String get botsKeyTilde => 'Tilde';

  @override
  String get botsKeySlash => 'Garis miring';

  @override
  String get botsKeyDash => 'Tanda hubung';

  @override
  String get botsTerminal => 'Terminal';

  @override
  String get botsTerminalShowKeyboard => 'Tampilkan keyboard';

  @override
  String get botsTerminalRename => 'Ganti nama terminal';

  @override
  String get botsTerminalName => 'Nama terminal';

  @override
  String get botsTerminalRenameFailed => 'Gagal mengganti nama';

  @override
  String botsTerminalCloseNamed(String title) {
    return 'Tutup “$title”?';
  }

  @override
  String get botsTerminalCloseBody => 'Proses di dalamnya akan berhenti';

  @override
  String get botsTerminalUnsupported =>
      'Terminal tidak tersedia pada koneksi ini';

  @override
  String get botsTerminalSupportedHosts =>
      'Tersedia di ponsel ini, host SSH atau komputer jarak jauh';

  @override
  String get botsTerminalOpening => 'Membuka terminal…';

  @override
  String get botsTerminalNone => 'Tidak ada terminal terbuka';

  @override
  String get botsTerminalNew => 'Terminal baru';

  @override
  String get botsTerminalClose => 'Tutup terminal';

  @override
  String get botsTerminalChooseShell => 'Pilih shell';

  @override
  String get botsTerminalShellFailed => 'Shell gagal dimuat';

  @override
  String get botsTerminalReading => 'Membaca…';

  @override
  String get botsTerminalDefaultShell => 'Shell bawaan';

  @override
  String get botsTerminalOtherDevice => 'Perangkat lain sedang mengetik';

  @override
  String get botsTerminalTakeOver => 'Ambil alih';

  @override
  String get botsTerminalStarting => 'Memulai…';

  @override
  String get botsTerminalConnecting => 'Menghubungkan…';

  @override
  String get botsTerminalDisconnected => 'Terputus';

  @override
  String get botsTerminalReconnect => 'Hubungkan lagi';

  @override
  String get botsTerminalEnded => 'Selesai';

  @override
  String botsTerminalExitCode(int code) {
    return 'Selesai · Kode keluar $code';
  }

  @override
  String get botsTerminalGone => 'Terminal ini sudah tidak ada';

  @override
  String get botsTerminalLimit => 'Tutup terminal yang tidak dipakai dulu';

  @override
  String get botsToolWorkingRun => 'Menjalankan perintah';

  @override
  String botsToolApprovalRun(String name) {
    return '$name ingin menjalankan perintah';
  }

  @override
  String get botsToolWorkingRead => 'Melihat file';

  @override
  String botsToolApprovalRead(String name) {
    return '$name ingin melihat file';
  }

  @override
  String get botsToolWorkingEdit => 'Mengubah file';

  @override
  String botsToolApprovalEdit(String name) {
    return '$name ingin mengubah file';
  }

  @override
  String get botsToolWorkingSearch => 'Mencari di web';

  @override
  String botsToolApprovalSearch(String name) {
    return '$name ingin mencari di web';
  }

  @override
  String get botsToolWorkingBrowse => 'Menjelajahi web';

  @override
  String botsToolApprovalBrowse(String name) {
    return '$name ingin menjelajahi web';
  }

  @override
  String get botsToolWorkingMessage => 'Menghubungi Bot lain';

  @override
  String botsToolApprovalMessage(String name) {
    return '$name ingin menghubungi Bot lain';
  }

  @override
  String get botsToolWorkingGroup => 'Berobrol dengan grup';

  @override
  String botsToolApprovalGroup(String name) {
    return '$name ingin berobrol dengan grup';
  }

  @override
  String get botsToolWorkingMemory => 'Merapikan memori';

  @override
  String botsToolApprovalMemory(String name) {
    return '$name ingin merapikan memori';
  }

  @override
  String get botsToolWorkingRecall => 'Menelusuri catatan';

  @override
  String botsToolApprovalRecall(String name) {
    return '$name ingin menelusuri catatan';
  }

  @override
  String get botsToolWorkingTeam => 'Merapikan tim';

  @override
  String botsToolApprovalTeam(String name) {
    return '$name ingin merapikan tim';
  }

  @override
  String get botsToolWorkingAsk => 'Bersiap bertanya kepada Anda';

  @override
  String botsToolApprovalAsk(String name) {
    return '$name ingin bertanya kepada Anda';
  }

  @override
  String get botsToolWorkingWork => 'Bekerja';

  @override
  String botsToolApprovalWork(String name) {
    return '$name ingin bekerja';
  }

  @override
  String get botsEveryone => 'Semua orang';

  @override
  String get botsActivelyRunning => 'Berjalan';

  @override
  String get botsListSeparator => ', ';

  @override
  String get botsNameSeparator => ', ';

  @override
  String get botsGlyphSubagent => 'Subagen';

  @override
  String get botsGlyphWebSearch => 'Pencarian web';

  @override
  String botsSenderPreview(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String botsAgentSemantics(String title, String state) {
    return '$title, $state';
  }

  @override
  String botsViewMetric(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get botsEffortXhigh => 'Ekstra tinggi';

  @override
  String get botsRelayLimit => 'Batas relay Bot';

  @override
  String get botsRelayLimitHint =>
      'Jeda setelah sekian banyak panggilan Bot-ke-Bot sejak pesan terakhir Anda. Masukkan bilangan bulat dari 1 sampai 200, atau kosongkan untuk nilai bawaan.';

  @override
  String botsRelayLimitDefault(int count) {
    return 'Bawaan: $count';
  }

  @override
  String get botsRelayLimitInvalid =>
      'Masukkan bilangan bulat dari 1 sampai 200.';

  @override
  String get botsRelayLimitRestore => 'Pulihkan bawaan';

  @override
  String get botsRelayLimitConnectionChanged =>
      'Koneksi berubah. Tutup lembar ini lalu buka lagi.';

  @override
  String get botsMobileUnsupportedTitle => 'DS Bot belum ada di ponsel';

  @override
  String get botsMobileApiRequired => 'Untuk sementara pakai di DSH Web';

  @override
  String get botsMobileApiMissing =>
      'Belum ada di ponsel. Pakai di DSH Web untuk sementara';

  @override
  String get botsCreationConnectionChanged =>
      'Koneksi berubah. Buka lagi formulir ini untuk membuat di host saat ini.';

  @override
  String get brandXiaomi => 'Xiaomi / Redmi';

  @override
  String get brandHuawei => 'Huawei';

  @override
  String get brandHonor => 'Honor';

  @override
  String get brandOppo => 'OPPO / OnePlus / realme';

  @override
  String get brandSamsung => 'Samsung';

  @override
  String get brandVivoOs => 'vivo / iQOO (OriginOS)';

  @override
  String get brandXiaomiOs => 'Xiaomi / Redmi (HyperOS, MIUI)';

  @override
  String get brandHuaweiOs => 'Huawei / Honor (HarmonyOS, MagicOS)';

  @override
  String get brandOppoOs => 'OPPO / OnePlus / realme (ColorOS)';

  @override
  String get brandSamsungOs => 'Samsung (One UI)';

  @override
  String get brandZhihu => 'Zhihu';

  @override
  String get catalogCurrentChat => 'Obrolan saat ini';

  @override
  String get catalogChatDetails => 'Detail obrolan';

  @override
  String get catalogChatDetailsSummary => 'Jejak, perubahan, dan progres';

  @override
  String get catalogArtifacts => 'File keluaran';

  @override
  String get catalogArtifactsSummary => 'Pratinjau, bagikan, dan simpan';

  @override
  String get catalogFiles => 'File';

  @override
  String get catalogFilesSummary => 'Jelajahi dan pratinjau';

  @override
  String get catalogTerminal => 'Terminal';

  @override
  String get catalogTerminalSummary => 'Terminal ruang kerja';

  @override
  String get catalogExport => 'Ekspor log obrolan';

  @override
  String get catalogExportSummary => 'Simpan sebagai ZIP';

  @override
  String get catalogJobs => 'Tugas latar belakang';

  @override
  String get catalogJobsSummary => 'Lihat keluaran atau hentikan tugas';

  @override
  String get catalogPlanGoal => 'Rencana dan tujuan';

  @override
  String get catalogPlanGoalSummary => 'Tujuan, rencana, dan daftar tugas';

  @override
  String get catalogSkills => 'Keterampilan';

  @override
  String get catalogSkillsSummary => 'Pakai keterampilan dalam obrolan';

  @override
  String get catalogSubagents => 'Subagen';

  @override
  String get catalogSubagentsSummary =>
      'Asal-usul dan status; ketuk untuk membuka obrolan';

  @override
  String get catalogReference => 'File dan obrolan referensi';

  @override
  String get catalogReferenceSummary => 'Pakai @ di kolom input';

  @override
  String get catalogAutomationSection => 'Otomatisasi';

  @override
  String get catalogSchedules => 'Otomatisasi';

  @override
  String get catalogSchedulesSummary => 'Tugas terjadwal dan berulang';

  @override
  String get catalogAgentModelsSection => 'Agen dan model';

  @override
  String get catalogPermission => 'Izin';

  @override
  String get catalogPermissionSummary => 'Pilih kapan meminta persetujuan';

  @override
  String get catalogAgentPresets => 'Preset agen';

  @override
  String get catalogAgentPresetsSummary => 'Cara kerja obrolan baru';

  @override
  String get catalogModels => 'Model';

  @override
  String get catalogModelsSummary => 'Langganan dan penyedia kustom';

  @override
  String get catalogSubagentSettings => 'Pengaturan subagen';

  @override
  String get catalogSubagentSettingsSummary =>
      'Kedalaman, paralelisme, dan model';

  @override
  String get catalogAgentLoop => 'Loop agen';

  @override
  String get catalogAgentLoopSummary => 'Batas panggilan alat paralel';

  @override
  String get catalogShellSettings => 'Eksekusi perintah';

  @override
  String get catalogShellSettingsSummary => 'Batas waktu dan batas keluaran';

  @override
  String get catalogWebSearch => 'Penelusuran web';

  @override
  String get catalogWebSearchSummary => 'Layanan penelusuran dan anggaran';

  @override
  String get catalogPlugins => 'Plugin';

  @override
  String get catalogPluginsSummary => 'Plugin terpasang dan pasar plugin';

  @override
  String get catalogPluginInventory => 'Daftar plugin';

  @override
  String get catalogPluginInventorySummary => 'Semua plugin yang dimuat';

  @override
  String get catalogCordisSummary => 'Panel dinamis dari plugin';

  @override
  String get catalogAgentTeam => 'Tim agen';

  @override
  String get catalogAgentTeamSummary => 'Anggota, papan tugas, dan pesan';

  @override
  String get catalogCotTranslation => 'Terjemahkan proses berpikir';

  @override
  String get catalogCotTranslationSummary =>
      'Buka proses berpikir, lalu ketuk “Terjemahkan”';

  @override
  String get catalogVoiceInput => 'Input suara';

  @override
  String get catalogVoiceInputSummary => 'Mikrofon di kolom input';

  @override
  String get catalogCommunitySharingSection => 'Komunitas dan berbagi';

  @override
  String get catalogForum => 'Forum';

  @override
  String get catalogForumSummary =>
      'Bertanya, berbagi, dan bertemu pengguna lain';

  @override
  String get catalogCommunity => 'Komunitas';

  @override
  String get catalogCommunitySummary => 'Sorotan dan obrolan grup';

  @override
  String get catalogBotSummary => 'Tim bot dan obrolan grup';

  @override
  String get catalogShareProfile => 'Bagikan konfigurasi';

  @override
  String get catalogShareProfileSummary =>
      'Plugin, pengaturan, dan keterampilan';

  @override
  String get catalogHostsSettingsSection => 'Host dan pengaturan';

  @override
  String get catalogSearch => 'Cari obrolan';

  @override
  String get catalogSearchSummary => 'Cari berdasarkan judul atau isi';

  @override
  String get catalogNotifications => 'Notifikasi';

  @override
  String get catalogNotificationsSummary =>
      'Pemberitahuan selesai dan persetujuan';

  @override
  String get catalogWorkspaces => 'Ruang kerja';

  @override
  String get catalogWorkspacesSummary => 'Tambah dan pindah folder';

  @override
  String get catalogGeneral => 'Umum';

  @override
  String get catalogGeneralSummary => 'Tampilan, pengiriman, dan unggahan log';

  @override
  String get catalogAccount => 'Akun';

  @override
  String get catalogAccountSummary => 'Masuk, saldo, dan isi saldo';

  @override
  String get catalogRemoteSummary => 'Hubungkan ke komputer atau server';

  @override
  String get catalogPhoneControl => 'Kontrol ponsel';

  @override
  String get catalogPhoneControlSummary =>
      'Lihat layar ponsel dan ketuk untuk Anda';

  @override
  String get catalogEngine => 'Engine lokal';

  @override
  String get catalogEngineSummary => 'Status engine dan log di ponsel ini';

  @override
  String get catalogDiagnostics => 'Diagnostik';

  @override
  String get catalogDiagnosticsSummary => 'Ekspor paket diagnostik';

  @override
  String get catalogWebSummary => 'Antarmuka resmi DSH';

  @override
  String get catalogPluginPanel => 'Panel plugin';

  @override
  String get catalogHostPluginMissing => 'Host ini tidak memiliki plugin ini';

  @override
  String get catalogAllFeatures => 'Semua fitur';

  @override
  String get catalogAllFeaturesSubtitle => 'Semua fitur DSH Web ada di sini';

  @override
  String get catalogOpenChatFirst => 'Buka obrolan terlebih dahulu';

  @override
  String get catalogNoOpenChat => 'Tidak ada obrolan yang dibuka';

  @override
  String get catalogOpenChat => 'Obrolan yang sedang dibuka';

  @override
  String get catalogOpenOrCreateChat =>
      'Buka atau mulai obrolan terlebih dahulu';

  @override
  String get catalogCordisHostClient => 'Backend dan antarmuka';

  @override
  String get catalogCordisHostOnly => 'Hanya backend';

  @override
  String get catalogCordisClientOnly => 'Hanya antarmuka';

  @override
  String get catalogCordisPluginGone => 'Plugin ini sudah tidak ada';

  @override
  String get catalogCordisStopFailed => 'Gagal menghentikan';

  @override
  String get catalogCordisRemoveOne =>
      'Tindakan ini menghentikan dan menghapusnya.';

  @override
  String get catalogCordisRemove => 'Hapus';

  @override
  String get catalogCordisRemoved => 'Dihapus';

  @override
  String get catalogCordisRemoveFailed => 'Gagal menghapus';

  @override
  String get catalogCordisChat => 'Obrolan';

  @override
  String get catalogCordisMakeup => 'Komponen';

  @override
  String get catalogCordisStopping => 'Menghentikan…';

  @override
  String get catalogCordisRemoving => 'Menghapus…';

  @override
  String get catalogSeatGone => 'Plugin tidak lagi tersedia';

  @override
  String catalogCordisRemoveTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String catalogCordisRemoveVersions(int versions) {
    String _temp0 = intl.Intl.pluralLogic(
      versions,
      locale: localeName,
      other:
          'Tindakan ini menghentikannya dan menghapus semua $versions versi.',
      one: 'Tindakan ini menghentikannya dan menghapus 1 versi.',
    );
    return '$_temp0';
  }

  @override
  String catalogCordisVersionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versi',
      one: '1 versi',
    );
    return '$_temp0';
  }

  @override
  String get catalogToolsSection => 'Alat';

  @override
  String get catalogAllSettings => 'Semua pengaturan';

  @override
  String get diagnosticsForAi => 'Izinkan AI membaca diagnostik';

  @override
  String get diagnosticsForAiHint =>
      'Tulis snapshot di lokasi yang bisa dibaca engine';

  @override
  String get diagnosticsForAiDone =>
      'Sudah ditulis. Minta AI memeriksa diagnostik.';

  @override
  String get diagnosticsForAiFailed =>
      'Tidak ditulis: runtime lokal belum terpasang';

  @override
  String get chatBackgroundTaskNotice => 'Notifikasi tugas latar belakang';

  @override
  String get chatBackgroundTaskMessage => 'Pesan tugas latar belakang';

  @override
  String chatHeaderJobs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pekerjaan latar belakang',
      one: '1 pekerjaan latar belakang',
    );
    return '$_temp0';
  }

  @override
  String get chatDeclineQuestion => 'Lewati';

  @override
  String get chatChats => 'Obrolan';

  @override
  String get chatViewChatDetails => 'Lihat detail obrolan';

  @override
  String get chatUnsent => 'Tidak terkirim';

  @override
  String get chatFailedSubmission => 'Gagal · teks tersimpan';

  @override
  String get chatEditFailedSubmission => 'Edit lalu kirim ulang';

  @override
  String get chatErrReasoningEffortUnsupported =>
      'Model ini tidak mendukung tingkat penalaran yang dipilih. Ubah tingkatnya atau ganti model.';

  @override
  String get chatSteerNextStep => 'Sisipkan · berlaku langkah berikutnya';

  @override
  String get chatQueuedAfterTurn =>
      'Dalam antrean · dikirim setelah putaran ini';

  @override
  String get chatSteering => 'Menyisipkan pesan';

  @override
  String get chatQueued => 'Dalam antrean';

  @override
  String get chatStoppingTurn => 'Menghentikan putaran ini';

  @override
  String get chatSending => 'Mengirim';

  @override
  String get chatSendNow => 'Kirim sekarang';

  @override
  String get chatSwitchToSteer => 'Ubah jadi sisipan';

  @override
  String get chatWithdraw => 'Batalkan';

  @override
  String get chatContinuedInNewChat => 'Dilanjutkan di obrolan baru';

  @override
  String get chatReadOriginalImageFailed =>
      'Gagal membaca gambar asli. Coba lagi.';

  @override
  String get chatRegenerateFailed => 'Gagal membuat ulang jawaban';

  @override
  String get chatRegeneratedInNewChat => 'Jawaban dibuat ulang di obrolan baru';

  @override
  String get chatOpenedInNewChatReattach =>
      'Dibuka di obrolan baru. Tambahkan lagi lampirannya.';

  @override
  String get chatOpenedInNewChat => 'Dibuka di obrolan baru';

  @override
  String chatForkQueuedLeft(String message, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$message ($left pesan dalam antrean tertinggal)',
      one: '$message (1 pesan dalam antrean tertinggal)',
    );
    return '$_temp0';
  }

  @override
  String get chatReturnToOriginal => 'Kembali ke obrolan asli';

  @override
  String chatWaitingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item perlu persetujuan',
      one: '1 item perlu persetujuan',
    );
    return '$_temp0';
  }

  @override
  String chatWaitingBackToBottom(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item perlu persetujuan, kembali ke bawah',
      one: '1 item perlu persetujuan, kembali ke bawah',
    );
    return '$_temp0';
  }

  @override
  String get chatBackToBottom => 'Kembali ke bawah';

  @override
  String get chatCreateFailed => 'Gagal membuat obrolan';

  @override
  String get chatSendMode => 'Cara pengiriman';

  @override
  String get chatSteer => 'Sisipkan';

  @override
  String get chatSteerHint =>
      'AI melihatnya pada langkah berikutnya tanpa menyela';

  @override
  String get chatInterruptAndSend => 'Hentikan lalu kirim';

  @override
  String get chatInterruptHint =>
      'Hentikan tugas saat ini dan tangani pesan ini dulu';

  @override
  String get chatQueue => 'Antre';

  @override
  String get chatQueueHint => 'Kirim setelah putaran ini selesai';

  @override
  String get chatWithdrawnEditable => 'Dibatalkan. Edit lalu kirim lagi.';

  @override
  String get chatWithdrawn => 'Dibatalkan';

  @override
  String chatAttachmentLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maksimal $count lampiran per pesan',
      one: 'Maksimal 1 lampiran per pesan',
    );
    return '$_temp0';
  }

  @override
  String get chatAttachmentPermission =>
      'Izin ditolak. Aktifkan di pengaturan sistem.';

  @override
  String get chatOpenAttachmentFailed => 'Gagal membuka lampiran';

  @override
  String get chatReadFailed => 'Gagal membaca';

  @override
  String get chatReadImageFailed => 'Gagal membaca gambar';

  @override
  String get chatOpenChatFirst => 'Buka obrolan dulu';

  @override
  String get chatTurnCompleted => 'Putaran ini selesai';

  @override
  String get chatTurnError => 'Ada masalah pada putaran ini';

  @override
  String get chatAnswerHint => 'Ketik jawabanmu…';

  @override
  String get chatAnswerMode => 'Kirim teks sebagai jawaban';

  @override
  String get chatMessageMode => 'Kirim pesan baru';

  @override
  String get chatQuestionAnswered => 'Dijawab';

  @override
  String get chatStarting => 'Memulai';

  @override
  String get chatConnecting => 'Menghubungkan';

  @override
  String get chatDisconnected => 'Terputus';

  @override
  String get chatReconnecting => 'Menghubungkan kembali';

  @override
  String get chatGenerating => 'Menghasilkan';

  @override
  String get chatGoToSettings => 'Buka pengaturan';

  @override
  String get chatListeningEllipsis => 'Mendengarkan…';

  @override
  String get chatTranscribingEllipsis => 'Mengubah jadi teks…';

  @override
  String get chatConnectToSend => 'Hubungkan ke engine untuk mengirim';

  @override
  String get chatGeneratingSteerHint =>
      'Menghasilkan · ketik untuk menyisipkan';

  @override
  String get chatComposerHint => 'Kirim pesan ke DSH…';

  @override
  String get chatStopGenerating => 'Hentikan pembuatan';

  @override
  String get chatVoiceInput => 'Input suara';

  @override
  String get chatStopVoiceInput => 'Hentikan input suara';

  @override
  String get chatGoal => 'Tujuan';

  @override
  String get chatGoalActions => 'Tindakan tujuan';

  @override
  String get chatGoalBlocked => 'Terhalang';

  @override
  String chatGoalRoundLimit(int rounds, int max) {
    return 'Putaran $rounds / $max';
  }

  @override
  String chatGoalRound(int rounds) {
    return 'Putaran $rounds';
  }

  @override
  String get chatEditGoal => 'Edit tujuan';

  @override
  String get chatPauseGoal => 'Jeda';

  @override
  String get chatPauseGoalHint => 'Jeda kemajuan otomatis';

  @override
  String get chatResumeGoal => 'Lanjutkan';

  @override
  String get chatResumeGoalHint => 'Lanjutkan kemajuan otomatis';

  @override
  String get chatClearGoal => 'Hapus tujuan';

  @override
  String get chatGoalHint => 'Apa yang ingin kamu capai?';

  @override
  String get chatClearGoalTitle => 'Hapus tujuan?';

  @override
  String chatTodoCurrent(String content) {
    return 'Sedang mengerjakan: $content';
  }

  @override
  String chatTodoNext(String content) {
    return 'Berikutnya: $content';
  }

  @override
  String get chatTodoAllDone => 'Semua selesai';

  @override
  String chatTodoSemantics(String count, String label) {
    return 'Tugas $count, $label';
  }

  @override
  String get chatCollapseTodos => 'Tutup daftar';

  @override
  String get chatExpandTodos => 'Buka daftar';

  @override
  String chatDockFolded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilah status ditumpuk',
      one: '1 bilah status ditumpuk',
    );
    return '$_temp0';
  }

  @override
  String get chatDockSpread => 'Buka';

  @override
  String get chatDockFold => 'Tumpuk bilah status';

  @override
  String get chatDockNext => 'Kartu berikutnya';

  @override
  String get chatDockPrevious => 'Kartu sebelumnya';

  @override
  String get chatTodoNotStarted => 'Belum dimulai';

  @override
  String get chatFile => 'File';

  @override
  String get chatFolder => 'Folder';

  @override
  String get chatChat => 'Obrolan';

  @override
  String get chatSubagent => 'Subagen';

  @override
  String get chatRecent => 'Terbaru';

  @override
  String get chatMentionSearching => 'Mencari…';

  @override
  String get chatMentionNoFiles => 'Tidak ada file yang cocok';

  @override
  String get chatMentionNoMatches => 'Tidak ada file atau obrolan yang cocok';

  @override
  String get chatQuote => 'Kutip';

  @override
  String get chatOpenFolder => 'Buka folder';

  @override
  String get chatJustNow => 'Baru saja';

  @override
  String chatMentionAgeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit',
      one: '1 menit',
    );
    return '$_temp0';
  }

  @override
  String chatMentionAgeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam',
      one: '1 jam',
    );
    return '$_temp0';
  }

  @override
  String chatMentionAgeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
      one: '1 hari',
    );
    return '$_temp0';
  }

  @override
  String chatMentionAgeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulan',
      one: '1 bulan',
    );
    return '$_temp0';
  }

  @override
  String chatMentionAgeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahun',
      one: '1 tahun',
    );
    return '$_temp0';
  }

  @override
  String get chatMermaidChart => 'Diagram Mermaid';

  @override
  String get chatPreview => 'Pratinjau';

  @override
  String get chatUnwrapLines => 'Tanpa bungkus baris';

  @override
  String get chatWrapLines => 'Bungkus baris';

  @override
  String get chatAlertNote => 'Catatan';

  @override
  String get chatAlertTip => 'Tips';

  @override
  String get chatAlertImportant => 'Penting';

  @override
  String get chatAlertWarning => 'Peringatan';

  @override
  String get chatAlertCaution => 'Hati-hati';

  @override
  String get chatImage => 'Gambar';

  @override
  String get chatImageNotFound => 'Gambar tidak ditemukan';

  @override
  String get chatImageOffline => 'Tidak terhubung ke DSH';

  @override
  String get chatImageTooLarge => 'Gambar terlalu besar';

  @override
  String get chatImageReadFailed => 'Tidak dapat membaca file';

  @override
  String get chatImageDisplayFailed => 'Tidak dapat ditampilkan';

  @override
  String get chatImageTapToView => 'Ketuk untuk melihat';

  @override
  String get chatImageTapToRetry => 'Ketuk untuk coba lagi';

  @override
  String get chatImageUnsupportedAddress => 'Alamat tidak didukung';

  @override
  String get chatMermaidNeedsNetwork => 'Perlu internet';

  @override
  String get chatMermaidSyntaxError => 'Sintaks diagram tidak valid';

  @override
  String get chatChartPreview => 'Pratinjau diagram';

  @override
  String get chatCopyCode => 'Salin kode';

  @override
  String get chatChartClosed => 'Diagram ditutup';

  @override
  String get chatVoiceMicrophoneFailed => 'Gagal membuka mikrofon';

  @override
  String get chatVoicePermissionOff => 'Akses mikrofon nonaktif';

  @override
  String get chatVoicePermissionNeeded =>
      'Input suara memerlukan akses mikrofon';

  @override
  String get chatVoiceUnavailable =>
      'Pengenalan suara tidak tersedia di ponsel ini';

  @override
  String get chatVoiceNotHeard => 'Tidak terdengar jelas. Coba lagi.';

  @override
  String get chatVoiceTranscriptionFailed =>
      'Gagal mengubah rekaman ini jadi teks';

  @override
  String get chatVoiceNetworkFailed =>
      'Gagal mengubah jadi teks. Periksa koneksi.';

  @override
  String get chatVoiceLanguageUnsupported => 'Bahasa ini belum didukung';

  @override
  String get chatVoiceMicrophoneBusy => 'Mikrofon sedang digunakan';

  @override
  String get chatVoiceBusy => 'Pengenalan suara sedang sibuk. Coba lagi nanti.';

  @override
  String get chatVoiceRecognitionFailed => 'Pengenalan suara gagal';

  @override
  String get chatListening => 'Mendengarkan';

  @override
  String get chatTranscribing => 'Mengubah jadi teks';

  @override
  String get chatCancelVoiceInput => 'Batalkan input suara';

  @override
  String get chatViewTurnTrace => 'Lihat jejak putaran';

  @override
  String chatTokensPerSecond(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sekitar $count token/s',
      one: 'Sekitar 1 token/s',
    );
    return '$_temp0';
  }

  @override
  String get chatNoTokensStreaming => 'Tidak ada teks yang muncul';

  @override
  String chatCurrentStep(String step) {
    return 'Langkah ini $step';
  }

  @override
  String chatTodoProgress(int done, int total) {
    return 'Progres tugas $done/$total';
  }

  @override
  String chatProgress(int done, int total) {
    return 'Progres $done/$total';
  }

  @override
  String get chatApproveCommand => 'Izinkan perintah ini?';

  @override
  String get chatApproveWrite => 'Izinkan penulisan file ini?';

  @override
  String get chatApproveEdit => 'Izinkan pengeditan file ini?';

  @override
  String get chatApproveWebpage => 'Izinkan pembukaan halaman ini?';

  @override
  String get chatApproveSearch => 'Izinkan pencarian di web?';

  @override
  String chatApproveTool(String name) {
    return 'Izinkan “$name”?';
  }

  @override
  String get chatDecline => 'Tolak';

  @override
  String get chatAllowOnce => 'Izinkan sekali ini';

  @override
  String get chatAllowForChat => 'Izinkan untuk obrolan ini';

  @override
  String get chatSaveToDownloads => 'Simpan ke Unduhan';

  @override
  String get chatCopyPath => 'Salin path';

  @override
  String get chatOpenInDefaultApp => 'Buka dengan aplikasi bawaan';

  @override
  String get chatDownloadsFolderHint => 'Folder Unduhan/DSH-Go';

  @override
  String chatSavedToDownloadsPath(String path) {
    return 'Tersimpan di Unduhan/$path';
  }

  @override
  String chatSavedToPath(String path) {
    return 'Tersimpan di $path';
  }

  @override
  String chatDeliveredFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mengirim $count file',
      one: 'Mengirim 1 file',
    );
    return '$_temp0';
  }

  @override
  String chatGeneratedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membuat $count file',
      one: 'Membuat 1 file',
    );
    return '$_temp0';
  }

  @override
  String chatAllFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semua $count file',
      one: '1 file total',
    );
    return '$_temp0';
  }

  @override
  String get chatCollapseFileList => 'Tutup daftar file';

  @override
  String chatExpandAllFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buka semua $count file',
      one: 'Buka 1 file',
    );
    return '$_temp0';
  }

  @override
  String get chatDownloading => 'Mengunduh…';

  @override
  String chatDownloadingPercent(int percent) {
    return 'Mengunduh… $percent%';
  }

  @override
  String get chatOpening => 'Membuka…';

  @override
  String get chatSavingToDownloads => 'Menyimpan ke Unduhan…';

  @override
  String get chatOpenInPhoneApp => 'Buka dengan aplikasi di ponsel ini';

  @override
  String get chatMoreActions => 'Tindakan lainnya';

  @override
  String get chatAlreadyInDownloads => 'Sudah ada di Unduhan ponsel ini';

  @override
  String get chatArtifactCopyPathOnly =>
      'Koneksi ini tidak dapat membaca file. Kamu hanya bisa menyalin path-nya.';

  @override
  String get chatReplying => 'Membalas';

  @override
  String get chatInterrupted => 'Terhenti';

  @override
  String get chatGallery => 'Foto';

  @override
  String get chatTakePhoto => 'Ambil foto';

  @override
  String get chatAddAttachment => 'Tambah gambar atau file';

  @override
  String chatRemoveAttachment(String name) {
    return 'Hapus “$name”';
  }

  @override
  String get chatAutoApproveCommands => 'Izinkan perintah otomatis';

  @override
  String get chatAutoApproving => 'Mengizinkan otomatis';

  @override
  String chatViewMoreChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lihat perubahan, $count file lagi',
      one: 'Lihat perubahan, 1 file lagi',
    );
    return '$_temp0';
  }

  @override
  String get chatViewChanges => 'Lihat perubahan';

  @override
  String chatChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mengubah $count file',
      one: 'Mengubah 1 file',
    );
    return '$_temp0';
  }

  @override
  String chatMoreFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file lagi',
      one: '1 file lagi',
    );
    return '$_temp0';
  }

  @override
  String chatFileChangeSemantics(String path, int added, int removed) {
    String _temp0 = intl.Intl.pluralLogic(
      added,
      locale: localeName,
      other: '$added baris ditambahkan',
      one: '1 baris ditambahkan',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removed,
      locale: localeName,
      other: '$removed baris dihapus',
      one: '1 baris dihapus',
    );
    return '$path, $_temp0, $_temp1';
  }

  @override
  String get chatNewFileSuffix => '  Baru';

  @override
  String get chatPathCopied => 'Path tersalin';

  @override
  String chatCommandCompacted(int count, String tokens) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Memadatkan $count riwayat (~$tokens token)',
      one: 'Memadatkan 1 riwayat (~$tokens token)',
    );
    return '$_temp0';
  }

  @override
  String chatCommandPermissionChanged(String name) {
    return 'Beralih ke $name';
  }

  @override
  String chatCommandCurrentPermission(String name) {
    return 'Izin saat ini: $name';
  }

  @override
  String get chatCommandUnknownPermission =>
      'Tidak ada preset izin seperti itu';

  @override
  String get chatCommandFeedbackRequired =>
      'Tambahkan masukan sebelum mengirim';

  @override
  String get chatCommandFeedbackSubmitted => 'Masukan terkirim';

  @override
  String get chatCommandNothingToCompact => 'Belum ada yang bisa dipadatkan';

  @override
  String get chatCommandCompactionCancelled => 'Pemadatan dibatalkan';

  @override
  String get chatCommandCompactionBusy =>
      'Sedang sibuk. Coba padatkan lagi nanti.';

  @override
  String get chatCommandCompactedSaveFailed =>
      'Sudah dipadatkan, tetapi gagal disimpan';

  @override
  String get chatCommandCompactUsage => '/compact tidak menerima argumen';

  @override
  String get chatCommandHistoryChanged => 'Obrolan berubah. Coba lagi.';

  @override
  String get chatCommandCompactionFailed => 'Gagal memadatkan. Coba lagi.';

  @override
  String get chatCommandCompactionIncomplete =>
      'Pemadatan belum selesai. Periksa obrolannya.';

  @override
  String get chatCommandPlanEnabled => 'Mode rencana aktif';

  @override
  String get chatCommandPlanEnabling => 'Mode rencana mulai langkah berikutnya';

  @override
  String get chatCommandPlanDisabled => 'Mode rencana nonaktif';

  @override
  String get chatCommandPlanDisabling =>
      'Mode rencana berakhir langkah berikutnya';

  @override
  String get chatCommandPlanCancelled => 'Masuk ke mode rencana dibatalkan';

  @override
  String get chatCommandPlanInactive => 'Mode rencana sedang nonaktif';

  @override
  String get chatCommandPlanNoAttachments =>
      'Tidak dapat melampirkan file saat keluar dari mode rencana';

  @override
  String get chatCommandNoGoal => 'Belum ada tujuan';

  @override
  String get chatCommandGoalRequired =>
      'Tambahkan tujuan baru sebelum mengirim';

  @override
  String get chatCommandGoalAttachments => 'Kirim lampiran bersama tujuan';

  @override
  String get chatCommandGoalCleared => 'Tujuan dihapus';

  @override
  String get chatCommandGoalInvalid =>
      'Tidak dapat melakukan itu sekarang. Periksa tujuannya.';

  @override
  String get chatCommandGoalExists => 'Tujuan sudah ada. Edit atau hapus dulu.';

  @override
  String get chatCommandGoalCreated => 'Tujuan ditetapkan';

  @override
  String get chatCommandGoalUpdated => 'Tujuan diperbarui';

  @override
  String get chatCommandGoalPaused => 'Tujuan dijeda';

  @override
  String get chatCommandGoalResumed => 'Tujuan dilanjutkan';

  @override
  String get chatCommandCurrentGoal => 'Tujuan saat ini';

  @override
  String get chatCommandGoalBlocked => 'Perlu perhatian';

  @override
  String chatCommandGoalSummary(
    String title,
    String objective,
    String status,
    int rounds,
    int max,
  ) {
    return '$title\n$objective\n$status · Putaran $rounds/$max';
  }

  @override
  String get chatCommandFailed => 'Perintah gagal';

  @override
  String get chatImageStorageDenied =>
      'Gagal menyimpan. Akses penyimpanan nonaktif.';

  @override
  String get chatImageCannotSave => 'Gambar ini tidak dapat disimpan';

  @override
  String get chatImageDownloadFailed => 'Gagal mengunduh gambar. Coba lagi.';

  @override
  String get chatImageSaveFailed => 'Gagal menyimpan. Coba lagi.';

  @override
  String get chatImageSavedToPhotos => 'Tersimpan di Foto';

  @override
  String get chatShareFailed => 'Gagal membuka berbagi';

  @override
  String get chatSubmit => 'Kirim';

  @override
  String get chatSelectText => 'Pilih teks';

  @override
  String get chatRegenerate => 'Buat ulang';

  @override
  String get chatPreviousReplyVersion => 'Versi balasan sebelumnya';

  @override
  String get chatNextReplyVersion => 'Versi balasan berikutnya';

  @override
  String get chatBranchFromHere => 'Cabang dari sini';

  @override
  String get chatEditAndResend => 'Edit lalu kirim ulang';

  @override
  String get chatRegenerateHint =>
      'Buat ulang di obrolan baru. Obrolan asli tetap apa adanya.';

  @override
  String get chatBranchHint =>
      'Lanjutkan di obrolan baru. Obrolan asli tetap apa adanya.';

  @override
  String get chatEditResendHint =>
      'Tulis ulang di obrolan baru. Tambahkan lagi gambar dan file; obrolan asli tetap apa adanya.';

  @override
  String get chatSaveToPhotos => 'Simpan ke Foto';

  @override
  String get chatCopyAll => 'Salin semua';

  @override
  String get chatRequestRetrying => 'Permintaan gagal, mencoba lagi';

  @override
  String chatRequestRetryAttempt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Permintaan gagal, mencoba lagi (percobaan $count)',
      one: 'Permintaan gagal, mencoba lagi (percobaan 1)',
    );
    return '$_temp0';
  }

  @override
  String chatRequestRetryLimit(int count, int max) {
    return 'Permintaan gagal, mencoba lagi ($count/$max)';
  }

  @override
  String chatSubscriptionExpired(String name) {
    return 'Masa masuk $name habis';
  }

  @override
  String get chatProviderKeyMissing => 'Belum ada kunci API untuk penyedia ini';

  @override
  String get chatDeepSeekKeyMissing => 'Belum ada kunci API DeepSeek';

  @override
  String get chatOutputLimitReached => 'Batas keluaran tercapai';

  @override
  String get chatTurnBlocked => 'Putaran ini diblokir';

  @override
  String get chatTurnEngineRestarted =>
      'Engine restarted dan menghentikan putaran ini';

  @override
  String get chatSignInAgain => 'Masuk lagi';

  @override
  String chatQuestionsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pertanyaan untuk Anda',
      one: '1 pertanyaan untuk Anda',
    );
    return '$_temp0';
  }

  @override
  String get chatOneQuestion => 'Ada pertanyaan untuk Anda';

  @override
  String get chatMultipleChoices => 'Pilih mana saja';

  @override
  String get chatCustomAnswer => 'Jawaban lain';

  @override
  String get chatCustomAnswerHint => 'Ketik jawabanmu';

  @override
  String chatQuoteSemantics(String text) {
    return 'Kutipan: $text';
  }

  @override
  String get chatRemoveQuote => 'Hapus kutipan';

  @override
  String get chatReadOnlySubagent => 'Subagen sekali pakai · hanya lihat';

  @override
  String get chatThinkingActive => 'Sedang berpikir';

  @override
  String get chatThinking => 'Berpikir';

  @override
  String get chatTranslate => 'Terjemahkan';

  @override
  String get chatTranslationUnavailable => 'Terjemahan tidak tersedia';

  @override
  String get chatViewOriginal => 'Lihat asli';

  @override
  String get chatViewTranslation => 'Lihat terjemahan';

  @override
  String get chatTranslating => 'Menerjemahkan';

  @override
  String chatToolFailures(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label, $count gagal',
      one: '$label, 1 gagal',
    );
    return '$_temp0';
  }

  @override
  String get chatToolNeedsApproval => 'Perlu persetujuan untuk dijalankan';

  @override
  String get chatCommand => 'Perintah';

  @override
  String chatToolLineRange(int first, int last) {
    return ' · Baris $first⁠–⁠$last';
  }

  @override
  String get chatParameters => 'Parameter';

  @override
  String get chatOutput => 'Keluaran';

  @override
  String get chatResult => 'Hasil';

  @override
  String get chatError => 'Kesalahan';

  @override
  String get chatChanges => 'Perubahan';

  @override
  String get chatContent => 'Isi';

  @override
  String get chatNoOutput => 'Tidak ada keluaran';

  @override
  String get chatToolDeclined => 'Panggilan alat ini ditolak';

  @override
  String get chatToolRunning => 'Menjalankan…';

  @override
  String get chatNoDetails => 'Belum ada detail';

  @override
  String chatOutputHiddenLines(int count, String shown) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$shown baris disembunyikan',
      one: '1 baris disembunyikan',
    );
    return '$_temp0';
  }

  @override
  String chatOutputHiddenChars(String count) {
    return '$count karakter disembunyikan';
  }

  @override
  String chatOutputSummary(int count, String lines, String chars) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$lines baris',
      one: '1 baris',
    );
    return '$_temp0 · $chars karakter';
  }

  @override
  String get chatOutputViewAll => 'Lihat semua';

  @override
  String get chatOutputCopyAll => 'Salin semua';

  @override
  String get chatOutputCopied => 'Seluruh teks tersalin';

  @override
  String get chatOutputToEnd => 'Lompat ke akhir';

  @override
  String get chatOutputToStart => 'Kembali ke awal';

  @override
  String get chatErrApiKey => 'Kunci API tidak valid atau kedaluwarsa';

  @override
  String get chatErrForbidden => 'Kredensial tidak tersedia atau izin ditolak';

  @override
  String get chatErrBalance => 'Saldo tidak cukup';

  @override
  String get chatErrAccountQuota => 'Kuota akun habis';

  @override
  String get chatErrRateLimit => 'Terlalu banyak permintaan. Coba lagi nanti.';

  @override
  String get chatErrContextLength =>
      'Obrolan terlalu panjang. Jika /compact gagal, coba obrolan atau model baru.';

  @override
  String get chatErrModelUnavailable =>
      'Layanan model sementara tidak tersedia';

  @override
  String get chatErrModelTimeout => 'Respons model waktu habis';

  @override
  String get chatErrModelConnection => 'Tidak dapat menjangkau layanan model';

  @override
  String get chatErrModelEmpty => 'Model tidak mengembalikan isi';

  @override
  String get chatErrEngineOutdated =>
      'Model ini memerlukan engine yang lebih baru';

  @override
  String get chatErrModelUnsupported => 'Model ini tidak tersedia';

  @override
  String get chatSwitchModel => 'Ganti model';

  @override
  String get chatErrTurn => 'Ada masalah pada putaran ini';

  @override
  String chatTurnSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count langkah',
      one: '1 langkah',
    );
    return '$_temp0';
  }

  @override
  String chatTurnFootnoteSemantics(String summary) {
    return 'Putaran ini: $summary, lihat jejak putaran';
  }

  @override
  String chatTurnToolCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count panggilan alat',
      one: '1 panggilan alat',
    );
    return '$_temp0';
  }

  @override
  String chatTurnMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan',
      one: '1 pesan',
    );
    return '$_temp0';
  }

  @override
  String chatTurnThoughts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blok pemikiran',
      one: '1 blok pemikiran',
    );
    return '$_temp0';
  }

  @override
  String get chatMe => 'Saya';

  @override
  String chatGoalSemantics(String objective) {
    return 'Tujuan, $objective';
  }

  @override
  String chatGoalStateSemantics(String objective, String state) {
    return 'Tujuan, $objective, $state';
  }

  @override
  String chatTodoItemSemantics(String content, String state) {
    return '$content, $state';
  }

  @override
  String chatMentionSemantics(String kind, String label) {
    return '$kind: $label';
  }

  @override
  String chatArtifactSemantics(String name, String description) {
    return '$name, $description';
  }

  @override
  String get commonCancel => 'Batal';

  @override
  String get commonRetry => 'Coba lagi';

  @override
  String get commonClose => 'Tutup';

  @override
  String get commonCopied => 'Tersalin';

  @override
  String get commonSave => 'Simpan';

  @override
  String get commonSettings => 'Pengaturan';

  @override
  String get commonBack => 'Kembali';

  @override
  String get commonCopy => 'Salin';

  @override
  String get commonDone => 'Selesai';

  @override
  String get commonDelete => 'Hapus';

  @override
  String get commonInstall => 'Pasang';

  @override
  String get commonShare => 'Bagikan';

  @override
  String get commonAdd => 'Tambah';

  @override
  String get commonEdit => 'Ubah';

  @override
  String get commonClear => 'Hapus semua';

  @override
  String get commonCollapse => 'Tampilkan lebih sedikit';

  @override
  String get commonEnable => 'Aktifkan';

  @override
  String get commonOpen => 'Buka';

  @override
  String get commonDetails => 'Detail';

  @override
  String get commonMore => 'Lainnya';

  @override
  String get commonCreate => 'Buat';

  @override
  String get commonSend => 'Kirim';

  @override
  String get commonStop => 'Hentikan';

  @override
  String get commonPaste => 'Tempel';

  @override
  String get commonHide => 'Sembunyikan';

  @override
  String get commonLater => 'Nanti';

  @override
  String get commonConfirm => 'Konfirmasi';

  @override
  String get commonRename => 'Ganti nama';

  @override
  String get commonContinue => 'Lanjutkan';

  @override
  String get commonNotSet => 'Belum diatur';

  @override
  String get commonDefault => 'Bawaan';

  @override
  String get commonSaved => 'Tersimpan';

  @override
  String get commonSaveFailed => 'Gagal menyimpan';

  @override
  String get commonSaveFailedRetry => 'Gagal menyimpan. Coba lagi.';

  @override
  String get commonFailedTryAgain => 'Terjadi kesalahan. Coba lagi.';

  @override
  String get commonEngineUnreachable => 'Engine tidak dapat dijangkau';

  @override
  String get commonStorageFull => 'Penyimpanan tidak cukup';

  @override
  String get commonConnectionFailed => 'Gagal terhubung';

  @override
  String get commonCopyLink => 'Salin tautan';

  @override
  String get commonOpenWith => 'Buka di app lain';

  @override
  String get commonOpenInWeb => 'Buka di DSH Web';

  @override
  String get commonUntitledChat => 'Obrolan tanpa judul';

  @override
  String get commonNewChat => 'Obrolan baru';

  @override
  String get commonYesterday => 'Kemarin';

  @override
  String get commonSignedIn => 'Sudah masuk';

  @override
  String get commonSignIn => 'Masuk';

  @override
  String get commonSignOut => 'Keluar';

  @override
  String get commonThisPhone => 'Ponsel ini';

  @override
  String get commonRemoteHost => 'Host jarak jauh';

  @override
  String get commonWeb => 'Web';

  @override
  String get commonFollowSystem => 'Sistem';

  @override
  String get commonLight => 'Terang';

  @override
  String get commonDark => 'Gelap';

  @override
  String get commonInProgress => 'Sedang berjalan';

  @override
  String get commonCompleted => 'Selesai';

  @override
  String get commonStopped => 'Dihentikan';

  @override
  String get commonCancelled => 'Dibatalkan';

  @override
  String get commonRunning => 'Berjalan';

  @override
  String get commonPaused => 'Dijeda';

  @override
  String get commonDeclined => 'Ditolak';

  @override
  String get commonFailed => 'Gagal';

  @override
  String get commonStopping => 'Menghentikan';

  @override
  String get commonWaitingApproval => 'Perlu persetujuan';

  @override
  String get commonWaitingAnswer => 'Perlu jawaban Anda';

  @override
  String get commonNotConnected => 'Tidak terhubung';

  @override
  String get commonInstalled => 'Terpasang';

  @override
  String get commonName => 'Nama';

  @override
  String get commonStatus => 'Status';

  @override
  String get commonVersion => 'Versi';

  @override
  String get commonOther => 'Lainnya';

  @override
  String get commonPin => 'Sematkan';

  @override
  String get commonReply => 'Balas';

  @override
  String get commonUpdate => 'Pembaruan';

  @override
  String get commonViewLogs => 'Lihat log';

  @override
  String commonItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String commonMonthDay(String month, int day) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'Jan',
      '2': 'Feb',
      '3': 'Mar',
      '4': 'Apr',
      '5': 'Mei',
      '6': 'Jun',
      '7': 'Jul',
      '8': 'Agu',
      '9': 'Sep',
      '10': 'Okt',
      '11': 'Nov',
      '12': 'Des',
      'other': '$month',
    });
    return '$day $_temp0';
  }

  @override
  String get companionPhoneConnectionReplaced =>
      'Koneksi ponsel yang lebih baru telah mengambil alih sesi ini. Kembali ke sesi pendamping saat ini dan coba lagi.';

  @override
  String get companionPhoneSessionUnavailable =>
      'Host tidak menemukan sesi pendamping ini, atau preset-nya telah berubah. Buka kembali ruang pendamping.';

  @override
  String get companionPhoneToolsConflict =>
      'Host tidak dapat menghubungkan alat ponsel untuk putaran ini. Buka kembali sesi pendamping saat ini dan coba lagi.';

  @override
  String get companionHostSelectionChanged =>
      'Pilihan sesi di host berubah. Periksa sesi saat ini sebelum mengirim lagi.';

  @override
  String get companionLocalDisconnected =>
      'Engine di perangkat tidak terhubung. Periksa apakah engine berjalan.';

  @override
  String get companionLocalUnavailable =>
      'Engine di perangkat tidak dapat membuka sesi pendamping. Periksa engine dan preset pendampingnya.';

  @override
  String get companionLocalModelUnavailable =>
      'Engine di perangkat tidak dapat menggunakan model yang sebelumnya dipilih pendamping ini. Periksa pengaturan modelnya.';

  @override
  String get companionContinuedOnPhone =>
      'Host belum menerima pesan ini. Putaran ini akan memakai mode ringan.';

  @override
  String get companionLogOnDevice => 'Riwayat di perangkat';

  @override
  String companionSessionUsingTool(String tool) {
    return 'Menggunakan $tool';
  }

  @override
  String get companionTitle => 'Ruang pendamping';

  @override
  String get companionEntrySubtitle => 'Sempatkan waktu bersamanya';

  @override
  String get companionDefaultName => 'dia';

  @override
  String companionInputHint(String name) {
    return 'Katakan sesuatu pada $name';
  }

  @override
  String get companionMenu => 'Lainnya';

  @override
  String get companionVoice => 'Suara';

  @override
  String get companionSystemAssistant => 'Asisten digital sistem';

  @override
  String get companionAssistantChoose => 'Pilih asisten default';

  @override
  String get companionAssistantChooseHint =>
      'Pilih DSH Go Companion di Pengaturan Android, lalu gunakan gerakan atau tombol asisten ponsel Anda.';

  @override
  String get companionAssistantSelected =>
      'Companion adalah asisten default. Buka Pengaturan Android di sini untuk mengganti asisten.';

  @override
  String get companionAssistantSettingsMissing =>
      'Pemilih asisten tidak tersedia. Cari asisten digital default di Pengaturan Android.';

  @override
  String get companionAssistantSharePage =>
      'Sertakan teks halaman saat dibangunkan';

  @override
  String get companionAssistantSharePageHint =>
      'Kirim teks yang disediakan Android ke model pendamping bersama putaran ini. Anda dapat menghapusnya sebelum mengirim.';

  @override
  String get companionAssistantPageAttached => 'Teks halaman dilampirkan';

  @override
  String get companionAssistantCalendarAccess => 'Izinkan akses kalender';

  @override
  String get companionAssistantCalendarHint =>
      'Biarkan pendamping dan alat ponsel membaca acara yang terlihat. Hasilnya dikirim ke model aktif.';

  @override
  String get companionAssistantCalendarAllowed =>
      'Akses kalender aktif. Ketuk untuk mengaturnya di izin aplikasi Android.';

  @override
  String get companionAssistantAppPermissions => 'Buka izin aplikasi Android';

  @override
  String get companionStop => 'Minta dia berhenti';

  @override
  String get companionSend => 'Kirim';

  @override
  String get companionNotConnected =>
      'Saya tidak bisa menjangkau engine saat ini. Katakan lagi sebentar lagi?';

  @override
  String get companionSendFailed => 'Pesan itu tidak sampai. Ulangi lagi?';

  @override
  String get companionAgentRetryClosed =>
      'Mungkin saya sudah mulai mengerjakannya, dan saya tidak mau melakukannya dua kali. Cek di Tugas, lalu beri tahu saya apakah harus dilanjutkan?';

  @override
  String get companionPhoneRunStopped =>
      'Pekerjaan di ponsel berhenti di tengah, jadi saya jeda daripada mengulang satu langkah. Periksa keadaan ponsel sekarang, dan beri tahu saya jika harus dilanjutkan.';

  @override
  String get companionLogTitle => 'Catatan';

  @override
  String get companionContextUnsupported =>
      'Host ini belum bisa menerima konteksnya: nama, kepribadian, peristiwa terbaru, dan memori di ponsel tidak akan sampai padanya, hanya apa yang Anda katakan. Perbarui host atau beralih ke mode ringan.';

  @override
  String get companionLogEmpty => 'Belum ada yang dikatakan.';

  @override
  String get companionLogYou => 'Anda';

  @override
  String get companionLogOpenChat => 'Buka di obrolan';

  @override
  String get companionLogOlder => 'Muat pesan sebelumnya';

  @override
  String companionLogSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count langkah',
      one: '1 langkah',
    );
    return '$_temp0';
  }

  @override
  String get companionLogFilterAll => 'Semua';

  @override
  String get companionLogFilterMedia => 'Gambar & file';

  @override
  String get companionLogFilterScreen => 'Tentang layar Anda';

  @override
  String get companionLogSearch => 'Cari pesan';

  @override
  String get companionLogNoMatch => 'Tidak ada yang cocok.';

  @override
  String get companionLogScreenTag => 'Di layar';

  @override
  String get companionLogExpand => 'Buka catatan';

  @override
  String get companionLogCollapse => 'Kembali ke ruang';

  @override
  String get companionMenuHistory => 'Lihat riwayat obrolan';

  @override
  String get companionMenuRestart => 'Mulai lagi';

  @override
  String get companionMenuRestartHint => 'Mulai percakapan baru';

  @override
  String get companionMenuRestartConfirm =>
      'Dia akan lupa percakapan ini. Catatan lama tetap ada di host dan tidak dihapus.';

  @override
  String get companionMenuRemovePack => 'Hapus aset';

  @override
  String get companionMenuRemoveConfirm =>
      'Aset karakter di ponsel ini akan dihapus. Obrolan tidak terpengaruh. Anda perlu mengimpornya lagi lain kali.';

  @override
  String companionCreditAuthor(String name) {
    return 'Oleh $name';
  }

  @override
  String get companionSetupTitle => 'Ajak dia pulang';

  @override
  String get companionSetupBody =>
      'Aset karakter bukan bagian dari aplikasi dan hanya masuk ke ponsel jika Anda menginginkannya. Impor pak aset (zip) untuk bertemu dengannya.';

  @override
  String get companionSetupImport => 'Impor pak aset';

  @override
  String get companionFailedTitle => 'Dia tidak bisa keluar';

  @override
  String companionFailedBody(String reason) {
    return 'Pemuatan gagal di ponsel ini ($reason). Anda dapat mengimpor pak aset lagi dan mencoba kembali.';
  }

  @override
  String get companionFailedBodyPlain =>
      'Pendamping Anda tidak berhasil dimuat tadi. Coba lagi dulu; jika masih gagal, impor ulang pak asetnya.';

  @override
  String get companionPackBroken =>
      'File ini tidak dapat dibuka. Mungkin bukan pak aset, atau sudah rusak.';

  @override
  String get companionPackRuntimeMismatch =>
      'Runtime dalam pak ini tidak cocok dengan versi aplikasi ini.';

  @override
  String get companionPackNoRuntime =>
      'Pak ini hanya berisi karakter dan belum ada runtime di ponsel. Impor pak aset lengkap terlebih dahulu.';

  @override
  String get companionPackNoModel =>
      'Tidak ada model Live2D (.model3.json) dalam pak. Zip seluruh folder model lalu coba lagi.';

  @override
  String get companionPackUnsafe =>
      'Pak ini berisi file atau jalur yang tidak diizinkan, jadi tidak diimpor.';

  @override
  String get companionPackTooLarge => 'Pak aset ini terlalu besar.';

  @override
  String get companionPackStorage =>
      'Gagal menulis file. Periksa ruang kosong di ponsel Anda.';

  @override
  String companionGreetFirst(String name) {
    return 'Hai, saya $name. Sekarang saya tinggal di sini, senang bertemu Anda.';
  }

  @override
  String get companionGreetMorning => 'Pagi! Jangan lewatkan sarapan hari ini.';

  @override
  String get companionGreetNoon => 'Sudah siang. Sudah makan?';

  @override
  String get companionGreetAfternoon =>
      'Selamat sore. Tadi saya sedang melamun.';

  @override
  String get companionGreetEvening => 'Selamat malam. Bagaimana hari Anda?';

  @override
  String get companionGreetLate => 'Masih begadang segini?';

  @override
  String get companionGreetLong =>
      'Sudah lama sekali! Saya kira Anda lupa pada saya.';

  @override
  String get companionGreetBack => 'Hm? Kembali lagi.';

  @override
  String get companionWake =>
      'Mm... saya tidak sedang tidur. Cuma memejamkan mata.';

  @override
  String get companionPat1 => 'Hehe... boleh sedikit lagi.';

  @override
  String get companionPat2 => 'Mmm, enak.';

  @override
  String get companionPat3 => 'Rambut saya jadi berantakan.';

  @override
  String get companionTapHead1 => 'Ada apa?';

  @override
  String get companionTapHead2 => 'Hm?';

  @override
  String get companionTapFace1 => 'Jangan tusuk wajah saya.';

  @override
  String get companionTapFace2 => 'Wah, tangan Anda dingin.';

  @override
  String get companionTapFace3 => 'Ada apa di wajah saya?';

  @override
  String get companionTapBody1 => 'Oh! Anda mengejutkan saya.';

  @override
  String get companionTapBody2 => 'Ada apa?';

  @override
  String get companionTapBody3 => 'Saya baru mencuci celemek ini!';

  @override
  String get companionTapTail1 => 'Ekor bukan untuk disentuh!';

  @override
  String get companionTapTail2 => 'Ih, geli.';

  @override
  String get companionTapTail3 => 'Ini ekor yang sangat penting.';

  @override
  String get companionTapLegs1 => 'Ada sesuatu di lantai?';

  @override
  String get companionTapLegs2 => 'Anda sedang melihat apa?';

  @override
  String get companionTease1 => 'Berhenti, saya jadi pusing.';

  @override
  String get companionTease2 =>
      'Satu tusukan lagi dan saya akan mengabaikan Anda!';

  @override
  String get companionTease3 =>
      'Tidak ada hal lain yang lebih penting untuk dilakukan?';

  @override
  String get companionShake1 => 'Wah, berhenti menggoyang!';

  @override
  String get companionShake2 => 'Saya pusing… airnya tumpah ke mana-mana.';

  @override
  String get companionShake3 =>
      'Teruskan dan saya akan mulai membuat gelembung!';

  @override
  String get companionShakeDizzy => 'Kepala saya berputar…';

  @override
  String get companionStatusIdle => 'Sedang melamun';

  @override
  String get companionStatusListening => 'Mendengarkan';

  @override
  String get companionStatusThinking => 'Berpikir';

  @override
  String get companionStatusSpeaking => 'Berbicara';

  @override
  String get companionStatusSleeping => 'Tertidur';

  @override
  String get companionStatusAway => 'Pergi sebentar';

  @override
  String get companionListening => 'Mendengarkan…';

  @override
  String get companionTouchHint => 'Coba tepuk kepalanya';

  @override
  String get companionArriving => 'Dia sedang berenang ke sini…';

  @override
  String get companionPrivacyLine =>
      'Aset tetap di ponsel ini. Obrolan melewati host saat ini.';

  @override
  String get companionMemoryTitle => 'Yang dia ingat';

  @override
  String get companionMemoryCard => 'Kartu';

  @override
  String get companionMemoryPerson => 'Orang';

  @override
  String get companionMemoryDiary => 'Buku harian';

  @override
  String get companionMemoryImpression => 'Kesannya tentang Anda';

  @override
  String get companionMemorySearchTitle => 'Cari memori';

  @override
  String get companionMemorySearchDescription =>
      'Unduh model sekitar 24 MB untuk mencari memori terkait di ponsel ini.';

  @override
  String get companionMemorySearchDownload => 'Unduh model';

  @override
  String get companionMemorySearchReady => 'Model lokal sudah siap';

  @override
  String get companionMemorySearchDownloading => 'Mengunduh…';

  @override
  String get companionMemorySearchFailed =>
      'Gagal menyiapkan model lokal. Coba unduh lagi.';

  @override
  String get companionMemorySearchUnavailable =>
      'Pencarian memori lokal tidak tersedia di perangkat ini.';

  @override
  String companionMemoryScope(String host) {
    return 'Disimpan di $host, dipakai bersama kedua mode. Anda dapat mengubah atau melupakannya kapan saja.';
  }

  @override
  String get companionMemoryAdd => 'Tambah';

  @override
  String get companionMemoryEdit => 'Perbarui detail saat ini';

  @override
  String get companionMemorySave => 'Simpan';

  @override
  String get companionMemoryHint =>
      'Misalnya: saya suka teh tanpa gula dan tidak minum kopi';

  @override
  String get companionMemoryForget => 'Lupakan';

  @override
  String get companionMemoryForgetTitle => 'Biarkan dia melupakannya?';

  @override
  String get companionMemoryEmpty => 'Belum ada yang disimpan';

  @override
  String get companionMemoryEmptyHint =>
      'Dia menangkap sendiri hal yang Anda bicarakan. Jika ada yang ingin Anda ingat-ingatkan, tulis di sini.';

  @override
  String get companionMemoryUnsupported =>
      'Host ini belum bisa menyimpan memoriya';

  @override
  String get companionMemoryUnsupportedHint =>
      'Tidak tersedia lewat relay DSH Remote, atau bridge dsh-go host ini lebih lama.';

  @override
  String get companionMemoryLoadFailed => 'Gagal memuat';

  @override
  String get companionMemoryRetry => 'Coba lagi';

  @override
  String get companionMemoryConflict =>
      'Baru saja diubah di tempat lain, jadi sudah dimuat ulang';

  @override
  String get companionMemoryFull => 'Daftar sudah penuh. Hapus beberapa dulu';

  @override
  String get companionMemorySaveFailed => 'Gagal menyimpan. Coba lagi?';

  @override
  String get companionStatusSnacking => 'Sedang ngemil';

  @override
  String get companionStatusPlaying => 'Bermain dengan gelembung';

  @override
  String get companionStatusResting => 'Beristirahat di bantal';

  @override
  String get companionSnack1 => 'Nom! Enak sekali!';

  @override
  String get companionSnack2 => 'Rasa rumput laut. Terima kasih.';

  @override
  String get companionSnack3 => 'Mm... boleh saya ambil lagi?';

  @override
  String get companionPlay1 => 'Wah, dapat!';

  @override
  String get companionPlay2 => 'Gelembungnya kenyal. Seru!';

  @override
  String get companionPlay3 => 'Mengapung lagi.';

  @override
  String get companionRest1 => 'Saya akan bersandar di sini sebentar.';

  @override
  String get companionRest2 => 'Silakan, saya mendengarkan.';

  @override
  String get companionTouchHintHome =>
      'Ketuk cangkang, gelembung, dan bantal, atau tarik camilan ke mulutnya';

  @override
  String get companionMenuMode => 'Cara dia bicara';

  @override
  String get companionModeLight => 'Ringan';

  @override
  String get companionModeLightHint =>
      'Hanya obrolan. Ponsel yang berbicara dengan model; tanpa engine';

  @override
  String get companionModeFull => 'Penuh';

  @override
  String get companionModeFullHint =>
      'DSH di host, dengan alat dan kontrol ponsel';

  @override
  String get companionModelTitle => 'Modelnya';

  @override
  String get companionModelFullHint =>
      'Model untuk obrolannya; komentar layar dan memorinya juga memakainya';

  @override
  String get companionModelFlash => 'DeepSeek Flash';

  @override
  String get companionModelFlashHint => 'Cepat dan murah';

  @override
  String get companionModelPro => 'DeepSeek V4 Pro';

  @override
  String get companionModelProHint =>
      'Lebih pintar, sedikit lebih lambat dan lebih mahal';

  @override
  String get companionLightNoKey =>
      'Mode ringan memerlukan kunci API DeepSeek. Tambahkan satu di Pengaturan agar kita bisa berbicara.';

  @override
  String get companionLightBadKey =>
      'Kunci API tampaknya salah, atau sudah tidak berlaku.';

  @override
  String get companionLightBusy =>
      'Di sana sedang sibuk. Katakan lagi sebentar?';

  @override
  String get companionNotConnectedTryLight =>
      'Saya tidak bisa menjangkau komputer Anda saat ini. Periksa koneksinya, atau beralih ke Ringan di Cara dia bicara.';

  @override
  String get companionHostModelUnavailable =>
      'Belum ada model yang siap di komputer Anda. Pilih satu agar kita bisa berbicara, atau beralih ke Ringan di Cara dia bicara.';

  @override
  String get companionHostUnavailable =>
      'Saya belum bisa memulai obrolan ini lewat komputer Anda. Periksa koneksi dan pembaruan, atau beralih ke Ringan di Cara dia bicara.';

  @override
  String get companionMenuRestartLightHint =>
      'Mulai percakapan baru dan simpan catatan lama';

  @override
  String get companionMenuRestartLightConfirm =>
      'Mulai percakapan baru. Memori dan catatan obrolan lama tetap disimpan.';

  @override
  String get companionInviteRest =>
      'Beristirahat di bantal bersamaku sebentar?';

  @override
  String get companionInviteAccept => 'Tentu';

  @override
  String get companionInviteDecline => 'Nanti saja';

  @override
  String get companionInviteYes1 => 'Hehe, sebentar saja.';

  @override
  String get companionInviteYes2 =>
      'Saya akan nyaman di sini. Anda juga santai.';

  @override
  String get companionMenuPace => 'Seberapa sering dia menyapa';

  @override
  String get companionPaceHint =>
      'Dia hanya menyapa saat Anda duduk tenang bersamanya: mengajak beristirahat bersama, atau menyebut percakapan lain. Tidak pernah larut malam, dan paling banyak satu undangan per kunjungan.';

  @override
  String get companionPaceQuiet => 'Tenang';

  @override
  String get companionPaceQuietHint =>
      'Tidak pernah tanpa diajak; dia berbicara saat Anda berbicara padanya';

  @override
  String get companionPaceRare => 'Sesekali';

  @override
  String get companionPaceRareHint =>
      'Maksimal 2 kali sehari, jarak minimal 6 jam';

  @override
  String get companionPaceOften => 'Sering';

  @override
  String get companionPaceOftenHint =>
      'Maksimal 6 kali sehari, jarak minimal 2 jam';

  @override
  String get companionPaceChatty => 'Banyak bicara';

  @override
  String get companionPaceChattyHint =>
      'Maksimal 12 kali sehari, jarak minimal setengah jam';

  @override
  String get companionSetupBundled => 'Ajak dia pulang';

  @override
  String get companionSetupBodyBundled =>
      'Dia sudah ikut dalam aplikasi: satu ketukan dan dia hadir, dibuka hanya di ponsel ini. Anda juga bisa mengimpor pak aset lain, atau zip folder model Live2D lalu mengimpornya.';

  @override
  String get companionSetupImportOther => 'Impor pak lain';

  @override
  String get companionMenuRemoveConfirmBundled =>
      'Aset karakter yang dibuka di ponsel ini akan dihapus. Obrolan tidak terpengaruh. Anda bisa mengajaknya kembali kapan saja.';

  @override
  String get companionHug1 => 'Mm... pelukan.';

  @override
  String get companionHug2 => 'Saya merasa aman seperti ini.';

  @override
  String get companionHug3 => 'Sedikit lagi, cuma sedikit.';

  @override
  String get companionBondTitle => 'Kalian berdua';

  @override
  String get companionBond0 => 'Baru kenal';

  @override
  String get companionBond1 => 'Mulai akrab';

  @override
  String get companionBond2 => 'Teman';

  @override
  String get companionBond3 => 'Dekat';

  @override
  String get companionBond4 => 'Sangat dekat';

  @override
  String get companionBond5 => 'Tak terpisahkan';

  @override
  String get companionCloser1 => 'Saya rasa... saya tidak terlalu gugup lagi.';

  @override
  String get companionCloser2 => 'Bersama Anda terasa makin mudah.';

  @override
  String get companionCloser3 =>
      'Teruslah datang, okay? Saya akan merindukan Anda.';

  @override
  String get companionCloser4 =>
      'Duduk diam pun terasa menyenangkan dengan Anda di sini.';

  @override
  String get companionCloser5 =>
      'Suatu saat, kehadiran Anda jadi bagian dari hari saya.';

  @override
  String get companionPatClose => 'Saya suka saat Anda tepuk kepala saya.';

  @override
  String get companionHugClose => 'Anda bisa memeluk saya lebih erat, tahu.';

  @override
  String get companionTaskDoneUntitled => 'Tugas Anda di sana sudah selesai.';

  @override
  String get companionTaskFailedUntitled =>
      'Tugas Anda di sana tampaknya mengalami kesalahan. Cek dulu?';

  @override
  String get companionTaskOpen => 'Lihat';

  @override
  String get companionMenuSignals => 'Yang dia angkat';

  @override
  String get companionAlwaysOn => 'Tinggal bersamaku';

  @override
  String get companionAlwaysOnHint =>
      'Dia tetap ada saat Anda meninggalkan ruang, dalam notifikasi yang bisa dibalas';

  @override
  String get companionAlwaysOnRunning => 'Dia ada bersama Anda di notifikasi';

  @override
  String get companionAlwaysOnNoNotify =>
      'Notifikasi nonaktif; aktifkan untuk membalasnya di sana';

  @override
  String get companionAlwaysOnFailed =>
      'Dia tidak bisa tinggal kali ini; coba aktifkan lagi';

  @override
  String get companionSignalsHint =>
      'Ini hanya dikatakan kepada Anda, di ruangnya; tidak ada yang dikirim ke model. Frekuensinya mengikuti Seberapa sering dia menyapa, berbagi dengan undangan, dan tidak pernah larut malam. Pada Tenang, dia tidak berkata apa pun.';

  @override
  String get companionSignalState => 'Pantau percakapan lain';

  @override
  String get companionSignalStateHint =>
      'Dia menyadari saat percakapan lain di host ini selesai atau gagal';

  @override
  String get companionSignalSpeech => 'Sebutkan saja';

  @override
  String get companionSignalSpeechHint =>
      'Dia mengucapkan satu kalimat pendek saat Anda sedang diam';

  @override
  String get companionSignalVoice => 'Ucapkan dengan suara';

  @override
  String get companionSignalVoiceHint =>
      'Membacakan kalimat itu keras-keras saat suaranya aktif';

  @override
  String get companionSignalNight => 'Pengingat istirahat larut malam';

  @override
  String get companionSignalNightHint =>
      'Setelah beberapa saat di ruangnya larut malam, dia mengingatkan sekali dengan lembut';

  @override
  String get companionSignalLateUse =>
      'Sudah sangat larut dan Anda masih bersamaku... mungkin istirahat sebentar?';

  @override
  String get companionRecallTitle => 'Ingat semuanya dalam mode penuh';

  @override
  String get companionRecallHint =>
      'Mengaktifkannya memulai percakapan baru; mengubah apa yang dia ingat akan mematihannya';

  @override
  String get companionRecallConfirm =>
      'Setelah aktif, memori yang sudah dikonfirmasi (maksimal 12) dikirim ke model bersama setiap balasannya dalam mode penuh. Percakapan baru dimulai; yang sekarang tetap ada di daftar obrolan utama. Mengubah memoriya mematikan ini, dan Anda bisa mengaktifkannya lagi.';

  @override
  String get companionRecallTurnOn => 'Aktifkan';

  @override
  String get companionRecallOn =>
      'Mulai percakapan baru ini, saya akan mengingat apa yang Anda minta untuk diingat.';

  @override
  String get companionRecallBusy =>
      'Percakapan lain sudah memakai pengingat otomatis. Matikan di sana dulu.';

  @override
  String get companionRecallUnsupported =>
      'Host ini belum bisa mengaktifkan pengingat otomatis';

  @override
  String get companionRecallFailed =>
      'Pengingat otomatis tidak berhasil diaktifkan. Coba lagi.';

  @override
  String get companionRecallOff =>
      'Pengingat otomatis nonaktif. Pesan Anda berikutnya memulai percakapan baru.';

  @override
  String get companionRecallOffFailed =>
      'Pengingat otomatis tidak berhasil dimatikan. Coba lagi.';

  @override
  String get companionRecallStopped =>
      'Pengingat otomatis berhenti (yang dia ingat berubah), jadi percakapan baru dimulai. Anda bisa mengaktifkannya lagi dari menu.';

  @override
  String get companionMenuVoice => 'Suaranya';

  @override
  String get companionMenuVoiceHint =>
      'Membacakan kata-katanya dengan suara ponsel sendiri';

  @override
  String get companionVoiceHello =>
      'Hai, ini suaraku. Biarkan aktif kalau Anda suka.';

  @override
  String get companionVoiceUnavailable =>
      'Ponsel ini tidak punya suara Mandarin yang bisa dipakai. Anda bisa menambahkannya di Teks-ke-suara pada pengaturan sistem.';

  @override
  String get companionWidgetWaiting => 'Menunggu Anda di ruang';

  @override
  String get companionVoiceOn => 'Biarkan dia bicara';

  @override
  String get companionVoiceOffHint =>
      'Saat diaktifkan, dia menyapa dulu memakai suara yang dipilih.';

  @override
  String get companionVoiceOff => 'Nonaktif';

  @override
  String get companionVoiceSource => 'Suara';

  @override
  String get companionVoiceSystem => 'Bawaan ponsel';

  @override
  String get companionVoiceSystemHint => 'Teks-ke-suara sistem, bekerja luring';

  @override
  String get companionVoiceOpenai => 'API kompatibel OpenAI';

  @override
  String get companionVoiceOpenaiHint =>
      'OpenAI, SiliconFlow, dan sebagian besar server GPT-SoVITS, CosyVoice, atau edge-tts yang di-host sendiri';

  @override
  String get companionVoiceCustom => 'HTTP kustom';

  @override
  String get companionVoiceCustomHint =>
      'Lainnya: jelaskan permintaan dan jawabannya';

  @override
  String get companionVoiceApi => 'API';

  @override
  String get companionVoiceBase => 'Alamat';

  @override
  String get companionVoiceBaseHelper =>
      'Sampai /v1; aplikasi menambahkan /audio/speech';

  @override
  String get companionVoiceKeyHelper =>
      'Disimpan di penyimpanan aman ponsel ini';

  @override
  String get companionVoiceModel => 'Model';

  @override
  String get companionVoiceVoice => 'Suara';

  @override
  String get companionVoiceVoiceHelper =>
      'Nama suara layanan, seperti alloy, atau pembicara di server Anda sendiri';

  @override
  String get companionVoiceRequest => 'Permintaan';

  @override
  String get companionVoiceUrl => 'URL permintaan';

  @override
  String get companionVoiceUrlHelper => '{text} juga berlaku di URL';

  @override
  String get companionVoiceMethod => 'Metode';

  @override
  String get companionVoiceHeaders => 'Header';

  @override
  String get companionVoiceHeadersHelper =>
      'Satu per baris; disimpan di penyimpanan aman';

  @override
  String get companionVoiceBody => 'Isi';

  @override
  String get companionVoiceBodyHelper => '{text} menjadi apa yang dia katakan';

  @override
  String get companionVoiceField => 'Bidang audio';

  @override
  String get companionVoiceFieldHelper =>
      'Jika jawabannya JSON: letak audio (base64 atau tautan), misalnya data.audio. Biarkan kosong jika jawabannya berupa audio';

  @override
  String get companionVoicePrivacy =>
      'Apa yang dia katakan dikirim ke layanan yang Anda masukkan.';

  @override
  String get companionVoicePreview => 'Pratinjau';

  @override
  String get companionVoicePreviewing => 'Meminta…';

  @override
  String get companionVoicePreviewOk => 'Berhasil. Apakah Anda mendengarnya?';

  @override
  String companionVoicePreviewFailed(String reason) {
    return 'Gagal: $reason';
  }

  @override
  String get companionVoiceNotSetUp => 'Isi alamat di atas dulu.';

  @override
  String get companionVoiceFallback =>
      'Layanan suaranya tidak dapat dijangkau, jadi suara ponsel yang menggantikan';

  @override
  String get companionGreetFirstNameless =>
      'Hai, sekarang saya tinggal di sini. Senang bertemu Anda.';

  @override
  String companionRenamed(String name) {
    return '\"$name\"... oke, mulai sekarang itu nama saya.';
  }

  @override
  String get companionVoicePreset => 'Layanan populer';

  @override
  String get companionVoicePresetHint =>
      'Xiaomi MiMo, OpenAI, SiliconFlow, Alibaba Model Studio: cukup tambahkan kunci';

  @override
  String get companionVoiceService => 'Layanan';

  @override
  String companionVoiceKeyWhere(String site) {
    return 'Dapatkan di $site; disimpan di penyimpanan aman ponsel ini';
  }

  @override
  String get companionVoiceVoiceCustomHelper =>
      'Pilih salah satu, atau ketik ID suara yang diberikan layanan';

  @override
  String get companionVoiceStyle => 'Gaya bicara';

  @override
  String get companionVoiceStyleHelper =>
      'Jelaskan nada bicaranya dan layanan akan membacakan dengan nada itu; biarkan kosong untuk suara gadis lembut bawaan';

  @override
  String get companionVoiceFemale => 'perempuan';

  @override
  String get companionVoiceMale => 'laki-laki';

  @override
  String get companionClonePreset => 'Suara bawaan';

  @override
  String get companionCloneMine => 'Kloning suara';

  @override
  String get companionVoicePresetVoice => 'Suara bawaan';

  @override
  String get companionCloneRecording => 'Rekaman';

  @override
  String get companionCloneHelper =>
      '5–30 detik satu orang berbicara tanpa suara latar, mp3 atau wav, maksimal 7 MB. Gunakan hanya suara Anda sendiri, atau suara yang pemiliknya setuju. Setiap kalimat yang dia ucapkan mengirim rekaman ini ke Xiaomi.';

  @override
  String get companionCloneNone => 'Belum ada rekaman';

  @override
  String companionCloneReady(String detail) {
    return 'Terunggah · $detail';
  }

  @override
  String companionCloneSeconds(int n) {
    return '$n d';
  }

  @override
  String get companionClonePick => 'Pilih rekaman';

  @override
  String get companionCloneReplace => 'Ganti';

  @override
  String get companionCloneTooLarge =>
      'Rekamannya terlalu besar (maksimal 7 MB). Potong lalu coba lagi.';

  @override
  String get companionCloneNotAudio =>
      'Hanya rekaman mp3 atau wav yang bisa dipakai.';

  @override
  String get companionCloneFailed => 'Rekaman itu tidak dapat dibaca.';

  @override
  String get companionMenuPersona => 'Tentang dia';

  @override
  String get companionPersonaName => 'Nama';

  @override
  String get companionPersonaNameHelper =>
      'Biarkan kosong untuk memakai nama dari pak';

  @override
  String get companionPersonaCallMe => 'Panggilan untuk Anda';

  @override
  String get companionPersonaCallMeHint => 'mis. Sam';

  @override
  String get companionPersonaCallMeHelper =>
      'Biarkan kosong jika tidak ingin panggilan khusus';

  @override
  String get companionPersonaText => 'Kepribadian';

  @override
  String get companionPersonaTextLabel => 'Siapa dia dan cara dia bicara';

  @override
  String get companionPersonaTextHelper =>
      'Kepribadian, siapa dia, cara bicara, apa yang tidak akan dia katakan: semuanya bisa Anda tulis atau hapus. Aplikasi hanya menambahkan format penanda ekspresinya.';

  @override
  String get companionPersonaReset => 'Atur ulang';

  @override
  String get companionPersonaFooter =>
      'Mode ringan memakainya mulai balasan berikutnya; mode penuh memberi tahu dia lewat pesan Anda berikutnya.';

  @override
  String get companionMenuMoves => 'Gerakan dan ekspresi';

  @override
  String get companionMovesHint =>
      'Ini semua berasal dari model. Yang diaktifkan ditawarkan ke AI (maksimal 24 ekspresi dan 24 gerakan, sesuai urutan daftar) dan dia pakai dalam balasannya; ketuk nama untuk memberi nama yang lebih jelas, ketuk ▶ untuk mencobanya padanya.';

  @override
  String get companionMovesNone =>
      'Model ini tidak membawa ekspresi atau gerakan sendiri; dia memakai bawaan.';

  @override
  String get companionMovesRename => 'Ganti nama';

  @override
  String get companionMovesTry => 'Coba';

  @override
  String get companionPackLegacyModel =>
      'Ini model Cubism 2 lama (.moc dan model.json); runtime di ponsel hanya membaca .moc3 dari Cubism 3 ke atas. Buka di Cubism Editor, ekspor sebagai moc3 lalu impor hasilnya.';

  @override
  String companionFailedMocVersion(String version, String latest) {
    return 'Model ini diekspor oleh Cubism yang lebih baru (versi moc $version); runtime di ponsel membaca sampai $latest. Ekspor untuk versi lebih lama di Cubism Editor lalu impor hasilnya.';
  }

  @override
  String get companionMenuAdapt => 'Sesuaikan model ini';

  @override
  String get companionAdaptHint =>
      'Model Anda sendiri (kunci Anda, ditagih per permintaan) membaca karakter ini dan mencocokkan kepala, mata, ekspresi, serta titik yang bisa disentuh. Yang dikirim: nama model, daftar parameternya, nama ekspresi, gerakan, dan bagian, apa yang Anda tulis di bawah, serta penyesuaian saat ini. Tidak pernah file model atau teksturnya.';

  @override
  String get companionAdaptOffer =>
      'Model ini perlu disesuaikan: model Anda sendiri membaca daftar parameter serta nama ekspresi dan gerakannya (tanpa file model), memakai kunci Anda sekali. Model baru setelah ini disesuaikan sendiri; Anda bisa mematikannya di menu.';

  @override
  String get companionAdaptOfferYes => 'Sesuaikan';

  @override
  String get companionAdaptOfferNo => 'Nanti saja';

  @override
  String get companionAdaptNote => 'Ada yang salah? (opsional)';

  @override
  String get companionAdaptNoteHint =>
      'Misalnya: tepuk kepala tidak bereaksi, wajahnya jadi gelap saat senang';

  @override
  String get companionAdaptRun => 'Biarkan AI yang menyesuaikan';

  @override
  String get companionAdaptUndo => 'Batalkan penyesuaian';

  @override
  String get companionAdaptAuto => 'Sesuaikan model baru saat diimpor';

  @override
  String get companionAdaptStart => 'Biar saya biasa dengan tubuh ini…';

  @override
  String get companionAdaptDone => 'Nah, saya sudah paham tubuh ini.';

  @override
  String companionAdaptDoneNote(String note) {
    return 'Nah, saya sudah paham tubuh ini. $note';
  }

  @override
  String get companionAdaptUndone => 'Oke, kembali seperti semula.';

  @override
  String get companionAdaptNoKey =>
      'Untuk menyesuaikan saya memakai model Anda, tambahkan kunci API di Pengaturan dulu.';

  @override
  String companionAdaptFailed(String reason) {
    return 'Itu tidak berhasil ($reason). Anda bisa coba lagi dari Sesuaikan model ini di menu.';
  }

  @override
  String get companionAdaptUnreadable => 'jawaban model tidak masuk akal';

  @override
  String get companionAdaptEmpty => 'model tidak menemukan yang cocok';

  @override
  String get companionAdaptNetwork => 'tidak ada koneksi';

  @override
  String get companionMemoryMigrationPending =>
      'Sebagian memori lama belum dipindahkan. Yang asli tetap disimpan. Anda bisa coba lagi nanti.';

  @override
  String get companionMemoryWaiting =>
      'Ekstraksi memori sedang menunggu. Kata-kata asli Anda tersimpan di ponsel ini.';

  @override
  String get companionMemoryWidgetPending =>
      'Baris lama di widget akan segera hilang.';

  @override
  String get companionMemoryConfiguration =>
      'Kanal ini belum siap menyimpan memori baru otomatis. Kata-kata Anda tetap disimpan; Anda masih bisa mengedit memori.';

  @override
  String get companionMemoryWording => 'Ubah kata saja';

  @override
  String get companionMemoryPin => 'Sematkan';

  @override
  String get companionMemoryUnpin => 'Lepaskan sematan';

  @override
  String get companionMemoryConfirmReality => 'Ini benar dalam kehidupan saya';

  @override
  String get companionMemorySources => 'Kata-kata asli saya';

  @override
  String get companionMemoryEditSource => 'Ubah kata-kata ini';

  @override
  String get companionMemoryDeleteSource => 'Hapus salinan di ponsel';

  @override
  String get companionMemoryDeleteSourceHint =>
      'Hapus kata-kata ini dari ponsel dan memori yang hanya didukungnya. Percakapan host lama dan salinan terpisah tetap ada.';

  @override
  String get companionMemoryNoSource =>
      'Ini ditulis manual, atau sumber aslinya sudah tidak tersedia.';

  @override
  String get companionMemoryCleanupUnknown =>
      'Saya tidak dapat memastikan semua pesan asli yang harus dihapus. Tidak ada yang dihapus.';

  @override
  String get companionMemoryTooLong =>
      'Terlalu panjang untuk diekstraksi otomatis pada versi ini';

  @override
  String get companionMemoryNotExtracted =>
      'Kumpulan ini tidak disimpan sebagai memori';

  @override
  String get companionMemoryPending => 'Belum diproses';

  @override
  String get companionMemorySourceKept => 'Kata-kata asli disimpan';

  @override
  String get companionMemoryDisplayOnly =>
      'Catatan lama, disimpan untuk dilihat';

  @override
  String get companionMemoryCancelled => 'Rencana dibatalkan';

  @override
  String get companionMemoryLess => 'Sebutkan lebih jarang';

  @override
  String get companionMemoryNever => 'Jangan sebutkan lagi';

  @override
  String get companionMemoryNormal => 'Boleh disebut lagi';

  @override
  String get companionMemoryCancelPlan => 'Batalkan rencana ini';

  @override
  String get companionMemoryActions => 'Opsi untuk memori ini';

  @override
  String get companionMemoryWhich => 'Mana yang Anda maksud?';

  @override
  String get companionMemoryForgotten => 'Oke, sudah saya lupakan.';

  @override
  String get companionMemoryNeverDone =>
      'Oke, saya tidak akan menyebutnya lagi.';

  @override
  String get companionMemoryLessDone =>
      'Oke, saya akan lebih jarang menyebutnya.';

  @override
  String get companionMemoryNormalDone =>
      'Tentu, kita bisa membicarakannya kapan pun Anda mau.';

  @override
  String get companionMemoryCancelledDone =>
      'Oke, saya tidak akan menunggu untuk bertanya lagi.';

  @override
  String get companionMemoryCorrected => 'Oh, saya sempat salah paham.';

  @override
  String get companionMemoryHostSourceRemaining =>
      'Salinan di ponsel sudah dihapus. Percakapan lama di host tetap ada; Anda bisa menghapus percakapan itu dari daftar obrolan.';

  @override
  String get companionMemoryHostRestarted =>
      'Host sudah dimulai ulang. Pesan Anda tersimpan; ketuk Kirim lagi untuk melanjutkan.';

  @override
  String get companionMemoryUsage => 'Penggunaan model';

  @override
  String get companionMemoryUsageHint =>
      'Catatan permintaan terbaru. Tidak tahu tidak berarti gratis; biaya hanya perkiraan memakai tarif terverifikasi, bukan tagihan penyedia. Catatan host hanya mencakup panggilan obrolan pendamping yang tercatat.';

  @override
  String get companionMemoryUsageUnknown => 'Tidak diketahui';

  @override
  String get companionMemoryUsageExtract => 'Ekstraksi memori';

  @override
  String get companionMemoryUsageOrganize => 'Penggabungan memori';

  @override
  String get companionMemoryUsageChat => 'Obrolan';

  @override
  String get companionMemoryUsageWaiting => 'Menunggu catatan penggunaan';

  @override
  String get companionMemoryUsageIncomplete =>
      'Catatan penggunaan tidak lengkap; yang diketahui tetap disimpan';

  @override
  String get companionMemoryUsageInput => 'Input tanpa cache';

  @override
  String get companionMemoryUsageCacheRead => 'Baca cache';

  @override
  String get companionMemoryUsageCacheWrite => 'Tulis cache';

  @override
  String get companionMemoryUsageOutput => 'Output';

  @override
  String get companionMemoryUsageCost => 'Perkiraan biaya';

  @override
  String get companionMemoryUsageNotSent => 'Tidak dikirim secara lokal';

  @override
  String get companionMemoryUsageEmpty => 'Belum ada penggunaan yang tercatat';

  @override
  String get companionMemoryHostUnsupported =>
      'Host ini agak ketinggalan, jadi di sini dia belum bisa mengingat apa yang Anda bicarakan. Perbarui host untuk memperbaikinya.';

  @override
  String get companionMemoryPostponedDone =>
      'Oke, kita lanjutkan saat Anda punya waktu baru.';

  @override
  String get companionTasksTitle => 'Tugas';

  @override
  String get companionTasksEmpty =>
      'Anda belum meminta saya melakukan apa pun.';

  @override
  String get companionTasksEarlier => 'Tugas sebelumnya';

  @override
  String get companionTaskMissing => 'Saya tidak menemukan yang ini lagi.';

  @override
  String get companionTaskChanged =>
      'Ini diubah belakangan. Saya memakai yang terbaru.';

  @override
  String get companionReminderEdit => 'Ubah pengingat';

  @override
  String get companionReminderCancel => 'Jangan ingatkan saya';

  @override
  String get companionReminderText => 'Ingatkan Anda tentang';

  @override
  String get companionReminderWhen => 'Tanggal dan waktu';

  @override
  String get companionReminderWhenHint => 'Misalnya 2026-11-21 08:00';

  @override
  String get companionReminderZone => 'Zona waktu';

  @override
  String get companionReminderZoneHint => 'Misalnya Asia/Shanghai atau +08:00';

  @override
  String get companionReminderQueued =>
      'Oke, permintaan pengingatnya sudah saya simpan. Saya belum memastikan sudah terpasang.';

  @override
  String get companionReminderDone =>
      'Selesai. Saya akan mengingatkan tepat waktu.';

  @override
  String get companionReminderUnknown =>
      'Saya kurang yakin yang ini berhasil dipasang. Boleh cek alarm sistem Anda?';

  @override
  String get companionReminderFailed => 'Maaf, saya gagal memasang yang ini.';

  @override
  String get companionReminderCancelled =>
      'Oke, saya tidak akan mengingatkan Anda tentang ini.';

  @override
  String get companionReminderTextMissing => 'Apa yang harus saya ingatkan?';

  @override
  String get companionReminderDateMissing =>
      'Tanggal mana yang harus saya ingatkan?';

  @override
  String get companionReminderTimeMissing => 'Jam berapa pada hari itu?';

  @override
  String get companionReminderZoneMissing =>
      'Zona waktu mana yang harus dipakai?';

  @override
  String get companionReminderGap =>
      'Waktu itu terlewati pada hari tersebut (daylight saving). Pilih waktu lain?';

  @override
  String get companionReminderOverlap =>
      'Waktu itu terjadi dua kali pada hari tersebut. Mana yang dimaksud?';

  @override
  String get companionReminderFirst => 'Yang pertama';

  @override
  String get companionReminderSecond => 'Yang kedua';

  @override
  String get companionReminderNotificationsMissing =>
      'Sudah terpasang, tetapi notifikasi nonaktif, jadi saya tidak bisa menghubungi Anda saat waktunya. Aktifkan di pengaturan sistem.';

  @override
  String get companionReminderChannelMissing =>
      'Sudah terpasang, tetapi notifikasi pengingat nonaktif, jadi saya tidak bisa menghubungi Anda saat waktunya. Aktifkan di pengaturan sistem.';

  @override
  String get companionReminderGroupMissing =>
      'Sudah terpasang, tetapi grup notifikasi pengingat nonaktif, jadi saya tidak bisa menghubungi Anda saat waktunya. Aktifkan di pengaturan sistem.';

  @override
  String get companionReminderTimePassed =>
      'Waktu itu sudah lewat, jadi saya tidak mengingatkan terlambat.';

  @override
  String get companionReminderInvalidTime =>
      'Waktunya kurang jelas. Sebutkan lagi tanggal, jam, dan zona waktunya?';

  @override
  String get companionReminderCancelUnknown =>
      'Permintaan pembatalan tersimpan. Saya belum memastikan pengingat ini sudah dihapus.';

  @override
  String get companionReminderWhich => 'Mana yang Anda maksud? Ketuk di Tugas.';

  @override
  String get companionReminderSyntax =>
      'Sebutkan hari dan jam, misalnya “Ingatkan saya besok 08:00 untuk membawa KTP”.';

  @override
  String get companionReminderSaveFailed =>
      'Gagal menyimpan. Apa yang Anda tulis masih ada di sini. Coba lagi?';

  @override
  String get companionReminderSettings => 'Buka pengaturan sistem';

  @override
  String get companionReminderCheck => 'Muat ulang';

  @override
  String get companionReminderUnknownNotification =>
      'Pengingat ini mungkin sudah berbunyi. Saya tidak yakin.';

  @override
  String companionReminderUnhandled(String text) {
    return 'Saya belum bisa membantu bagian ini: $text';
  }

  @override
  String companionReminderCancelSource(String text) {
    return 'Batalkan pengingat untuk $text';
  }

  @override
  String get companionReminderNotHere =>
      'Yang ini tidak dipasang di ponsel ini, jadi saya tidak bisa mengubah atau membatalkannya di sini.';

  @override
  String get companionReminderPlatformUnavailable =>
      'Saya tidak bisa melihat pengingat ponsel Anda saat ini. Cek lagi sebentar?';

  @override
  String get companionReminderPastRegistration =>
      'Ini sudah dipasang sebelumnya.';

  @override
  String get companionLookupAccepted =>
      'Oke, saya akan mencarinya dan meletakkan hasilnya di Tugas.';

  @override
  String get companionLookupSyntax =>
      'Museum atau perpustakaan mana, dan hari kapan? Sebutkan nama lengkap dan tanggalnya.';

  @override
  String get companionLookupDateMissing =>
      'Tanggal mana yang harus saya cek? Berikan tanggal yang spesifik.';

  @override
  String get companionLookupZoneMissing =>
      'Di zona waktu apa? Sebutkan tanggal dan zona waktu bersamaan.';

  @override
  String get companionLookupWhich =>
      'Pencarian mana yang harus saya hapus? Ketuk di Tugas.';

  @override
  String get companionLookupQueued =>
      'Saya sedang mencarinya. Tunggu sebentar.';

  @override
  String get companionLookupDone => 'Ketemu. Sumber bacaannya ada di bawah.';

  @override
  String get companionLookupPartial =>
      'Sebagian ketemu, tapi saya masih belum bisa memastikan untuk hari itu.';

  @override
  String get companionLookupFailed =>
      'Kali ini saya tidak menemukan apa pun yang meyakinkan, jadi belum bisa menyimpulkan.';

  @override
  String get companionLookupUnknown =>
      'Jawabannya kurang jelas kali ini. Untuk sementara saya tidak akan mencarinya lagi.';

  @override
  String get companionLookupCancelled => 'Oke, saya tidak akan mencarinya.';

  @override
  String get companionLookupCancelUnknown =>
      'Permintaan berhenti tersimpan. Saya belum memastikan pencarian awalnya sudah berhenti.';

  @override
  String get companionLookupUnavailable =>
      'Saya tidak bisa menjangkau sumber mana pun untuk mencari ini sekarang, jadi belum ada jawaban.';

  @override
  String get companionLookupDeadline =>
      'Waktu yang kita sepakati sudah lewat, jadi saya berhenti di sini.';

  @override
  String get companionLookupInputLimit =>
      'Terlalu banyak yang harus dibaca sekaligus. Ini sumber yang saya baca.';

  @override
  String get companionLookupQueryLong =>
      'Nama itu agak panjang. Ada nama lebih singkat yang tidak akan tertukar?';

  @override
  String get companionLookupAnswerIncomplete =>
      'Halamannya ketemu, tapi belum saya rangkum. Ini sumber yang saya baca.';

  @override
  String get companionLookupNotHere =>
      'Ini tidak dicari di ponsel ini, jadi saya hanya bisa menunjukkan apa yang saya temukan.';

  @override
  String get companionLookupSources => 'Sumber bacaan';

  @override
  String get companionLookupSearchOnly =>
      'Hanya melihat cuplikan hasil pencarian; halaman tidak dibuka';

  @override
  String get companionLookupNoTitle => 'Tanpa judul';

  @override
  String get companionLookupCancel => 'Jangan cari';

  @override
  String get companionLookupSaveFailed => 'Gagal terkirim. Coba lagi sebentar?';

  @override
  String companionLookupCancelSource(String name) {
    return 'Batalkan pencarian untuk $name';
  }

  @override
  String companionLookupObservedAt(String time) {
    return 'Dibaca pada $time';
  }

  @override
  String companionLookupViewSources(String name) {
    return 'Lihat sumber bacaan · $name';
  }

  @override
  String get companionNotesTitle => 'Ubah catatan jadi daftar tugas';

  @override
  String get companionNotesView => 'Lihat';

  @override
  String get companionNotesSyntax =>
      'Catatan hari mana yang harus saya rapikan, dan apakah komputer boleh terus berjalan setelah Anda pergi? Setelah itu Anda bisa memilih foldernya.';

  @override
  String get companionNotesDateMissing =>
      'Tanggal, zona waktu, atau batas waktunya belum jelas. Sebutkan lagi?';

  @override
  String get companionNotesConnect =>
      'Hubungkan dulu komputer yang berisi catatan Anda, lalu pilih foldernya.';

  @override
  String get companionNotesOriginalHost =>
      'Ini ada di komputer yang sebelumnya Anda pakai. Hubungkan ke sana dan saya akan melanjutkannya.';

  @override
  String get companionNotesUnavailable =>
      'Komputer ini belum bisa mengerjakan ini sekarang.';

  @override
  String get companionNotesNoDirectory =>
      'Belum ada folder yang dipilih, jadi saya belum memulai.';

  @override
  String get companionNotesChooseDirectory => 'Pilih folder catatan';

  @override
  String get companionNotesChooseOutput => 'Pilih tempat menyimpan';

  @override
  String get companionNotesKeepDirectory => 'Folder catatan yang sama';

  @override
  String get companionNotesKeepOutput => 'Folder penyimpanan yang sama';

  @override
  String get companionNotesWhich =>
      'Mana yang harus saya hapus? Ketuk di Tugas.';

  @override
  String get companionNotesQueued => 'Baik. Menunggu komputer mengambilnya.';

  @override
  String get companionNotesRunning =>
      'Komputer sudah menerima tugas ini. Hasilnya belum siap.';

  @override
  String get companionNotesDone =>
      'Selesai. Daftar tugas disimpan sebagai file baru. Ketuk untuk membacanya.';

  @override
  String get companionNotesPartial =>
      'Berhenti di tengah. Anda bisa melihat apa yang sudah ada sejauh ini.';

  @override
  String get companionNotesFailed => 'Yang ini tidak berhasil.';

  @override
  String get companionNotesWaiting =>
      'Ini belum bisa dilanjutkan. Permintaannya masih ada di sini.';

  @override
  String get companionNotesUnknown =>
      'Saya kurang yakin apa yang terjadi di komputer sekarang.';

  @override
  String get companionNotesCancelUnknown =>
      'Permintaan berhenti tersimpan, tetapi saya belum memastikan komputer sudah berhenti. File yang sudah ditulis tetap ada.';

  @override
  String get companionNotesCancelled =>
      'Oke, saya sudah berhenti. File yang sudah ditulis tetap ada.';

  @override
  String get companionNotesPauseUnavailable =>
      'Anda minta berhenti saat Anda pergi, tapi saya tidak bisa memastikan sekarang apakah Anda sudah pergi, jadi saya belum mulai. Lebih baik tetap lanjut setelah Anda pergi?';

  @override
  String get companionNotesOpportunityLost =>
      'Saya terlewat menyerahkannya ke komputer, dan Anda bilang jangan menunggu sampai daring. Beri tahu saya jika masih ingin dikerjakan.';

  @override
  String get companionNotesDeadline =>
      'Batas waktu yang disepakati sudah lewat, jadi saya tidak akan melanjutkan.';

  @override
  String get companionNotesOriginalPending =>
      'Komputer menerima perubahan Anda. Beri waktu sebentar.';

  @override
  String get companionNotesSaveFailed =>
      'Gagal terkirim. Masih ada di sini. Coba lagi sebentar?';

  @override
  String get companionNotesModifiedDay =>
      'Saya akan mengubah catatan di folder ini yang diubah hari itu (Markdown dan teks biasa) jadi daftar tugas. File Anda tetap apa adanya.';

  @override
  String get companionNotesNoInputs =>
      'Tidak ada catatan di folder ini yang diubah hari itu, jadi tidak ada daftar tugas.';

  @override
  String get companionNotesOutputExists =>
      'Sudah ada file dengan nama itu, jadi saya membiarkannya. Pilih nama baru.';

  @override
  String get companionNotesFileCountLimit =>
      'Lebih dari 20 catatan cocok. Itu banyak. Coba folder yang lebih kecil, atau dibagi?';

  @override
  String get companionNotesFileSizeLimit =>
      'Satu catatan lebih dari 64 KiB, terlalu panjang bagi saya. Persempit; saya lebih baik tidak membaca setengahnya saja.';

  @override
  String get companionNotesTotalSizeLimit =>
      'Catatan-catatan ini total lebih dari 256 KiB. Persempit, atau dibagi?';

  @override
  String get companionNotesModelLimit =>
      'Itu lebih banyak daripada yang bisa saya baca sekaligus. Persempit; saya lebih baik tidak membaca setengahnya saja.';

  @override
  String get companionNotesPause => 'Berhenti saat saya pergi';

  @override
  String get companionNotesForegroundStart => 'Lanjutkan di sini';

  @override
  String get companionNotesForegroundReady =>
      'Saya akan minta komputer melanjutkan selama Anda tetap di sini. Saat Anda pergi, saya akan memintanya jeda; kita cek progresnya saat Anda kembali.';

  @override
  String get companionNotesForegroundUnknown =>
      'Progres komputer belum saya konfirmasi. Muat ulang untuk memeriksa.';

  @override
  String get companionNotesContinue => 'Lanjut setelah saya pergi';

  @override
  String get companionNotesAllowQueue => 'Jika komputer luring, tunggu';

  @override
  String get companionNotesNoQueue => 'Jika komputer luring, jangan tunggu';

  @override
  String get companionNotesApproval =>
      'Komputer memerlukan persetujuan Anda untuk melanjutkan.';

  @override
  String get companionNotesOpenFile => 'Baca daftar tugas';

  @override
  String get companionNotesFileMissing =>
      'Saya tidak menemukan file ini lagi, dan saya tidak membuat ulang.';

  @override
  String get companionNotesFileChanged =>
      'File ini diubah belakangan; sudah bukan yang saya tulis.';

  @override
  String get companionNotesFileUnknown =>
      'Saya tidak bisa membuka file ini sekarang.';

  @override
  String get companionNotesCancel => 'Jangan lakukan';

  @override
  String get companionNotesEdit => 'Ubah';

  @override
  String get companionNotesDate => 'Catatan hari apa';

  @override
  String get companionNotesFilename => 'Nama file baru (.md atau .txt)';

  @override
  String get companionNotesDeadlineField =>
      'Batas waktu baru (biarkan kosong untuk mempertahankan)';

  @override
  String get companionNotesClearDeadline => 'Tanpa batas waktu';

  @override
  String get companionNotesKeepDeadline => 'Batas waktu yang sama';

  @override
  String companionNotesSourceDirectory(String path) {
    return 'Catatan di: $path';
  }

  @override
  String companionNotesOutputDirectory(String path) {
    return 'Disimpan ke: $path';
  }

  @override
  String companionNotesDue(String time) {
    return 'Selesai sebelum $time';
  }

  @override
  String companionNotesCancelSource(String name) {
    return 'Batalkan tugas catatan untuk “$name”';
  }

  @override
  String companionNotesAmendSource(
    String date,
    String name,
    String deadline,
    String afterExit,
    String queue,
    String source,
    String output,
  ) {
    return 'Ubah tugas catatan: catatan dari $date, simpan sebagai “$name”, batas waktu: $deadline; $afterExit; $queue; $source; $output.';
  }

  @override
  String get companionNotesRetry => 'Biarkan komputer melanjutkan';

  @override
  String get companionNotesSubmitSaved => 'Serahkan ke komputer sekarang';

  @override
  String get companionNotesResendOriginal => 'Serahkan ke komputer lagi';

  @override
  String get companionNotesResendCancel =>
      'Beritahu komputer untuk berhenti lagi';

  @override
  String get companionNotesResendAmend => 'Kirim perubahan ke komputer lagi';

  @override
  String get companionMapChoose => 'Aplikasi peta mana yang ingin Anda pakai?';

  @override
  String get companionMapSystemChoice => 'Biarkan saya memilih di sistem';

  @override
  String get companionMapDone => 'Alamat sudah diserahkan ke aplikasi peta.';

  @override
  String get companionMapUnknown =>
      'Saya belum bisa memastikan apakah peta sudah terbuka. Saya tidak akan membukanya lagi otomatis.';

  @override
  String get companionMapCancelled =>
      'Pembukaan ini dibatalkan. Jika peta sudah terbuka, biarkan tetap terbuka.';

  @override
  String get companionMapUnavailable =>
      'Peta tidak tersedia saat ini. Anda tetap bisa menyalin alamatnya.';

  @override
  String get companionMapNotHere =>
      'Catatan ini dari sebelumnya. Anda bisa menyalin alamatnya atau membukanya lagi jika diperlukan sekarang.';

  @override
  String get companionMapFailed =>
      'Peta tidak terbuka. Alamatnya ada di sini untuk disalin.';

  @override
  String get companionMapChoiceWaiting =>
      'Layar pemilih aplikasi terbuka. Saya belum bisa memastikan peta mana yang menerima alamat itu.';

  @override
  String get companionMapWaiting =>
      'Peta belum terbuka kali ini. Alamatnya tersimpan.';

  @override
  String get companionMapQueued => 'Alamat tersimpan. Peta belum terbuka.';

  @override
  String get companionMapSyntax =>
      'Berikan satu alamat lengkap, misalnya: 在地图打开“文华路 18 号东门”. Pilih salah satu jika ada beberapa.';

  @override
  String get companionMapWhich =>
      'Alamat mana yang ingin Anda ubah atau buka lagi? Anda bisa memilihnya di tugas.';

  @override
  String get companionMapNoTarget =>
      'Tidak ada peta yang dipilih, jadi tidak ada yang terbuka.';

  @override
  String get companionMapSaveFailed =>
      'Saya tidak bisa memastikan apakah peta terbuka. Saya tidak akan mencoba lagi otomatis.';

  @override
  String companionMapTarget(String label) {
    return 'Peta terpilih: $label';
  }

  @override
  String get companionMapCopy => 'Salin alamat asli';

  @override
  String get companionMapView => 'Lihat alamat';

  @override
  String get companionMapReopen => 'Buka lagi';

  @override
  String get companionMapCancel => 'Batalkan pembukaan ini';

  @override
  String get companionMapReopenSource => 'Buka alamat ini di peta lagi';

  @override
  String get companionMapCancelSource =>
      'Batalkan pembukaan alamat ini di peta';

  @override
  String get companionFindTitle => 'Cari draf';

  @override
  String get companionFindSyntax =>
      'Katakan folder mana yang dicari di level ini, kapan draf diubah, dan apakah boleh lanjut setelah Anda pergi. Sertakan batas waktu jika ada.';

  @override
  String get companionFindWhich =>
      'Pencarian mana yang ingin Anda hentikan? Anda bisa memilihnya di tugas.';

  @override
  String get companionFindConnect =>
      'Belum ada folder yang dipilih di komputer ini. Hubungkan dan pilih dulu.';

  @override
  String get companionFindSavedDirectory => 'Pilih folder yang pernah dipakai';

  @override
  String get companionFindSeven => 'Maksud Anda jam tujuh pagi atau malam?';

  @override
  String get companionFindMorningSeven => '07:00 pagi';

  @override
  String get companionFindEveningSeven => '19:00 malam';

  @override
  String get companionFindDeadlineMissing =>
      'Batas waktunya belum pasti, jadi pencarian ini belum dimulai.';

  @override
  String companionFindChooseDirectory(String name) {
    return 'Pilih folder “$name”';
  }

  @override
  String get companionFindChooseAgain => 'Pilih folder lain';

  @override
  String get companionFindKeepDirectory => 'Pakai folder yang sama';

  @override
  String get companionFindUnavailable =>
      'Komputer ini belum bisa mencari dan membuka draf Anda.';

  @override
  String get companionFindNoDirectory =>
      'Belum ada folder yang dipilih, jadi pencarian ini belum dimulai.';

  @override
  String get companionFindDone => 'Pencarian selesai. Hasilnya di bawah.';

  @override
  String get companionFindPartial =>
      'Saya tidak bisa menyelesaikan seluruh pencarian. Draf yang ketemu dan bagian yang belum selesai tercantum di bawah.';

  @override
  String get companionFindFailed =>
      'Pencarian ini tidak bisa diselesaikan. Catatan sebelumnya tetap ada.';

  @override
  String get companionFindWaiting =>
      'Pencarian belum bisa dilanjutkan. Anda bisa cek lagi nanti.';

  @override
  String get companionFindCancelled =>
      'Pencarian sudah dihentikan. Hasil sebelumnya tetap ada.';

  @override
  String get companionFindCancelUnknown =>
      'Permintaan berhenti tersimpan, tapi saya belum memastikan komputer sudah berhenti. Hasil sebelumnya tetap ada.';

  @override
  String get companionFindCancel => 'Hentikan pencarian';

  @override
  String get companionFindCancelSource => 'Batalkan pencarian draf ini';

  @override
  String companionFindAmendSource(
    String date,
    String formats,
    String deadline,
    String afterExit,
    String queue,
    String source,
  ) {
    return 'Ubah pencarian ini: hanya file $formats yang diubah pada $date di level ini. Batas waktu: $deadline; $afterExit; $queue; $source.';
  }

  @override
  String get companionFindDate => 'Tanggal perubahan draf';

  @override
  String companionFindScope(String formats) {
    return 'Hanya file $formats yang diubah hari ini di level ini. File asli tidak diubah.';
  }

  @override
  String companionFindSourceDirectory(String path) {
    return 'Folder pencarian: $path';
  }

  @override
  String get companionFindReport => 'Draf yang ditemukan kali ini';

  @override
  String get companionFindPreviousReport => 'Hasil pencarian sebelumnya';

  @override
  String companionFindCoverage(
    String entries,
    String supported,
    String matches,
  ) {
    return 'Memeriksa $entries entri, termasuk $supported dalam format yang dipilih, dan menemukan $matches draf yang cocok dengan tanggal itu.';
  }

  @override
  String get companionFindEnumerationComplete =>
      'Nama file di level ini sudah diperiksa. Lihat di bawah file mana yang bisa dibuka. File yang ditambahkan saat pencarian berjalan mungkin tidak ikut tercakup.';

  @override
  String get companionFindEnumerationPartial =>
      'Beberapa bagian belum dicari tuntas.';

  @override
  String get companionFindEntryLimit =>
      'Pencarian ini memeriksa maksimal 200 entri. Entri sisanya belum diperiksa.';

  @override
  String get companionFindCandidateLimit =>
      'Lebih dari 20 draf cocok dengan tanggal itu. 20 pertama tercantum di sini.';

  @override
  String get companionFindEmpty =>
      'Tidak ada draf dalam format dan tanggal yang dipilih di area yang dicari.';

  @override
  String companionFindGap(String name) {
    return 'Bagian ini masih perlu diperiksa: $name';
  }

  @override
  String companionFindModified(String time) {
    return 'Diubah: $time';
  }

  @override
  String get companionFindWasOpenable =>
      'Draf ini bisa dibuka saat itu. Membukanya sekarang akan memeriksa apakah sudah berubah.';

  @override
  String get companionFindWasUnreadable =>
      'Draf ini tidak bisa dibaca saat itu.';

  @override
  String get companionFindOpenSource => 'Buka yang asli ini';

  @override
  String get companionFindSourceOffline =>
      'Daftarnya masih ada. Hubungkan ke komputer asli untuk membuka draf.';

  @override
  String get companionFindSourceMissing =>
      'Draf ini tidak ditemukan lagi. Daftar hasil pencarian sebelumnya tetap ada.';

  @override
  String get companionFindSourceChanged =>
      'Draf ini sudah diganti atau diubah. Saya tidak bisa memastikan masih draf yang sama.';

  @override
  String get companionFindSourceUnreadable =>
      'Draf ini tidak bisa dibuka sepenuhnya. Tidak diganti dengan file lain.';

  @override
  String get companionFindSourceUnknown =>
      'Draf ini tidak bisa dibuka sekarang. Hubungkan ke komputer asli lalu coba lagi.';

  @override
  String get companionFindDeadline =>
      'Batas waktu yang disepakati sudah lewat. Pencarian baru tidak akan dimulai. Hasil yang ada tetap di sini.';

  @override
  String get companionFindOriginalPending =>
      'Komputer menerima perubahan dan masih perlu mengonfirmasi pencarian awal.';

  @override
  String get companionFindUnknown =>
      'Saya belum memastikan apakah komputer menerima pencarian ini dan sampai mana progresnya.';

  @override
  String get companionCompareTitle => 'Bandingkan dua draf';

  @override
  String get companionCompareA => 'A · draf lebih awal';

  @override
  String get companionCompareB => 'B · draf lebih baru';

  @override
  String get companionCompareSyntax =>
      'Pilih A sebagai draf lebih awal dan B sebagai draf lebih baru, lalu katakan apakah harus menunggu komputer dan lanjut setelah Anda pergi. Sertakan batas waktu jika ada.';

  @override
  String get companionCompareWhich =>
      'Perbandingan mana yang harus dihentikan? Buka tugas itu lalu pilih Berhenti.';

  @override
  String get companionCompareDeadlineMissing =>
      'Batas waktunya belum jelas. Sebutkan tanggal, jam, dan zona waktu.';

  @override
  String get companionCompareUnavailable =>
      'Komputer ini belum bisa membandingkan dua draf.';

  @override
  String get companionCompareConnect =>
      'Hubungkan komputer asli dulu untuk memilih A dan B. Draf yang pernah dipilih belum tersedia luring.';

  @override
  String get companionCompareAmbiguousFile =>
      'Lebih dari satu draf terpilih punya nama ini. Hubungkan ke komputer asli untuk memilih ulang.';

  @override
  String get companionCompareNoInputs =>
      'Kedua draf asli belum dipilih, jadi perbandingan ini belum dimulai.';

  @override
  String get companionCompareOriginalHost =>
      'Kesepakatan dan hasil yang ada tetap disimpan. Hubungkan komputer asli untuk memeriksa lagi.';

  @override
  String get companionCompareSaveFailed =>
      'Perbandingan belum bisa dikonfirmasi. Cek lagi tugas ini nanti.';

  @override
  String companionCompareSaved(String side) {
    return 'Pilih $side yang pernah dipilih';
  }

  @override
  String companionCompareChooseDirectory(String side) {
    return 'Pilih folder yang berisi $side';
  }

  @override
  String companionCompareFilename(String side) {
    return 'Masukkan nama file untuk $side';
  }

  @override
  String get companionCompareFileLimit =>
      'Masukkan nama persis di dalam folder yang dipilih. File Markdown dan txt sampai 64 KiB setiapnya didukung. File asli tidak akan diubah.';

  @override
  String get companionCompareFilenameMissing => 'Masukkan nama file.';

  @override
  String get companionCompareQueued =>
      'Kedua draf tersimpan, menunggu komputer.';

  @override
  String get companionCompareRunning =>
      'Komputer sudah menerima tugas ini. Hasil perbandingan belum siap.';

  @override
  String get companionCompareDone => 'Perbandingan kedua draf sudah siap.';

  @override
  String get companionComparePartial =>
      'Perbandingan ini baru sebagian selesai. Perubahan terverifikasi dan bagian yang tersisa ditampilkan di bawah.';

  @override
  String get companionCompareCancelled =>
      'Perbandingan lanjutan dihentikan. Hasil perbandingan sebelumnya tetap ada.';

  @override
  String get companionCompareCancelUnknown =>
      'Permintaan berhenti tersimpan, tapi komputer belum mengonfirmasi. Hasil yang ada tetap ada.';

  @override
  String get companionCompareWaiting =>
      'Perbandingan ini belum bisa dilanjutkan. Pilihan dan kesepakatan asli tetap ada.';

  @override
  String get companionCompareUnknown =>
      'Progres komputer belum jelas. Perbandingan tidak akan dimulai ulang otomatis.';

  @override
  String get companionCompareFailed =>
      'Perbandingan tidak bisa diselesaikan. Tugas ini tidak mengubah file asli.';

  @override
  String get companionCompareDeadline =>
      'Batas waktu asli sudah lewat. Perbandingan ini tidak akan dijadwalkan ulang.';

  @override
  String get companionCompareOriginalPending =>
      'Perubahan tersimpan, tetapi kesepakatan perbandingan asli masih perlu disampaikan.';

  @override
  String get companionCompareReport => 'Perbandingan ini';

  @override
  String get companionCompareUnfinishedReport =>
      'Perbandingan yang belum selesai';

  @override
  String get companionComparePreviousReport => 'Perbandingan sebelumnya';

  @override
  String get companionCompareUnread => 'Draf ini belum dibaca sepenuhnya.';

  @override
  String get companionCompareChanged =>
      'Draf ini dibaca, tetapi versi aslinya tidak bisa dipastikan saat hasil disiapkan.';

  @override
  String get companionCompareIncomplete =>
      'Beberapa bagian belum selesai. Perubahan teks yang terverifikasi tetap disimpan.';

  @override
  String get companionCompareIdentical =>
      'Kedua draf yang dibaca untuk perbandingan ini tidak memiliki perubahan teks.';

  @override
  String companionCompareCoverage(String total, String shown) {
    return 'Perbandingan ini menemukan $total kelompok perubahan teks dan menampilkan $shown di antaranya.';
  }

  @override
  String get companionCompareSourceOrder =>
      'Perubahan terverifikasi di bawah mengikuti urutannya dalam teks. Prioritas latihan belum diurutkan.';

  @override
  String companionCompareDifference(String number) {
    return 'Perubahan teks $number';
  }

  @override
  String get companionCompareNoExcerpt =>
      'Tidak ada cuplikan sumber singkat yang bisa ditampilkan di sisi ini.';

  @override
  String get companionCompareSuggestions => 'Saran latihan';

  @override
  String companionComparePractice(String number, String practice) {
    return 'Perubahan $number: $practice';
  }

  @override
  String get companionCompareSuggestionsUnknown =>
      'Saran latihan belum dikonfirmasi. Perubahan teks terverifikasi tetap disimpan.';

  @override
  String get companionCompareSuggestionsMissing =>
      'Saran latihan belum siap. Perubahan teks terverifikasi tetap disimpan.';

  @override
  String companionCompareParagraph(String range) {
    return 'Paragraf $range';
  }

  @override
  String companionCompareBetween(String before, String after) {
    return 'Antara paragraf $before dan $after';
  }

  @override
  String companionCompareAfter(String number) {
    return 'Setelah paragraf $number';
  }

  @override
  String companionCompareBefore(String number) {
    return 'Sebelum paragraf $number';
  }

  @override
  String companionCompareLines(String range) {
    return 'Di dekat baris $range';
  }

  @override
  String get companionCompareCancel => 'Hentikan perbandingan';

  @override
  String get companionCompareCancelSource =>
      'Batalkan perbandingan ini dan simpan hasil yang sudah kembali.';

  @override
  String companionCompareAmendSource(
    String deadline,
    String exit,
    String queue,
    String inputs,
  ) {
    return 'Ubah perbandingan ini: $deadline; $exit; $queue; $inputs. Biarkan kedua file asli tidak berubah.';
  }

  @override
  String get companionCompareChooseAgain => 'Pilih A dan B lagi';

  @override
  String get companionCompareKeepInputs => 'Pakai A dan B yang semula dipilih';

  @override
  String get companionCompareNewDeadline =>
      'Batas waktu baru memakai zona waktu lokal dari perubahan ini. Biarkan kosong untuk mempertahankan batas waktu asli.';

  @override
  String get companionReceiptTitle => 'Tabel struk';

  @override
  String get companionReceiptSyntax =>
      'Sebutkan empat struk, nama buku kerja baru, dan apakah boleh lanjut setelah Anda pergi. Saya bisa membuat file baru, bukan menimpa yang lama.';

  @override
  String get companionReceiptUnavailable =>
      'Komputer ini belum bisa menyiapkan tabel struk ini.';

  @override
  String get companionReceiptConnect =>
      'Hubungkan komputer asli untuk memilih keempat struk dan folder keluaran. Saya tidak bisa menebak file asli yang belum pernah dipilih.';

  @override
  String get companionReceiptWhich =>
      'Tabel mana yang harus dihentikan? Buka tugas itu lalu batalkan di sana.';

  @override
  String get companionReceiptSaveFailed =>
      'Permintaan ini belum berhasil diserahkan. Kata-kata Anda disimpan untuk dicoba lagi.';

  @override
  String get companionReceiptOriginalHost =>
      'Hubungkan lagi komputer asli untuk melanjutkan atau memeriksa hasilnya.';

  @override
  String get companionReceiptNoInputs =>
      'Keempat struk dan folder keluaran belum semuanya dipilih. Belum ada yang diserahkan.';

  @override
  String companionReceiptInput(String index) {
    return 'Struk $index';
  }

  @override
  String companionReceiptSavedInput(String index) {
    return 'Pilih struk yang pernah dipilih untuk posisi $index';
  }

  @override
  String companionReceiptChooseDirectory(String index) {
    return 'Folder mana yang berisi struk $index?';
  }

  @override
  String companionReceiptFilename(String index) {
    return 'Nama file struk $index';
  }

  @override
  String companionReceiptFormats(String formats) {
    return 'Komputer ini bisa membaca $formats, maksimal 4 MiB setiapnya. Masukkan nama file di dalam folder yang dipilih.';
  }

  @override
  String get companionReceiptSavedOutput =>
      'Folder yang pernah dipilih mana yang harus menampung buku kerja baru?';

  @override
  String get companionReceiptQueued =>
      'Tersimpan di ponsel; belum diserahkan ke komputer.';

  @override
  String get companionReceiptRunning =>
      'Komputer menerima permintaan; buku kerja belum siap.';

  @override
  String get companionReceiptDone =>
      'Buku kerja baru siap dan kolom yang diminta sudah diverifikasi.';

  @override
  String get companionReceiptPartial =>
      'Buku kerja baru siap, dengan kolom yang belum diverifikasi dicatat di dalamnya.';

  @override
  String get companionReceiptCancelled =>
      'Tidak ada pekerjaan lanjutan. Buku kerja yang sudah ditulis tetap ada.';

  @override
  String get companionReceiptFailed =>
      'Buku kerja baru tidak bisa diserahkan. Hasil pengamatan yang sudah ada tetap tercantum di bawah.';

  @override
  String get companionReceiptWaiting =>
      'Tugas ini menunggu apa yang dibutuhkan; buku kerja belum siap.';

  @override
  String get companionReceiptUnknown =>
      'Belum jelas apakah buku kerja sudah ditulis. Cek tugas asli sebelum membuat yang baru.';

  @override
  String get companionReceiptCancelUnknown =>
      'Permintaan berhenti tersimpan. Komputer asli masih perlu mengonfirmasi apakah buku kerja sudah ditulis.';

  @override
  String get companionReceiptNoFields =>
      'Keempat struk ini saat ini tidak punya kolom terverifikasi untuk buku kerja, jadi buku kerja kosong tidak dibuat.';

  @override
  String get companionReceiptOutputExists =>
      'Sudah ada file dengan nama itu. File itu tidak ditimpa; Anda bisa memilih nama baru.';

  @override
  String get companionReceiptDeadline =>
      'Batas waktu yang disepakati sudah lewat. Pekerjaan baru tidak dimulai, tetapi hasil sebelumnya masih bisa dicek.';

  @override
  String get companionReceiptOriginalPending =>
      'Komputer belum menerima permintaan asli lengkap dan belum akan memulai buku kerja.';

  @override
  String get companionReceiptReport => 'Kolom struk yang teramati';

  @override
  String get companionReceiptPreviousReport => 'Pengamatan struk sebelumnya';

  @override
  String companionReceiptCoverage(String count) {
    return 'Dalam hasil ini, $count dari empat struk memiliki kolom terverifikasi.';
  }

  @override
  String get companionReceiptImageScope =>
      'Hanya lapisan teks PDF yang dibaca. Tanggal atau kolom lain dalam gambar tetap belum diverifikasi.';

  @override
  String get companionReceiptUnread => 'File asli ini belum dibaca sepenuhnya.';

  @override
  String get companionReceiptParseFailed =>
      'Teks tidak bisa diekstraksi sepenuhnya dari file asli ini.';

  @override
  String get companionReceiptChanged =>
      'Versi asli tidak bisa dipastikan sebelum diterbitkan. Baris ini tidak bisa dianggap terverifikasi.';

  @override
  String get companionReceiptDate => 'Tanggal';

  @override
  String get companionReceiptItem => 'Item';

  @override
  String get companionReceiptAmount => 'Jumlah';

  @override
  String companionReceiptUnverified(String reason) {
    return 'Belum diverifikasi: $reason';
  }

  @override
  String get companionReceiptFieldUnknown =>
      'teks asli tidak menetapkan kolom ini';

  @override
  String companionReceiptSourcePosition(String from, String to) {
    return 'Baris $from–$to';
  }

  @override
  String companionReceiptPdfPosition(String page, String from, String to) {
    return 'Halaman $page, baris teks hasil ekstraksi $from–$to';
  }

  @override
  String companionReceiptOpenWorkbook(String name) {
    return 'Buka $name';
  }

  @override
  String get companionReceiptOpenFailed =>
      'Buku kerja asli tidak bisa dibuka sekarang. Catatan penyelesaian sebelumnya tetap ada; tidak akan dibuat ulang otomatis.';

  @override
  String get companionReceiptChooseAgain => 'Pilih keempat struk lagi';

  @override
  String get companionReceiptKeepInputs => 'Pakai keempat struk yang sama';

  @override
  String get companionReceiptOutputName => 'Nama file buku kerja baru (.xlsx)';

  @override
  String get companionReceiptCancelSource =>
      'Batalkan tugas struk ini; hentikan pekerjaan yang belum selesai dan simpan buku kerja yang sudah ditulis.';

  @override
  String companionReceiptAmendSource(
    String name,
    String deadline,
    String afterExit,
    String queue,
    String inputs,
    String output,
  ) {
    return 'Ubah tugas struk ini untuk membuat $name; batas waktu: $deadline; setelah keluar: $afterExit; tunggu komputer: $queue; file asli: $inputs; folder keluaran: $output.';
  }

  @override
  String get companionReceiptNoText =>
      'Tidak ada lapisan teks yang bisa dipakai. Kolom dalam gambar tetap belum diverifikasi.';

  @override
  String get companionReceiptPassword =>
      'File asli memerlukan kata sandi dan tidak bisa dibaca.';

  @override
  String get companionReceiptPdfUnavailable =>
      'Komputer ini belum bisa mengekstrak teks PDF.';

  @override
  String get companionReceiptLimit =>
      'File melebihi batas ukuran, halaman, atau teks untuk tugas ini.';

  @override
  String get companionReceiptDateUnknown =>
      'Tanggal lengkap tidak bisa diverifikasi, atau tanggalnya ambigu.';

  @override
  String get companionReceiptItemUnknown =>
      'Keterangan item yang jelas tidak bisa diverifikasi.';

  @override
  String get companionReceiptAmountUnknown =>
      'Jumlah atau mata uang tidak bisa dipastikan.';

  @override
  String get companionReceiptKeepOutput => 'Pakai folder keluaran asli';

  @override
  String get companionReceiptPriorResult =>
      'Buku kerja dari kesepakatan sebelumnya ditemukan; kesepakatan baru belum selesai.';

  @override
  String get companionLegacyConversation =>
      'Percakapan lama (karakter tidak tercatat)';

  @override
  String get companionScreen => 'Tonton layar bersamaku';

  @override
  String get companionScreenHint =>
      'Dia menonton layar bersama Anda dan menyapa saat ada yang menarik perhatiannya; layarnya sendiri tidak disimpan, hanya beberapa komentar terakhirnya';

  @override
  String get companionScreenSwitch => 'Biarkan dia menonton bersama Anda';

  @override
  String get companionScreenNeedsAccess =>
      'Aktifkan dulu layanan aksesibilitas kontrol ponsel, atau biarkan dia merekam layar';

  @override
  String get companionScreenAllowProjection => 'Izinkan perekaman layar';

  @override
  String get companionScreenOpenAccessibility =>
      'Aktifkan aksesibilitas (disarankan)';

  @override
  String get companionScreenOpenAccessibilityHint =>
      'Membaca layar lebih baik dan bisa melihat gambar';

  @override
  String companionScreenMuted(String time) {
    return 'Senyap sampai $time';
  }

  @override
  String get companionScreenUnmute => 'Lanjutkan sekarang';

  @override
  String get companionScreenStatusOff => 'Mati';

  @override
  String companionScreenStatusWatching(String frequency) {
    return 'Menonton · $frequency';
  }

  @override
  String get companionScreenStatusBlind =>
      'Tidak bisa melihat layar — ketuk untuk mengizinkan';

  @override
  String get companionScreenStatusAway => 'Aktifkan “Tetap bersamaku” dulu';

  @override
  String get companionScreenVision => 'Izinkan gambar layar';

  @override
  String get companionScreenVisionHint =>
      'Gambar diperiksa untuk privasi dengan pengenalan teks di perangkat (OCR) lebih dulu, jadi harus aktif. Maksimal 512 piksel pada sisi terpanjang, tidak pernah disimpan';

  @override
  String get companionScreenVisionTextOnly =>
      'Cara tangkap ini hanya membaca teks; gambar memerlukan tangkapan aksesibilitas dengan pengenalan teks di perangkat aktif';

  @override
  String get companionScreenVisionModel => 'Model untuk gambar layar';

  @override
  String get companionScreenMemory => 'Ingat apa yang Anda tonton bersama';

  @override
  String get companionScreenMemoryHint =>
      'Apa yang Anda lihat bersama, apa yang dia katakan, dan bagaimana Anda menjawab menjadi memori bersama dan buku hariannya';

  @override
  String get companionScreenMemoryNotSaved =>
      'Pilihan ini tidak tersimpan dan bisa kembali setelah mulai ulang';

  @override
  String get companionScreenVisionChoose => 'Pilih model yang menerima gambar';

  @override
  String get companionScreenVisionAvailable =>
      'Model terpilih bisa melihat gambar; gambar hanya dikirim saat pengenalan teks di perangkat aktif, dan tidak pernah disimpan';

  @override
  String get companionScreenVisionChecking =>
      'Memeriksa model terpilih; untuk sementara teks saja';

  @override
  String get companionScreenVisionUnavailable =>
      'Koneksi atau model ini tidak bisa menerima gambar, jadi penonton layar memakai teks';

  @override
  String get companionScreenFrequency => 'Seberapa sering dia bicara';

  @override
  String get companionScreenQuiet => 'Tenang';

  @override
  String get companionScreenQuietHint => 'Jarang, hanya saat penting';

  @override
  String get companionScreenNormal => 'Normal';

  @override
  String get companionScreenNormalHint =>
      'Satu kata saat ada yang menarik perhatiannya';

  @override
  String get companionScreenChatty => 'Banyak bicara';

  @override
  String get companionScreenChattyHint => 'Lebih sering berbicara dengan Anda';

  @override
  String get companionScreenLive => 'Langsung';

  @override
  String get companionScreenLiveHint =>
      'Terus menonton dan bisa menyapa beberapa kali per menit';

  @override
  String get companionScreenPerHour => 'Maksimal kalimat per jam';

  @override
  String get companionScreenPerHourNone => 'Tanpa batas';

  @override
  String companionScreenPerHourCount(int count) {
    return '$count';
  }

  @override
  String get companionScreenUsageAccess =>
      'Beritahu dia aplikasi apa yang Anda pakai';

  @override
  String get companionScreenUsageAccessHint =>
      'Perekaman layar memerlukan ini untuk mengetahui aplikasi yang sedang Anda buka';

  @override
  String companionScreenCost(String amount) {
    return 'Sekitar ¥$amount hari ini';
  }

  @override
  String companionScreenCostAtLeast(String amount) {
    return 'Setidaknya ¥$amount hari ini';
  }

  @override
  String get companionNotices => 'Dia mengawasi notifikasi Anda';

  @override
  String get companionNoticesHint =>
      'Saat aplikasi yang Anda pilih mendapat notifikasi, dia melihatnya dan hanya bicara jika penting';

  @override
  String get companionNoticesNeedsAccess =>
      'Satu langkah lagi: biarkan DSH Go membaca notifikasi';

  @override
  String get companionNoticesAllow => 'Izinkan';

  @override
  String get companionNoticesApps => 'Aplikasi yang dia lihat';

  @override
  String get companionNoticesAppsEmpty =>
      'Setelah ini aktif, aplikasi yang mengirim notifikasi akan muncul di sini';

  @override
  String companionNoticesAppCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi dalam 7 hari terakhir',
      one: '1 aplikasi dalam 7 hari terakhir',
    );
    return '$_temp0';
  }

  @override
  String get companionNoticesQuiet => 'Belum ada notifikasi akhir-akhir ini';

  @override
  String companionNoticesToday(int received, int said) {
    String _temp0 = intl.Intl.pluralLogic(
      said,
      locale: localeName,
      other: '$said kali',
      one: 'satu kali',
    );
    return '$received notifikasi masuk hari ini · dia menyapa $_temp0';
  }

  @override
  String get companionNoticesFooter =>
      'Notifikasi dikirim ke model yang Anda siapkan untuknya (saat ini DeepSeek), dan hanya dari aplikasi yang Anda pilih. Teksnya sendiri tidak disimpan, hanya beberapa catatan yang dibuatnya, yang bisa Anda lihat dan hapus di halaman memori; ponsel ini juga menyimpan jumlah, penggunaan, dan penanda yang mencegah pengulangan. Dia tidak melihat saat ponsel terkunci.';

  @override
  String get companionNoticesFailed => 'Gagal terkirim; coba lagi';

  @override
  String get companionNoticeLevelOff => 'Nonaktif';

  @override
  String get companionNoticeLevelOffHint =>
      'Dia tidak membaca notifikasi aplikasi ini';

  @override
  String get companionNoticeLevelGlance => 'Sekilas';

  @override
  String get companionNoticeLevelGlanceHint =>
      'Hanya untuk memutuskan apakah perlu memberi tahu Anda; langsung dilupakan setelahnya';

  @override
  String get companionNoticeLevelRemember => 'Ingat';

  @override
  String get companionNoticeLevelRememberHint =>
      'Berita yang layak disimpan, ia catat';

  @override
  String get companionMemoryAll => 'Semua';

  @override
  String get companionMemoryFromNotices => 'Dari notifikasi';

  @override
  String get companionMemoryNoticesClear => 'Hapus semua';

  @override
  String get companionMemoryNoticesClearTitle =>
      'Lupakan apa yang dia lihat di notifikasi?';

  @override
  String get companionMemoryNoticesClearBody =>
      'Semua catatan yang dibuatnya dari notifikasi dihapus, dan hal yang sama tidak akan dicatat lagi.';

  @override
  String get companionPanelCompany => 'Menemani';

  @override
  String get companionPanelHer => 'Dia';

  @override
  String get companionPanelTalk => 'Percakapan';

  @override
  String get companionPanelMore => 'Lainnya';

  @override
  String get companionDrawerHere => 'Selalu di sini';

  @override
  String get companionDrawerRoom => 'Ruang pendamping';

  @override
  String get companionTabRoom => 'Ruang';

  @override
  String get companionTabMemory => 'Memori';

  @override
  String get companionTabTasks => 'Tugas';

  @override
  String get companionTabHer => 'Dia';

  @override
  String companionDrawerReminderToday(String time) {
    return 'Pengingat pukul $time';
  }

  @override
  String companionDrawerReminderTomorrow(String time) {
    return 'Besok $time';
  }

  @override
  String companionDrawerReminderLater(String date) {
    return 'Pengingat $date';
  }

  @override
  String companionRawEraseAsk(String quote) {
    return 'Hapus juga kata-kata aslinya — “$quote”? Tidak bisa dibatalkan.';
  }

  @override
  String companionRawEraseAskMany(String quote, int count) {
    return 'Hapus juga kata-kata aslinya — “$quote” dan $count baris semuanya? Tidak bisa dibatalkan.';
  }

  @override
  String get companionRawEraseYes => 'Hapus';

  @override
  String get companionRawEraseNo => 'Simpan';

  @override
  String get companionRawErased => 'Selesai, kata-kata aslinya juga hilang.';

  @override
  String get companionRawKept => 'Oke, kata-kata aslinya tetap ada.';

  @override
  String get companionRawEraseGone =>
      'Sudah terlambat kali ini; kata-kata aslinya masih ada.';

  @override
  String get companionSetupWorkshop => 'Cari di Workshop';

  @override
  String get companionRosterTitle => 'Para pendamping';

  @override
  String get companionRosterHere => 'Di ruang';

  @override
  String get companionRosterAdd => 'Tambah pendamping';

  @override
  String get companionRosterBring => 'Ajak dia ke ruang';

  @override
  String get companionRosterRemove => 'Hapus dari ponsel ini';

  @override
  String companionRosterRemoveConfirm(String name) {
    return 'Hapus “$name” dari ponsel ini? File-nya dihapus; memori dan pengingat tetap ada.';
  }

  @override
  String get companionMemoryPaused =>
      'Dia tidak bisa menyimpan memori baru sendiri saat ini';

  @override
  String get companionMemoryPausedKey =>
      'Mode ringan memerlukan kunci model di ponsel ini dulu';

  @override
  String get companionMemoryPausedModel => 'Obrolannya belum punya model';

  @override
  String get companionMemoryPausedTools =>
      'Model ini tidak bisa memakai alat memori—coba yang lain';

  @override
  String get companionMemoryPausedHost =>
      'Tidak dapat menjangkau host; setelah kembali, dia akan menyusul saat Anda bicara lagi';

  @override
  String get companionFloatSetup =>
      'Buka ruangnya untuk menyelesaikan pengaturannya.';

  @override
  String get companionFloatNotReady => 'Dia belum siap—buka ruangnya.';

  @override
  String get companionFloatCheckTurn =>
      'Itu tidak berhasil—buka ruangnya untuk melihat giliran ini.';

  @override
  String get companionFloatFailed =>
      'Giliran ini tidak selesai. Buka ruangnya untuk melihat di mana berhentinya.';

  @override
  String get companionScreenVisionFailed =>
      'Gambar gagal beberapa kali: pandangan yang gagal kembali ke teks, dan gambar dicoba lagi lain kali';

  @override
  String get companionAppearanceTitle => 'Tampilan ruangan';

  @override
  String get companionAppearanceSubtitle => 'Warna aksen, kecerahan, dan latar';

  @override
  String get companionAppearanceTheme => 'Warna aksen';

  @override
  String get companionAppearanceFollowApp => 'Ikuti aplikasi';

  @override
  String get companionAppearanceBrightness => 'Kecerahan';

  @override
  String get companionAppearanceBackdrop => 'Latar ruangan';

  @override
  String get companionBackdropTheme => 'Cahaya ambien';

  @override
  String get companionBackdropWater => 'Pemandangan laut';

  @override
  String get companionBackdropScene => 'Adegan pilihan';

  @override
  String get companionBackdropImage => 'Gambar khusus';

  @override
  String get companionSceneAurora => 'Malam aurora';

  @override
  String get companionSceneSunset => 'Senja hangat';

  @override
  String get companionSceneForest => 'Pinus berkabut';

  @override
  String get companionSceneSakura => 'Bulan sakura';

  @override
  String get companionBackdropPickImage => 'Pilih gambar';

  @override
  String get companionBackdropChangeImage => 'Ganti gambar';

  @override
  String get companionBackdropClearImage => 'Hapus gambar';

  @override
  String get companionBackdropBlur => 'Blur latar';

  @override
  String get companionBackdropDim => 'Lapisan latar';

  @override
  String get companionBackdropImageFailed =>
      'Tidak bisa memuat gambar itu. Coba file lain.';

  @override
  String get companionAppearanceReset => 'Atur ulang default';

  @override
  String get companionSpeechPullHint => 'Tarik ke bawah untuk riwayat';

  @override
  String get automaticDiagnosticsRecover => 'Pulihkan catatan lokal';

  @override
  String get automaticDiagnosticsRecoverHint =>
      'Hanya memulihkan catatan analisis di ponsel ini, melewati kegagalan yang tersimpan, dan tidak pernah mengirim ulang permintaan lama.';

  @override
  String get automaticDiagnosticsTitle => 'Analisis kegagalan otomatis';

  @override
  String get automaticDiagnosticsHint =>
      'Nonaktif secara default. Hanya lokal, di latar depan, dan saat engine siap. Kegagalan versi sama digabungkan selama 24 jam. Menonaktifkan menghentikan permintaan baru; data yang sudah dikirim tidak dapat ditarik kembali.';

  @override
  String get automaticDiagnosticsConsentTitle =>
      'Aktifkan analisis kegagalan otomatis?';

  @override
  String get automaticDiagnosticsConsent =>
      'Saat terjadi kegagalan, aplikasi mengirim versi yang disensor, fakta perangkat dan sistem, keadaan runtime, kategori kesalahan, tahap suara, dan alasan keluar prosesnya sendiri ke penyedia model yang dikonfigurasi di engine lokal Anda. Biaya model mungkin berlaku. Tidak ada teks obrolan, rekaman, kredensial, atau log mentah yang disertakan. Laporan tersimpan dalam percakapan analisis terpisah bersifat baca-saja tanpa mengubah obrolan Anda saat ini. Tidak ada perbaikan otomatis atau publikasi ke GitHub. Menonaktifkan atau mengganti host memblokir analisis baru dan mencoba menghentikan analisis yang berjalan; data yang sudah dikirim tidak dapat ditarik kembali.';

  @override
  String get automaticDiagnosticsEnable => 'Setuju dan aktifkan';

  @override
  String get automaticDiagnosticsOff => 'Nonaktif';

  @override
  String get automaticDiagnosticsWaiting =>
      'Menunggu koneksi lokal, latar depan, dan engine siap';

  @override
  String get automaticDiagnosticsReady => 'Aktif; menunggu kegagalan baru';

  @override
  String get automaticDiagnosticsCollecting =>
      'Mengumpulkan fakta kegagalan terstruktur';

  @override
  String get automaticDiagnosticsAnalyzing =>
      'Menganalisis dalam percakapan terpisah (maksimal 2 menit)';

  @override
  String get automaticDiagnosticsComplete => 'Analisis selesai';

  @override
  String get automaticDiagnosticsCancelled =>
      'Dihentikan atau terinterupsi; tidak ada retry otomatis';

  @override
  String get automaticDiagnosticsFailed =>
      'Analisis gagal; kegagalan ini tidak akan dicoba ulang otomatis';

  @override
  String get automaticDiagnosticsStoreFailed =>
      'Tidak dapat menyimpan pengaturan atau status diagnostik; analisis otomatis dihentikan';

  @override
  String get automaticDiagnosticsCancelFailed =>
      'Permintaan penghentian gagal; periksa percakapan laporan dan hentikan secara manual';

  @override
  String get automaticDiagnosticsViewReport =>
      'Lihat percakapan analisis terbaru';

  @override
  String get automaticDiagnosticsReportHint =>
      'Hanya terbuka saat diketuk; tidak pernah mengganggu obrolan Anda saat ini. Laporan mungkin masih berjalan atau terinterupsi.';

  @override
  String get automaticDiagnosticsReportTitle =>
      'Laporan analisis kegagalan otomatis';

  @override
  String get systemImeTitle => 'Diagnostik metode input sistem';

  @override
  String get systemImeOhosTitle => 'Geometri keyboard aplikasi ini';

  @override
  String get systemImeOhosCollect => 'Ekspor geometri keyboard terbaru';

  @override
  String get systemImeOhosPrivacy =>
      'Reproduksi dulu, lalu ekspor. Hanya 120 detik terakhir dari jendela utama aplikasi ini: keyboard yang muncul, tinggi, dan area yang ditutupinya (maksimal 64 entri); tanpa teks yang diketik atau log IME sistem.';

  @override
  String get systemImeOhosUnavailable =>
      'Jendela utama tidak tersedia saat ini; kembali ke obrolan lalu coba lagi';

  @override
  String get systemImeCollect => 'Ambil peristiwa terbaru';

  @override
  String get systemImePrivacy =>
      'Reproduksi dulu. Setiap percobaan memerlukan konfirmasi native: peristiwa tetap dari 120 detik terakhir, maksimal 64; tanpa isi input atau log mentah. Izin tidak pernah diminta otomatis.';

  @override
  String get systemImeEvidenceLimits =>
      'Permintaan tampil/sembunyi tidak membuktikan keyboard benar-benar terlihat. Hasil kosong atau kegagalan pengambilan tidak berarti sistem berperilaku normal.';

  @override
  String get systemImeNotCollected => 'Belum diambil';

  @override
  String get systemImeCollecting =>
      'Menunggu persetujuan atau hasil percobaan ini';

  @override
  String get systemImeRetained => 'Bukti tersimpan';

  @override
  String get systemImeNoEvents => 'Tidak ditemukan peristiwa yang cocok';

  @override
  String get systemImeUnavailable =>
      'Tidak ada kanal istimewa yang dipilih dan aktif';

  @override
  String get systemImeUnsupported =>
      'Versi atau kanal ini tidak mendukung pengambilan';

  @override
  String get systemImeDenied => 'Percobaan ini tidak disetujui';

  @override
  String get systemImeCancelled => 'Percobaan ini dibatalkan';

  @override
  String get systemImeBusy => 'Kanal sibuk; coba lagi nanti';

  @override
  String get systemImeTimeout => 'Pengambilan waktu habis; coba lagi';

  @override
  String get systemImeLimitExceeded =>
      'Batas pengambilan terlampaui; tidak ada peristiwa yang disimpan';

  @override
  String get systemImeFailed => 'Pengambilan gagal atau respons tidak valid';

  @override
  String get systemImeEventCount => 'Peristiwa tersimpan';

  @override
  String get systemImeCapturedAt => 'Diambil pada';

  @override
  String get systemImePermissions => 'Izin kontrol ponsel (opsional)';

  @override
  String get systemImePermissionsHint =>
      'Konfigurasikan kanal berhak istimewa hanya jika Anda mau; tidak wajib untuk diagnostik. Izin ponsel yang sudah ada bukan persetujuan untuk pengambilan ini.';

  @override
  String get systemImeClear => 'Hapus bukti dan batalkan pengambilan';

  @override
  String get systemImeMemory =>
      'Hanya di memori; dihapus saat restart. Pengambilan baru menggantikan bukti lama. Hanya disertakan dalam diagnostik AI manual atau ekspor ZIP. Menghapus tidak menarik kembali snapshot atau file yang sudah diekspor.';

  @override
  String get engineNewChatDefaultsLast =>
      'Default obrolan baru (pilihan terakhir)';

  @override
  String get engineNewChatDefaultsFixed => 'Default obrolan baru (tetap)';

  @override
  String get engineNewChatUseLast => 'Pilihan terakhir';

  @override
  String get engineNewChatUseFixed => 'Default tetap';

  @override
  String get engineNewChatDefaultsHint =>
      'Disimpan di host saat ini; hanya memengaruhi model dan tingkat berpikir pada obrolan baru. Izin memiliki default tersendiri dan tidak pernah mewarisi pemberian sementara dari sesi.';

  @override
  String get engineNewChatDefaultsLegacy =>
      'Engine ini hanya mendukung mengingat pilihan terakhir, bukan default tetap. Engine tidak dapat memastikan apakah default tersimpan saat mengganti model.';

  @override
  String get engineNewChatDefaultsUnsupported =>
      'Host ini tidak memiliki pengaturan model default yang dapat diubah';

  @override
  String get engineNewChatDefaultsSelectionUnavailable =>
      'Model atau tingkat berpikir ini tidak lagi tersedia. Pilih lagi.';

  @override
  String get engineNewChatDefaultsInheritedEffort =>
      'Pengaturan dasar host menentukan tingkat berpikir yang tidak bisa dihapus di sini untuk model non-berpikir. Perbarui konfigurasi host terlebih dahulu.';

  @override
  String get engineNewChatDefaultsSaving =>
      'Menyimpan dan mengonfirmasi default…';

  @override
  String get engineNewChatDefaultsUnconfirmed =>
      'Gagal mengonfirmasi seluruh default. Segarkan lalu periksa model dan tingkat berpikir; pengaturan dasar host atau klien lain mungkin mengubahnya.';

  @override
  String get engineModelDefaultSaveFailed =>
      'Model untuk obrolan ini berubah, tetapi default obrolan baru belum tersimpan. Periksa Pengaturan › Model lalu coba lagi.';

  @override
  String get engineAccountSignedIn => 'Masuk ke DeepSeek';

  @override
  String get engineAccountSignOutTitle => 'Keluar dari DeepSeek?';

  @override
  String get engineAccountSignOutBusy =>
      'Beberapa tugas sedang menggunakan model akun. Keluar akan menghentikannya segera. Obrolan dan file Anda tetap ada.';

  @override
  String get engineAccountSignOutBody =>
      'Model akun tidak akan tersedia. Obrolan, file, dan kunci API Anda tetap ada. Anda bisa masuk lagi kapan saja.';

  @override
  String get engineAccountSignOutUnknown =>
      'Tidak dapat memeriksa apakah ada tugas yang menggunakan model akun. Keluar akan menghentikan tugas tersebut jika ada.';

  @override
  String get engineAccountSignOutFailed => 'Gagal keluar. Coba lagi nanti.';

  @override
  String get engineAccountTitle => 'Akun';

  @override
  String get engineAccountRefresh => 'Segarkan';

  @override
  String get engineAccountDeepSeek => 'Akun DeepSeek';

  @override
  String get engineAccountProfileUnavailable => 'Detail akun belum bisa dimuat';

  @override
  String get engineAccountBalance => 'Saldo';

  @override
  String get engineAccountBalanceHint =>
      'Model akun dikenakan biaya ke saldo Anda';

  @override
  String get engineAccountBalanceEngineOff =>
      'Mulai engine untuk melihat saldo';

  @override
  String get engineAccountTopUp => 'Isi saldo';

  @override
  String get engineAccountUsageDetails => 'Rincian penggunaan';

  @override
  String get engineAccountToppedUpBalance => 'Saldo hasil isi ulang';

  @override
  String get engineAccountGrantedBalance => 'Saldo yang diberikan';

  @override
  String get engineAccountBalanceUnavailable => 'Saldo belum bisa dimuat';

  @override
  String get engineAccountNoKeyNeeded =>
      'Tidak perlu kunci API saat sudah masuk';

  @override
  String get engineAccountUnsupported =>
      'Engine ini tidak mendukung masuk dengan akun';

  @override
  String get engineAccountSignInDeepSeek => 'Masuk dengan DeepSeek';

  @override
  String get engineAccountAutoStart =>
      'Proses masuk akan memulai engine otomatis';

  @override
  String get engineAccountReplaceKey => 'Ganti kunci';

  @override
  String get engineAccountClearKeyTitle => 'Hapus kunci API?';

  @override
  String get engineAccountClearKeyBody =>
      'Menghapus kunci yang disimpan di aplikasi. Saat engine di ponsel ini berjalan, kunci di engine juga dihapus.';

  @override
  String get engineAccountBrowserFailed => 'Gagal membuka browser';

  @override
  String get engineAccountSignInSuccess => 'Sudah masuk';

  @override
  String get engineAccountAlmostReady => 'Hampir siap';

  @override
  String get engineAccountStartingEngine => 'Memulai engine';

  @override
  String get engineAccountOpenSignInNext =>
      'Halaman masuk akan terbuka berikutnya';

  @override
  String get engineAccountPreparingSignIn => 'Menyiapkan proses masuk';

  @override
  String get engineAccountOpenDeepSeekNext => 'Membuka halaman masuk DeepSeek';

  @override
  String get engineAccountFinishInBrowser =>
      'Selesaikan proses masuk di browser';

  @override
  String get engineAccountReturnToDsh => 'Kembali ke DSH Go setelah masuk';

  @override
  String get engineAccountFinishingSignIn => 'Menyelesaikan proses masuk';

  @override
  String get engineAccountSavingSignIn => 'Menyimpan detail masuk';

  @override
  String get engineAccountAwaitingResult => 'Masih menunggu proses masuk';

  @override
  String get engineAccountCopySignInLink => 'Salin tautan masuk';

  @override
  String get engineAccountReopenSignIn => 'Buka ulang halaman masuk';

  @override
  String get engineAccountCancelSignIn => 'Batalkan masuk';

  @override
  String get engineAccountSignInLinkCopied => 'Tautan masuk tersalin';

  @override
  String get engineAccountSigningIn => 'Sedang masuk';

  @override
  String get engineAccountSignedOut => 'Sudah keluar';

  @override
  String get engineAccountUsageFact =>
      'Penggunaan dikenakan biaya ke saldo akun';

  @override
  String get engineAccountBrowserFact =>
      'Masuk lewat browser. DSH tidak pernah melihat kata sandi Anda';

  @override
  String get engineAccountCredentialsFact =>
      'Kredensial masuk tetap di ponsel ini';

  @override
  String get engineSubagentTitle => 'Subagen';

  @override
  String get engineAgentLoopTitle => 'Loop agen';

  @override
  String get engineShellTitle => 'Eksekusi perintah';

  @override
  String get engineSearchTitle => 'Pencarian web';

  @override
  String get engineSearchNewApiBadge => 'API baru';

  @override
  String get engineGeneralTitle => 'Umum';

  @override
  String get engineSettingsTitle => 'Parameter engine';

  @override
  String get engineSettingsReadFailed => 'Gagal memuat pengaturan';

  @override
  String get engineSettingsRun => 'Runtime';

  @override
  String get engineSettingsPlugins => 'Plugin';

  @override
  String get engineSettingsPluginInventory => 'Daftar plugin';

  @override
  String get engineSettingsPluginStopped => 'Plugin tidak berjalan';

  @override
  String get engineSettingsEnablePlugin =>
      'Aktifkan untuk mengubah pengaturannya';

  @override
  String get engineSettingsNoEditableFields =>
      'Tidak ada pengaturan yang bisa diubah di sini';

  @override
  String get engineFieldRestoreDefault => 'Kembalikan ke default';

  @override
  String get engineFieldDecrease => 'Kurangi';

  @override
  String get engineFieldIncrease => 'Tambah';

  @override
  String get engineFieldRemove => 'Hapus';

  @override
  String get engineFieldShow => 'Tampilkan';

  @override
  String get engineFieldFromEnvironment =>
      'Disediakan oleh lingkungan saat mulai';

  @override
  String get engineFieldItem => 'item';

  @override
  String get engineFieldAlreadyAdded => 'Sudah ditambahkan';

  @override
  String get engineFieldEnterName => 'Masukkan nama';

  @override
  String get engineFieldEnterNumber => 'Masukkan angka';

  @override
  String get engineFieldValue => 'Nilai';

  @override
  String get engineFieldNew => 'Baru';

  @override
  String get engineFieldRequired => 'Wajib';

  @override
  String get engineGeneralMissing => 'Host ini tidak memiliki pengaturan umum';

  @override
  String get engineSettingsVersionRequired =>
      'Memerlukan DSH 0.2.1 atau lebih baru';

  @override
  String get engineGeneralWebDisplay => 'Tampilan web';

  @override
  String get engineGeneralWebSending => 'Pengiriman web';

  @override
  String get engineGeneralWebOnlyHint =>
      'Pengaturan ini hanya memengaruhi aplikasi web host ini, bukan obrolan native.';

  @override
  String get engineGeneralData => 'Data';

  @override
  String get engineSubagentModelsTitle => 'Model subagen';

  @override
  String get engineChatLogTitle => 'Log obrolan';

  @override
  String get engineThinkingTranslationTitle => 'Terjemahan proses berpikir';

  @override
  String get enginePluginIndexesTitle => 'Indeks pasar plugin';

  @override
  String get enginePermissionTitle => 'Izin';

  @override
  String get engineAgentPresetsTitle => 'Preset agen';

  @override
  String get engineDefaultModelTitle => 'Model default';

  @override
  String get engineWebAppearanceTitle => 'Tampilan web';

  @override
  String get engineLanguageTitle => 'Bahasa';

  @override
  String get engineFieldCommandTimeout => 'Batas waktu perintah';

  @override
  String get engineFieldMaxOutput => 'Batas keluaran';

  @override
  String get engineFieldMaxTimeout => 'Batas waktu permintaan maksimal';

  @override
  String get engineFieldMaxSpill => 'Batas file spill';

  @override
  String get engineFieldGracePeriod => 'Masa tunggu penghentian';

  @override
  String get engineFieldDefaultCwd => 'Direktori kerja default';

  @override
  String get engineFieldFollowChat => 'Ikuti obrolan';

  @override
  String get engineSubagentMaxDepth => 'Kedalaman rekursi maksimal';

  @override
  String get engineFieldLayersUnit => 'tingkat';

  @override
  String get engineSubagentMaxActive => 'Jumlah subagen aktif maksimal';

  @override
  String get engineFieldCountUnit => 'item';

  @override
  String get engineSubagentAllowModelChoice =>
      'Izinkan AI memilih model subagen';

  @override
  String get engineSubagentAllowedModels => 'Model yang tersedia';

  @override
  String get engineAgentMaxParallelCalls =>
      'Panggilan alat paralel per langkah';

  @override
  String get engineFieldSearchProvider => 'Layanan pencarian';

  @override
  String get engineFieldFetchProvider => 'Layanan pengambilan web';

  @override
  String get engineFieldBaseUrl => 'URL layanan';

  @override
  String get engineSearchMaxUses => 'Maksimal pencarian per permintaan';

  @override
  String get engineFieldTimesUnit => 'kali';

  @override
  String get engineSearchHelperModel => 'Model pembantu';

  @override
  String get engineFieldApiVersion => 'Versi API';

  @override
  String get engineFieldMaxTokens => 'Panjang keluaran maksimal';

  @override
  String get engineSearchResultsPerSearch => 'Hasil per pencarian';

  @override
  String get engineFieldResultsUnit => 'hasil';

  @override
  String get engineSearchSendOriginalQuestion =>
      'Sertakan pertanyaan asli Anda dalam pencarian';

  @override
  String get engineChatLogUpload => 'Unggah log obrolan ke DeepSeek';

  @override
  String get engineTranslationProvider => 'Layanan terjemahan';

  @override
  String get engineTranslationAccountPaid => 'Akun DeepSeek (berbayar)';

  @override
  String get engineTranslationApiPaid => 'API DeepSeek (berbayar)';

  @override
  String get engineTranslationTargetLanguage => 'Bahasa target';

  @override
  String get engineTranslationFollowLanguage => 'Ikuti bahasa antarmuka';

  @override
  String get engineTranslationLanguageHint =>
      'Masukkan auto atau kode bahasa, seperti zh, en, atau ja';

  @override
  String get enginePluginIndexSources => 'Sumber indeks';

  @override
  String get enginePluginIndexUrl => 'URL indeks';

  @override
  String get engineFieldHttpUrlHint => 'URL yang diawali http:// atau https://';

  @override
  String get enginePermissionNewChat => 'Izin obrolan baru';

  @override
  String get engineAgentDefaultPreset => 'Preset agen default';

  @override
  String get engineProviderTitle => 'Penyedia';

  @override
  String get engineModelTitle => 'Model';

  @override
  String get engineFieldReasoningEffort => 'Kedalaman berpikir';

  @override
  String get engineGeneralShowCodingView => 'Tampilkan tampilan kode';

  @override
  String get engineGeneralWorkDetails => 'Detail pekerjaan';

  @override
  String get engineFieldCompact => 'Ringkas';

  @override
  String get engineFieldStandard => 'Standar';

  @override
  String get engineFieldDetailed => 'Rinci';

  @override
  String get engineFieldVerbose => 'Sangat rinci';

  @override
  String get engineGeneralCollapseTiming => 'Kapan detail pekerjaan dilipat';

  @override
  String get engineGeneralOnCompletion => 'Saat selesai';

  @override
  String get engineGeneralOnNewMessage => 'Saat pesan baru';

  @override
  String get engineGeneralPerformanceUsage => 'Kinerja & penggunaan';

  @override
  String get engineGeneralLinkOpening => 'Buka tautan di';

  @override
  String get engineGeneralAppSidebar => 'Bilah samping aplikasi';

  @override
  String get engineGeneralDefaultBrowser => 'Browser default';

  @override
  String get engineGeneralBusySend => 'Kirim saat AI sedang bekerja';

  @override
  String get engineGeneralQueueSend => 'Antre';

  @override
  String get engineGeneralSteerSend => 'Arahkan';

  @override
  String get engineFieldTheme => 'Tema';

  @override
  String get engineFieldFontSize => 'Ukuran teks';

  @override
  String get engineFieldCodeFontSize => 'Ukuran font kode';

  @override
  String get engineFieldTerminalFontSize => 'Ukuran font terminal';

  @override
  String get engineFieldTextFont => 'Font teks';

  @override
  String get engineFieldCodeFont => 'Font kode';

  @override
  String get engineFieldTerminalFont => 'Font terminal';

  @override
  String get engineFieldInterfaceLanguage => 'Bahasa antarmuka';

  @override
  String get engineFieldSecondsUnit => 's';

  @override
  String get engineFieldBytesUnit => 'byte';

  @override
  String get engineFieldGreaterThanZero => 'Lebih dari 0';

  @override
  String get engineFieldEnterNumeric => 'Masukkan angka';

  @override
  String get engineFieldEnterInteger => 'Masukkan bilangan bulat';

  @override
  String get engineFieldInvalidFormat => 'Format tidak valid';

  @override
  String get engineFieldAddress => 'Alamat';

  @override
  String get engineFieldToken => 'Token';

  @override
  String get engineFieldService => 'Layanan';

  @override
  String get engineFieldTimeout => 'Batas waktu';

  @override
  String get engineFieldQuantity => 'Jumlah';

  @override
  String get engineFieldMaxUses => 'Maksimal penggunaan';

  @override
  String get engineFieldMaxRetries => 'Maksimal percobaan ulang';

  @override
  String get engineFieldConcurrency => 'Konkurensi';

  @override
  String get engineFieldInterval => 'Interval';

  @override
  String get engineFieldPrompt => 'Prompt';

  @override
  String get engineFieldSystemPrompt => 'Prompt sistem';

  @override
  String get engineFieldTemperature => 'Suhu';

  @override
  String get engineFieldDebugMode => 'Mode debug';

  @override
  String get engineFieldVerboseLogs => 'Log verbose';

  @override
  String get engineFieldPath => 'Path';

  @override
  String get engineFieldCwd => 'Direktori kerja';

  @override
  String get engineFieldCommand => 'Perintah';

  @override
  String get engineFieldArguments => 'Argumen';

  @override
  String get engineFieldEnvironment => 'Variabel lingkungan';

  @override
  String get engineFieldHeaders => 'Header';

  @override
  String get engineFieldProxy => 'Proxy';

  @override
  String get engineFieldAuto => 'Otomatis';

  @override
  String get engineFieldEnabled => 'Aktif';

  @override
  String get engineFieldOn => 'Aktif';

  @override
  String get engineFieldOff => 'Nonaktif';

  @override
  String get engineFieldLow => 'Rendah';

  @override
  String get engineFieldMedium => 'Sedang';

  @override
  String get engineFieldHigh => 'Tinggi';

  @override
  String get engineFieldMax => 'Maks';

  @override
  String get engineFieldNone => 'Tidak ada';

  @override
  String get engineFieldModified => 'Diubah';

  @override
  String get engineFieldLocked => 'Ditetapkan oleh file konfigurasi';

  @override
  String get engineFieldSharedWithModel => 'Dibagikan dengan model';

  @override
  String get engineFieldNotConfigured => 'Belum dikonfigurasi';

  @override
  String get engineFieldConfigured => 'Sudah dikonfigurasi';

  @override
  String get engineSettingsMissing =>
      'Host ini tidak memiliki pengaturan tersebut';

  @override
  String get engineSettingsPluginDisabled =>
      'Plugin yang diperlukan belum diaktifkan';

  @override
  String get engineSettingsReadOnly => 'Pengaturan engine bersifat hanya baca';

  @override
  String get engineSubagentSavedUnavailable =>
      'Tersimpan tetapi saat ini tidak tersedia';

  @override
  String get engineSubagentKeepOneModel => 'Pertahankan setidaknya satu model';

  @override
  String get engineSubagentLimits => 'Batas';

  @override
  String get engineSubagentModelSelection => 'Pemilihan model';

  @override
  String get engineSubagentPickFirstModel => 'Pilih model yang akan diterapkan';

  @override
  String get engineSubagentReadModelsFailed => 'Gagal memuat model';

  @override
  String get engineSubagentNoModels => 'Belum ada model yang tersedia';

  @override
  String get engineSubagentConnectModel => 'Tambah penyedia';

  @override
  String get engineSearchDeepSeek => 'Pencarian DeepSeek';

  @override
  String get engineSearchNewApi => 'API pencarian baru';

  @override
  String get engineProviderDeleteBody =>
      'Ini menghapus penyedia dan kunci API-nya. Obrolan yang menggunakannya akan memerlukan model lain.';

  @override
  String get engineProviderReadFailed => 'Gagal memuat penyedia';

  @override
  String get engineProviderGone => 'Penyedia ini sudah tidak ada';

  @override
  String get engineProviderProtocol => 'Protokol';

  @override
  String get engineProviderEnterKey => 'Masukkan kunci API';

  @override
  String get engineProviderIssues => 'Masalah';

  @override
  String get engineProviderRejectedConfig =>
      'Engine menolak beberapa pengaturan';

  @override
  String get engineProviderConnection => 'Koneksi';

  @override
  String get engineProviderHeaders => 'Header permintaan (opsional)';

  @override
  String get engineProviderHeadersWarning =>
      'Header disimpan sebagai teks biasa dan tidak disamarkan dalam log. Gunakan API Key atau referensi kredensial untuk kredensial sensitif.';

  @override
  String get engineProviderHeaderName => 'Nama';

  @override
  String get engineProviderHeaderValue => 'Nilai';

  @override
  String get engineProviderHeaderAdd => 'Tambah header';

  @override
  String get engineProviderHeaderInvalidName =>
      'Gunakan huruf, angka, atau simbol token HTTP pada nama header; tanpa spasi atau titik dua';

  @override
  String get engineProviderHeaderReserved =>
      'User-Agent ditetapkan oleh engine; hapus header ini';

  @override
  String get engineProviderHeaderLocked =>
      'Dikelola oleh engine; pengaturan yang ada tetap dipertahankan';

  @override
  String get engineProviderHeaderDuplicate =>
      'Nama header harus unik (tanpa membedakan huruf besar/kecil)';

  @override
  String get engineProviderHeaderInvalidValue =>
      'Gunakan nilai Latin-1 satu baris tanpa karakter kontrol (tab diperbolehkan)';

  @override
  String get engineProviderDefaultUrl => 'URL default';

  @override
  String get engineProviderKeyNotRequired => 'Tidak diperlukan';

  @override
  String get engineProviderNoModels => 'Belum ada model';

  @override
  String get engineProviderWebConfigured =>
      'Dikonfigurasi di DSH Web. Anda bisa melihat atau menghapusnya di sini';

  @override
  String get engineProviderDelete => 'Hapus penyedia';

  @override
  String get engineProviderConfigFile =>
      'Disediakan oleh file konfigurasi engine. Tidak bisa dihapus di sini';

  @override
  String get engineProviderTesting => 'Menguji';

  @override
  String get engineProviderTestConnection => 'Uji koneksi';

  @override
  String get engineProviderResponseTitle => 'Uji respons';

  @override
  String get engineProviderResponseTestHint =>
      'Kirim satu permintaan kecil ke setiap model';

  @override
  String get engineProviderResponseIntro =>
      'Kirim satu permintaan kecil ke setiap model. Yang menjawab bisa dipakai; yang tidak menjawab tidak bisa dipakai.';

  @override
  String get engineProviderResponseNotice =>
      'Uji ini memakai kuota atau biaya sesuai penyedia. Respons berhasil belum tentu gratis; cek tagihan penyedia.';

  @override
  String get engineProviderResponseStart => 'Uji semua model';

  @override
  String get engineProviderResponseStop => 'Hentikan';

  @override
  String get engineProviderResponseTesting => 'Menguji…';

  @override
  String engineProviderResponseProgress(int done, int total) {
    return 'Menguji $done dari $total';
  }

  @override
  String engineProviderResponseSummary(int ok, int failed) {
    return '$ok menjawab · $failed tidak menjawab';
  }

  @override
  String get engineProviderResponseOk => 'Ada respons';

  @override
  String get engineProviderResponseTimeout => 'Tidak ada respons · waktu habis';

  @override
  String get engineProviderResponseNetwork =>
      'Tidak ada respons · jaringan gagal';

  @override
  String get engineProviderResponseUnauthorized =>
      'Tidak ada respons · kunci ditolak';

  @override
  String get engineProviderResponsePayment =>
      'Tidak ada respons · perlu pembayaran';

  @override
  String get engineProviderResponseNotFound =>
      'Tidak ada respons · model tidak ditemukan';

  @override
  String get engineProviderResponseRateLimited =>
      'Tidak ada respons · batas/kuota';

  @override
  String engineProviderResponseHttp(int status) {
    return 'Tidak ada respons · HTTP $status';
  }

  @override
  String get engineProviderResponseNoModels =>
      'Penyedia ini belum punya model.';

  @override
  String get engineProviderResponseUnknownProtocol =>
      'Protokol penyedia tidak dikenal.';

  @override
  String get engineProviderResponseKeyHint =>
      'Isi jika kunci API belum tersimpan di ponsel';

  @override
  String get engineProviderResponseKeyStored =>
      'Kosongkan untuk memakai kunci yang tersimpan';

  @override
  String get engineProviderKeyFirst => 'Masukkan kunci API terlebih dahulu';

  @override
  String get engineProviderNoDiscoveredModels =>
      'Layanan tidak mencantumkan model apa pun. Tambahkan manual.';

  @override
  String get engineProviderNeedModel => 'Tambahkan setidaknya satu model';

  @override
  String get engineProviderEdit => 'Ubah penyedia';

  @override
  String get engineProviderAdd => 'Tambah penyedia';

  @override
  String get engineProviderBasicInfo => 'Info dasar';

  @override
  String get engineProviderNameHint => 'mis. Gateway saya';

  @override
  String get engineProviderCompatibleProtocol => 'Protokol yang kompatibel';

  @override
  String get engineProviderKeepStoredKey =>
      'Tersimpan. Biarkan kosong untuk mempertahankannya';

  @override
  String get engineProviderSaving => 'Menyimpan';

  @override
  String get engineProviderWaitingEngine => 'Menunggu engine';

  @override
  String get engineProviderFetchingModels => 'Mengambil model';

  @override
  String get engineProviderFetchModels => 'Ambil model';

  @override
  String get engineProviderAddManually => 'Tambah manual';

  @override
  String get engineProviderManualModel => 'Tambah model manual';

  @override
  String get engineProviderModelId => 'ID model';

  @override
  String get engineProviderSelectModels => 'Pilih model';

  @override
  String get engineProviderSearchModels => 'Cari model';

  @override
  String get engineProviderDeselectAll => 'Batalkan semua pilihan';

  @override
  String get engineProviderSelectAll => 'Pilih semua';

  @override
  String get engineProviderNoMatchingModels => 'Tidak ada model yang cocok';

  @override
  String get engineProviderAlreadyAdded => 'Ditambahkan';

  @override
  String get engineProviderReady => 'Siap';

  @override
  String get engineProviderMissingKey => 'Kunci API tidak ada';

  @override
  String get engineProviderMisconfigured => 'Konfigurasi tidak valid';

  @override
  String get engineProviderInactive => 'Belum diaktifkan';

  @override
  String get engineProviderConfiguredInWeb => 'Dikonfigurasi di Web';

  @override
  String get engineProvidersTitle => 'Model';

  @override
  String get engineProvidersNotConnected => 'Belum terhubung ke engine';

  @override
  String get engineProvidersStartEngine =>
      'Mulai engine untuk menambah penyedia';

  @override
  String get engineProvidersUnsupported =>
      'Host ini tidak mendukung penyedia kustom';

  @override
  String get engineProvidersNotConfiguredHere =>
      'Belum dikonfigurasi di host ini';

  @override
  String get engineProvidersSigningIn => 'Sedang masuk…';

  @override
  String get engineProvidersSignInOrKey => 'Masuk atau masukkan kunci API';

  @override
  String get engineProvidersOfficial => 'Resmi';

  @override
  String get engineProvidersChatGptOfficial => 'Langganan ChatGPT resmi';

  @override
  String get engineSubscriptionReconnectAccount => 'Masuk ke akun sebelumnya';

  @override
  String get engineSubscriptionUseAnotherAccount => 'Gunakan akun lain';

  @override
  String get engineSubscriptionPlanNotEnabled =>
      'Izin ini tidak mengizinkan model langganan ChatGPT.';

  @override
  String get engineSubscriptionRevocationUnconfirmed =>
      'Sudah keluar di ponsel ini, tetapi pencabutan izin di OpenAI tidak dapat dikonfirmasi.';

  @override
  String get engineProvidersSubscription => 'Langganan';

  @override
  String get engineProvidersCustom => 'Kustom';

  @override
  String get engineProvidersCompatibleHint =>
      'Layanan yang kompatibel dengan OpenAI dan Anthropic';

  @override
  String get engineProvidersReadOnly =>
      'Pengaturan engine bersifat hanya baca. Penyedia tidak dapat ditambahkan';

  @override
  String get engineSubscriptionSignOutBody =>
      'Model-modelnya akan dihapus dari pemilih model.';

  @override
  String get engineSubscriptionNoModels => 'Tidak ada model';

  @override
  String get engineSubscriptionModelsFailed => 'Gagal memuat model';

  @override
  String get engineSubscriptionPreparing => 'Menyiapkan…';

  @override
  String get engineSubscriptionCancelled => 'Proses masuk dibatalkan';

  @override
  String get engineSubscriptionIncomplete => 'Proses masuk belum selesai';

  @override
  String get engineSubscriptionWaitingSignIn => 'Menunggu proses masuk…';

  @override
  String get engineSubscriptionReopen => 'Buka ulang';

  @override
  String get engineSubscriptionCode => 'Kode verifikasi';

  @override
  String get engineSubscriptionWaitingVerification => 'Menunggu verifikasi…';

  @override
  String get engineSubscriptionCopyCode => 'Salin kode';

  @override
  String get engineSubscriptionOpenVerification => 'Buka verifikasi';

  @override
  String get engineSubscriptionPasteRedirect => 'Tempel URL hasil alihkan';

  @override
  String get engineSubscriptionPasteCode => 'Tempel kode otorisasi';

  @override
  String get engineSubscriptionPasteHere => 'Tempel di sini';

  @override
  String get engineSubscriptionConfirm => 'Konfirmasi';

  @override
  String get engineSubscriptionTryAgain => 'Coba lagi';

  @override
  String engineAccountWelcome(String name) {
    return 'Selamat datang, $name';
  }

  @override
  String engineLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tingkat',
      one: '1 tingkat',
    );
    return '$_temp0';
  }

  @override
  String engineFieldDefaultValue(String value) {
    return 'Default $value';
  }

  @override
  String engineFieldDefaultValueUnit(String value, String unit) {
    return 'Default $value $unit';
  }

  @override
  String engineFieldCurrentValue(String value) {
    return '$value saat ini';
  }

  @override
  String engineFieldRemoveItem(String name) {
    return 'Hapus $name';
  }

  @override
  String engineFieldAddItem(String item) {
    return 'Tambah $item';
  }

  @override
  String engineFieldItemIndex(int index) {
    return 'Item $index';
  }

  @override
  String engineFieldByteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count byte',
      one: '1 byte',
    );
    return '$_temp0';
  }

  @override
  String engineFieldHours(String value) {
    return '$value h';
  }

  @override
  String engineFieldMinutes(String value) {
    return '$value min';
  }

  @override
  String engineFieldSeconds(String value) {
    return '$value s';
  }

  @override
  String engineFieldMilliseconds(String value) {
    return '$value ms';
  }

  @override
  String engineFieldPositiveMax(String max) {
    return 'Lebih dari 0, maksimal $max';
  }

  @override
  String engineFieldMin(String min) {
    return 'Minimal $min';
  }

  @override
  String engineFieldMaxBound(String max) {
    return 'Maksimal $max';
  }

  @override
  String engineFieldBelowMin(String min) {
    return 'Harus minimal $min';
  }

  @override
  String engineFieldAboveMax(String max) {
    return 'Harus maksimal $max';
  }

  @override
  String engineFieldMultiple(String step) {
    return 'Harus kelipatan $step';
  }

  @override
  String engineFieldMinCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minimal $count karakter',
      one: 'Minimal 1 karakter',
    );
    return '$_temp0';
  }

  @override
  String engineFieldMaxCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maksimal $count karakter',
      one: 'Maksimal 1 karakter',
    );
    return '$_temp0';
  }

  @override
  String engineSubagentUnavailableProvider(String provider) {
    return '$provider · Saat ini tidak tersedia';
  }

  @override
  String engineProviderDeleteTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String engineProviderDeleteFailed(String error) {
    return 'Gagal menghapus: $error';
  }

  @override
  String engineProviderModelCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Model · $count',
      one: 'Model · 1',
    );
    return '$_temp0';
  }

  @override
  String engineProviderContext(String size) {
    return 'Konteks $size';
  }

  @override
  String engineProviderTestPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Terhubung · $count model terdaftar',
      one: 'Terhubung · 1 model terdaftar',
    );
    return '$_temp0';
  }

  @override
  String engineProviderCompletedUrl(String url) {
    return 'Selesai sebagai $url';
  }

  @override
  String engineProviderSaveFailed(String error) {
    return 'Gagal menyimpan: $error';
  }

  @override
  String engineProviderCandidateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secara total',
      one: '1 secara total',
    );
    return '$_temp0';
  }

  @override
  String engineProviderAddModels(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tambah $count model',
      one: 'Tambah 1 model',
    );
    return '$_temp0';
  }

  @override
  String engineProviderModels(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count model',
      one: '1 model',
    );
    return '$_temp0';
  }

  @override
  String engineProvidersSummary(int total, int ready) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total penyedia',
      one: '1 penyedia',
    );
    return '$_temp0 · $ready siap';
  }

  @override
  String engineProvidersAccount(String name) {
    return 'Akun · $name';
  }

  @override
  String engineProvidersSignedInAccount(String account) {
    return 'Sudah masuk · $account';
  }

  @override
  String engineSubscriptionSignIn(String provider) {
    return 'Masuk ke $provider';
  }

  @override
  String engineSubscriptionSignOutTitle(String provider) {
    return 'Keluar dari $provider?';
  }

  @override
  String engineSubscriptionSignOutFailed(String error) {
    return 'Gagal keluar: $error';
  }

  @override
  String engineSubscriptionCodeSemantics(String code) {
    return 'Kode verifikasi $code';
  }

  @override
  String engineFieldItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String engineFieldUseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali',
      one: '1 kali',
    );
    return '$_temp0';
  }

  @override
  String engineFieldResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hasil',
      one: '1 hasil',
    );
    return '$_temp0';
  }

  @override
  String engineFieldMinCharactersDecimal(String bound) {
    return 'Minimal $bound karakter';
  }

  @override
  String engineFieldMaxCharactersDecimal(String bound) {
    return 'Maksimal $bound karakter';
  }

  @override
  String engineLayerValue(String value) {
    return '$value tingkat';
  }

  @override
  String engineFieldEnterPositiveRange(String max) {
    return 'Masukkan angka lebih dari 0 dan tidak lebih dari $max';
  }

  @override
  String engineFieldEnterBoundedRange(String min, String max) {
    return 'Masukkan angka dari $min sampai $max';
  }

  @override
  String get engineModelTokenLimits => 'Batas token';

  @override
  String get engineModelContextLength => 'Panjang konteks';

  @override
  String get engineModelContextOverrideHint =>
      'Kosong memakai angka dari katalog. Nilai yang lebih besar dipakai engine untuk menghitung tekanan konteks dan pemampatan.';

  @override
  String get engineModelMaxOutput => 'Keluaran maksimal';

  @override
  String engineModelDefaultSize(String size) {
    return 'Default $size';
  }

  @override
  String get engineModelCapabilities => 'Kemampuan';

  @override
  String get engineModelInputType => 'Input';

  @override
  String get engineModelInputText => 'Teks';

  @override
  String get engineModelInputTextImage => 'Teks + gambar';

  @override
  String get engineModelThinking => 'Berpikir';

  @override
  String get engineModelVision => 'Visi';

  @override
  String get engineModelLevels => 'Tingkat yang tersedia';

  @override
  String get engineModelNeedLevel => 'Pilih setidaknya satu tingkat';

  @override
  String get engineFieldEditOnWeb => 'Ubah item ini di web';

  @override
  String get engineSettingsHostChanged =>
      'Host berubah. Buka ulang pengaturan ini untuk mengubahnya.';

  @override
  String get engineSecretTargetChanged =>
      'Kolom ini berubah. Buka ulang untuk mengubahnya.';

  @override
  String engineSettingsGroupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pengaturan',
      one: '1 pengaturan',
    );
    return '$_temp0';
  }

  @override
  String get engineProviderPreset => 'Preset';

  @override
  String get engineProviderPresetNone => 'Manual';

  @override
  String get engineProviderPresetHint =>
      'Mengisi nama dan Base URL. API key tetap diisi sendiri.';

  @override
  String get engineProviderPresetSearchHint => 'Cari preset…';

  @override
  String get featuresCordisSubtitle =>
      'Plugin dinamis · Dihapus saat engine dimulai ulang';

  @override
  String get featuresCordisUnavailable => 'Cordis tidak tersedia di sini';

  @override
  String get featuresCordisRemoteUnavailable =>
      'Tidak tersedia melalui DSH Remote';

  @override
  String get featuresCordisReadFailed => 'Gagal memuat plugin';

  @override
  String get featuresCordisEmpty => 'Belum ada plugin dinamis';

  @override
  String get featuresCordisEmptyHint => 'Plugin muncul di sini setelah dibuat';

  @override
  String get featuresCurrentChat => 'Obrolan saat ini';

  @override
  String get featuresOtherChats => 'Obrolan lain';

  @override
  String featuresPresetDefaultSet(String name) {
    return 'Obrolan baru akan memakai “$name”';
  }

  @override
  String get featuresPresetDefaultFailed => 'Gagal menjadikan default';

  @override
  String featuresPresetDeleteTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String get featuresPresetDeleteHint =>
      'Preset ini tidak bisa dipakai untuk obrolan baru. Obrolan yang sudah berjalan tidak berubah.';

  @override
  String get featuresDeleted => 'Dihapus';

  @override
  String get featuresDeleteFailed => 'Gagal menghapus';

  @override
  String get featuresPresetAlreadyDefault => 'Default untuk obrolan baru';

  @override
  String get featuresPresetSetDefault => 'Pakai untuk obrolan baru';

  @override
  String get featuresPresetViewConfig => 'Lihat konfigurasi';

  @override
  String get featuresPresetDuplicate => 'Duplikat preset';

  @override
  String get featuresPresetDefaultDeleteHint =>
      'Jadikan preset lain sebagai default untuk obrolan baru dulu';

  @override
  String get featuresAgentPresets => 'Preset agen';

  @override
  String get featuresAgentPresetsSubtitle =>
      'Alat dan perilaku untuk obrolan baru';

  @override
  String get featuresNew => 'Baru';

  @override
  String get featuresPresetsReadFailed => 'Gagal memuat preset agen';

  @override
  String get featuresLoadFailed => 'Gagal memuat';

  @override
  String get featuresNewChatDefault => 'Default untuk obrolan baru';

  @override
  String get featuresEmptyDocument => '(Kosong)';

  @override
  String get featuresReadFailed => 'Gagal membaca';

  @override
  String featuresTodayTime(String time) {
    return 'Hari ini $time';
  }

  @override
  String featuresTomorrowTime(String time) {
    return 'Besok $time';
  }

  @override
  String featuresYesterdayTime(String time) {
    return 'Kemarin $time';
  }

  @override
  String featuresScheduleSummaryNext(String rule, String time) {
    return '$rule · Berikutnya $time';
  }

  @override
  String get featuresEnded => 'Berakhir';

  @override
  String featuresScheduleSummaryEnded(String time) {
    return 'Berakhir · Berjalan $time';
  }

  @override
  String featuresJobElapsed(String span) {
    return 'Berjalan selama $span';
  }

  @override
  String featuresJobDuration(String span) {
    return 'Butuh $span';
  }

  @override
  String get featuresPermissionReadOnly => 'Hanya baca';

  @override
  String get featuresPermissionWorkspaceWrite => 'Tulis di ruang kerja';

  @override
  String get featuresPermissionFullAccess => 'Akses penuh';

  @override
  String get featuresPermissionAutoReview => 'Tinjau otomatis';

  @override
  String get featuresPermissionCustom => 'Kustom';

  @override
  String get featuresPermissionReadOnlyHint => 'Lihat file tanpa mengubahnya';

  @override
  String get featuresPermissionWorkspaceWriteHint =>
      'Ubah file di ruang kerja; tanya dulu jika keluar dari ruang kerja';

  @override
  String get featuresPermissionFullAccessHint => 'Jalankan tanpa bertanya';

  @override
  String get featuresPermissionAutoReviewHint =>
      'Model meninjau setiap tindakan dan bertanya jika ragu';

  @override
  String get featuresPresetStandard => 'Mode standar';

  @override
  String get featuresPresetPtc => 'Mode PTC';

  @override
  String get featuresPresetMinimal => 'Mode minimal';

  @override
  String get featuresPresetCreator => 'Mode kreator';

  @override
  String get featuresPresetStandardDescription =>
      'Kode, file, dan riset untuk sebagian besar tugas';

  @override
  String get featuresPresetPtcDescription =>
      'Panggil alat secara batch, lalu saring, analisis, dan rangkum';

  @override
  String get featuresPresetMinimalDescription =>
      'Hanya terminal dan penampil gambar, untuk pengujian dan perbandingan';

  @override
  String get featuresPresetCreatorDescription =>
      'Minta agen menulis plugin untuk menyesuaikan DSH';

  @override
  String featuresHostUnreachable(String name) {
    return 'Tidak bisa terhubung ke “$name”';
  }

  @override
  String featuresHostConnecting(String name) {
    return 'Menghubungkan ke “$name”…';
  }

  @override
  String get featuresJobs => 'Tugas latar belakang';

  @override
  String get featuresJobsSubtitle => 'Dihapus saat engine dimulai ulang';

  @override
  String get featuresJobsReadFailed => 'Gagal memuat tugas latar belakang';

  @override
  String get featuresJobsEmpty => 'Tidak ada tugas latar belakang';

  @override
  String get featuresJobsEmptyHint =>
      'Perintah seperti server pengembangan muncul di sini';

  @override
  String featuresJobsEndedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Berakhir · $count',
      one: 'Berakhir · 1',
    );
    return '$_temp0';
  }

  @override
  String get featuresJobStopTitle => 'Hentikan tugas ini?';

  @override
  String get featuresJobAlreadyEnded => 'Tugas ini sudah berakhir';

  @override
  String get featuresJobStopFailed => 'Gagal menghentikan';

  @override
  String get featuresJobOutput => 'Output tugas';

  @override
  String get featuresOutput => 'Output';

  @override
  String featuresJobRecentLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris terakhir',
      one: '1 baris terakhir',
    );
    return '$_temp0';
  }

  @override
  String get featuresJobOutputSubject => 'Output tugas DSH';

  @override
  String get featuresJobOutputReadFailed => 'Gagal membaca output';

  @override
  String get featuresJobOutputWaiting => 'Menunggu output…';

  @override
  String get featuresJobOutputEmpty => 'Tidak ada output';

  @override
  String get featuresPermissionAutoTitle => 'Aktifkan tinjauan otomatis?';

  @override
  String get featuresPermissionAutoWarning =>
      'Model yang memutuskan apakah setiap tindakan diizinkan. Bisa salah.';

  @override
  String get featuresSwitchFailed => 'Gagal beralih';

  @override
  String get featuresPermissions => 'Izin';

  @override
  String get featuresPermissionsSubtitle =>
      'Pilih kapan harus bertanya sebelum menjalankan perintah atau mengubah file';

  @override
  String get featuresPermissionsReadFailed => 'Gagal memuat izin';

  @override
  String get featuresPermissionCustomHint =>
      'Memilih preset menggantikan izin kustom Anda';

  @override
  String get featuresModuleInstructions => 'Instruksi ruang kerja';

  @override
  String get featuresModuleTime => 'Kesadaran waktu';

  @override
  String get featuresModuleBash => 'Alat perintah Bash';

  @override
  String get featuresModulePersistentBash => 'Alat Bash persisten';

  @override
  String get featuresModulePowerShell => 'Alat perintah PowerShell';

  @override
  String get featuresModuleFiles => 'Alat baca/tulis file';

  @override
  String get featuresModuleFileSearch => 'Alat pencarian file';

  @override
  String get featuresModuleJobs => 'Alat tugas latar belakang';

  @override
  String get featuresModuleSchedule => 'Alat otomatisasi';

  @override
  String get featuresModuleLocalSkills => 'Pemuatan keterampilan lokal';

  @override
  String get featuresModuleSkillTool => 'Alat pemuatan keterampilan';

  @override
  String get featuresModuleGoalCommand => 'Perintah manajemen tujuan';

  @override
  String get featuresModuleGoalTool => 'Alat manajemen tujuan';

  @override
  String get featuresModulePlan => 'Mode rencana';

  @override
  String get featuresModuleCompaction => 'Pemadatan konteks';

  @override
  String get featuresModuleCompactCommand => 'Perintah pemadatan konteks';

  @override
  String get featuresModuleAskUser => 'Alat bertanya kepada pengguna';

  @override
  String get featuresModuleTodo => 'Alat daftar tugas';

  @override
  String get featuresModuleWeb => 'Alat pencarian dan pengambilan web';

  @override
  String get featuresModulePresent => 'Alat penyerahan file';

  @override
  String get featuresModuleCordis => 'Alat pencarian API plugin';

  @override
  String get featuresModuleSubagent => 'Alat delegasi subagen';

  @override
  String get featuresModuleSubagentControl => 'Alat kontrol subagen';

  @override
  String get featuresModuleWorkflow => 'Alat alur kerja';

  @override
  String get featuresModulePluginManager => 'Alat manajemen plugin';

  @override
  String get featuresModulePluginMarket => 'Alat pasar plugin';

  @override
  String get featuresModuleToolCalls => 'Gaya panggilan alat';

  @override
  String get featuresModuleTerminal => 'Layanan terminal persisten';

  @override
  String get featuresModulePersona => 'Persona agen';

  @override
  String get featuresGroupDelegation => 'Delegasi subagen';

  @override
  String get featuresGroupTerminal => 'Terminal persisten';

  @override
  String get featuresPresetIdRequired => 'Masukkan ID';

  @override
  String get featuresPresetIdLength => 'Maksimal 40 karakter';

  @override
  String get featuresPresetIdFormat =>
      'Gunakan huruf kecil, angka, dan tanda hubung';

  @override
  String get featuresPresetIdTaken => 'ID ini sudah dipakai';

  @override
  String featuresPresetCopyName(String name) {
    return '$name salinan';
  }

  @override
  String get featuresPresetBasedOn => 'Berdasarkan';

  @override
  String get featuresNameRequired => 'Masukkan nama';

  @override
  String get featuresCreatorOpenFailed => 'Gagal membuka mode kreator';

  @override
  String get featuresPresetNameHint => 'Misalnya: Tinjauan kode';

  @override
  String get featuresPresetId => 'ID';

  @override
  String get featuresPresetIdHint => 'Huruf kecil, angka, dan tanda hubung';

  @override
  String get featuresPresetDescription => 'Deskripsi';

  @override
  String get featuresPresetDescriptionHint =>
      'Jelaskan kegunaannya dalam satu kalimat';

  @override
  String get featuresPresetConfigReadFailed =>
      'Gagal memuat konfigurasi preset';

  @override
  String get featuresPresetCreateTitle => 'Preset agen baru';

  @override
  String get featuresPresetDuplicateTitle => 'Duplikat preset agen';

  @override
  String get featuresPresetEditTitle => 'Edit preset agen';

  @override
  String get featuresCreatorOpening => 'Membuka mode kreator';

  @override
  String get featuresWaitingEngine => 'Menunggu engine';

  @override
  String get featuresCreatorUnavailable => 'Mode kreator tidak tersedia';

  @override
  String get featuresPresetStartUpdate => 'Mulai memperbarui';

  @override
  String get featuresPresetStartCreate => 'Mulai membuat';

  @override
  String get featuresPresetSystemPrompt => 'Prompt sistem';

  @override
  String get featuresPresetSystemPromptHint =>
      'Siapa Anda dan bagaimana Anda bekerja';

  @override
  String get featuresPresetReplaceSystemPrompt => 'Ganti seluruh prompt sistem';

  @override
  String get featuresPresetTools => 'Alat';

  @override
  String get featuresSkills => 'Keterampilan';

  @override
  String get featuresPresetContextModes => 'Konteks dan mode';

  @override
  String get featuresCronMinute => 'Menit';

  @override
  String get featuresCronHour => 'Jam';

  @override
  String get featuresDate => 'Tanggal';

  @override
  String get featuresCronMonth => 'Bulan';

  @override
  String get featuresCronWeekday => 'Hari dalam minggu';

  @override
  String get featuresCronRequired => 'Masukkan ekspresi Cron 5 bidang';

  @override
  String get featuresCronWhitespace =>
      'Tidak boleh ada spasi di awal atau akhir';

  @override
  String featuresCronFieldCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dibutuhkan 5 bidang, dapat $count',
      one: 'Dibutuhkan 5 bidang, dapat 1',
    );
    return '$_temp0';
  }

  @override
  String featuresCronInvalidField(int index, String name) {
    return 'Bidang $index ($name) tidak valid';
  }

  @override
  String get featuresWeekdayMon => 'Sen';

  @override
  String get featuresWeekdayTue => 'Sel';

  @override
  String get featuresWeekdayWed => 'Rab';

  @override
  String get featuresWeekdayThu => 'Kam';

  @override
  String get featuresWeekdayFri => 'Jum';

  @override
  String get featuresWeekdaySat => 'Sab';

  @override
  String get featuresWeekdaySun => 'Min';

  @override
  String get featuresMonthJan => 'Januari';

  @override
  String get featuresMonthFeb => 'Februari';

  @override
  String get featuresMonthMar => 'Maret';

  @override
  String get featuresMonthApr => 'April';

  @override
  String get featuresMonthMay => 'Mei';

  @override
  String get featuresMonthJun => 'Juni';

  @override
  String get featuresMonthJul => 'Juli';

  @override
  String get featuresMonthAug => 'Agustus';

  @override
  String get featuresMonthSep => 'September';

  @override
  String get featuresMonthOct => 'Oktober';

  @override
  String get featuresMonthNov => 'November';

  @override
  String get featuresMonthDec => 'Desember';

  @override
  String featuresWeekdayName(String day) {
    return '$day';
  }

  @override
  String featuresCronWeekdayRange(String first, String last) {
    return '$first–$last';
  }

  @override
  String featuresCronEveryDay(String months) {
    return 'Setiap hari$months';
  }

  @override
  String featuresCronMonthDays(String days, String months) {
    return 'Setiap bulan pada $days$months';
  }

  @override
  String featuresCronMonthDaysAndWeekdays(
    String days,
    String weekdays,
    String months,
  ) {
    return 'Setiap bulan pada $days, jika $weekdays$months';
  }

  @override
  String featuresCronMonthDaysOrWeekdays(
    String days,
    String weekdays,
    String months,
  ) {
    return 'Setiap bulan pada $days atau $weekdays$months';
  }

  @override
  String featuresCronHourRange(String first, String last) {
    return '$first sampai $last';
  }

  @override
  String get featuresEveryMinute => 'Setiap menit';

  @override
  String featuresCronEveryMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count menit',
      one: 'Setiap menit',
    );
    return '$_temp0';
  }

  @override
  String get featuresEveryHour => 'Setiap jam';

  @override
  String featuresCronHourlyMinutes(String minutes) {
    return 'Pada menit $minutes setiap jam';
  }

  @override
  String featuresCronHoursEveryMinute(String hours) {
    return 'Setiap menit pada jam $hours';
  }

  @override
  String featuresCronHoursEveryMinutes(String hours, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count menit pada jam $hours',
      one: 'Setiap menit pada jam $hours',
    );
    return '$_temp0';
  }

  @override
  String featuresCronEveryHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count jam',
      one: 'Setiap jam',
    );
    return '$_temp0';
  }

  @override
  String featuresCronHoursMinutes(String hours, String minutes) {
    return 'Pada menit $minutes jam $hours';
  }

  @override
  String get featuresRepeatDaily => 'Harian';

  @override
  String get featuresRepeatWeekdays => 'Hari kerja';

  @override
  String get featuresRepeatWeekly => 'Mingguan';

  @override
  String get featuresRepeatMonthly => 'Bulanan';

  @override
  String get featuresRepeatInterval => 'Interval';

  @override
  String get featuresRepeatOnce => 'Sekali';

  @override
  String get featuresRepeatAdvanced => 'Lanjutan';

  @override
  String get featuresRepeatCustom => 'Kustom';

  @override
  String get featuresIntervalSeconds => 'Detik';

  @override
  String get featuresZoneUnavailable => 'Zona waktu tidak tersedia';

  @override
  String get featuresChooseDay => 'Pilih minimal satu hari';

  @override
  String get featuresIntervalMinimum => 'Interval minimal 1';

  @override
  String get featuresMinimumMinute => 'Minimal 1 menit';

  @override
  String get featuresTimeDoesNotExist =>
      'Waktu ini tidak ada di zona waktu ini';

  @override
  String get featuresChooseFutureTime => 'Pilih waktu yang akan datang';

  @override
  String get featuresCronNeverRuns => 'Ekspresi ini tidak pernah berjalan';

  @override
  String featuresRuleDaily(String time) {
    return 'Setiap hari pukul $time';
  }

  @override
  String featuresRuleWeekdays(String time) {
    return 'Hari kerja pukul $time';
  }

  @override
  String featuresRuleWeekends(String time) {
    return 'Akhir pekan pukul $time';
  }

  @override
  String featuresRuleWeekly(String days, String time) {
    return 'Setiap $days pukul $time';
  }

  @override
  String featuresRuleMonthly(String days, String time) {
    return 'Setiap bulan pada $days pukul $time';
  }

  @override
  String get featuresRepeat => 'Ulangi';

  @override
  String get featuresChat => 'Obrolan';

  @override
  String get featuresWorkspace => 'Ruang kerja';

  @override
  String get featuresInstructionRequired => 'Masukkan instruksi';

  @override
  String featuresScheduleSaveError(String reason) {
    return 'Gagal menyimpan: $reason';
  }

  @override
  String featuresScheduleCreateError(String reason) {
    return 'Gagal membuat: $reason';
  }

  @override
  String get featuresScheduleNameHint => 'Misalnya: Pengingat rapat harian';

  @override
  String get featuresScheduleInstruction => 'Instruksi';

  @override
  String get featuresScheduleInstructionHint =>
      'Misalnya: Rangkum commit kemarin untuk saya';

  @override
  String get featuresScheduleRunTime => 'Waktu berjalan';

  @override
  String get featuresScheduleOpenChat => 'Lihat obrolan';

  @override
  String get featuresScheduleEditTitle => 'Edit otomatisasi';

  @override
  String get featuresScheduleCreateTitle => 'Otomatisasi baru';

  @override
  String get featuresScheduleSaving => 'Menyimpan';

  @override
  String get featuresScheduleCreating => 'Membuat di obrolan';

  @override
  String get featuresTime => 'Waktu';

  @override
  String get featuresNotSelected => 'Belum dipilih';

  @override
  String featuresMonthDaysLabel(String days) {
    return 'Hari $days';
  }

  @override
  String get featuresTimeZone => 'Zona waktu';

  @override
  String get featuresScheduleRunLocation => 'Berjalan di';

  @override
  String get featuresJustCreatedChat => 'Obrolan baru saja dibuat';

  @override
  String get featuresModel => 'Model';

  @override
  String get featuresRequestRefused => 'Engine tidak menerima permintaan ini';

  @override
  String get featuresScheduleNotFound => 'Otomatisasi ini sudah tidak ada';

  @override
  String get featuresScheduleEndedError =>
      'Otomatisasi ini telah berakhir dan tidak bisa diedit';

  @override
  String get featuresScheduleConflict =>
      'Otomatisasi ini baru saja berubah. Kembali lalu coba lagi.';

  @override
  String get featuresScheduleInvalidPrompt =>
      'Masukkan nama dan instruksi. Nama maksimal 120 karakter.';

  @override
  String get featuresScheduleInvalidTime => 'Waktu berjalan tidak valid';

  @override
  String get featuresScheduleIntervalTooShort => 'Interval minimal 1 menit';

  @override
  String get featuresScheduleTimeOutOfRange => 'Waktu di luar rentang';

  @override
  String get featuresScheduleSubagentError =>
      'Obrolan ini tidak bisa menerima otomatisasi';

  @override
  String get featuresEvery => 'Setiap';

  @override
  String get featuresCronExpression => 'Ekspresi Cron';

  @override
  String get featuresCronFieldGuide => 'Menit  Jam  Hari  Bulan  Minggu';

  @override
  String featuresZoneTimeSuffix(String city) {
    return ' (waktu $city)';
  }

  @override
  String get featuresScheduleNextLocal => 'Berikutnya (waktu ponsel ini)';

  @override
  String get featuresScheduleNext => 'Berikutnya';

  @override
  String featuresMonthDayChoice(int day) {
    return 'Hari $day';
  }

  @override
  String get featuresZonesCommon => 'Umum';

  @override
  String get featuresZonesAll => 'Semua';

  @override
  String get featuresZoneSearchHint => 'Cari kota, zona waktu, atau offset UTC';

  @override
  String get featuresZonesNoMatch => 'Tidak ada zona waktu yang cocok';

  @override
  String get featuresZoneUTC => 'Waktu Universal Terkoordinasi';

  @override
  String get featuresZoneShanghai => 'Shanghai';

  @override
  String get featuresZoneUrumqi => 'Urumqi';

  @override
  String get featuresZoneHongKong => 'Hong Kong';

  @override
  String get featuresZoneMacau => 'Makau';

  @override
  String get featuresZoneTaipei => 'Taipei';

  @override
  String get featuresZoneTokyo => 'Tokyo';

  @override
  String get featuresZoneSeoul => 'Seoul';

  @override
  String get featuresZoneSingapore => 'Singapura';

  @override
  String get featuresZoneKualaLumpur => 'Kuala Lumpur';

  @override
  String get featuresZoneBangkok => 'Bangkok';

  @override
  String get featuresZoneHoChiMinh => 'Kota Ho Chi Minh';

  @override
  String get featuresZoneJakarta => 'Jakarta';

  @override
  String get featuresZoneManila => 'Manila';

  @override
  String get featuresZoneKolkata => 'Kolkata';

  @override
  String get featuresZoneDubai => 'Dubai';

  @override
  String get featuresZoneJerusalem => 'Yerusalem';

  @override
  String get featuresZoneLondon => 'London';

  @override
  String get featuresZoneDublin => 'Dublin';

  @override
  String get featuresZoneLisbon => 'Lisbon';

  @override
  String get featuresZoneParis => 'Paris';

  @override
  String get featuresZoneBerlin => 'Berlin';

  @override
  String get featuresZoneMadrid => 'Madrid';

  @override
  String get featuresZoneRome => 'Roma';

  @override
  String get featuresZoneAmsterdam => 'Amsterdam';

  @override
  String get featuresZoneZurich => 'Zurich';

  @override
  String get featuresZoneStockholm => 'Stockholm';

  @override
  String get featuresZoneWarsaw => 'Warsawa';

  @override
  String get featuresZoneAthens => 'Athena';

  @override
  String get featuresZoneIstanbul => 'Istanbul';

  @override
  String get featuresZoneMoscow => 'Moskwa';

  @override
  String get featuresZoneCairo => 'Kairo';

  @override
  String get featuresZoneJohannesburg => 'Johannesburg';

  @override
  String get featuresZoneLagos => 'Lagos';

  @override
  String get featuresZoneNewYork => 'New York';

  @override
  String get featuresZoneToronto => 'Toronto';

  @override
  String get featuresZoneChicago => 'Chicago';

  @override
  String get featuresZoneDenver => 'Denver';

  @override
  String get featuresZonePhoenix => 'Phoenix';

  @override
  String get featuresZoneLosAngeles => 'Los Angeles';

  @override
  String get featuresZoneVancouver => 'Vancouver';

  @override
  String get featuresZoneAnchorage => 'Anchorage';

  @override
  String get featuresZoneMexicoCity => 'Kota Meksiko';

  @override
  String get featuresZoneBogota => 'Bogota';

  @override
  String get featuresZoneLima => 'Lima';

  @override
  String get featuresZoneSantiago => 'Santiago';

  @override
  String get featuresZoneSaoPaulo => 'Sao Paulo';

  @override
  String get featuresZoneBuenosAires => 'Buenos Aires';

  @override
  String get featuresZoneHonolulu => 'Honolulu';

  @override
  String get featuresZoneAuckland => 'Auckland';

  @override
  String get featuresZoneSydney => 'Sydney';

  @override
  String get featuresZoneMelbourne => 'Melbourne';

  @override
  String get featuresZoneBrisbane => 'Brisbane';

  @override
  String get featuresZonePerth => 'Perth';

  @override
  String get featuresScheduleCreated => 'Dibuat';

  @override
  String get featuresSchedulesReadFailed => 'Gagal memuat otomatisasi';

  @override
  String get featuresSchedulesEmpty => 'Belum ada otomatisasi';

  @override
  String get featuresSchedulesEmptyHint =>
      'Kirim ke obrolan dan jalankan otomatis pada waktu yang dijadwalkan';

  @override
  String get featuresScheduleNewTask => 'Otomatisasi baru';

  @override
  String get featuresSchedulesNoMatch => 'Tidak ada otomatisasi yang cocok';

  @override
  String get featuresSchedulesNoActive => 'Tidak ada otomatisasi aktif';

  @override
  String get featuresSchedulesNoEnded => 'Tidak ada otomatisasi yang berakhir';

  @override
  String get featuresSchedules => 'Otomatisasi';

  @override
  String get featuresSchedulesSubtitle =>
      'Dikirim ke obrolan asli pada waktu yang dijadwalkan';

  @override
  String get featuresSchedulesSearch => 'Cari otomatisasi';

  @override
  String featuresSchedulesAllCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semua $count',
      one: 'Semua 1',
    );
    return '$_temp0';
  }

  @override
  String get featuresScheduleUntitled => 'Otomatisasi tanpa nama';

  @override
  String get featuresScheduleSent => 'Dikirim ke obrolan';

  @override
  String get featuresView => 'Lihat';

  @override
  String get featuresSendFailed => 'Gagal mengirim';

  @override
  String get featuresScheduleDeleteTitle => 'Hapus otomatisasi ini?';

  @override
  String get featuresScheduleDeleteHint =>
      'Jadwal berikutnya berhenti dan riwayat berjalan dihapus. Obrolan asli tidak berubah.';

  @override
  String get featuresScheduleDeleted => 'Otomatisasi dihapus';

  @override
  String get featuresScheduleActive => 'Aktif';

  @override
  String get featuresScheduleRun => 'Jalankan';

  @override
  String get featuresScheduleNextRun => 'Berikutnya';

  @override
  String get featuresScheduleLastRun => 'Terakhir';

  @override
  String get featuresScheduleRule => 'Aturan';

  @override
  String get featuresScheduleLinkedChat => 'Obrolan tertaut';

  @override
  String get featuresScheduleChatDeleted => 'Obrolan dihapus';

  @override
  String get featuresScheduleEdit => 'Edit otomatisasi';

  @override
  String get featuresScheduleRunNow => 'Jalankan sekarang';

  @override
  String get featuresScheduleHistory => 'Riwayat berjalan';

  @override
  String get featuresScheduleNeverRun => 'Belum pernah berjalan';

  @override
  String get featuresScheduleHistoryUnavailable => 'Riwayat tidak tersedia';

  @override
  String get featuresScheduleHistoryReadFailed =>
      'Gagal memuat riwayat berjalan';

  @override
  String get featuresScheduleDelete => 'Hapus otomatisasi';

  @override
  String featuresExportSavedTo(String path) {
    return 'Disimpan ke $path';
  }

  @override
  String get featuresExportTitle => 'Ekspor log obrolan';

  @override
  String get featuresExportSubtitle => 'ZIP untuk masukan atau cadangan';

  @override
  String get featuresExportUnavailable =>
      'Tidak bisa mengekspor melalui koneksi ini';

  @override
  String get featuresExportRemoteHint =>
      'Log tidak tersedia melalui DSH Remote. Ekspor dari DSH Web di komputer Anda.';

  @override
  String get featuresExportShareHint =>
      'Lampirkan pada masukan atau kirim ke diri sendiri';

  @override
  String get featuresExportSaveDownloads => 'Simpan ke Unduhan';

  @override
  String get featuresExportDownloadsHint => 'Simpan di Downloads/DSH-Go';

  @override
  String get featuresExportContents =>
      'Semua catatan dan lampiran dari obrolan ini dan subagennya';

  @override
  String get featuresSkillUseHere => 'Pakai di obrolan';

  @override
  String get featuresSkillUseNew => 'Obrolan baru';

  @override
  String get featuresSkillsCallHint => 'Ketik /skill-name untuk memakai';

  @override
  String get featuresSkillsReadFailed => 'Gagal memuat keterampilan';

  @override
  String get featuresSkillsEmpty => 'Belum ada keterampilan di obrolan ini';

  @override
  String get featuresSkillsEmptyHint =>
      'Keterampilan di .dsh/skills muncul di sini';

  @override
  String get featuresSkillsSourceHint => 'Dari folder skills proyek dan ~/.dsh';

  @override
  String featuresSkillUsage(String usage) {
    return 'Untuk: $usage';
  }

  @override
  String get featuresSkillManual => 'Hanya manual';

  @override
  String featuresArtifactsSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'File hasil, $count file, lihat semua',
      one: 'File hasil, 1 file, lihat semua',
    );
    return '$_temp0';
  }

  @override
  String get featuresArtifactsTitle => 'File hasil';

  @override
  String featuresArtifactsAllCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semua $count',
      one: 'Semua 1',
    );
    return '$_temp0';
  }

  @override
  String featuresArtifactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String get featuresArtifactsNoFiles => 'Belum ada file';

  @override
  String featuresArtifactsTotal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file · Dikirim dan dihasilkan',
      one: '1 file · Dikirim dan dihasilkan',
    );
    return '$_temp0';
  }

  @override
  String get featuresArtifactsEmpty => 'Belum ada file hasil';

  @override
  String get featuresArtifactsEmptyHint =>
      'File yang dikirim atau dihasilkan AI muncul di sini';

  @override
  String get featuresListSeparator => ', ';

  @override
  String featuresErrorReason(String title, String reason) {
    return '$title: $reason';
  }

  @override
  String featuresYearDate(int year, String date) {
    return '$date, $year';
  }

  @override
  String featuresDateWeekdayTime(String date, String week, String time) {
    return '$week, $date $time';
  }

  @override
  String featuresDateWeekday(String date, String day) {
    return '$day, $date';
  }

  @override
  String featuresOnceDescription(String rule, String date, String time) {
    return '$rule · $date $time';
  }

  @override
  String featuresCronMonthSuffix(String months) {
    return ' ($months)';
  }

  @override
  String featuresRuleIntervalSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count detik',
      one: 'Setiap detik',
    );
    return '$_temp0';
  }

  @override
  String featuresRuleIntervalMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count menit',
      one: 'Setiap menit',
    );
    return '$_temp0';
  }

  @override
  String featuresRuleIntervalHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count jam',
      one: 'Setiap jam',
    );
    return '$_temp0';
  }

  @override
  String featuresSchedulesActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aktif $count',
      one: 'Aktif 1',
    );
    return '$_temp0';
  }

  @override
  String featuresSchedulesEndedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Berakhir $count',
      one: 'Berakhir 1',
    );
    return '$_temp0';
  }

  @override
  String featuresScheduleRetention(int days, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari terakhir',
      one: '1 hari terakhir',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sampai $count entri',
      one: 'sampai 1 entri',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String featuresScheduleRetentionUnknown(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari terakhir',
      one: '1 hari terakhir',
    );
    return '$_temp0, batas entri tidak tersedia';
  }

  @override
  String featuresArtifactsDeliveredTurn(int turn) {
    return 'Putaran $turn · Dikirim';
  }

  @override
  String featuresArtifactsGeneratedTurn(int turn) {
    return 'Putaran $turn · Dihasilkan';
  }

  @override
  String featuresPresetCreateRequest(String name, String id, String directory) {
    return 'Buat preset agen “$name” ($id): Tulis kedua file ini persis apa adanya di ruang kerja, lalu gunakan install_bundle dari plugin_manager untuk memasang direktori `$directory`. Hanya lakukan ini.\n\n';
  }

  @override
  String featuresPresetUpdateRequest(
    String name,
    String id,
    String replacing,
    String directory,
  ) {
    return 'Perbarui preset agen “$name” ($id): Tulis kedua file ini persis apa adanya di ruang kerja. Gunakan plugin_manager untuk menghapus bundle `$replacing`, lalu gunakan install_bundle untuk memasang direktori `$directory`. Hanya lakukan ini.\n\n';
  }

  @override
  String featuresZoneThisPhone(String city) {
    return '$city · Ponsel ini';
  }

  @override
  String get featuresPermissionResetHint =>
      'Default untuk obrolan baru sudah tidak berlaku';

  @override
  String get featuresPermissionResetDefault => 'Pulihkan default';

  @override
  String get feelSection => 'Suara & getaran';

  @override
  String get feelHaptics => 'Umpan balik getaran';

  @override
  String get feelHapticsHint =>
      'Getaran ringan saat menekan atau berpindah; selesai, menunggu persetujuan, pertanyaan, dan error masing-masing punya ritme sendiri';

  @override
  String get feelStreamHaptics => 'Getaran saat membalas';

  @override
  String get feelStreamHapticsHint =>
      'Terasa saat balasan masuk: kata-kata sangat ringan, paragraf baru sedikit lebih kuat, kode lebih tajam, dan satu getaran saat tiap alat dimulai serta selesai';

  @override
  String get feelSounds => 'Suara antarmuka';

  @override
  String get feelSoundsHint =>
      'Suara singkat saat mengirim, balasan selesai atau dihentikan, ada yang menunggu persetujuan, pertanyaan, error, sakelar, tekan lama, suara, dan perpindahan mode. Diam saat ponsel dalam mode senyap';

  @override
  String get feelSoundsHintIos =>
      'Bunyi pendek saat Anda mengirim, saat balasan selesai atau Anda menghentikannya, saat sesuatu menunggu persetujuan Anda, untuk pertanyaan, kesalahan, peralihan, tekan lama, suara, dan pergantian mode. Bunyi mengikuti volume dering dan tetap senyap dalam mode senyap';

  @override
  String get feelLaunchSound => 'Suara pembuka';

  @override
  String get feelLaunchSoundHint =>
      'Suara singkat bersama layar pembuka saat aplikasi dibuka';

  @override
  String get searchKwFeelHaptics =>
      'getaran,vibrasi,haptic,taktik,umpan balik,sentuhan';

  @override
  String get searchKwFeelSounds =>
      'suara,suara antarmuka,efek suara,dering,audio,senyap,sound';

  @override
  String get searchKwFeelLaunchSound =>
      'suara pembuka,suara startup,layar pembuka,dering,launch sound';

  @override
  String get fileImageName => 'gambar';

  @override
  String get fileSharedText => 'Teks yang dibagikan.txt';

  @override
  String get fileChatFallback => 'obrolan';

  @override
  String get fileUploadToHost => 'Kirim file ke komputer';

  @override
  String get fileUploadToHostHint =>
      'Ke ruang kerja obrolan ini di komputer, tanpa kompresi';

  @override
  String fileUploadProgress(int done, int total, String name) {
    return 'Mengirim $done/$total: $name';
  }

  @override
  String fileUploadDone(String names) {
    return 'Terkirim ke komputer: $names';
  }

  @override
  String get fileUploadFailed => 'Gagal mengirim ke komputer';

  @override
  String get harmonyUnknownResults =>
      'Ada panggilan alat yang tidak pernah mendapat hasil. Bisa jadi sudah dijalankan, bisa jadi tidak. Percakapan ini tidak dapat memanggil alat sampai Anda menanganinya.';

  @override
  String get harmonyUnknownResultsReview => 'Periksa';

  @override
  String get harmonyUnknownResultsTitle =>
      'Hasil panggilan alat ini tidak diketahui';

  @override
  String harmonyUnknownResultsBody(String tools) {
    return '$tools\n\nApp terputus saat menunggu hasilnya, jadi bisa jadi sudah dijalankan, bisa jadi tidak. Anda dapat memeriksa dulu, misalnya apakah sebuah file berubah.\n\nJika melanjutkan, panggilan tersebut tidak akan dijalankan lagi dan tidak akan dicatat sebagai berhasil.';
  }

  @override
  String get harmonyUnknownResultsContinue => 'Lanjutkan percakapan ini';

  @override
  String get harmonyUnknownResultsChanged =>
      'Ada yang berubah. Silakan periksa lagi.';

  @override
  String get harmonyUnknownResultsFailed =>
      'Hal itu tidak dapat dipastikan. Coba lagi.';

  @override
  String get harmonyCallsNotRecorded =>
      'Engine lokal tidak dapat mencatat status panggilan alat, jadi panggilan tersebut dijeda. Mulai ulang engine lalu coba lagi.';

  @override
  String get harmonyAccessSubtitle =>
      'Apa yang dibutuhkan tiap fitur dari HarmonyOS';

  @override
  String get harmonyNotifyWhy =>
      'Saat app berjalan, memberi tahu Anda saat balasan selesai atau memerlukan Anda';

  @override
  String get harmonyKwSystemAccess =>
      'izin,berikan,mikrofon,izin notifikasi,pemberitahuan balasan,input suara';

  @override
  String get harmonyBackgroundSubtitle =>
      'Obrolan di perangkat berhenti sebentar setelah app meninggalkan layar';

  @override
  String get harmonyBackgroundAway => 'Saat app meninggalkan layar';

  @override
  String get harmonyBackgroundLocal =>
      'Percakapan yang berjalan dapat berlanjut sebentar, selama sistem mengizinkan. Setelah itu percakapan berhenti bersama app dan mencoba dilanjutkan saat Anda kembali';

  @override
  String get harmonyBackgroundRemoteTitle => 'Host jarak jauh terhubung';

  @override
  String get harmonyBackgroundRemote => 'Balasan di sana tetap berjalan';

  @override
  String get harmonyBackgroundLong => 'Tugas panjang';

  @override
  String get harmonyBackgroundStay => 'Biarkan app tetap di layar';

  @override
  String get harmonyBackgroundUseRemote =>
      'Atau jalankan di host jarak jauh yang terhubung';

  @override
  String get harmonyEngineBackgroundHint =>
      'Engine di perangkat berhenti sebentar setelah app meninggalkan layar';

  @override
  String get harmonyKwBackground =>
      'aktivitas latar belakang,biarkan hidup,ditangguhkan,dijeda,dihentikan sistem';

  @override
  String get harmonyPausedInBackground => 'Mungkin berhenti di latar belakang';

  @override
  String get harmonyAlertsRequirement =>
      'Pemberitahuan memerlukan app tetap berjalan: sistem menangguhkannya sebentar setelah app meninggalkan layar, dan tidak ada pemberitahuan yang dikirim saat itu';

  @override
  String get harmonyLiveUnavailable =>
      'Versi ini tidak memiliki notifikasi progres';

  @override
  String get harmonySchedulesLocal =>
      'Tugas di ponsel ini hanya berjalan saat app aktif: tugas tidak akan tepat waktu saat sistem menangguhkan app';

  @override
  String get harmonyPageUnavailable =>
      'Halaman ini tidak tersedia di versi ini';

  @override
  String get harmonyNotificationSettingsFailed =>
      'Pengaturan sistem gagal dibuka. Aktifkan notifikasi di Pengaturan → Notifikasi dan bilah status → DSH Go.';

  @override
  String get harmonySearchUnavailable => 'Ini tidak tersedia di versi ini';

  @override
  String get harmonyCredentialsSection => 'Kunci';

  @override
  String get harmonyCredentialsUnreadable =>
      'Kunci tersimpan tidak dapat dibaca';

  @override
  String get harmonyCredentialsUnreadableHint =>
      'Kunci tersimpan tidak dapat dibaca. Hapus di Pengaturan → Privasi dan berbagi, lalu coba lagi.';

  @override
  String get harmonyCredentialsClear => 'Hapus kunci tersimpan';

  @override
  String get harmonyCredentialsClearBody =>
      'Mencoba lagi tidak akan membantu. Penghapusan menghapus kunci API, masuk DSH Remote, kata sandi dan kunci privat SSH, serta masuk forum yang disimpan app, dan Anda harus memasukkannya atau masuk lagi. Tautan yang sudah Anda bagikan tetap ada, tetapi ponsel ini tidak dapat menghapusnya lagi. Percakapan dan daftar host tetap ada. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get harmonyCredentialsClearAction => 'Hapus kunci';

  @override
  String get harmonyCredentialsCleared =>
      'Sudah dihapus. Masukkan lagi atau masuk lagi.';

  @override
  String get harmonyCredentialsClearFailed => 'Gagal menghapus. Coba lagi.';

  @override
  String get harmonyIconChangeFailed =>
      'Gagal mengubah. Ikon peluncur tidak dapat diubah di bawah tema kustom atau pada app twin.';

  @override
  String get harmonyEngineUnclean => 'Tidak keluar dengan bersih';

  @override
  String get harmonyFailureUnclean => 'Engine tidak keluar dengan bersih';

  @override
  String get harmonyFailureUncleanHint =>
      'Penyebabnya tidak diketahui: sistem mungkin menarik kembali app, app mungkin ditutup, atau engine mengalami kesalahan.';

  @override
  String get harmonyFailureHeld =>
      'Ini terjadi beberapa kali berturut-turut, jadi engine tidak akan menyala sendiri. Coba lagi, atau mulai dengan cara lain.';

  @override
  String get harmonyResetKept =>
      'Daftar host, pengaturan app dan kunci tersimpan tidak terpengaruh. App terbuka kembali dan menyelesaikan reset saat dibuka.';

  @override
  String get harmonyResetReopening =>
      'Reset tersimpan. App sedang dibuka ulang';

  @override
  String get harmonyResetCommittedTitle => 'App masih perlu dibuka ulang';

  @override
  String get harmonyResetCommittedBody =>
      'Reset sudah tersimpan dan selesai saat app dibuka berikutnya. Buka ulang sekarang, atau tutup dan buka sendiri.';

  @override
  String get harmonyResetUnknownTitle => 'Tidak yakin reset tersimpan';

  @override
  String get harmonyResetUnknownBody =>
      'Buka ulang app. Jika reset tersimpan, reset selesai saat itu. Jika tidak, obrolan dan file Anda masih ada.';

  @override
  String get harmonyResetNotCommittedTitle => 'Tidak ada yang direset';

  @override
  String get harmonyResetNotCommittedBody =>
      'Obrolan dan file Anda masih ada. Engine telah berhenti dan akan kembali saat app dibuka ulang.';

  @override
  String get harmonyResetInstalling =>
      'Runtime sedang dipasang. Coba lagi setelah selesai';

  @override
  String get harmonyResetOlderPendingTitle => 'Sebuah reset sudah menunggu';

  @override
  String get harmonyResetOlderPendingBody =>
      'Buka ulang app untuk menyelesaikannya. Pilihan ini tidak diterapkan.';

  @override
  String get harmonyReopenApp => 'Buka ulang';

  @override
  String get harmonyResetPendingTitle => 'Reset belum selesai';

  @override
  String get harmonyResetPendingBody =>
      'Buka ulang app untuk melanjutkan. Engine lokal tidak akan menyala sebelum itu.';

  @override
  String get harmonyResetFinishing => 'Menyelesaikan reset';

  @override
  String get harmonyResetDone => 'Runtime telah direset';

  @override
  String get harmonyResetMaybeDone =>
      'App sudah dibuka ulang. Jika obrolan Anda masih ada, reset ini tidak berlaku dan Anda dapat mencoba lagi.';

  @override
  String get harmonyUninstallHint =>
      'Menghapus runtime yang sudah diekstrak dan data lokal';

  @override
  String get harmonyUninstallBody =>
      'Obrolan, ruang kerja, plugin, pengaturan, konfigurasi antarmuka dan skill di ponsel ini juga dihapus, lalu app terbuka ulang. Salinan runtime di dalam paket app tetap ada; hanya menghapus instalan app yang membebaskannya.';

  @override
  String get harmonyKwEngineUninstall =>
      'hapus instalan,hapus runtime,hapus data lokal';

  @override
  String get harmonyUpdateNoticeTitle =>
      'Lihat halaman rilis untuk cara mendapatkannya';

  @override
  String get harmonyUpdateNoticeText =>
      'HarmonyOS tidak dapat memperbarui dari dalam app, dan halaman rilis mungkin belum memiliki paket HarmonyOS.';

  @override
  String get harmonyUpdateNoticeNoPage =>
      'Versi ini belum memiliki halaman unduhan. Periksa lagi nanti.';

  @override
  String get harmonyLiveTitle => 'Notifikasi progres';

  @override
  String get harmonyLiveSwitch => 'Tampilkan notifikasi progres';

  @override
  String get harmonyLiveSubtitle =>
      'Menampilkan satu notifikasi status saat percakapan berjalan';

  @override
  String get harmonyLiveFooter =>
      'Ini notifikasi biasa. Notifikasi berhenti diperbarui saat sistem menangguhkan app.';

  @override
  String get harmonyLockScreenPrivacy =>
      'Apakah layar kunci menampilkan isi obrolan ditentukan sistem: periksa pengaturan notifikasi layar kunci';

  @override
  String get harmonyLiveBlockedTitle =>
      'Sistem tidak mengizinkan notifikasi progres';

  @override
  String get harmonyLiveBlockedText =>
      'Aktifkan notifikasi untuk DSH Go di pengaturan sistem';

  @override
  String get harmonyAlertsOffTitle => 'Notifikasi pemberitahuan mati';

  @override
  String get harmonyAlertsOffText =>
      'Anda tidak akan diberi tahu saat balasan selesai atau memerlukan persetujuan';

  @override
  String get harmonyEnableBanner =>
      'Banner mati secara bawaan. Untuk melihatnya, aktifkan notifikasi banner';

  @override
  String get harmonyKwNotifyLive =>
      'notifikasi progres,progres notifikasi,progres bilah status';

  @override
  String get harmonyTerminalNoPty =>
      'Engine ini tidak memiliki terminal interaktif. Hubungkan ke host SSH untuk mendapatkannya';

  @override
  String get harmonyTerminalSupportedHosts => 'Tersedia di host SSH';

  @override
  String get harmonyPluginRemoveRefused =>
      'Engine ini tidak dapat menghapus plugin';

  @override
  String get harmonyPluginRefusedHint =>
      'Anda dapat menyalakan atau mematikan plugin bawaan, atau menghubungkan komputer untuk mengelola plugin';

  @override
  String get harmonyVoiceLocalLine =>
      'HarmonyOS di perangkat tidak memiliki model suara';

  @override
  String get harmonyPasswordStorageHelp =>
      'Hanya disimpan di ponsel ini, dienkripsi oleh keystore sistem';

  @override
  String get harmonyKeyStorageHelp =>
      'Hanya disimpan di ponsel ini, dienkripsi oleh keystore sistem. Mendukung Ed25519, RSA dan ECDSA.';

  @override
  String get harmonyUsageNotSent =>
      'Statistik penggunaan untuk sementara tidak dikirim di HarmonyOS';

  @override
  String get harmonyVoiceSystemHint => 'Memakai pengenalan ucapan sistem';

  @override
  String get harmonyVoiceSystemHintChinese =>
      'Memakai pengenalan ucapan sistem, hanya bahasa Mandarin';

  @override
  String get harmonyVoiceAutoHint =>
      'Memakai DeepSeek saat Anda sudah masuk atau memiliki kunci API, jika tidak memakai pengenalan ucapan sistem';

  @override
  String get harmonyVoiceSystemUnavailable =>
      'Pengenalan ucapan sistem tidak tersedia';

  @override
  String get harmonyNetworkRelayOnly =>
      'Versi ini memakai relay, terenkripsi ujung ke ujung di sepanjang jalur.';

  @override
  String get harmonyNetworkFallbackRelayOnly => 'Versi ini hanya memakai relay';

  @override
  String get harmonySetupStay =>
      'Tetap di halaman ini saat pemasangan berlangsung';

  @override
  String get harmonyLaunchEmbedded => 'Di dalam app';

  @override
  String get harmonyLaunchNodeExited => 'Engine keluar';

  @override
  String get harmonyKwAccent => 'warna,warna aksen,palet';

  @override
  String get harmonyKwPets => 'peliharaan,peliharaan,teman,paus';

  @override
  String get harmonyKwVoice => 'pengenalan ucapan,dikte,mikrofon,mic,suara';

  @override
  String get harmonyBackgroundSubtitleLong =>
      'Percakapan yang berjalan mencoba tetap berlanjut setelah app meninggalkan layar';

  @override
  String get harmonyBackgroundLocalLong =>
      'Versi ini dapat meminta tugas berjalan panjang: percakapan berlanjut di latar belakang dengan pemberitahuan di bilah notifikasi. Jika sistem menolak atau menariknya kembali, percakapan berhenti bersama app dan mencoba dilanjutkan saat Anda kembali';

  @override
  String get harmonyEngineBackgroundHintLong =>
      'Percakapan yang berjalan mencoba tetap berlanjut setelah Anda meninggalkan layar';

  @override
  String get harmonyAlertsRequirementLong =>
      'Pemberitahuan memerlukan app tetap berjalan: pemberitahuan dikirim saat percakapan berlanjut di latar belakang, dan berhenti saat sistem menangguhkan app';

  @override
  String get harmonySaveToFile => 'Simpan ke file';

  @override
  String get harmonySaveChooseLocation => 'Pilih lokasi penyimpanan';

  @override
  String get harmonySaving => 'Menyimpan…';

  @override
  String get harmonySaved => 'Tersimpan';

  @override
  String get harmonyCommandExportDescription =>
      'Ekspor seluruh riwayat obrolan ini sebagai ZIP untuk dibagikan atau disimpan ke file';

  @override
  String get harmonySafeEnterTitle => 'Mulai dalam mode Aman?';

  @override
  String get harmonySafeEnterBody =>
      'Mulai dengan konfigurasi bawaan yang disertakan app, tanpa plugin yang Anda pasang. Obrolan Anda tetap ada, dan konfigurasi sendiri tidak diubah.';

  @override
  String get harmonySafeReopenNote =>
      'Balasan yang sedang berjalan berhenti, lalu app dibuka ulang.';

  @override
  String get harmonyRestoredReopening =>
      'Konfigurasi baik terakhir dipulihkan. App sedang dibuka ulang';

  @override
  String harmonySafeRepairPrompt(String what) {
    return 'DSH saya bermasalah dalam mode normal ($what). Sekarang dalam mode Aman dengan konfigurasi bawaan dari app, dan konfigurasi saya sendiri tidak disentuh. Cari penyebabnya, dan beri tahu saya apa yang akan Anda ubah sebelum mengubahnya.';
  }

  @override
  String get harmonyRemindersTitle => 'Alarm dan pengingat';

  @override
  String get harmonyRemindersCanHint =>
      'Sistem mengingatkan Anda saat waktunya tiba; engine tidak berjalan untuk itu. Sistem tetap dapat menolak, dan AI diberi tahu';

  @override
  String get harmonyRemindersNoBuild =>
      'Versi ini tidak memiliki pengingat sistem';

  @override
  String get harmonyRemindersNoDevice =>
      'Perangkat ini tidak memiliki pengingat sistem';

  @override
  String get harmonyReminderSet => 'Pengingat diatur';

  @override
  String get harmonyReminderRefused =>
      'Sistem tidak menerima pengingat, jadi tidak ada yang diatur. Mungkin sudah mencapai batas, atau versi ini tidak memiliki layanannya.';

  @override
  String get harmonyPluginVoiceUnavailable =>
      'Perangkat ini tidak dapat mendengarkan Anda';

  @override
  String get hostDetailsConnectionType => 'Jenis koneksi';

  @override
  String get hostDetailsSshNetworkHint =>
      'Menggunakan terowongan SSH. Pemeriksaan rute LAN / P2P dan pengukuran latensi tidak tersedia untuk koneksi ini.';

  @override
  String get hubSessionDetails => 'Detail obrolan';

  @override
  String get hubTerminal => 'Terminal';

  @override
  String get hubSessionNoTurns => 'Belum ada putaran yang selesai';

  @override
  String get hubSessionElapsed => 'Waktu';

  @override
  String get hubSessionSteps => 'Langkah';

  @override
  String get hubSessionChangedFiles => 'File yang diubah';

  @override
  String get hubSessionTrajectoryHint =>
      'Langkah dan waktu untuk tiap putaran tampil di sini';

  @override
  String get hubSessionLoadEarlier => 'Muat putaran sebelumnya';

  @override
  String get hubSessionError => 'Kesalahan';

  @override
  String get hubSessionInterrupted => 'Terputus';

  @override
  String get hubSessionOutputLimit => 'Batas keluaran tercapai';

  @override
  String get hubSessionNoChanges => 'Belum ada file yang diubah';

  @override
  String get hubSessionShellChangesHint =>
      'File yang diubah dengan perintah shell tidak ditampilkan di sini';

  @override
  String get hubSessionChanges => 'Perubahan obrolan';

  @override
  String get hubSessionChangesNote =>
      'Hanya perubahan yang dibuat dengan alat write dan edit dalam riwayat yang dimuat yang disertakan';

  @override
  String get hubSessionNoGoal => 'Belum ada tujuan atau to-do';

  @override
  String get hubSessionGoalHint =>
      'AI mencantumkan to-do untuk tugas kompleks. Ikuti progresnya di sini';

  @override
  String get hubSessionGoal => 'Tujuan';

  @override
  String get hubSessionPlanMode => 'Mode rencana';

  @override
  String get hubSessionPlanSwitching => 'Mengubah mode rencana';

  @override
  String get hubSessionPlanHint =>
      'AI menyusun rencana dulu, tanpa mengubah file';

  @override
  String get hubSessionTodos => 'To-do';

  @override
  String get hubSessionNotStarted => 'Belum dimulai';

  @override
  String get hubSessionTokenSpeed => 'token/detik';

  @override
  String get hubSessionTurnUsage => 'Penggunaan per putaran';

  @override
  String get hubSessionNoSubagents => 'Tidak ada subagen yang dikirim';

  @override
  String get hubSessionDelegations => 'Riwayat delegasi';

  @override
  String get hubTabTrajectory => 'Lintasan';

  @override
  String get hubTabChanges => 'Perubahan';

  @override
  String get hubTabFiles => 'File';

  @override
  String get hubTabProgress => 'Progres';

  @override
  String get hubTabContext => 'Konteks';

  @override
  String get hubTabSubagents => 'Subagen';

  @override
  String get hubTabJobs => 'Tugas';

  @override
  String get hubSessionJobs => 'Tugas';

  @override
  String get hubPlugins => 'Plugin';

  @override
  String get hubSettingsFullAccessTitle => 'Aktifkan akses penuh?';

  @override
  String get hubSettingsFullAccessBody =>
      'AI tidak akan bertanya sebelum menjalankan perintah atau mengubah file.';

  @override
  String get hubSettingsStorageTitle => 'Izinkan AI mengakses file ponsel?';

  @override
  String get hubSettingsStorageAllow => 'Izinkan akses';

  @override
  String get hubSettingsStorageDenied =>
      'Akses penyimpanan tidak diberikan. Izinkan “Akses semua file” untuk DSH Go di pengaturan sistem, lalu coba lagi.';

  @override
  String get hubSettingsRestartRequired =>
      'Berlaku setelah engine dimulai ulang';

  @override
  String get hubSettingsRestartNow => 'Mulai ulang sekarang';

  @override
  String get hubSettingsInterface => 'Antarmuka';

  @override
  String get hubSettingsChat => 'Obrolan';

  @override
  String get hubSettingsAutoCommands => 'Jalankan perintah otomatis';

  @override
  String get hubSettingsPhoneFiles => 'Akses file ponsel';

  @override
  String get hubSettingsPhoneFilesHint =>
      'AI dapat membaca dan menulis penyimpanan ponsel';

  @override
  String get hubSettingsVisualReplies => 'Balasan visual';

  @override
  String get hubSettingsVisualRepliesHint =>
      'Grafik, perbandingan dan opsi yang bisa diketuk';

  @override
  String get hubSettingsPhoneControl => 'Kontrol ponsel';

  @override
  String get hubSettingsPhoneControlHint =>
      'Melihat layar Anda dan mengetuk untuk Anda';

  @override
  String get hubSettingsPreferences => 'Preferensi pribadi';

  @override
  String get hubSettingsAppearance => 'Tampilan';

  @override
  String get hubSettingsChatTextSize => 'Ukuran teks obrolan';

  @override
  String get hubSettingsCollapseSteps => 'Ciutkan langkah yang selesai';

  @override
  String get hubSettingsCollapseStepsHint =>
      'Lipat proses berpikir dan panggilan alat menjadi satu baris';

  @override
  String get hubSettingsWebPhoneLayout => 'Tata letak ponsel untuk Web';

  @override
  String get hubSettingsWebPhoneLayoutHint =>
      'Sesuaikan DSH Web dengan layar ponsel';

  @override
  String get hubSettingsEngineExtensions => 'Engine dan ekstensi';

  @override
  String get hubSettingsEngine => 'Engine lokal';

  @override
  String get hubSettingsProviders => 'Model';

  @override
  String get hubSettingsEngineSettings => 'Parameter engine';

  @override
  String get hubSettingsShareConfig => 'Bagikan konfigurasi';

  @override
  String get hubSettingsAllFeatures => 'Semua fitur';

  @override
  String get hubSettingsAbout => 'Tentang';

  @override
  String get hubSettingsCommunity => 'Komunitas';

  @override
  String get hubSettingsLicenses => 'Lisensi open-source';

  @override
  String get hubSettingsAccount => 'Akun DeepSeek';

  @override
  String get hubSettingsSigningIn => 'Sedang masuk…';

  @override
  String get hubSettingsInvalidKey =>
      'Kunci API tidak valid. Saldo tidak dapat diperiksa';

  @override
  String get hubSettingsNoApiKey => 'Belum ada kunci API';

  @override
  String get hubSettingsApiKeyHint =>
      'Tambahkan kunci API untuk mulai berobrol';

  @override
  String get hubSettingsSignInAccount => 'Masuk ke DeepSeek';

  @override
  String get hubSettingsOrApiKey => 'Atau tambahkan kunci API';

  @override
  String get hubPluginShare => 'Bagikan plugin';

  @override
  String get hubPluginDetails => 'Detail plugin';

  @override
  String get hubPluginFeatured => 'Unggulan di dshfind';

  @override
  String get hubPluginWebOnly => 'Hanya Web';

  @override
  String get hubPluginStars => 'Bintang';

  @override
  String get hubPluginSource => 'Sumber';

  @override
  String get hubPluginInstalledVersion => 'Versi terpasang';

  @override
  String get hubPluginRequiresDsh => 'Memerlukan DSH';

  @override
  String get hubPluginPackageName => 'Nama paket';

  @override
  String get hubPluginHomepage => 'Beranda';

  @override
  String get hubPluginRepository => 'Repositori';

  @override
  String get hubPluginManageTitle => 'Kelola plugin';

  @override
  String get hubPluginManage => 'Kelola';

  @override
  String get hubPluginSafeModeInstall => 'Tidak dapat memasang dalam mode Aman';

  @override
  String get hubPluginInstallCommand => 'Dapatkan perintah pemasangan';

  @override
  String get hubPluginInstallComputer => 'Pasang di komputer';

  @override
  String get hubPluginInstalling => 'Memasang…';

  @override
  String get hubPluginAllowBuilds => 'Izinkan skrip dan coba lagi';

  @override
  String get hubPluginRetryInstall => 'Coba pasang lagi';

  @override
  String get hubPluginOfficial => 'DSH resmi';

  @override
  String get hubPluginNotLoaded => 'Gagal dimuat';

  @override
  String get hubPluginComponents => 'Komponen';

  @override
  String get hubPluginSafeModeRemove =>
      'Tidak dapat menghapus instalan dalam mode Aman';

  @override
  String get hubPluginRemoveCommand => 'Dapatkan perintah penghapusan';

  @override
  String get hubPluginRemoveComputer => 'Hapus instalan di komputer';

  @override
  String get hubPluginUninstall => 'Hapus instalan';

  @override
  String hubSessionTurns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count putaran',
      one: '1 putaran',
    );
    return '$_temp0';
  }

  @override
  String hubSessionTurnsRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count putaran · Sedang berjalan',
      one: '1 putaran · Sedang berjalan',
    );
    return '$_temp0';
  }

  @override
  String hubSessionStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count langkah',
      one: '1 langkah',
    );
    return '$_temp0';
  }

  @override
  String hubSessionWaitTime(String duration) {
    return 'Menunggu Anda $duration';
  }

  @override
  String hubSessionTurn(int turn) {
    return 'Putaran $turn';
  }

  @override
  String hubSessionFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mengubah $count file',
      one: 'Mengubah 1 file',
    );
    return '$_temp0';
  }

  @override
  String hubSessionEditCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diubah $count kali',
      one: 'Diubah sekali',
    );
    return '$_temp0';
  }

  @override
  String hubSessionTurnOf(int turn, int total) {
    return 'Putaran $turn / $total';
  }

  @override
  String hubSessionCacheHit(String percent) {
    return '$percent dari cache';
  }

  @override
  String get hubSessionBlocked => 'Diblokir';

  @override
  String hubSessionBlockedReason(String reason) {
    return 'Diblokir: $reason';
  }

  @override
  String hubSessionTodoSemantics(String content, String status) {
    return '$content, $status';
  }

  @override
  String get hubSettingsStorageBody =>
      'AI dapat membaca dan mengubah foto, unduhan dan dokumen Anda. Engine akan dimulai ulang sekali.';

  @override
  String hubSettingsBalance(String amount) {
    return 'Saldo $amount';
  }

  @override
  String hubSettingsBalanceLow(String amount) {
    return 'Saldo $amount · Saldo rendah';
  }

  @override
  String hubSettingsAccountSemantics(String title, String subtitle) {
    return 'Akun: $title, $subtitle';
  }

  @override
  String hubSettingsHostSemantics(String name, String status) {
    return 'Host jarak jauh: $name, $status';
  }

  @override
  String get hubSettingsApiKey => 'Kunci API DeepSeek';

  @override
  String hubPluginBrowserFailed(String address) {
    return 'Browser gagal dibuka. Kunjungi $address secara manual';
  }

  @override
  String hubPluginYearMonth(int year, String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'Jan',
      '2': 'Feb',
      '3': 'Mar',
      '4': 'Apr',
      '5': 'Mei',
      '6': 'Jun',
      '7': 'Jul',
      '8': 'Agu',
      '9': 'Sep',
      '10': 'Okt',
      '11': 'Nov',
      '12': 'Des',
      'other': '$month',
    });
    return '$_temp0 $year';
  }

  @override
  String hubPluginUpdateTo(String version) {
    return 'Perbarui ke $version';
  }

  @override
  String hubPluginInstallOn(String host) {
    return 'Pasang di $host';
  }

  @override
  String hubPluginComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komponen',
      one: '1 komponen',
    );
    return '$_temp0';
  }

  @override
  String get hubPluginComponentSeparator => ', ';

  @override
  String get hubGroupAi => 'AI';

  @override
  String get hubGroupCapabilities => 'Kemampuan';

  @override
  String get hubGroupGeneral => 'Umum';

  @override
  String get hubGroupHosts => 'Host';

  @override
  String get hubGroupHelp => 'Bantuan dan tentang';

  @override
  String get hubPersonalization => 'Personalisasi';

  @override
  String get hubPersonalizationAboutYou => 'Tentang Anda';

  @override
  String get hubPersonalizationReplies => 'Balasan';

  @override
  String get hubPersonalizationWorkStyle => 'Gaya kerja';

  @override
  String get hubPrivacy => 'Privasi dan berbagi';

  @override
  String get hubPrivacySharing => 'Berbagi';

  @override
  String get hubInterfaceHome => 'Beranda';

  @override
  String get hubInterfaceWebHint => 'App web milik DSH';

  @override
  String get hubInterfaceOpenWeb => 'Buka app web';

  @override
  String get hubInterfacePhoneLayout => 'Tata letak ponsel';

  @override
  String get hubTableTint => 'Warna tabel';

  @override
  String get hubTableTintFollow => 'Tema';

  @override
  String get hubTableTintFill => 'Berwarna';

  @override
  String get hubTableTintNone => 'Polos';

  @override
  String get hubTableTintFillHint =>
      'Baris bergantian, lebih mudah membaca tabel panjang';

  @override
  String get hubTableTintFollowHint =>
      'Hanya header yang berwarna, isi mengikuti balasan';

  @override
  String get hubTableTintNoneHint => 'Hanya garis kota, paling ringan';

  @override
  String get hubAbout => 'Tentang DSH Go';

  @override
  String get hubAboutAuthor => 'Penulis asli DSH Go';

  @override
  String get hubAboutBilibili => 'Profil Bilibili';

  @override
  String get hubAboutX => 'Profil X';

  @override
  String get hubAboutGithub => 'Profil GitHub';

  @override
  String get hubAboutNewVersion => 'Pembaruan tersedia';

  @override
  String get hubValueSet => 'Diatur';

  @override
  String get hubValueOff => 'Mati';

  @override
  String get hubValueOneStep => 'Satu langkah lagi';

  @override
  String get hubValueAllowed => 'Diizinkan';

  @override
  String get hubValueNeedsSetup => 'Siapkan';

  @override
  String hubValueHosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count host',
      one: '1 host',
    );
    return '$_temp0';
  }

  @override
  String get hubValueNoHosts => 'Tidak ada';

  @override
  String hubValuePlugins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plugin',
      one: '1 plugin',
    );
    return '$_temp0';
  }

  @override
  String get hubEngineStartup => 'Startup';

  @override
  String get hubThemeLightDark => 'Terang dan gelap';

  @override
  String get hubPermissionPhone => 'Ponsel';

  @override
  String get hubPermissionPhoneConfirm => 'Konfirmasi kontrol ponsel';

  @override
  String get hubHardwareEnterSends => 'Kirim dengan Enter hardware';

  @override
  String get hubHardwareEnterSendsHint =>
      'Saat aktif, Shift+Enter menyisipkan baris baru. Keyboard di layar tetap mempertahankan baris baru; Ctrl/⌘+Enter selalu mengirim.';

  @override
  String get hubQuickPanel => 'Pintasan geser ke kiri';

  @override
  String get hubQuickPanelSwipe => 'Buka dengan geseran ke kiri';

  @override
  String get hubQuickPanelSwipeHint =>
      'Geser dari kanan ke kiri di atas obrolan. Blok kode, tabel dan konten lain yang bergulir ke samping tidak terpengaruh.';

  @override
  String get hubQuickPanelItems => 'Apa yang dicantumkan';

  @override
  String get hubQuickPanelItemsNone =>
      'Tidak ada yang dipilih: geseran ke kiri tidak membukanya';

  @override
  String get iosSaveToFiles => 'Simpan ke Files';

  @override
  String get iosFilesFolderHint => 'Folder DSH Go di aplikasi Files';

  @override
  String get iosSavingToFiles => 'Menyimpan ke Files…';

  @override
  String get iosCommandExportDescription =>
      'Ekspor seluruh riwayat obrolan ini sebagai ZIP untuk dibagikan atau disimpan ke Files';

  @override
  String get iosEnableBanners =>
      'Aktifkan Banner di Pengaturan jika tidak muncul';

  @override
  String get iosNotificationSettingsFailed =>
      'Gagal membuka pengaturan sistem. Aktifkan notifikasi di Pengaturan → DSH Go → Notifikasi.';

  @override
  String get iosVoiceSystemHint => 'Gunakan pengenalan ucapan sistem';

  @override
  String get iosVoiceAllowSystem => 'Izinkan pengenalan ucapan di Pengaturan';

  @override
  String get iosPluginsPermissionLocalThirdParty =>
      'Plugin berjalan dengan izin DSH: plugin dapat membaca dan menulis file, menjalankan perintah, serta membaca kunci API. Plugin tidak dibatasi oleh sandbox ruang kerja. Disediakan oleh pihak ketiga dan tidak ditinjau oleh DSH.';

  @override
  String get iosPluginsPermissionLocalTrusted =>
      'Plugin berjalan dengan izin DSH: plugin dapat membaca dan menulis file, menjalankan perintah, serta membaca kunci API. Plugin tidak dibatasi oleh sandbox ruang kerja. Pasang hanya plugin yang Anda percayai.';

  @override
  String get iosIconChanged => 'Ikon diubah';

  @override
  String get iosPhotosDenied => 'Gagal menyimpan. Akses Foto nonaktif.';

  @override
  String get iosRelocationOriginUnavailable =>
      'Obrolan lama ditemukan, tetapi tidak di lokasi semula. Semuanya masih ada di sini, tetapi obrolan tersebut belum bisa dilanjutkan.';

  @override
  String get iosRelocationSessionIsolated =>
      'Beberapa obrolan tidak dapat dipindahkan dan diketepikan. File dan alasannya tetap disimpan. Anda dapat mengekspornya dari Diagnostics dan melaporkannya.';

  @override
  String get iosAccessSubtitle => 'Kebutuhan tiap fitur dari iOS';

  @override
  String get iosLinuxTitle => 'Lingkungan Linux';

  @override
  String get iosLinuxIntro =>
      'Setelah pemasangan dan mulai ulang engine lokal, perintah biasa berjalan di Linux. Pasang Python dan paket lain dengan apk. Perubahan pada sistem Linux tetap memerlukan persetujuan untuk panggilan tersebut. File aplikasi tetap terbatas pada ruang kerja dan folder sementara.';

  @override
  String get iosLinuxInstall => 'Pasang lingkungan Linux';

  @override
  String get iosLinuxDownloadSize => 'Sekitar 4 MB';

  @override
  String get iosLinuxDownloading => 'Mengunduh';

  @override
  String get iosLinuxVerifying => 'Memeriksa';

  @override
  String get iosLinuxExtracting => 'Membongkar';

  @override
  String get iosLinuxFinishing => 'Menyelesaikan';

  @override
  String get iosLinuxSystem => 'Sistem';

  @override
  String get iosLinuxStorage => 'Penyimpanan terpakai';

  @override
  String get iosLinuxUninstall => 'Hapus instalan lingkungan Linux';

  @override
  String get iosLinuxUninstallBody =>
      'Ini menghapus lingkungan Linux dan semua yang dipasang di dalamnya. File di ruang kerja Anda tetap ada.';

  @override
  String get iosLinuxUninstallConfirm => 'Hapus instalan';

  @override
  String get iosLinuxUninstalling => 'Menghapus instalan…';

  @override
  String get iosLinuxRestartEngine =>
      'Terpasang. Mulai ulang engine di ponsel ini agar perintah dapat menggunakannya.';

  @override
  String get iosLinuxErrorNetwork =>
      'Unduhan gagal. Periksa koneksi lalu coba lagi.';

  @override
  String get iosLinuxErrorDamaged =>
      'Unduhan tidak lengkap dan sudah dibuang. Coba lagi.';

  @override
  String get iosLinuxErrorNoSpace => 'Penyimpanan di ponsel ini tidak cukup.';

  @override
  String get iosLinuxErrorInUse =>
      'Lingkungan Linux sedang digunakan. Buka ulang aplikasi untuk menghapus instalannya.';

  @override
  String get iosLinuxErrorOther => 'Proses belum selesai. Coba lagi.';

  @override
  String get iosLinuxState => 'Status';

  @override
  String get iosLinuxStatePaused => 'Dijeda';

  @override
  String get iosLinuxSuspendedBody =>
      'Saat aplikasi terakhir ditutup, sebuah perintah masih berjalan di Linux dan mungkin menyebabkan aplikasi mogok. Agar tidak terulang, Linux dijeda; fitur lain berjalan seperti biasa. Aktifkan lagi saat diperlukan.';

  @override
  String get iosLinuxResume => 'Aktifkan lagi Linux';

  @override
  String get iosLinuxResumed =>
      'Sudah diaktifkan. Mulai ulang engine lokal agar perintah dapat menggunakannya.';

  @override
  String get iosLinuxErrorBusy =>
      'Linux masih digunakan. Coba lagi setelah perintah berhenti, atau buka ulang aplikasi.';

  @override
  String get iosPhoneLinkTitle => 'Koneksi di perangkat';

  @override
  String get iosPhoneLinkIntro =>
      'Membaca layar, mengetuk, dan mengetik lewat layanan pengembang milik iPhone ini tanpa tetap terhubung ke komputer. Aktifkan Mode Pengembang dan pastikan LocalDevVPN yang dipakai untuk koneksi lokal ini terhubung. Setujui setiap tugas sekali untuk maksimal 30 menit; jeda kapan saja.';

  @override
  String get iosPhoneLinkUnavailable => 'Memerlukan iOS 17 atau lebih baru.';

  @override
  String get iosPhoneLinkStepPairing => 'Impor catatan pemasangan';

  @override
  String get iosPhoneLinkPairingHint =>
      'File pemasangan (.plist) jarak jauh yang dibuat di komputer Mac atau Windows';

  @override
  String get iosPhoneLinkPairingDevice => 'Disimpan di ponsel ini';

  @override
  String get iosPhoneLinkPairingSession =>
      'Hanya kali ini, dihapus saat aplikasi ditutup';

  @override
  String get iosPhoneLinkPairingLocked =>
      'Catatan tersimpan dapat dibaca setelah ponsel dibuka kuncinya';

  @override
  String get iosPhoneLinkPairingUnreadable =>
      'Catatan tersimpan tidak dapat dibaca. Impor lagi.';

  @override
  String get iosPhoneLinkImport => 'Impor';

  @override
  String get iosPhoneLinkReplace => 'Ganti';

  @override
  String get iosPhoneLinkLegacy =>
      'File pemasangan dari versi sebelumnya ditemukan';

  @override
  String get iosPhoneLinkLegacyHint =>
      'Memindahannya menyimpan sesuai pilihan Anda, lalu menghapus file lama. File tersebut belum dipakai sampai saat itu.';

  @override
  String get iosPhoneLinkMigrate => 'Pindahkan';

  @override
  String get iosPhoneLinkStepEnable => 'Aktifkan koneksi pengembang';

  @override
  String get iosPhoneLinkEnableHint =>
      'Nonaktif secara bawaan. Menonaktifkannya menghentikan semua tugas ponsel segera.';

  @override
  String get iosPhoneLinkStepCheck => 'Periksa koneksi';

  @override
  String get iosPhoneLinkCheckHint =>
      'Memastikan VPN, pemasangan, dan layanan pengembang semuanya berfungsi';

  @override
  String get iosPhoneLinkCheck => 'Periksa';

  @override
  String get iosPhoneLinkChecked => 'Koneksi berfungsi';

  @override
  String get iosPhoneLinkReadOnly =>
      'Terhubung untuk membaca layar dan membuka aplikasi; mengetuk, menggulir, dan mengetik memerlukan peningkatan XCTest';

  @override
  String get iosPhoneLinkErrorServices =>
      'Layanan pengembang saat ini tidak mendukung koneksi CoreDevice ini. Mengunduh lagi mungkin tidak membantu jika image sudah dipasang; gunakan peningkatan XCTest atau ambil alih manual.';

  @override
  String get iosPhoneLinkDdi => 'Image disk pengembang';

  @override
  String get iosPhoneLinkDdiHint =>
      'Beberapa fitur memerlukannya. Sekitar 17 MB dari mirror DeveloperDiskImage pihak ketiga (bukan situs unduhan Apple), diperiksa dengan hash tetap, lalu dipersonalisasi untuk ponsel ini oleh Apple.';

  @override
  String get iosPhoneLinkDdiPrepare => 'Siapkan';

  @override
  String get iosPhoneLinkDdiMounted => 'Terpasang';

  @override
  String get iosPhoneLinkWorking => 'Memproses…';

  @override
  String iosPhoneLinkDownloading(String done, String total) {
    return 'Mengunduh $done dari $total';
  }

  @override
  String get iosPhoneLinkClear => 'Hapus catatan pemasangan';

  @override
  String get iosPhoneLinkClearHint =>
      'Juga menonaktifkan koneksi pengembang. Salinan di komputer atau di Files dapat Anda hapus sendiri.';

  @override
  String get iosPhoneLinkClearConfirm => 'Hapus catatan pemasangan?';

  @override
  String get iosPhoneLinkEnhanceTitle => 'Opsional';

  @override
  String get iosPhoneLinkXctest => 'Peningkatan XCTest';

  @override
  String get iosPhoneLinkXctestHint =>
      'Memerlukan PhoneRunner yang dipasang dan ditandatangani terpisah; alat ini dapat membaca elemen di layar. Beberapa aplikasi mungkin meminta masuk lagi atau menolak. Tanpa alat ini, koneksi di perangkat yang dipakai.';

  @override
  String get iosPhoneLinkClipboardTitle => 'Pulihkan clipboard Anda';

  @override
  String get iosPhoneLinkClipboardHint =>
      'Saat mengetik, clipboard dipinjam. Pastikan aplikasi lain sudah selesai atau membatalkan tempel, lalu pulihkan.';

  @override
  String get iosPhoneLinkClipboardRestore => 'Pulihkan';

  @override
  String get iosPhoneLinkClipboardOverwrite =>
      'Tetap pulihkan, mengganti isi yang ada sekarang';

  @override
  String get iosPhoneLinkClipboardDiscard => 'Buang clipboard tersimpan';

  @override
  String get iosPhoneLinkErrorBusy =>
      'Penyiapan koneksi lain masih berjalan. Kembali ke Koneksi lokal dan ketuk Batal, lalu pastikan LocalDevVPN terhubung sebelum mencoba lagi.';

  @override
  String get iosPhoneLinkErrorForeground =>
      'Lakukan dengan aplikasi terbuka dan ponsel tidak terkunci.';

  @override
  String get iosPhoneLinkErrorPairingInvalid =>
      'File ini bukan catatan pemasangan jarak jauh yang dapat dipakai.';

  @override
  String get iosPhoneLinkErrorStorage =>
      'Gagal menyimpan. \"Disimpan di ponsel ini\" memerlukan kode sandi perangkat.';

  @override
  String get iosPhoneLinkErrorPairingRequired =>
      'Impor catatan pemasangan terlebih dahulu.';

  @override
  String get iosPhoneLinkErrorTunnel =>
      'Layanan ponsel ini tidak dapat dijangkau. Pertama pastikan LocalDevVPN terhubung dan Mode Pengembang aktif, lalu periksa lagi koneksinya.';

  @override
  String get iosSpeechCallEndNoRecognizer =>
      'Panggilan suara memerlukan cara mengenali rekaman: masuk ke DeepSeek, tambahkan kunci API, atau konfigurasikan layanan pengenal cloud lain yang tersedia. Model suara lokal belum tersedia di iOS.';

  @override
  String get iosSpeechCallEndNoRecognizerSignedIn =>
      'Koneksi ini tidak dapat memakai akun yang sudah Anda masuki untuk mengenali rekaman panggilan (misalnya lewat DSH Remote). Tambahkan kunci API DeepSeek atau konfigurasikan layanan pengenal cloud lain yang tersedia. Model suara lokal belum tersedia di iOS.';

  @override
  String get iosPhoneLinkErrorPairingRejected =>
      'Ponsel tidak menerima catatan pemasangan ini. Buat yang baru lalu impor.';

  @override
  String get iosPhoneLinkErrorDdiNeeded =>
      'Image disk pengembang perlu disiapkan terlebih dahulu.';

  @override
  String get iosPhoneLinkErrorDdiDownload =>
      'Unduhan gagal. Periksa jaringan lalu coba lagi.';

  @override
  String get iosPhoneLinkErrorDdiIntegrity =>
      'Image yang diunduh gagal pemeriksaan dan dibuang.';

  @override
  String get iosPhoneLinkErrorDdiUnsupported =>
      'Tidak ada image untuk model ponsel atau versi iOS ini.';

  @override
  String get iosPhoneLinkErrorDdiMount =>
      'Pemasangan gagal. Image yang sedang dipakai tidak diganti.';

  @override
  String get iosPhoneLinkErrorClipboardChanged =>
      'Ada konten lain yang disalin sejak itu, jadi clipboard tidak dipulihkan.';

  @override
  String get iosPhoneLinkFaulted =>
      'Koneksi terakhir tidak mengonfirmasi bahwa sudah ditutup';

  @override
  String get iosPhoneLinkFaultedHint =>
      'Agar dua koneksi tidak mengendalikan ponsel bersamaan, aplikasi belum akan terhubung. Jika koneksi terakhir mengonfirmasi sudah ditutup, kondisi ini hilang dengan sendirinya; jika tidak, tutup aplikasi dari pengalih aplikasi lalu buka lagi.';

  @override
  String iosPhoneLinkErrorOther(String code) {
    return 'Belum selesai ($code).';
  }

  @override
  String get iosPetPipTitle => 'Picture-in-picture peliharaan';

  @override
  String get iosPetPipHint =>
      'Jendela peliharaan opsional yang dapat membantu eksekusi latar belakang. Kontrol ponsel memakai tugas lanjutan sistem dan tidak memerlukan PiP maupun peliharaan yang dipilih.';

  @override
  String get iosPetPipRequired => 'Opsional, nonaktif secara bawaan';

  @override
  String get iosPetPipReady => 'Siap; muncul saat tugas ponsel dimulai';

  @override
  String get iosPetPipKeepingAlive =>
      'Menjaga aplikasi tetap berjalan di latar belakang';

  @override
  String get iosPetPipAlways => 'Pertahankan setelah tugas selesai';

  @override
  String get iosPetPipStart => 'Mulai picture-in-picture';

  @override
  String get iosPetPipStartHint =>
      'Jika picture-in-picture tidak muncul dengan sendirinya, buka di sini';

  @override
  String get iosPetPipPaused => 'Tugas ponsel dijeda dari picture-in-picture';

  @override
  String get iosPetPipReview => 'Lanjutkan atau hentikan';

  @override
  String get iosPetPipResume => 'Lanjutkan';

  @override
  String get iosPetPipChoosePet => 'Pilih';

  @override
  String get iosPetPipErrorNoPet => 'Pilih peliharaan terlebih dahulu';

  @override
  String get iosPetPipErrorUnsupported =>
      'Ponsel ini tidak mendukung picture-in-picture';

  @override
  String get iosPetPipErrorLocked =>
      'Picture-in-picture berhenti saat ponsel dikunci';

  @override
  String get iosPetPipErrorAudio =>
      'Picture-in-picture berhenti saat perekaman, panggilan, atau audio lain mengambil alih';

  @override
  String get iosPetPipErrorPack =>
      'Gambar peliharaan ini bermasalah. Coba yang lain.';

  @override
  String get iosPetPipErrorStart => 'Picture-in-picture tidak dapat dibuka';

  @override
  String get iosPetPipErrorClosed => 'Picture-in-picture ditutup';

  @override
  String iosPetPipErrorOther(String code) {
    return 'Picture-in-picture berhenti ($code)';
  }

  @override
  String get iosPetPipChoosePetHint => 'Pilih di pengaturan peliharaan';

  @override
  String get iosPetPipReopen => 'Siapkan lagi picture-in-picture';

  @override
  String get launchScreenTitle => 'Layar peluncuran';

  @override
  String get launchDefault => 'Bawaan';

  @override
  String get launchCustom => 'Kustom';

  @override
  String get launchFit => 'Penyesuaian';

  @override
  String get launchFitFill => 'Isi';

  @override
  String get launchFitCenter => 'Tengah';

  @override
  String get launchFrame => 'Atur posisi';

  @override
  String get launchBackground => 'Latar belakang';

  @override
  String get launchBackdropAuto => 'Otomatis';

  @override
  String get launchBackdropEdge => 'Dari gambar';

  @override
  String get launchBackdropWhite => 'Putih';

  @override
  String get launchBackdropBlack => 'Hitam';

  @override
  String get launchSound => 'Putar suara';

  @override
  String get launchSoundHint =>
      'Suara asli video; diam saat ponsel senyap atau getar';

  @override
  String get launchReplace => 'Ganti gambar atau video';

  @override
  String get launchPreview => 'Pratinjau';

  @override
  String get launchFooter =>
      'Gambar dan animasi hingga 8 MB, video hingga 30 MB. Diputar sekali saat mulai dingin; ketuk untuk melewati.';

  @override
  String get launchChanged => 'Layar peluncuran diubah';

  @override
  String launchChangedSize(String size) {
    return 'Layar peluncuran diubah · $size';
  }

  @override
  String get launchTooLarge => 'Gambar melebihi 8 MB';

  @override
  String get launchOverLimit => 'File melebihi 30 MB';

  @override
  String get launchUnsupported => 'Gunakan PNG, JPEG, WebP, GIF, atau MP4';

  @override
  String get launchUnreadable => 'Tidak dapat membaca file ini';

  @override
  String get launchUnavailable => 'Tidak dapat membuka foto';

  @override
  String get launchBroken => 'Tidak dapat dibaca';

  @override
  String get iconShortcutRow => 'Pintasan gambar';

  @override
  String get iconShortcutRowSubtitle => 'Gambar sendiri di layar utama';

  @override
  String get iconShortcutPick => 'Pilih gambar';

  @override
  String get iconShortcutChange => 'Ganti gambar';

  @override
  String get iconShortcutHint => 'Seret atau cubit untuk menyesuaikan';

  @override
  String get iconShortcutName => 'Nama';

  @override
  String get iconShortcutAdd => 'Tambahkan ke layar utama';

  @override
  String get iconShortcutNote =>
      'Android tidak mengizinkan aplikasi memakai gambar apa pun sebagai ikonnya, jadi ini menambahkan pintasan terpisah yang membuka DSH Go. Beberapa layar utama menambahkan lencana kecil di sudutnya.';

  @override
  String get iconShortcutAdded => 'Ditambahkan ke layar utama';

  @override
  String get iconShortcutConfirm => 'Konfirmasi di dialog yang muncul';

  @override
  String get iconShortcutNoDialog =>
      'Tidak ada dialog? Izinkan DSH Go membuat pintasan layar utama di pengaturan sistem.';

  @override
  String get iconShortcutSettings => 'Pengaturan';

  @override
  String get iconShortcutUnsupported =>
      'Layar utama ini tidak mendukung pintasan';

  @override
  String get iconShortcutFailed => 'Tidak dapat menambahkan. Coba lagi nanti.';

  @override
  String get searchKwLaunchScreen =>
      'splash,mulai,animasi peluncuran,layar pembuka,suara pembuka,video pembuka';

  @override
  String get searchKwIconShortcut => 'pintasan,ikon kustom,gambar layar utama';

  @override
  String get linuxTitle => 'Lingkungan Linux';

  @override
  String get linuxSubtitle =>
      'Jalankan gh, Python, git dan alat baris perintah lain di ponsel ini';

  @override
  String get linuxSwitch => 'Aktifkan Linux';

  @override
  String get linuxStatus => 'Status';

  @override
  String get linuxFirstHint =>
      'Pemakaian pertama mengunduh sistem dasar 3,5 MB dan memasangnya, yang membutuhkan satu atau dua menit. Setelah itu startup hanya butuh beberapa detik.';

  @override
  String get linuxMemoryNote =>
      'Saat Linux aktif, app memakai sekitar 100 MB memori tambahan. Mematikannya mengembalikan memori tersebut; mengaktifkannya lagi memerlukan app dibuka ulang.';

  @override
  String get linuxStateOn => 'Aktif';

  @override
  String get linuxStateOff => 'Nonaktif';

  @override
  String get linuxStateInstalling => 'Menyiapkan';

  @override
  String get linuxStateStopping => 'Mematikan';

  @override
  String get linuxStateFailed => 'Gagal';

  @override
  String get linuxStateUnavailable => 'Tidak tersedia';

  @override
  String get linuxStageDownload => 'Mengunduh sistem dasar';

  @override
  String get linuxStageDisk => 'Menyiapkan disk';

  @override
  String get linuxStageBoot => 'Memulai';

  @override
  String get linuxStageTools => 'Memasang alat';

  @override
  String get linuxEngineOffline =>
      'Engine di perangkat tidak berjalan. Mulai engine, lalu aktifkan Linux.';

  @override
  String get linuxRequestFailed =>
      'Engine tidak dapat dijangkau. Coba lagi sebentar.';

  @override
  String get linuxRestartRequired =>
      'Linux telah berhenti. Buka ulang app untuk mengaktifkannya lagi.';

  @override
  String get linuxReopenApp => 'Buka ulang app';

  @override
  String get linuxReopenFailed =>
      'App gagal dibuka ulang. Keluar lalu buka lagi.';

  @override
  String linuxErrorWithCode(String code) {
    return 'Gagal mengaktifkan: $code';
  }

  @override
  String get linuxReinstall => 'Pasang ulang Linux';

  @override
  String get linuxReinstallHint =>
      'Menghapus semua isi Linux; mengaktifkannya lagi memasangnya dari awal';

  @override
  String get linuxReinstallAfterRestart =>
      'Linux sudah pernah dimulai dalam sesi app ini. Keluar dan buka ulang app untuk memasang ulang';

  @override
  String get linuxReinstallTitle => 'Pasang ulang Linux?';

  @override
  String get linuxReinstallBody =>
      'Ini menghapus semua isi Linux: perangkat lunak dan paket Python yang terpasang, file yang hanya ada di dalam Linux, serta akun yang masuk di sana (seperti gh). File di ruang kerja obrolan Anda tidak tersentuh.\n\nSakelar tetap mati; mengaktifkannya setelah itu mengunduh dan memasang Linux lagi.';

  @override
  String linuxRetainedRefused(String code) {
    return 'Data Linux yang ada tidak dapat dipakai lagi (biasanya setelah pembaruan app), dan app tidak akan menimpanya sendiri. Ketuk Pasang ulang Linux untuk menghapusnya, lalu aktifkan Linux untuk pemasangan baru. ($code)';
  }

  @override
  String get linuxReinstallRestart =>
      'Linux sudah dimulai dalam sesi app ini, jadi datanya mungkin masih dipakai. Keluar dan buka ulang app, lalu ketuk Pasang ulang Linux.';

  @override
  String linuxReinstallFailed(String code) {
    return 'Gagal memasang ulang: $code';
  }

  @override
  String get linuxProxyTitle => 'Proksi jaringan';

  @override
  String get linuxProxyFooter =>
      'Hanya berlaku untuk perintah di dalam Linux. Gitee, Huawei Cloud dan mirror lain di China selalu terhubung langsung.';

  @override
  String get linuxProxyMode => 'Mode';

  @override
  String get linuxProxyInherit => 'Sama seperti app';

  @override
  String get linuxProxyDirect => 'Tanpa proksi';

  @override
  String get linuxProxyManual => 'Manual';

  @override
  String get linuxProxyHttp => 'Proksi HTTP';

  @override
  String get linuxProxyHttps => 'Proksi HTTPS';

  @override
  String get linuxProxyNoProxy => 'Dilewati untuk';

  @override
  String get linuxProxyUnset => 'Belum diatur';

  @override
  String get linuxProxySameAsHttp => 'Sama seperti HTTP';

  @override
  String get linuxProxyLoopbackNote =>
      '127.0.0.1 berarti ponsel ini, bukan komputer Anda.';

  @override
  String get linuxProxyUrlInvalid =>
      'Masukkan alamat yang diawali http:// atau https://, misalnya http://127.0.0.1:7890';

  @override
  String get searchKwLinux =>
      'Linux,terminal,baris perintah,machine virtual,gh,GitHub CLI,python,pip,proksi';

  @override
  String get liveThinking => 'Berpikir';

  @override
  String get liveWorking => 'Sedang bekerja';

  @override
  String get liveJuggling => 'Subagen sedang bekerja';

  @override
  String get liveSweeping => 'Merapikan konteks';

  @override
  String liveRunsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan berjalan',
      one: '1 obrolan berjalan',
    );
    return '$_temp0';
  }

  @override
  String get liveChipThinking => 'Berpikir';

  @override
  String get liveChipWorking => 'Bekerja';

  @override
  String get liveChipJuggling => 'Pembantu';

  @override
  String get liveChipSweeping => 'Merapikan';

  @override
  String get liveChipApproval => 'Setujui';

  @override
  String get liveChipQuestion => 'Balas';

  @override
  String get liveChipDone => 'Selesai';

  @override
  String get liveChipFailed => 'Gagal';

  @override
  String get livePublicRunning => 'DSH sedang bekerja';

  @override
  String get livePublicWaiting => 'DSH menunggu Anda';

  @override
  String get livePublicDone => 'DSH selesai';

  @override
  String get livePublicFailed => 'DSH mengalami kesalahan';

  @override
  String get liveSettingsTitle => 'Aktivitas langsung';

  @override
  String get liveSettingsSwitch => 'Tampilkan aktivitas langsung';

  @override
  String get liveSettingsSubtitle =>
      'Saat DSH bekerja, menunggu Anda, atau mengontrol ponsel: di chip bilah status dan di layar kunci, serta di pulau dinamis pada ponsel yang memilikinya';

  @override
  String get liveSettingsFooter =>
      'Live Updates Android 16. Ditampilkan di Xiaomi HyperOS 3.1+, OPPO / OnePlus ColorOS 16, Honor MagicOS 10 dan Pixel; Atomic Island milik vivo dan Now Bar milik Samsung hanya terbuka untuk aplikasi yang bekerja sama dengan pabrikannya.';

  @override
  String get liveUnsupported =>
      'Sistem ponsel ini belum mendukung aktivitas langsung';

  @override
  String get liveBlockedTitle =>
      'Aktivitas langsung dinonaktifkan untuk DSH Go';

  @override
  String get liveBlockedText =>
      'Aktifkan aktivitas langsung untuk DSH Go di pengaturan sistem (beberapa ponsel menyebutnya “Tampilkan pada Pemberitahuan Langsung”)';

  @override
  String get liveStop => 'Hentikan';

  @override
  String get liveStale => 'Tidak diperbarui · buka aplikasi';

  @override
  String get liveIosSubtitle =>
      'Saat DSH bekerja atau menunggu Anda: peliharaan, progres, dan waktu di Dynamic Island serta di layar kunci';

  @override
  String get liveIosFooter =>
      'Memerlukan iOS 16.2 atau lebih baru. iPhone dengan Dynamic Island menampilkannya di sana; perangkat lain hanya di layar kunci. Layar kunci tidak pernah menampilkan judul percakapan. Mulai iOS 17, putaran dapat dihentikan langsung dari kartu. Setelah iOS menangguhkan aplikasi, kartu akan menunjukkan bahwa pembaruan telah dihentikan.';

  @override
  String get liveIosUnsupported => 'Memerlukan iOS 16.2 atau lebih baru';

  @override
  String get liveIosBlockedText =>
      'Aktifkan Live Activities di Pengaturan → DSH Go';

  @override
  String get localeTitle => 'Bahasa';

  @override
  String get localeSystem => 'Sistem';

  @override
  String get localeZh => '简体中文';

  @override
  String get localeEn => 'English';

  @override
  String get localeId => 'Indonesia';

  @override
  String get localEnvChooseTitle => 'Di mana DSH harus berjalan?';

  @override
  String get localEnvChooseMessage => 'Bisa diubah nanti di Pengaturan';

  @override
  String localEnvThisPhoneDetail(int storage, int memory) {
    return 'Penyimpanan $storage MB · Memori $memory MB';
  }

  @override
  String localEnvThisPhoneDetailShort(int memory) {
    return 'Memori $memory MB saat berjalan';
  }

  @override
  String localEnvLowStorage(int needed) {
    return 'Membutuhkan sekitar $needed MB kosong';
  }

  @override
  String get localEnvRemoteDetail => 'Gunakan DSH di komputer atau server Anda';

  @override
  String get localEnvUnavailable => 'DSH belum bisa berjalan di perangkat ini';

  @override
  String get localEnvUnsupported => 'Tidak didukung';

  @override
  String get localEnvRecommended => 'Direkomendasikan';

  @override
  String get localEnvInstallTitle => 'Pasang di ponsel ini';

  @override
  String get localEnvInstallMessage => 'Jalankan DSH langsung di ponsel ini';

  @override
  String localEnvFactStorage(int storage) {
    return 'Sekitar $storage MB penyimpanan';
  }

  @override
  String localEnvFactMemory(int memory) {
    return 'Sekitar $memory MB memori saat berjalan';
  }

  @override
  String get localEnvUseRemote => 'Gunakan host jarak jauh sebagai gantinya';

  @override
  String get localEnvNotInstalled => 'Belum dipasang di ponsel ini';

  @override
  String get localEnvUninstall => 'Hapus instalan runtime';

  @override
  String get localEnvUninstallHint => 'Bebaskan penyimpanan';

  @override
  String get localEnvUninstallTitle => 'Hapus instalan runtime?';

  @override
  String get localEnvUninstallBody =>
      'Obrolan, ruang kerja, plugin, pengaturan, pengaturan tampilan, dan keterampilan di ponsel ini akan dihapus.';

  @override
  String get localEnvUninstallConfirm => 'Hapus instalan';

  @override
  String get localEnvUninstallFailed => 'Gagal menghapus instalan. Coba lagi.';

  @override
  String get localEnvPhoneNeedsRuntime =>
      'Tersedia setelah dipasang di ponsel ini';

  @override
  String get localEnvSignInNeedsRuntime => 'Memerlukan DSH di ponsel ini';

  @override
  String get localEnvSignInInstallFirst => 'Pasang untuk masuk';

  @override
  String get engineStartReopensApp =>
      'Engine hanya mulai sekali setiap kali aplikasi dibuka, jadi memulainya lagi akan membuka ulang aplikasi.';

  @override
  String get engineReopenFailed =>
      'Engine memerlukan aplikasi dibuka ulang sebelum bisa dimulai lagi. Buka ulang aplikasi.';

  @override
  String get engineCapShell => 'Baris perintah';

  @override
  String engineCapShellBuiltin(int count) {
    return '$count perintah bawaan';
  }

  @override
  String get engineCapShellSystem => 'Sistem';

  @override
  String get engineCapNodeScripts => 'Skrip Node';

  @override
  String get engineCapMarket => 'Plugin pasar';

  @override
  String get engineCapBackground => 'Di latar belakang';

  @override
  String get engineCapMayFreeze => 'Mungkin dijeda oleh sistem';

  @override
  String get engineCapKeepsRunning => 'Tetap berjalan';

  @override
  String get engineCapYes => 'Tersedia';

  @override
  String get engineCapNone => 'Tidak tersedia';

  @override
  String get marketInstallRefused =>
      'Engine ini tidak dapat memasang plugin pasar';

  @override
  String get localEnvChooseUseTitle =>
      'Bagaimana Anda akan menggunakan dsh-Go?';

  @override
  String get localEnvTavernTitle => 'Obrolan dengan karakter';

  @override
  String get localEnvTavernDetail =>
      'Pindahkan percakapan DeepSeek ke sini juga · tidak perlu memasang apa pun';

  @override
  String get marketDisclaimerTitle => 'Risiko dan penafian pasar plugin';

  @override
  String get marketDisclaimerBody =>
      'Plugin pihak ketiga dikirim dan dipelihara oleh pengembangnya. Dicantumkan di pasar atau lolos pemeriksaan otomatis bukan merupakan dukungan resmi DSH Go, juga bukan jaminan keamanan, privasi, atau kompatibilitas. Tautan eksternal, promosi, dan layanan berbayar di dalam plugin bukan layanan resmi DSH Go.\n\nPlugin dapat terhubung ke internet, memuat konten jarak jauh, atau membaca, mengubah, dan mengirim data dalam batas izin yang dimilikinya. Sebelum memasang atau memperbarui, periksa pengembang, sumber, izin, dan informasi privasinya. Jangan bagikan kata sandi, kunci API, atau informasi sensitif lain kepada plugin yang tidak tepercaya, dan jangan masuk atau membayar melalui tautan yang tidak dikenal.\n\nPengembang pihak ketiga bertanggung jawab atas plugin dan layanan mereka sesuai hukum. Penafian ini tidak membatasi hak hukum Anda atau mengecualikan tanggung jawab DSH Go berdasarkan hukum yang berlaku. Jika ada yang tampak janggal, nonaktifkan plugin dan laporkan nama, versi, serta kejadiannya melalui kanal masukan proyek. Jangan sertakan kunci atau log yang belum disamarkan.';

  @override
  String get marketDisclaimerLeave => 'Nanti saja';

  @override
  String get marketDisclaimerAccept => 'Saya sudah membaca. Lanjutkan';

  @override
  String get marketSectionOfficial => 'Resmi';

  @override
  String get marketSectionAdapted => 'Dibuat untuk DSH Go';

  @override
  String get marketSectionAll => 'Semua';

  @override
  String get marketSectionLoading => 'Memuat…';

  @override
  String get marketSectionFailed => 'Katalog resmi gagal dimuat';

  @override
  String get marketSectionEmpty => 'Belum ada';

  @override
  String get marketTierOfficial => 'Resmi';

  @override
  String get marketTierAdapted => 'Dibuat untuk DSH Go';

  @override
  String get marketRiskMedium => 'Risiko sedang';

  @override
  String get marketRiskHigh => 'Risiko tinggi';

  @override
  String get marketFlagInstallScripts => 'Menjalankan skrip instalasi';

  @override
  String get marketFlagInstallScriptsBody =>
      'Menjalankan skrip milik paket saat instalasi (preinstall, install, atau postinstall)';

  @override
  String get marketFlagNativeCode => 'Kode native';

  @override
  String get marketFlagNativeCodeBody =>
      'Berisi kode native terkompilasi (.node, binding.gyp, atau biner) yang tidak dapat dibaca sebagai sumber';

  @override
  String get marketFlagShell => 'Menjalankan perintah';

  @override
  String get marketFlagShellBody =>
      'Kodenya menjalankan perintah sistem (child_process)';

  @override
  String get marketFlagNetwork => 'Akses jaringan';

  @override
  String get marketFlagNetworkBody =>
      'Kodenya membuat permintaan jaringan (fetch, http, WebSocket)';

  @override
  String get marketFlagFilesystem => 'Menulis di luar ruang kerja';

  @override
  String get marketFlagFilesystemBody => 'Menulis ke path di luar ruang kerja';

  @override
  String get marketFlagObfuscated => 'Sulit ditinjau';

  @override
  String get marketFlagObfuscatedBody =>
      'Memiliki file besar yang dipadatkan atau dikaburkan; sulit diketahui fungsinya';

  @override
  String get marketFlagNotAdapted => 'Tidak dibuat untuk DSH Go';

  @override
  String get marketFlagNotAdaptedBody =>
      'Tidak mendeklarasikan protokol native DSH Go, sehingga tidak punya tampilan native di aplikasi';

  @override
  String get marketFlagOtherBody =>
      'Ciri lain yang dilaporkan pemeriksaan otomatis';

  @override
  String get marketChecksTitle => 'Pemeriksaan otomatis';

  @override
  String get marketChecksClean => 'Tidak ditemukan ciri berisiko';

  @override
  String get marketChecksNote =>
      'Ciri yang ditemukan pemeriksaan otomatis; tidak berarti plugin bersifat jahat';

  @override
  String marketCheckedOn(String date) {
    return 'Diperiksa $date';
  }

  @override
  String marketScreenshot(int index) {
    return 'Tangkapan layar $index';
  }

  @override
  String marketRiskConfirmTitle(String name) {
    return '$name memiliki ciri berisiko';
  }

  @override
  String get marketRiskConfirmAction => 'Tetap pasang';

  @override
  String get marketPinnedVersion => 'Versi terkunci';

  @override
  String get marketRequiresApp => 'Memerlukan DSH Go';

  @override
  String marketNeedsApp(String version) {
    return 'Memerlukan DSH Go $version atau lebih baru';
  }

  @override
  String get marketUpdateAvailable => 'Pembaruan tersedia';

  @override
  String get marketBlockedTitle => 'Versi ini telah ditarik';

  @override
  String marketBlockedMessage(String version) {
    return '$version yang terpasang telah ditarik dari pasar plugin. Sebaiknya hapus instalan plugin ini.';
  }

  @override
  String get marketBlockedRow => 'Versi ditarik: sebaiknya hapus instalannya';

  @override
  String get marketBlockedBadge => 'Ditarik';

  @override
  String get marketVerifying => 'Memeriksa versi…';

  @override
  String get marketMismatchTitle => 'Pemeriksaan versi gagal';

  @override
  String marketMismatchMessage(String version) {
    return '$version di npm bukan paket yang diperiksa pasar plugin. Tidak ada yang dipasang.';
  }

  @override
  String get marketSubmit => 'Kirim plugin';

  @override
  String get marketSubmitHint =>
      'Melalui GitHub; dicantumkan setelah lolos pemeriksaan otomatis';

  @override
  String marketLinkNotFound(String name) {
    return '$name tidak ada di pasar plugin';
  }

  @override
  String get marketVerificationUnavailableTitle =>
      'Versi tidak dapat diverifikasi';

  @override
  String get marketVerificationUnavailableBody =>
      'npm tidak mengembalikan informasi integritas. Instalasi belum dimulai. Periksa koneksi lalu coba lagi.';

  @override
  String marketCombinedCount(int count) {
    return '$count plugin';
  }

  @override
  String get mediaGenerateTile => 'Buat';

  @override
  String get mediaAiGenerated => 'Dihasilkan AI';

  @override
  String mediaCostEstimate(String amount) {
    return 'Sekitar $amount';
  }

  @override
  String mediaSavedCount(int count) {
    return 'Menyimpan $count ke Foto';
  }

  @override
  String get mediaRegenerate => 'Hasilkan ulang';

  @override
  String get mediaCopyPrompt => 'Salin prompt';

  @override
  String get mediaFileGone => 'File tidak ada';

  @override
  String get mediaKindImage => 'Gambar';

  @override
  String get mediaKindVideo => 'Video';

  @override
  String get mediaTitleImage => 'Gambar baru';

  @override
  String get mediaTitleVideo => 'Video baru';

  @override
  String get mediaOpenElsewhere => 'Buka di aplikasi lain';

  @override
  String get mediaShowInFiles => 'Tampilkan di file';

  @override
  String get mediaGenerating => 'Menghasilkan';

  @override
  String mediaGeneratingProgress(String progress) {
    return 'Menghasilkan · $progress';
  }

  @override
  String get mediaCancelled => 'Dibatalkan';

  @override
  String get mediaNotGenerated => 'Tidak dibuat';

  @override
  String mediaPartial(int done, int total) {
    return '$done dari $total';
  }

  @override
  String mediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gambar',
      one: '1 gambar',
    );
    return '$_temp0';
  }

  @override
  String mediaSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String mediaImageOf(int index, int count) {
    return 'Gambar $index dari $count';
  }

  @override
  String mediaPageOf(int index, int count) {
    return '$index / $count';
  }

  @override
  String get mediaErrorPolicyInput => 'Deskripsi tidak lolos tinjauan konten';

  @override
  String get mediaErrorPolicyOutput => 'Hasil tidak lolos tinjauan konten';

  @override
  String get mediaErrorAuth => 'Layanan tidak diizinkan';

  @override
  String get mediaErrorBalance => 'Saldo tidak cukup';

  @override
  String get mediaErrorQuota => 'Batas harian sudah habis';

  @override
  String get mediaErrorUnavailable => 'Layanan saat ini tidak tersedia';

  @override
  String get mediaErrorExpired => 'Hasil sudah kedaluwarsa';

  @override
  String get mediaErrorGeneric => 'Gagal membuatnya';

  @override
  String get mediaVary => 'Variasi';

  @override
  String get mediaEdit => 'Edit';

  @override
  String get mediaRevise => 'Revisi';

  @override
  String get mediaUpscale => 'Perbesar';

  @override
  String get mediaMakeVideo => 'Buat video';

  @override
  String get mediaDetailModel => 'Model';

  @override
  String get mediaDetailSize => 'Ukuran';

  @override
  String get mediaDetailCost => 'Biaya';

  @override
  String get mediaDetailProvenance => 'Asal-usul';

  @override
  String get mediaDetailFile => 'File';

  @override
  String mediaOriginalPrompt(String text) {
    return 'Asli: $text';
  }

  @override
  String get mediaProvenanceC2pa => 'C2PA';

  @override
  String get mediaProvenanceImplicit => 'Tertanam';

  @override
  String get mediaProvenanceVisible => 'Tanda terlihat';

  @override
  String get mediaModeExit => 'Keluar dari mode buat';

  @override
  String mediaModeLabel(String summary) {
    return 'Pengaturan buat: $summary';
  }

  @override
  String get mediaParamModel => 'Model';

  @override
  String get mediaParamAspect => 'Rasio';

  @override
  String get mediaParamCount => 'Jumlah';

  @override
  String get mediaParamQuality => 'Kualitas';

  @override
  String get mediaParamDuration => 'Durasi';

  @override
  String get mediaQualityAuto => 'Otomatis';

  @override
  String get mediaQualityStandard => 'Standar';

  @override
  String get mediaQualityHigh => 'HD';

  @override
  String get mediaQuality4k => '4K';

  @override
  String get mediaQualityLevelLow => 'Rendah';

  @override
  String get mediaQualityLevelMedium => 'Sedang';

  @override
  String get mediaQualityLevelHigh => 'Tinggi';

  @override
  String get mediaModelPick => 'Pilih';

  @override
  String get mediaPickModelFirst => 'Pilih model dulu';

  @override
  String mediaPricePerImage(String price) {
    return '$price / gambar';
  }

  @override
  String mediaPricePerSecond(String price) {
    return '$price / s';
  }

  @override
  String get mediaManageModels => 'Kelola';

  @override
  String get mediaHintImage => 'Jelaskan gambar yang diinginkan…';

  @override
  String get mediaHintVideo => 'Jelaskan adegan dan pengambilan gambarnya…';

  @override
  String get mediaHintEdit => 'Bagaimana gambar harus diubah…';

  @override
  String get mediaFirstFrame => 'Pertama';

  @override
  String get mediaLastFrame => 'Terakhir';

  @override
  String get mediaNoLastFrame => 'Model ini tidak menerima bingkai terakhir';

  @override
  String get mediaNoRefs => 'Model ini tidak menerima gambar referensi';

  @override
  String mediaRefLimit(int count) {
    return 'Maksimal $count gambar referensi';
  }

  @override
  String get mediaNoDescription => 'Jelaskan dulu';

  @override
  String get mediaDescriptionTooLong =>
      'Terlalu panjang untuk dibuat. Persingkat deskripsinya';

  @override
  String get mediaInstallTitle => 'Gambar dan video';

  @override
  String get mediaInstallBody =>
      'Host ini belum memiliki plugin gambar dan video';

  @override
  String get mediaInstallAction => 'Pasang di host ini';

  @override
  String get mediaUnavailableTitle => 'Mode buat tidak tersedia';

  @override
  String get mediaUnavailableBody =>
      'Plugin gambar dan video di host ini tidak kompatibel. Deskripsi yang diinginkan masih bisa ditulis di obrolan.';

  @override
  String get mediaUnavailableAction => 'Kelola plugin';

  @override
  String get mediaSettingsTitle => 'Gambar dan video';

  @override
  String get searchKwMediaGeneration =>
      'generasi gambar,teks ke gambar,generasi video,seni AI,hasilkan gambar,hasilkan video';

  @override
  String get mediaSettingsDefaults => 'Default';

  @override
  String get mediaSettingsLegacyDefault => 'Default umum lama';

  @override
  String get mediaSettingsLegacyDefaultHint =>
      'Pengaturan 0.2.x; dipakai jika suatu jenis tidak memiliki default sendiri';

  @override
  String get mediaSettingsLegacyDefaultStale =>
      'Layanannya tidak tersedia; hapus agar pembuatan tidak gagal';

  @override
  String get mediaSettingsLegacyDefaultClear => 'Hapus default umum lama';

  @override
  String get mediaSettingsDefaultModel => 'Model default';

  @override
  String get mediaSettingsDefaultFooterLegacy =>
      'Plugin lama hanya memiliki satu model default; perbarui untuk mengatur gambar dan video terpisah.';

  @override
  String get mediaSettingsDefaultsFooter =>
      'Pilih model default untuk gambar dan video; biarkan Otomatis untuk memakai yang pertama tersedia.';

  @override
  String get mediaSettingsNoVideoModels =>
      'Katalog host ini belum memiliki model video';

  @override
  String get mediaSettingsServices => 'Layanan';

  @override
  String get mediaSettingsAddService => 'Tambah layanan';

  @override
  String get mediaSettingsAddServiceHint =>
      'Mulai dari preset penyedia; endpoint, protokol, dan model sudah terisi';

  @override
  String mediaSettingsServiceLimit(int count) {
    return 'Maksimal $count layanan';
  }

  @override
  String get mediaSettingsNoServices =>
      'Belum ada layanan. Tambahkan penyedia untuk mulai membuat gambar atau video.';

  @override
  String get mediaSettingsNoModels => 'Tidak ada model yang dipilih';

  @override
  String get mediaSettingsKeyMissing => 'Tidak ada kunci API';

  @override
  String get mediaSettingsCatalogMissing =>
      'Plugin di host ini tidak menyediakan katalog model. Layanan yang ada tetap bisa diedit, tetapi belum bisa menambah atau memilih default.';

  @override
  String get mediaSettingsCatalogBroken =>
      'Katalog model tidak dapat dibaca (mungkin versi tidak kompatibel). Layanan yang ada tetap bisa diedit, tetapi belum bisa menambah atau memilih default.';

  @override
  String get mediaSettingsCatalogEmpty =>
      'Katalog model belum memiliki model. Layanan yang ada tetap bisa diedit, tetapi belum bisa menambah atau memilih default.';

  @override
  String get mediaSettingsNoPresets =>
      'Belum ada layanan yang bisa ditambahkan dari katalog ini.';

  @override
  String get mediaSettingsLimits => 'Batas permintaan';

  @override
  String get mediaSettingsLimitsHint =>
      'Membatasi jumlah gambar dan byte per permintaan; default adalah batas keras plugin';

  @override
  String get mediaSettingsMaxImages => 'Gambar per permintaan';

  @override
  String get mediaSettingsMaxImageBytes => 'Byte maksimal per file asli';

  @override
  String get mediaSettingsMaxResponseBytes => 'Byte maksimal respons penyedia';

  @override
  String get mediaSettingsMaxTotalImageBytes =>
      'Byte gambar maksimal per permintaan';

  @override
  String get mediaSettingsMaxVideoBytes => 'Byte video maksimal';

  @override
  String get mediaSettingsBudget => 'Perlindungan biaya';

  @override
  String get mediaSettingsDailyBudget => 'Anggaran harian (CNY)';

  @override
  String get mediaSettingsDailyBudgetHint =>
      'Diatur ulang sesuai tanggal Shanghai; pembuatan berhenti saat habis';

  @override
  String get mediaSettingsUnknownPriceHold =>
      'Tahan per permintaan saat harga tidak diketahui (CNY)';

  @override
  String get mediaSettingsUnknownPriceHoldHint =>
      'Dipesan per permintaan; bukan batas tagihan penyedia';

  @override
  String get mediaSettingsApiKey => 'Kunci API';

  @override
  String get mediaSettingsReuseKey => 'Gunakan ulang kunci';

  @override
  String get mediaSettingsReuseKeyHint =>
      'Gambar dan video dari satu penyedia dapat memakai satu kunci API; tidak perlu memasukkan lagi.';

  @override
  String get mediaSettingsReuseKeyNone =>
      'Belum ada layanan lain dari penyedia ini.';

  @override
  String get mediaSettingsReuseKeyShared => 'Digunakan bersama';

  @override
  String get mediaSettingsModels => 'Model';

  @override
  String get mediaSettingsModelsEmpty =>
      'Katalog tidak memiliki model untuk protokol ini';

  @override
  String get mediaSettingsModelKeepOne => 'Simpan minimal satu model';

  @override
  String get mediaSettingsModelMissing => 'Tidak ada dalam katalog';

  @override
  String get mediaSettingsAdvanced => 'Lanjutan';

  @override
  String get mediaSettingsBaseUrl => 'URL dasar API';

  @override
  String get mediaSettingsBaseUrlInvalid => 'Alamat harus diawali https://';

  @override
  String get mediaSettingsProvider => 'ID penyedia';

  @override
  String get mediaSettingsKeyRef => 'Nama kredensial';

  @override
  String get mediaSettingsKeyRefInvalid =>
      'Gunakan hanya huruf, angka, dan garis bawah';

  @override
  String get mediaSettingsResponseFormat => 'Format respons';

  @override
  String get mediaSettingsResponseFormatAuto => 'Sesuai protokol';

  @override
  String get mediaSettingsServiceId => 'ID layanan';

  @override
  String get mediaSettingsServiceGone => 'Layanan ini sudah tidak ada';

  @override
  String get mediaSettingsServiceGoneBody =>
      'Mungkin dihapus di tempat lain. Kembali untuk menambahkannya lagi.';

  @override
  String get mediaSettingsDelete => 'Hapus layanan';

  @override
  String mediaSettingsDeleteTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String get mediaSettingsDeleteBody =>
      'Hanya entri layanan di host ini yang dihapus; kunci API tetap disimpan. Default yang mengarah ke sana juga dikosongkan.';

  @override
  String get mediaSettingsNoImageModels =>
      'Katalog belum memiliki model gambar';

  @override
  String get mediaSettingsNoAvailableService =>
      'Belum ada layanan yang siap (tambahkan dan masukkan kuncinya)';

  @override
  String get mediaSettingsNoImageService =>
      'Belum ada layanan gambar yang siap (tambahkan dan masukkan kuncinya)';

  @override
  String get mediaSettingsNoVideoService =>
      'Belum ada layanan video yang siap (tambahkan dan masukkan kuncinya)';

  @override
  String get mediaSettingsKeyExternal =>
      'Dikelola pengaturan lain; hanya direferensikan di sini';

  @override
  String get mediaSettingsEnabledHint =>
      'Menonaktifkan layanan ini untuk pembuatan';

  @override
  String get mediaConfigKeySaved => 'Tersimpan · belum diverifikasi';

  @override
  String get mediaConfigKeyUnknown => 'Status tidak tersedia';

  @override
  String get mediaConfigKeyNote =>
      'Keberadaan kunci dilaporkan oleh host. Menyimpan kunci tidak memverifikasi autentikasi atau akses model.';

  @override
  String mediaConfigConsumers(String services) {
    return 'Layanan media yang menggunakan kunci ini: $services. Mengubah atau menghapusnya berdampak pada semuanya; integrasi host lain juga mungkin menggunakannya.';
  }

  @override
  String get mediaConfigCheck => 'Periksa konfigurasi tersimpan';

  @override
  String get mediaConfigCheckNote =>
      'Hanya cuplikan lokal; tidak ada permintaan ke penyedia atau biaya generasi. Tidak memverifikasi kunci, konektivitas, saldo, akses model, atau wilayah. Penentuan pengaturan yang diterima tetap ada pada host.';

  @override
  String get mediaConfigCheckReady =>
      'Tidak ditemukan masalah konfigurasi lokal';

  @override
  String get mediaConfigCheckMissingKey =>
      'Host belum melaporkan kunci tersimpan.';

  @override
  String get mediaConfigCheckModels =>
      'Tidak ada model yang dipilih, atau sebagian model yang dipilih tidak ada atau menggunakan protokol lain.';

  @override
  String get mediaConfigCheckDisabled => 'Layanan ini dinonaktifkan.';

  @override
  String get mediaConfigUrlInvalid =>
      'Masukkan akar API HTTPS dengan hostname, tanpa kredensial, kueri, fragmen, atau spasi.';

  @override
  String get mediaConfigUrlEndpoint =>
      'Ini tampaknya endpoint permintaan. Masukkan akar API; host akan menambahkan jalur permintaan.';

  @override
  String get mediaConfigUrlRoot =>
      'Protokol ini hanya memerlukan origin (https://host), tanpa jalur API.';

  @override
  String get mediaConfigUrlHint =>
      'Masukkan akar API, bukan endpoint generasi. Akar yang kompatibel dengan OpenAI mempertahankan awalannya (misalnya /v1).';

  @override
  String get mediaConfigPreview => 'Buat pratinjau permintaan';

  @override
  String get mediaConfigPreviewNote =>
      'Hanya permintaan generasi/pembuatan; permintaan pengeditan dan status mungkin memakai jalur berbeda. Pratinjau bukan bukti konektivitas atau penerimaan oleh host.';

  @override
  String get mediaConfigPreviewUnavailable =>
      'Jalur permintaan tidak tersedia dalam katalog host ini.';

  @override
  String get mediaConfigTargetTitle => 'Gunakan kunci pada target lain?';

  @override
  String mediaConfigTargetBody(String before, String after) {
    return 'Target berubah dari $before menjadi $after. Permintaan berikutnya dapat mengirim kunci yang dimaksud ke target baru. Lanjutkan hanya jika Anda mempercayainya. Host tetap memvalidasi perubahan ini.';
  }

  @override
  String get mediaConfigTargetConfirm => 'Percayai target dan lanjutkan';

  @override
  String get mediaVideoLoading => 'Memuat video…';

  @override
  String get mediaVideoCannotPlay =>
      'Video ini tidak dapat diputar di sini. Coba lagi atau buka di app lain.';

  @override
  String get mediaVideoUnsupported =>
      'Pemutaran video di dalam app tidak tersedia pada build ini. Simpan video atau buka di app lain.';

  @override
  String get mediaVideoPlay => 'Putar';

  @override
  String get mediaVideoPause => 'Jeda';

  @override
  String get mediaVideoSaveFailed => 'Video gagal disimpan. Coba lagi.';

  @override
  String get mediaImageLoading => 'Memuat gambar';

  @override
  String get mediaImageReload => 'Muat ulang gambar';

  @override
  String get mediaImageReloadHint =>
      'Membaca file lagi; tidak menghasilkan ulang atau dikenakan biaya generasi';

  @override
  String get mediaVideoNoPoster => 'Ketuk untuk memutar video';

  @override
  String mediaSavedFilesCount(int count) {
    return 'Menyimpan $count file ke galeri';
  }

  @override
  String get modeSheetTitle => 'Modus';

  @override
  String get modeKeyTooltip => 'Ganti modus';

  @override
  String get modeWork => 'Kerja';

  @override
  String get modeWorkSubtitle => 'Selesaikan pekerjaan bersama DSH';

  @override
  String get modeCompanionShort => 'Pendamping';

  @override
  String get modeTavernSubtitle => 'Impor kartu karakter dan mulai cerita';

  @override
  String get modeStartup => 'Buka saat diluncurkan';

  @override
  String get nearbyThisChat => 'Obrolan ini';

  @override
  String get nearbyPermissionTitle => 'Izin untuk obrolan ini';

  @override
  String nearbyNewChatDefault(String name) {
    return 'Obrolan baru: $name';
  }

  @override
  String get nearbySetAsDefault => 'Pakai untuk obrolan baru';

  @override
  String get nearbyManageModels => 'Kelola model';

  @override
  String nearbyPermissionPill(String name) {
    return 'Izin untuk obrolan ini: $name';
  }

  @override
  String get nearbyChange => 'Ubah';

  @override
  String get performanceTitle => 'Kinerja';

  @override
  String get performanceAuto => 'Otomatis';

  @override
  String get performanceFull => 'Penuh';

  @override
  String get performanceLight => 'Ringan';

  @override
  String get performanceAutoHint =>
      'Sesuaikan efek default untuk perangkat ini';

  @override
  String get performanceFullHint => 'Pertahankan blur dan animasi';

  @override
  String get performanceLightHint =>
      'Kurangi efek yang terus berjalan dan penggunaan sumber daya';

  @override
  String get performanceChoiceHint =>
      'Pilihan peliharaan dan engine Anda lebih diutamakan';

  @override
  String get performanceCooling => 'Mengurangi efek sampai perangkat dingin';

  @override
  String get performanceEffects => 'Efek antarmuka';

  @override
  String get performanceBlur => 'Blur kaca';

  @override
  String get performanceAnimations => 'Animasi antarmuka';

  @override
  String get performanceSystemMotion =>
      'Juga mengikuti pengaturan sistem untuk menghapus animasi';

  @override
  String get performanceFluid => 'Gerak halus';

  @override
  String get performanceFluidHint =>
      'Lepasan elastis, cahaya lembut di bawah jari, kartu yang terbuka jadi halaman. Hampir tidak menguras baterai';

  @override
  String get performanceFollowMode => 'Mengikuti mode kinerja';

  @override
  String get performanceRemoteHint =>
      'Hubungkan ke komputer atau server untuk mengurangi beban ponsel ini';

  @override
  String get performanceRefresh => 'Laju penyegaran';

  @override
  String get performanceRefreshMax => 'Maksimum';

  @override
  String get performanceRefreshSystem => 'Sistem';

  @override
  String get performanceRefreshHint =>
      'Otomatis: tercepat saat menggambar, dikembalikan saat diam; Sistem: sepenuhnya ditentukan sistem.';

  @override
  String get performanceRefreshHintOhos =>
      'Otomatis: tercepat saat ada gerakan, dikembalikan saat diam; Maksimum: selalu tercepat, lebih boros baterai dan lebih panas; Sistem: tidak meminta tambahan apa pun.';

  @override
  String get performanceFrameCache => 'Cache bingkai';

  @override
  String get performanceFrameCacheHint =>
      'Lebih halus, dengan sedikit tambahan jeda sentuhan';

  @override
  String get searchKwRefreshRate =>
      'refresh rate refresh tinggi 120Hz 90Hz mulus lancar';

  @override
  String get petActionSending => 'Mengirim…';

  @override
  String get petActionTargetChanged =>
      'Host berubah. Buka ulang Tanya singkat; teks tetap tersimpan.';

  @override
  String get petActionSendFailed =>
      'Tidak dapat mengirim. Teks tetap tersimpan; coba lagi.';

  @override
  String get petActionBusy => 'Obrolan ini sedang sibuk. Pilih Obrolan baru.';

  @override
  String get petActionVoiceMissing =>
      'Unduh model suara offline di aplikasi terlebih dahulu.';

  @override
  String get petActionVoiceTitle => 'Suara untuk Tanya singkat';

  @override
  String get petActionVoiceReturn => 'Kembali ke peliharaan';

  @override
  String get petActionVoiceStop => 'Selesai merekam';

  @override
  String get petActionVoiceStart => 'Mulai merekam';

  @override
  String get phoneDiagnosticsCollecting => 'Mengumpulkan…';

  @override
  String get phoneDiagnosticsPacking => 'Mengemas…';

  @override
  String get phoneDiagnosticsSharing => 'Membuka panel berbagi…';

  @override
  String get phoneDiagnosticsSaving => 'Menyimpan ke Downloads…';

  @override
  String get phoneDiagnosticsShare => 'Bagikan paket diagnostik';

  @override
  String get phoneDiagnosticsShareHint => 'Lampirkan ke laporan bug';

  @override
  String get phoneDiagnosticsSave => 'Simpan ke Downloads';

  @override
  String get phoneDiagnosticsSaveHint => 'Simpan di Downloads/DSH-Go';

  @override
  String get phoneDiagnosticsNote =>
      'Berisi versi, info perangkat, log, dan crash terbaru. Tidak ada kunci API atau token.';

  @override
  String get phoneDiagnosticsExport => 'Ekspor paket diagnostik';

  @override
  String get phoneSafeMode => 'Mode aman';

  @override
  String get phoneEngineStartingSafeEllipsis => 'Memulai dalam Mode aman…';

  @override
  String get phoneEngineStartingEllipsis => 'Memulai…';

  @override
  String get phoneEngineTidyingFilesEllipsis => 'Merapikan file plugin…';

  @override
  String get phoneEngineStoppingEllipsis => 'Menghentikan…';

  @override
  String get phoneEngineStoppedNextSafe =>
      'Dihentikan · Mulai berikutnya dalam Mode aman';

  @override
  String get phoneEngineInstallingRuntime => 'Memasang runtime…';

  @override
  String get phoneEngineRuntimeNotInstalled => 'Runtime belum dipasang';

  @override
  String get phoneEngineErrorSeeLogs =>
      'Kesalahan engine. Lihat log untuk detail.';

  @override
  String get phoneEngineTitle => 'Engine lokal';

  @override
  String get phoneEngineLocal => 'Engine ponsel ini';

  @override
  String get phoneEngineLogs => 'Log';

  @override
  String get phoneEngineAutoStart => 'Mulai saat DSH Go dibuka';

  @override
  String get phoneEngineKeepAlive => 'Berjalan di latar belakang';

  @override
  String get phoneEngineKeepAliveHint => 'Cegah Android menghentikan engine';

  @override
  String get phoneEngineDiagnostics => 'Diagnostik';

  @override
  String get phoneEngineDiagnosticsHint => 'Info runtime dan laporan bug';

  @override
  String get phoneEngineRuntime => 'Runtime';

  @override
  String get phoneEngineArchitecture => 'Arsitektur';

  @override
  String get phoneEngineStopTitle => 'Hentikan engine?';

  @override
  String get phoneEngineStopBody =>
      'Obrolan aktif akan terputus. Anda dapat memulainya lagi kapan saja.';

  @override
  String get phoneEngineInstallRuntime => 'Pasang runtime';

  @override
  String get phoneEngineStartAgain => 'Mulai lagi';

  @override
  String get phoneEngineStart => 'Mulai';

  @override
  String get phoneEngineRestart => 'Mulai ulang';

  @override
  String get phoneEngineResetFailed => 'Gagal mengatur ulang';

  @override
  String get phoneEngineReset => 'Atur ulang runtime';

  @override
  String get phoneEngineResetHint =>
      'Hapus obrolan dan file, lalu ekstrak lagi';

  @override
  String get phoneEngineResetTitle => 'Atur ulang runtime?';

  @override
  String get phoneResetAlsoDeletes =>
      'Semua hal lain di folder home (/root) ikut terhapus, termasuk file di ruang kerja Anda, AGENTS.md, dan data yang disimpan plugin sendiri, seperti memori.';

  @override
  String get phoneEngineKeepUiSkills => 'Simpan pengaturan tampilan dan skill';

  @override
  String get phoneEngineKeepPluginsSettings =>
      'Simpan plugin terpasang dan pengaturan';

  @override
  String get phoneEngineDeleteReset => 'Hapus dan atur ulang';

  @override
  String get phoneEngineNotInstalled => 'Belum dipasang';

  @override
  String get phoneEngineInstalling => 'Memasang';

  @override
  String get phoneEngineStoppedSafe => 'Dihentikan · Mode aman';

  @override
  String get phoneEngineStartingSafe => 'Memulai dalam Mode aman';

  @override
  String get phoneEngineStarting => 'Memulai';

  @override
  String get phoneEngineTidyingFiles => 'Merapikan file plugin';

  @override
  String get phoneEngineRunningProbation => 'Berjalan · Percobaan';

  @override
  String get phoneEngineStartupFailed => 'Gagal memulai';

  @override
  String get phoneEngineCrashed => 'Crash';

  @override
  String get phoneEngineKilled => 'Dihentikan Android';

  @override
  String get phoneEngineError => 'Ada yang salah';

  @override
  String get phoneEngineRuntimeCorrupt =>
      'Runtime bawaan rusak. Pasang ulang DSH.';

  @override
  String get phoneEngineExited => 'Engine keluar tanpa diduga';

  @override
  String get phoneEngineRuntimeMissing => 'Runtime belum dipasang';

  @override
  String get phoneEngineSafeUnsupported =>
      'Runtime ini tidak mendukung Mode aman. Perbarui DSH.';

  @override
  String get phoneEngineRuntimeIncomplete =>
      'Runtime bawaan tidak lengkap. Pasang ulang DSH.';

  @override
  String get phoneLogEmpty => 'Belum ada log';

  @override
  String get phoneLogShareTitle => 'Log engine DSH';

  @override
  String get phoneLogCopyAll => 'Salin semua';

  @override
  String get phoneBackgroundAllow => 'Izinkan akses';

  @override
  String get phoneToolScreen => 'Baca layar';

  @override
  String get phoneToolCollect => 'Gulir dan kumpulkan';

  @override
  String get phoneToolTap => 'Ketuk';

  @override
  String get phoneToolType => 'Ketik';

  @override
  String get phoneToolScroll => 'Geser';

  @override
  String get phoneToolKey => 'Tekan tombol';

  @override
  String get phoneToolTapCoordinates => 'Ketuk koordinat';

  @override
  String get phoneToolHandoff => 'Serahkan kembali kepada Anda';

  @override
  String get phoneToolOpenApp => 'Buka aplikasi';

  @override
  String get phoneToolListApps => 'Lihat aplikasi';

  @override
  String get phoneToolIntent => 'Aksi sistem';

  @override
  String get phoneToolNotify => 'Kirim notifikasi';

  @override
  String get phoneToolClipboard => 'Papan klip';

  @override
  String get phoneToolAction => 'Aksi';

  @override
  String get phoneDecisionContinued => 'Anda melanjutkan';

  @override
  String get phoneDecisionDone => 'Dijalankan';

  @override
  String get phoneDecisionAllowed => 'Anda mengizinkan';

  @override
  String get phoneDecisionPauseExpired => 'Dijeda terlalu lama';

  @override
  String get phoneDecisionBlocked => 'Diblokir';

  @override
  String get phoneDecisionTimeout => 'Waktu habis';

  @override
  String get phoneDecisionUnavailable => 'Tidak tersedia';

  @override
  String get phoneDecisionScreenChanged => 'Layar berubah';

  @override
  String get phoneDecisionFailed => 'Tidak berhasil';

  @override
  String get phoneActionLogTitle => 'Log aksi';

  @override
  String get phoneActionLogSubtitle => 'Mencatat aksi, bukan isi layar';

  @override
  String get phoneActionLogRefresh => 'Segarkan';

  @override
  String get phoneActionLogEmpty => 'Belum ada aksi';

  @override
  String get phoneActionLogEmptyHint =>
      'Setiap langkah DSH di ponsel Anda muncul di sini';

  @override
  String get phoneAppRuleDeny => 'Serahkan ke Anda';

  @override
  String get phoneAppRuleConfirm => 'Setiap langkah';

  @override
  String get phoneAppRuleNormal => 'Seperti biasa';

  @override
  String get phoneAppRuleDenyHint =>
      'Tidak membaca atau mengetuk. Bawaan untuk aplikasi perbankan dan pembayaran.';

  @override
  String get phoneAppRuleConfirmHint =>
      'Dapat membaca. Meminta izin sebelum mengetuk atau mengetik.';

  @override
  String get phoneAppRuleNormalHint =>
      'Hanya meminta izin sebelum aksi sensitif, seperti mengirim';

  @override
  String get phoneAppRulesTitle => 'Aturan aplikasi';

  @override
  String get phoneAppRulesSubtitle =>
      'Aplikasi yang tidak terdaftar berjalan seperti biasa. Aksi sensitif tetap perlu persetujuan.';

  @override
  String get phoneAppRulesUnavailable => 'Tidak dapat membaca aturan aplikasi';

  @override
  String get phoneTryLater => 'Coba lagi nanti';

  @override
  String get phoneAppRulesChanged => 'Seperti biasa · Diubah oleh Anda';

  @override
  String get phoneAppRulesAdd => 'Tambah aplikasi';

  @override
  String get phoneAppRulesAddHint => 'Tambah berdasarkan nama paket';

  @override
  String get phoneSensitiveActionsNote =>
      'Kata sandi, kode verifikasi, pembayaran, dan pengaturan sistem tetap ada di tangan Anda';

  @override
  String get phoneAppRulesSaveFailed => 'Gagal menyimpan. Coba lagi nanti.';

  @override
  String get phoneAppRulesAcceptRisk => 'Tetap ubah';

  @override
  String get phoneAppRulesPackage => 'Nama paket';

  @override
  String get phoneAppRulesPackageHint =>
      'Lihat di Pengaturan → Aplikasi → Info aplikasi';

  @override
  String get phoneAlwaysAllowTitle => 'Selalu izinkan';

  @override
  String get phoneAlwaysAllowOff => 'Nonaktif';

  @override
  String phoneAlwaysAllowCount(int count) {
    return '$count aplikasi diizinkan';
  }

  @override
  String get phoneAlwaysAllowSwitchHint =>
      'Kirim konten ke aplikasi yang Anda pilih tanpa bertanya';

  @override
  String get phoneAlwaysAllowWarning =>
      'Setelah aktif, DSH dapat mengirim konten ke aplikasi ini tanpa bertanya. Konten yang terkirim tidak dapat ditarik kembali.';

  @override
  String get phoneAlwaysAllowConfirm => 'Aktifkan';

  @override
  String get phoneAlwaysAllowAdd => 'Tambah aplikasi';

  @override
  String get phoneAlwaysAllowEmpty => 'Belum ada aplikasi yang diizinkan';

  @override
  String get phoneAlwaysAllowRemove => 'Hapus';

  @override
  String get phoneAlwaysAllowSaveFailed => 'Gagal menyimpan';

  @override
  String get phoneDndRequiresAndroid => 'Memerlukan Android 14 atau lebih baru';

  @override
  String get phoneDndHiddenScreen => 'Berjalan di layar tersembunyi';

  @override
  String get phoneNotReadyYet => 'Belum siap';

  @override
  String get phoneActionFailedLater => 'Gagal diselesaikan. Coba lagi nanti.';

  @override
  String get phoneDndDisabled => 'Mode tanpa gangguan nonaktif';

  @override
  String get phoneDndEnabled => 'Mode tanpa gangguan aktif';

  @override
  String get phoneDndShizukuPermissionFailed =>
      'Izin belum diberikan. Izinkan DSH Go di “Manajemen aplikasi” Shizuku.';

  @override
  String get phoneDndPairedConnect => 'Sudah berpasangan. Ketuk “Hubungkan”.';

  @override
  String get phoneDndTitle => 'Mode tanpa gangguan';

  @override
  String get phoneDndSubtitle =>
      'Berjalan di layar tersembunyi saat Anda memakai ponsel';

  @override
  String get phoneDndUnsupported =>
      'Ponsel ini memerlukan Android 14 atau lebih baru untuk memakai fitur ini.';

  @override
  String get phoneDndRequirements => 'Persyaratan';

  @override
  String get phoneDndKeepUnlocked =>
      'Biarkan layar menyala dan tidak terkunci.';

  @override
  String get phoneDndReactivate => 'Aktifkan lagi setelah ponsel restart.';

  @override
  String get phoneDndKeepDebugging =>
      'Dengan Shizuku atau ADB langsung, tetap terhubung ke Wi-Fi dengan Wireless debugging aktif.';

  @override
  String get phoneReady => 'Siap';

  @override
  String get phoneDndDirectAdb => 'ADB langsung';

  @override
  String get phoneDndChannels => 'Koneksi';

  @override
  String get phoneDndShizukuFor => 'Ponsel dengan aplikasi Shizuku';

  @override
  String get phoneDndSuiFor => 'Modul Sui di Magisk atau KernelSU';

  @override
  String get phoneDndRootFor => 'Ponsel dengan akses root';

  @override
  String get phoneDndAdbFor =>
      'Tanpa aplikasi tambahan, memakai wireless debugging';

  @override
  String get phoneDndStateInUse => 'Sedang digunakan';

  @override
  String get phoneDndStateNotReady => 'Belum siap';

  @override
  String get phoneDndStateUsable => 'Siap';

  @override
  String get phoneDndStateNeedsGrant => 'Perlu izin';

  @override
  String get phoneDndStateNotRunning => 'Tidak berjalan';

  @override
  String get phoneDndStateNotInstalled => 'Belum dipasang';

  @override
  String get phoneDndStateNotFound => 'Tidak ditemukan';

  @override
  String get phoneDndStateViaSui => 'Melalui Sui';

  @override
  String get phoneDndStateWaiting => 'Menunggu';

  @override
  String get phoneDndStateDisconnected => 'Tidak terhubung';

  @override
  String get phoneDndStateNotPaired => 'Belum berpasangan';

  @override
  String get phoneDndShizukuViaSui =>
      'Di ponsel ini, antarmuka Shizuku berasal dari Sui. Gunakan Sui sebagai gantinya.';

  @override
  String get phoneDndSuiMissing =>
      'Sui tidak ditemukan. Pasang modul Sui di Magisk atau KernelSU, restart ponsel, lalu kembali ke sini.';

  @override
  String get phoneDndSuiRunning => 'Antarmuka Sui tersedia';

  @override
  String get phoneDndSuiStopped =>
      'Antarmuka Sui tidak tersedia. Periksa apakah modul Sui aktif, restart ponsel, lalu coba lagi.';

  @override
  String get phoneDndSuiAllSet =>
      'Sui berjalan dan sudah diotorisasi. Selanjutnya, hubungkan layar latar belakang.';

  @override
  String get phoneDndSuiPermissionFailed =>
      'Gagal meminta izin ke Sui. Periksa apakah modul Sui aktif dan coba lagi.';

  @override
  String get phoneDndRootWaiting =>
      'Menunggu akses root. Jawab permintaan pengelola root Anda.';

  @override
  String get phoneDndRootConnected =>
      'Root terhubung. Jika terputus, pilih lagi di sini; DSH Go hanya meminta root sendiri jika “Pertahankan kanal root” aktif di Pengaturan lainnya.';

  @override
  String get phoneDndRootConnectedKept =>
      'Root terhubung. Jika terputus, DSH Go akan meminta ke pengelola root Anda lagi dengan sendirinya.';

  @override
  String get phoneDndRootRetry => 'Minta akses root lagi';

  @override
  String get phoneDndInstallShizuku =>
      'Pasang Shizuku terlebih dahulu (gratis dan open source).';

  @override
  String get phoneDndOpenShizukuSite => 'Buka situs Shizuku';

  @override
  String get phoneDndStartShizuku =>
      'Buka Shizuku dan ikuti “Mulai via Wireless debugging” (memerlukan Wi-Fi). Halaman ini menyegarkan saat Anda kembali.';

  @override
  String get phoneDndGrantShizukuHint =>
      'Shizuku berjalan. Selanjutnya, izinkan DSH Go memakainya.';

  @override
  String get phoneDndGrantShizuku => 'Izinkan DSH Go';

  @override
  String get phoneDndShizukuAllSet =>
      'Shizuku berjalan dan sudah diotorisasi. Selanjutnya, hubungkan layar latar belakang.';

  @override
  String get phoneDndShizukuInstalled => 'Shizuku terpasang';

  @override
  String get phoneDndShizukuRunning => 'Shizuku berjalan';

  @override
  String get phoneDndShizukuGranted => 'DSH Go diizinkan';

  @override
  String get phoneDndShizukuCompatibility =>
      'Versi Android ini memiliki masalah kompatibilitas dengan rilis resmi Shizuku.';

  @override
  String get phoneDndWirelessDebuggingOn => 'Wireless debugging aktif';

  @override
  String get phoneDndPaired => 'Sudah berpasangan';

  @override
  String get phoneDndConnected => 'Terhubung';

  @override
  String get phoneDndDeveloperOptionsStep =>
      'Aktifkan Opsi pengembang: ketuk “Nomor build” 7 kali di “Tentang ponsel”. Di Xiaomi, ketuk “Versi OS” di “Perangkat saya → Info dan spesifikasi detail”; di vivo, ketuk “Versi perangkat lunak”.';

  @override
  String get phoneDndWirelessDebuggingStep =>
      'Aktifkan “Wireless debugging” di Opsi pengembang saat terhubung ke Wi-Fi. Opsi pengembang biasanya ada di “Sistem” atau “Pengaturan tambahan”.';

  @override
  String get phoneDndStartPairingStep =>
      'Kembali ke sini dan ketuk “Mulai berpasangan”. DSH mengirim notifikasi.';

  @override
  String get phoneDndGetPairingCodeStep =>
      'Di “Wireless debugging”, ketuk “Pasangkan perangkat dengan kode berpasangan” untuk melihat kode 6 digit.';

  @override
  String get phoneDndEnterPairingCodeStep =>
      'Tarik notifikasi ke bawah dan masukkan kode di notifikasi DSH. Setelah berpasangan, ketuk “Hubungkan”.';

  @override
  String get phoneDndStartPairing => 'Mulai berpasangan';

  @override
  String get phoneDndPairingNotificationSent =>
      'Notifikasi terkirim. Ambil kode di “Wireless debugging”.';

  @override
  String get phoneDndManualEntry => 'Masukkan manual';

  @override
  String get phoneDndConnect => 'Hubungkan';

  @override
  String get phoneDndManualEntryHint =>
      'Tidak ada kolom input di notifikasi? Gunakan “Masukkan manual”.';

  @override
  String get phoneDndXiaomiUsbHint =>
      'Mengaktifkan “USB debugging (Pengaturan keamanan)” memerlukan kartu SIM dan akun Xiaomi.';

  @override
  String get phoneDndEnterCodeTitle => 'Masukkan kode berpasangan';

  @override
  String get phoneDndCodeLabel => 'Kode berpasangan 6 digit';

  @override
  String get phoneDndPortLabel => 'Port (opsional)';

  @override
  String get phoneDndPortHint =>
      'Angka setelah titik dua di “Alamat IP & port” di bawah kode berpasangan';

  @override
  String get phoneDndPair => 'Pasangkan';

  @override
  String get phoneConfirmAsk => 'Selalu tanya';

  @override
  String get phoneConfirmTask => 'Tugas ini';

  @override
  String get phoneConfirmAlways => 'Selalu lewati';

  @override
  String get phoneConfirmAskHint =>
      'Bertanya sebelum memasuki aplikasi baru, mengirim, menghapus, atau membayar';

  @override
  String get phoneConfirmTaskHint => 'Bertanya sekali putaran ini';

  @override
  String get phoneConfirmAlwaysHint => 'Bertindak tanpa bertanya';

  @override
  String get phoneConfirmTitle => 'Konfirmasi';

  @override
  String get phoneConfirmAlwaysTitle => 'Selalu lewati konfirmasi?';

  @override
  String get phoneConfirmAlwaysBody =>
      'Membuka aplikasi, mengetuk, mengirim, dan menghapus akan terjadi tanpa bertanya Anda.';

  @override
  String get phoneConfirmSaveFailed => 'Gagal mengubah. Coba lagi nanti.';

  @override
  String get phoneEnableFailed => 'Gagal mengaktifkan. Coba lagi nanti.';

  @override
  String get phoneDisableFailed => 'Gagal menonaktifkan. Coba lagi nanti.';

  @override
  String get phoneEnabled => 'Aktif';

  @override
  String get phoneDisabled => 'Nonaktif';

  @override
  String get phoneOpenAccessibilityFailed =>
      'Tidak dapat membuka pengaturan. Cari DSH di Pengaturan → Aksesibilitas.';

  @override
  String get phoneOpenAppInfoFailed =>
      'Tidak dapat membuka info aplikasi. Cari DSH Go di Pengaturan → Aplikasi.';

  @override
  String get phoneStopFailed =>
      'Gagal menghentikan. Ketuk “Hentikan” di bilah mengambang atau notifikasi.';

  @override
  String get phoneControlTitle => 'Kontrol ponsel';

  @override
  String get phoneControlSubtitle =>
      'Membaca layar dan mengetuk untuk Anda. Dapat dihentikan kapan saja.';

  @override
  String get phoneControlWorking => 'Mengoperasikan ponsel Anda';

  @override
  String get phoneControlTaskNoConfirmHint =>
      'Konfirmasi dilewati untuk tugas ini · Jeda atau hentikan dari bilah mengambang';

  @override
  String get phoneControlFloatingBarHint =>
      'Jeda atau hentikan dari bilah mengambang';

  @override
  String get phoneControlAdvanced => 'Pengaturan lainnya';

  @override
  String get phoneDndMoreChannels => 'Koneksi lainnya (Root / Sui)';

  @override
  String get phoneDndChangeChannel => 'Ubah koneksi';

  @override
  String get phoneDndPairingHelp => 'Bantuan berpasangan / input manual';

  @override
  String get phoneDndConnectHelp => 'Tidak dapat terhubung?';

  @override
  String get phoneDndPairNext =>
      'Aktifkan Wireless debugging di Opsi pengembang, lalu mulai berpasangan dan masukkan kode berpasangan di notifikasi.';

  @override
  String get phoneControlKeepAliveHint =>
      'Cegah Android mematikan aksesibilitas';

  @override
  String get phoneControlReadingEllipsis => 'Membaca…';

  @override
  String get phoneControlNotReady => 'Belum siap';

  @override
  String get phoneControlNotEnabled => 'Nonaktif';

  @override
  String get phoneControlSafeModeNotLoaded => 'Tidak dimuat dalam Mode aman';

  @override
  String get phoneControlLocalOnly => 'Hanya tersedia dengan engine ponsel ini';

  @override
  String get phoneControlAfterEngineStarts => 'Berlaku saat engine mulai';

  @override
  String get phoneControlNeedsAccessibility =>
      'Satu langkah lagi: aktifkan aksesibilitas';

  @override
  String get phoneControlReady => 'Siap mengontrol ponsel Anda';

  @override
  String get phoneControlSetup => 'Penyiapan';

  @override
  String get phoneControlAccessibilityService => 'Layanan aksesibilitas';

  @override
  String get phoneControlAccessibilityReady =>
      'Siap membaca layar dan mengetuk';

  @override
  String get phoneControlAccessibilityReconnect =>
      'Layanan terputus. Nonaktifkan lalu aktifkan lagi.';

  @override
  String get phoneControlAccessibilityHint =>
      'Diperlukan untuk membaca layar dan mengetuk';

  @override
  String get phoneControlGoSettings => 'Buka pengaturan';

  @override
  String get phoneControlGoEnable => 'Aktifkan';

  @override
  String get phoneControlAccessibilityBlocked =>
      'Sakelar aksesibilitas dinonaktifkan?';

  @override
  String get phoneControlRestrictedAfterAttempt =>
      'Sepertinya tidak berhasil aktif. Aplikasi yang dipasang sideload perlu “Izinkan pengaturan terbatas” terlebih dahulu.';

  @override
  String get phoneControlRestrictedHint =>
      'Aplikasi yang dipasang sideload perlu “Izinkan pengaturan terbatas” terlebih dahulu';

  @override
  String get phoneControlNotifications => 'Notifikasi';

  @override
  String get phoneControlNotificationsPairingHint =>
      'Dipakai untuk persetujuan, penghentian, dan kode berpasangan';

  @override
  String get phoneControlNotificationsHint =>
      'Diperlukan untuk persetujuan dan tombol “Hentikan”';

  @override
  String get phoneControlAllowed => 'Diizinkan';

  @override
  String get phoneControlTry => 'Coba';

  @override
  String get phoneControlReadScreen => 'Baca layar saat ini';

  @override
  String get phoneControlReadScreenHint =>
      'Lihat apa yang dibaca DSH, tanpa mengirimnya ke model';

  @override
  String get phoneControlEnableAccessibilityFirst =>
      'Aktifkan layanan aksesibilitas terlebih dahulu';

  @override
  String get phoneControlLoading => 'Memuat';

  @override
  String get phoneControlRules => 'Aturan';

  @override
  String get phoneControlRecentActions => 'Aksi terbaru';

  @override
  String get phoneControlRecentActionsHint =>
      'Setiap langkah dicatat, tanpa isi layar';

  @override
  String get phoneControlAllActions => 'Semua aksi';

  @override
  String get phoneControlModuleNotReady =>
      'Kontrol ponsel belum siap di versi ini';

  @override
  String get phoneControlSafeModeUnavailable =>
      'Tidak tersedia dalam Mode aman';

  @override
  String get phoneControlSafeModeHint =>
      'Mode aman melewati plugin. Beralih ke mode normal untuk memakainya.';

  @override
  String get phoneControlRemoteHost => 'Terhubung ke host jarak jauh';

  @override
  String get phoneControlCapabilities => 'Yang bisa Anda lakukan';

  @override
  String get phoneControlIntents => 'Alarm, acara, peta, berbagi';

  @override
  String get phoneControlNoExtraPermissions => 'Tidak perlu izin tambahan';

  @override
  String get phoneControlReadToTable => 'Baca layar ke dalam tabel atau tugas';

  @override
  String get phoneControlNeedsAccessibilityHint => 'Memerlukan aksesibilitas';

  @override
  String get phoneControlTapType => 'Mengetuk dan mengetik untuk Anda';

  @override
  String get phoneControlSensitiveHint =>
      'Bertanya sebelum mengirim atau membeli. Tidak pernah membayar.';

  @override
  String get phoneDisclosureWhatTitle => 'Apa yang dibacanya';

  @override
  String get phoneDisclosureWhatBody =>
      'Teks di layar saat ini. Dengan model penglihatan, tangkapan layar mungkin disertakan.';

  @override
  String get phoneDisclosureWhenTitle => 'Kapan dibaca';

  @override
  String get phoneDisclosureWhenBody =>
      'Hanya saat Anda memulai tugas atau mengetuk “Baca layar saat ini”. Tidak pernah selain itu.';

  @override
  String get phoneDisclosureWhoTitle => 'Siapa yang menerimanya';

  @override
  String get phoneDisclosureWhoBody =>
      'Model DeepSeek pilihan Anda di cloud. Nomor kartu bank dan KTP ditutupi terlebih dahulu.';

  @override
  String get phoneDisclosureNeverTitle =>
      'Apa yang tidak dilakukannya secara bawaan';

  @override
  String get phoneDisclosureNeverBody =>
      'Tidak memasukkan kata sandi atau kode verifikasi, dan tidak mengubah pengaturan sistem. Sebaliknya, menyerahkan kembali kepada Anda, serta tidak masuk ke aplikasi perbankan dan pembayaran.';

  @override
  String get phoneDisclosureStopTitle => 'Dapat dihentikan kapan saja';

  @override
  String get phoneDisclosureStopBody =>
      'Bilah mengambang memungkinkan Anda menjeda, menghentikan, atau mengarahkan. Biarkan layar menyala dan tidak terkunci.';

  @override
  String get phoneDisclosureTitle => 'Sebelum mengaktifkan Kontrol ponsel';

  @override
  String get phoneDisclosureIntro =>
      'DSH membaca layar dan mengetuk seperti Anda untuk menyelesaikan pekerjaan. Sebelum mengaktifkannya, ada yang perlu diketahui:';

  @override
  String get phoneDisclosureRestartNote =>
      'Engine akan restart dan menghentikan balasan yang sedang berjalan';

  @override
  String get phoneDisclosureNotNow => 'Nanti saja';

  @override
  String get phoneDisclosureAgreeEnable => 'Setuju';

  @override
  String get phoneCheckUnknown => 'Tidak yakin';

  @override
  String get phoneCheckYes => 'Ya';

  @override
  String get phoneCheckNotYet => 'Belum';

  @override
  String get phoneRomStock => 'Bawaan / Lainnya';

  @override
  String get phoneRestrictedAccessibility => 'Aksesibilitas';

  @override
  String get phoneRestrictedOpenAccessibility => 'Aktifkan aksesibilitas';

  @override
  String get phoneRestrictedOverlay => 'Jendela mengambang';

  @override
  String get phoneRestrictedOpenOverlay => 'Aktifkan jendela mengambang';

  @override
  String get phoneRestrictedTryAccessibility =>
      'Coba aktifkan DSH di “Aksesibilitas” terlebih dahulu. Saat “Pengaturan terbatas” muncul, ketuk “OK”. Opsi di bawah baru muncul setelah langkah ini.';

  @override
  String get phoneRestrictedOpenInfoStep =>
      'Kembali ke sini dan ketuk “Buka info aplikasi”.';

  @override
  String get phoneRestrictedBackAccessibility =>
      'Kembali ke “Aksesibilitas” dan aktifkan DSH.';

  @override
  String get phoneRestrictedMenuStep =>
      'Ketuk tiga titik di kanan atas, pilih “Izinkan pengaturan terbatas”, lalu verifikasi kata sandi layar kunci Anda.';

  @override
  String get phoneRestrictedTryOverlay =>
      'Coba aktifkan DSH Go di pengaturan jendela mengambang terlebih dahulu. Saat “Pengaturan terbatas” muncul, ketuk “OK”. Opsi di bawah baru muncul setelah langkah ini.';

  @override
  String get phoneRestrictedBackOverlay =>
      'Kembali ke pengaturan jendela mengambang dan aktifkan DSH Go.';

  @override
  String get phoneRestrictedHuaweiOverlay =>
      'HarmonyOS 4 dan sebelumnya biasanya melewati langkah ini. Aktifkan DSH Go langsung di pengaturan jendela mengambang.';

  @override
  String get phoneRestrictedHuaweiAccessibility =>
      'HarmonyOS 4 dan sebelumnya biasanya melewati langkah ini. Aktifkan DSH langsung di “Aksesibilitas”.';

  @override
  String get phoneRestrictedVivoNote =>
      'Lokasinya berbeda menurut versi OriginOS. Jika tidak ada tiga titik, gulir ke bawah Info aplikasi.';

  @override
  String get phoneRestrictedAdvancedStep =>
      'Di “Pengaturan lanjutan”, cari “Izinkan pengaturan terbatas” dan aktifkan.';

  @override
  String get phoneRestrictedOppoNote =>
      'ColorOS mungkin menyembunyikan opsi ini. Pakai aplikasi Files bawaan untuk menemukan installer DSH dan pasang ulang aplikasi yang sudah ada (tidak perlu menghapus instalan; obrolan dan pengaturan tetap ada). Lalu aktifkan aksesibilitas.';

  @override
  String get phoneRestrictedHuaweiNote =>
      'Jika “Pengaturan terbatas” muncul di Aksesibilitas, ikuti langkah “Bawaan / Lainnya”.';

  @override
  String get phoneRestrictedTitle => 'Izinkan pengaturan terbatas';

  @override
  String get phoneRestrictedSteps => 'Langkah';

  @override
  String get phoneRestrictedDiagram => 'Ilustrasi';

  @override
  String get phoneRestrictedOpenInfo => 'Buka info aplikasi';

  @override
  String get phoneRestrictedOpenOverlayFailed =>
      'Tidak dapat membuka pengaturan jendela mengambang. Cari “Jendela mengambang” di Pengaturan.';

  @override
  String get phoneRestrictedOpenAccessibilityFailed =>
      'Tidak dapat membuka pengaturan aksesibilitas. Cari “Aksesibilitas” di Pengaturan.';

  @override
  String get phoneRestrictedFootnote =>
      'Nama berbeda menurut sistem. Jika perlu, cari “Terbatas” di Pengaturan. Jika tetap tidak bisa dibuka, restart ponsel dan coba lagi.';

  @override
  String get phoneRestrictedAppInfo => 'Info aplikasi';

  @override
  String get phoneRestrictedPermissionsManager => 'Manajer izin';

  @override
  String get phoneRestrictedBatterySaver => 'Penghemat baterai';

  @override
  String get phoneRestrictedAdvanced => 'Pengaturan lanjutan';

  @override
  String get phoneRestrictedPermissions => 'Izin';

  @override
  String get phoneRestrictedBattery => 'Baterai';

  @override
  String get phoneRestrictedDiagramAdvanced =>
      'Ilustrasi: Di Info aplikasi, ketuk “Pengaturan lanjutan”, lalu aktifkan “Izinkan pengaturan terbatas”.';

  @override
  String get phoneRestrictedDiagramMenu =>
      'Ilustrasi: Di Info aplikasi, ketuk tiga titik di kanan atas, lalu pilih “Izinkan pengaturan terbatas”.';

  @override
  String get phoneRestrictedCaptionAdvanced => '① Ketuk “Pengaturan lanjutan”';

  @override
  String get phoneRestrictedCaptionMenu => '① Ketuk tiga titik';

  @override
  String get phoneRestrictedCaptionToggle => '② Aktifkan sakelar ini';

  @override
  String get phoneRestrictedCaptionOption => '② Pilih opsi ini';

  @override
  String get phoneScreenReadFailed => 'Gagal membaca layar';

  @override
  String get phoneScreenUnknownReason => 'Alasan tidak diketahui';

  @override
  String get phoneScreenReadFailedHint =>
      'Periksa apakah aksesibilitas aktif. Android memblokir pembacaan layar kata sandi dan pembayaran.';

  @override
  String get phoneScreenCurrent => 'Layar saat ini';

  @override
  String get phoneScreenEmpty => '(Tidak ada teks yang dapat dibaca di layar)';

  @override
  String get phoneScreenReadNote =>
      'Ini yang akan dilihat model. Pembacaan ini tidak dikirim ke model.';

  @override
  String get phoneFailureSafeStartup => 'Gagal memulai bahkan dalam Mode aman';

  @override
  String get phoneFailureSafeStartupHint =>
      'Kemungkinan masalah konfigurasi global atau runtime';

  @override
  String get phoneFailureKilled => 'Android menghentikan engine';

  @override
  String get phoneFailureKilledHint =>
      'Kemungkinan memori rendah atau pembatasan baterai';

  @override
  String get phoneFailureLaunch => 'Runtime lokal gagal dimulai';

  @override
  String get phoneFailureLaunchHint =>
      'Periksa log, atau hubungkan ke host jarak jauh untuk melanjutkan';

  @override
  String get phoneFailureTawcHint =>
      'PRoot tidak dapat menjalankan engine lokal. Coba mulai dengan tawcroot untuk memakai runtime dan data yang sudah ada.';

  @override
  String get phoneFailureRetryWithTawcroot => 'Mulai dengan tawcroot';

  @override
  String get phoneFailureNoSpaceHint => 'Kosongkan ruang dan coba lagi';

  @override
  String get phoneFailureStartup => 'DSH gagal memulai';

  @override
  String get phoneFailureCrashedEarly => 'DSH crash segera setelah dimulai';

  @override
  String get phoneFailureCrashedLate => 'DSH crash saat berjalan';

  @override
  String get phoneFailureFatal => 'Engine melaporkan kesalahan fatal';

  @override
  String get phoneFailureRestore => 'Pulihkan konfigurasi';

  @override
  String get phoneFailureEnterSafe => 'Masuk ke Mode aman';

  @override
  String get phoneFailureStartNormal => 'Mulai seperti biasa';

  @override
  String get phoneFailureGlobalPatch => 'Patch global';

  @override
  String get phoneFailureEnvironment => 'Variabel lingkungan';

  @override
  String get phoneSafeMoveAsideTitle => 'Pindahkan file ini ke samping dulu?';

  @override
  String get phoneSafeMoveAsideIntro =>
      'File ini memengaruhi semua konfigurasi, termasuk Mode aman:';

  @override
  String get phoneSafeMoveAsideNote =>
      'File hanya diganti namanya (dengan .off-timestamp), tidak pernah dihapus. Anda dapat mengembalikan namanya setelah masalah diperbaiki.';

  @override
  String get phoneSafeStartDirectly => 'Mulai langsung';

  @override
  String get phoneSafeMoveAsideStart => 'Pindahkan dan mulai';

  @override
  String get phoneSafeNoRestoreNeeded =>
      'Konfigurasi sesuai versi terakhir yang berhasil. Tidak perlu memulihkan.';

  @override
  String get phoneSafeNoRestoreRecord =>
      'Tidak ada catatan konfigurasi sebelumnya yang berhasil';

  @override
  String get phoneSafeRestoreTitle =>
      'Pulihkan konfigurasi terakhir yang berhasil?';

  @override
  String get phoneSafeRestoreStart => 'Pulihkan dan mulai';

  @override
  String get phoneSafeRestoredStarting =>
      'Konfigurasi terakhir yang berhasil dipulihkan. Memulai…';

  @override
  String get phoneSafeRestoreFailed => 'Gagal memulihkan';

  @override
  String get phoneSafeStopIncomplete =>
      'Tidak dapat memastikan engine sudah berhenti. Konfigurasi tidak diubah. Periksa log engine sebelum mencoba lagi.';

  @override
  String get phoneSafeRestartIncomplete =>
      'Operasi konfigurasi selesai, tetapi engine belum berhenti atau mulai ulang. Tunggu hingga berhenti sebelum memulainya lagi.';

  @override
  String get phoneSafeRestoreIntro =>
      'DSH akan memulihkan konfigurasi terakhir yang berhasil:';

  @override
  String get phoneSafeRestoreSettings =>
      '• Pulihkan pengaturan ke versi itu (simpan pengaturan saat ini sebagai cadangan)';

  @override
  String get phoneSafeRestoreNote =>
      'Tidak ada plugin yang akan dihapus instalan. Tidak perlu internet. Anda dapat mengaktifkan lagi plugin yang dinonaktifkan nanti.';

  @override
  String get phoneSafeLeaveTitle => 'Kembali ke mode normal?';

  @override
  String get phoneSafeLeaveBody =>
      'Mulai dengan konfigurasi dan plugin asli Anda. Pengaturan web yang diubah dalam Mode aman tidak akan disimpan.';

  @override
  String get phoneSafeLeave => 'Kembali ke mode normal';

  @override
  String get phoneSafeMovePatch => 'Pindahkan patch ke samping';

  @override
  String get phoneSafeMoveFiles => 'Pindahkan file ke samping';

  @override
  String get phoneSafeFailureLog => 'Log di sekitar kegagalan';

  @override
  String get phoneSafeFailureLogEmpty =>
      'Tidak ada output yang tercatat saat kegagalan';

  @override
  String get phoneSafeBannerTitle => 'Mode aman · Plugin tidak dimuat';

  @override
  String get phoneSafeBannerProbation => 'Mencoba mode normal';

  @override
  String get phoneSafeBannerProbationHint =>
      'Jika tidak ada kesalahan dalam 2 menit, pemulihan selesai. Jika ada, Mode aman kembali otomatis.';

  @override
  String get phoneSafeBannerRunningHint =>
      'Obrolan Anda aman. Perbaiki konfigurasi, lalu kembali ke mode normal.';

  @override
  String get phoneSafeBannerFailedHint =>
      'Gagal memulai bahkan dalam Mode aman. Periksa halaman engine.';

  @override
  String get phoneSafeBannerStoppedHint =>
      'Engine berhenti. Mulai berikutnya tetap memakai Mode aman.';

  @override
  String get phoneSafeRepair => 'Bantu saya memperbaikinya';

  @override
  String get phoneSafeReasonStartup => 'Gagal memulai dua kali berturut-turut';

  @override
  String get phoneSafeReasonProbation => 'Crash lagi setelah pemulihan';

  @override
  String get phoneSafeReasonManual => 'Diaktifkan manual';

  @override
  String get phoneSafeNormalSettingsHint =>
      'Mulai ulang dengan konfigurasi dan plugin asli';

  @override
  String get phoneSafeStartSettings => 'Mulai dalam Mode aman';

  @override
  String get phoneSafeStartSettingsHint =>
      'Lewati plugin untuk mencari masalah saat mulai';

  @override
  String get phoneSafeAutoSettings => 'Mode aman otomatis';

  @override
  String get phoneSafeAutoSettingsHint =>
      'Aktifkan setelah berulang kali gagal memulai';

  @override
  String get phoneAccentMist => 'Kabut';

  @override
  String get phoneAccentDaiqing => 'Hijau biru';

  @override
  String get phoneAccentDusk => 'Senja';

  @override
  String get phoneAccentTurquoise => 'Turkuaz';

  @override
  String get phoneAccentAmber => 'Ambar';

  @override
  String get phoneAccentGraphite => 'Grafit';

  @override
  String get phoneAccentCustom => 'Kustom';

  @override
  String phoneEngineInstallPercent(int percent) {
    return 'Memasang · $percent%';
  }

  @override
  String phoneEngineStatusSemantics(String prefix, String status) {
    return '$prefix engine: $status';
  }

  @override
  String phoneLogLineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris',
      one: '1 baris',
    );
    return '$_temp0';
  }

  @override
  String phoneLogCopiedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menyalin $count baris',
      one: 'Menyalin 1 baris',
    );
    return '$_temp0';
  }

  @override
  String phoneAppRuleDefault(String rule) {
    return 'Bawaan: $rule';
  }

  @override
  String phoneAppRulesLoosenTitle(String app) {
    return 'Izinkan DSH mengoperasikan “$app”?';
  }

  @override
  String phoneAppRulesSkipStepsTitle(String app) {
    return 'Berhenti mengonfirmasi setiap langkah di “$app”?';
  }

  @override
  String phoneDndBrowserFailed(String url) {
    return 'Tidak dapat membuka browser. URL: $url';
  }

  @override
  String phoneDndChannelReady(String channel) {
    return '$channel · Siap';
  }

  @override
  String phoneDndChannelStatus(String channel, String reason) {
    return '$channel · $reason';
  }

  @override
  String phoneDndUsing(String channel) {
    return 'Memakai $channel';
  }

  @override
  String phoneDndEnableWith(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'shizuku': 'Aktifkan dengan Shizuku',
      'sui': 'Aktifkan dengan Sui',
      'root': 'Aktifkan dengan Root',
      'adb': 'Aktifkan dengan ADB langsung',
      'other': 'Aktifkan',
    });
    return '$_temp0';
  }

  @override
  String phoneDndSwitchTo(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'shizuku': 'Beralih ke Shizuku',
      'sui': 'Beralih ke Sui',
      'root': 'Beralih ke Root',
      'adb': 'Beralih ke ADB langsung',
      'other': 'Beralih ke kanal ini',
    });
    return '$_temp0';
  }

  @override
  String phoneControlWorkingApp(String app) {
    return 'Mengoperasikan “$app”';
  }

  @override
  String phoneControlPolicySummary(int denied, int confirmed) {
    String _temp0 = intl.Intl.pluralLogic(
      denied,
      locale: localeName,
      other: '$denied aplikasi tidak boleh disentuh',
      one: '1 aplikasi tidak boleh disentuh',
    );
    String _temp1 = intl.Intl.pluralLogic(
      confirmed,
      locale: localeName,
      other: '$confirmed aplikasi mengonfirmasi setiap langkah',
      one: '1 aplikasi mengonfirmasi setiap langkah',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String phoneControlRemoteHint(String host) {
    return 'DSH di “$host” tidak dapat mengontrol ponsel ini. Beralih ke “Ponsel ini” untuk memakainya.';
  }

  @override
  String phoneRestrictedSubtitle(String place) {
    return 'Izinkan ini untuk aplikasi yang dipasang sideload agar sakelar $place dapat diaktifkan';
  }

  @override
  String phoneRestrictedDone(String place) {
    return '$place aktif. Anda dapat kembali.';
  }

  @override
  String phoneFailurePlugins(String plugins) {
    return 'Mungkin terkait plugin “$plugins”';
  }

  @override
  String phoneFailureRequired(String components) {
    return 'Komponen wajib $components gagal dalam pemeriksaan awal';
  }

  @override
  String phoneSafeRestoreAt(String when) {
    return 'DSH akan memulihkan konfigurasi yang berhasil dari $when:';
  }

  @override
  String phoneSafeRestoreDisable(String plugins) {
    return '• Nonaktifkan: $plugins';
  }

  @override
  String phoneSafeRestoreChanged(String plugins) {
    return '  ($plugins diperbarui sejak saat itu; untuk sementara hanya dapat dinonaktifkan)';
  }

  @override
  String phoneSafeRestoreEnable(String plugins) {
    return '• Aktifkan lagi: $plugins';
  }

  @override
  String phoneSafeTodayTime(String time) {
    return 'Hari ini $time';
  }

  @override
  String phoneSafeReasonPlugins(String plugins) {
    return 'Gagal memulai dua kali berturut-turut. Plugin yang diduga: $plugins';
  }

  @override
  String get phoneListSeparator => ', ';

  @override
  String get phonePluginQuoteSeparator => '”, “';

  @override
  String phoneEngineRunningAt(String address) {
    return 'Berjalan · $address';
  }

  @override
  String phoneEngineSafeAt(String address) {
    return 'Mode aman · $address';
  }

  @override
  String get phoneAppRulesLoosenBody =>
      'Aplikasi perbankan dan pembayaran mendeteksi otomatisasi dan dapat membatasi masuk atau membekukan akun Anda. Secara bawaan, DSH tidak memasukkan kata sandi atau membayar.';

  @override
  String get phoneAppRulesSkipStepsBody =>
      'Aplikasi seperti WeChat mengawasi otomatisasi, dan asisten ponsel pernah mengalami akun yang keluar. Dengan “Seperti biasa”, hanya aksi seperti mengirim pesan yang tetap bertanya terlebih dahulu.';

  @override
  String get phoneResetDeletesChatsWorkspaces => 'obrolan dan ruang kerja';

  @override
  String get phoneResetBodyChatsWorkspaces =>
      'Ini akan menghapus obrolan dan ruang kerja, lalu memasang ulang runtime.';

  @override
  String get phoneResetDeletesWithPlugins =>
      'obrolan, ruang kerja, plugin, dan pengaturan';

  @override
  String get phoneResetBodyWithPlugins =>
      'Ini akan menghapus obrolan, ruang kerja, plugin, dan pengaturan, lalu memasang ulang runtime.';

  @override
  String get phoneResetDeletesWithUi =>
      'obrolan, ruang kerja, pengaturan tampilan, dan skill';

  @override
  String get phoneResetBodyWithUi =>
      'Ini akan menghapus obrolan, ruang kerja, pengaturan tampilan, dan skill, lalu memasang ulang runtime.';

  @override
  String get phoneResetDeletesEverything =>
      'obrolan, ruang kerja, plugin, pengaturan, pengaturan tampilan, dan skill';

  @override
  String get phoneResetBodyEverything =>
      'Ini akan menghapus obrolan, ruang kerja, plugin, pengaturan, pengaturan tampilan, dan skill, lalu memasang ulang runtime.';

  @override
  String phoneEngineStorageDetails(String needed, String free) {
    return 'Penyimpanan tidak cukup: sekitar $needed MB dibutuhkan, $free MB tersedia';
  }

  @override
  String get phoneControlEnabledRestarting => 'Aktif · Memulai ulang engine';

  @override
  String get phoneControlDisabledRestarting =>
      'Nonaktif · Memulai ulang engine';

  @override
  String get phoneControlEnabledPending => 'Aktif · Berlaku saat engine mulai';

  @override
  String get phoneReturnAfterDone => 'Kembali ke DSH Go setelah selesai';

  @override
  String get phoneReturnAfterDoneHint => 'Menutup bilah, membuka obrolan';

  @override
  String get phoneFloatingBar => 'Bilah mengambang';

  @override
  String get phoneIdleOpacity => 'Opasitas saat menganggur';

  @override
  String get phoneAutoCollapse => 'Ciutkan saat menganggur';

  @override
  String get phoneAutoCollapseHint =>
      'Jika dibiarkan, kartu menutup dan bilah mengecil jadi bola; jika nonaktif, hanya saat Anda mengetuk';

  @override
  String get phoneEdgeGlow => 'Cahaya tepi layar';

  @override
  String get phoneEdgeGlowHint => 'Cahaya di sekitar layar saat DSH bekerja';

  @override
  String get phoneSystemIsland => 'Tampilkan di island sistem';

  @override
  String get phoneSystemIslandHint =>
      'Di HyperOS, ColorOS, dan MagicOS, progres masuk ke island milik sistem, bukan bilah mengambang';

  @override
  String get phoneSystemIslandOff =>
      'Aktifkan Live activity di pengaturan notifikasi terlebih dahulu; sampai saat itu bilah mengambang yang tampil';

  @override
  String get phoneSystemIslandUnsupported =>
      'Ponsel ini tidak punya island sistem yang bisa dipakai; bilah mengambang yang tampil';

  @override
  String get phoneDeveloperOptions => 'Opsi pengembang';

  @override
  String get phoneDirectEngine => 'Peluncuran langsung engine lokal';

  @override
  String get phoneDirectHint =>
      'Eksperimen dan nonaktif secara bawaan; berlaku pada mulai berikutnya. Beberapa ponsel (misalnya Android 16) memblokir mulai langsung, maka aplikasi kembali ke peluncuran kompatibel dengan sendirinya. Data Anda tidak terpengaruh.';

  @override
  String get phoneDirectFailedHint =>
      'Peluncuran langsung tidak berhasil di ponsel ini, jadi peluncuran kompatibel yang dipakai. Hentikan engine dan aktifkan opsi ini untuk mencoba lagi.';

  @override
  String get phoneDirectCompatibleHint =>
      'Mulai ini memakai peluncuran kompatibel; alasannya di atas. Pilihan Anda tetap disimpan, dan mulai berikutnya mencoba lagi.';

  @override
  String get phoneDirectStopFirst =>
      'Hentikan engine lokal sebelum mengubah metode peluncurannya.';

  @override
  String get phoneDirectSafeHint =>
      'Mode aman memakai peluncuran kompatibel. Pilihan ini berlaku saat Anda kembali ke mode normal.';

  @override
  String get phoneDirectNeedsRuntime =>
      'Opsi ini memerlukan runtime dengan dukungan peluncuran langsung.';

  @override
  String get phoneDirectChangeFailed =>
      'Gagal mengubah metode peluncuran. Hentikan engine lokal dan coba lagi.';

  @override
  String get phoneTawcEngine => 'Peluncuran cepat tawcroot';

  @override
  String get phoneTawcHint =>
      'Aktif secara bawaan; perubahan berlaku pada mulai berikutnya. Hanya salah satu dari ini dan peluncuran langsung yang boleh aktif. Menjalankan engine lokal dengan tawcroot, bukan peluncuran kompatibel: mulai sekitar tiga kali lebih cepat, dan pemasangan paket serta apt juga lebih cepat. Jika gagal mulai, aplikasi kembali ke peluncuran kompatibel dengan sendirinya. Mulai pertama setelah menonaktifkannya mengubah hard link yang dibuatnya menjadi file biasa, yang bisa memakan waktu lebih lama.';

  @override
  String get phoneTawcFailedHint =>
      'tawcroot tidak berhasil mulai di ponsel ini, jadi peluncuran kompatibel yang dipakai. Hentikan engine dan aktifkan opsi ini untuk mencoba lagi.';

  @override
  String get phoneTawcUnavailable =>
      'Build ini tidak menyertakan tawcroot, atau ponsel memakai versi lebih lama dari Android 10.';

  @override
  String get phoneLaunchTawcroot => 'tawcroot';

  @override
  String get phoneTawcLaunchFailed => 'tawcroot gagal dimulai';

  @override
  String get phoneTawcUnsupported =>
      'Pengaturan untuk mulai ini belum didukung tawcroot, sementara ini pakai peluncuran kompatibel';

  @override
  String get phoneActualLaunchMode => 'Peluncuran saat ini';

  @override
  String get phoneLaunchNotObserved => 'Tidak berjalan';

  @override
  String get phoneLastLaunchSelection => 'Peluncuran terakhir';

  @override
  String get phoneDirectRejectedReason => 'Alasan jatuh kembali';

  @override
  String get phoneLaunchFailureReason => 'Kegagalan terakhir';

  @override
  String get phoneReturnCompatible => 'Gunakan peluncuran kompatibel';

  @override
  String get phoneLaunchDirect => 'Peluncuran langsung';

  @override
  String get phoneLaunchCompatible => 'Peluncuran kompatibel';

  @override
  String get phoneDirectIncompatibleFiles =>
      'File plugin belum dirapikan, sementara ini pakai peluncuran kompatibel';

  @override
  String get phoneDirectNotEnoughSpace =>
      'Penyimpanan tidak cukup, sementara ini pakai peluncuran kompatibel';

  @override
  String get phoneDirectMigrationFailed =>
      'Perapian file belum selesai, sementara ini pakai peluncuran kompatibel';

  @override
  String get phoneDirectLaunchFailed => 'Peluncuran langsung gagal';

  @override
  String get phoneLaunchStartFailed => 'Tidak selesai memulai';

  @override
  String phoneLaunchExited(String code) {
    return 'Kode keluar $code';
  }

  @override
  String get phoneDndManualConnect => 'Hubungkan lewat port';

  @override
  String get phoneDndConnectPortLabel => 'Port koneksi';

  @override
  String get phoneDndConnectPortHint =>
      'Di halaman utama pengaturan Wireless debugging, cari “Alamat IP & port” dan masukkan port setelah titik dua. Jangan pakai port dari dialog kode berpasangan.';

  @override
  String get phonePreviewTitle => 'Pratinjau latar langsung';

  @override
  String get phonePreviewDescription =>
      'Frame hanya dibaca saat pratinjau terlihat dan tetap di perangkat ini. Pratinjau hanya untuk dilihat.';

  @override
  String get phonePreviewOpen => 'Lihat layar latar belakang';

  @override
  String phonePreviewTask(String taskId) {
    return 'Pratinjau tugas $taskId';
  }

  @override
  String get phonePreviewInUse => 'Tugas lain sedang dipratinjau';

  @override
  String get phonePreviewOff => 'Tugas berakhir atau pratinjau nonaktif';

  @override
  String get phonePreviewUnavailable =>
      'Pratinjau tidak tersedia atau layar dilindungi';

  @override
  String get phonePreviewWaiting => 'Menunggu frame latar belakang baru';

  @override
  String get phoneViewportTitle => 'Viewport latar belakang';

  @override
  String get phoneViewportDescription =>
      'Berlaku saat layar latar belakang berikutnya dibuat. Layar saat ini tidak berubah; membuatnya ulang setelah penyerahan memakai pengaturan baru. Ini tidak memaksa aplikasi berputar.';

  @override
  String get phoneViewportPortrait => 'Potret';

  @override
  String get phoneViewportLandscape => 'Lanskap';

  @override
  String get phoneResumeTask => 'Izinkan kontrol ponsel lagi';

  @override
  String get phoneResumeTaskHint =>
      'Izinkan aksi ponsel berikutnya dalam percakapan ini. Aksi yang sudah selesai tidak akan diputar ulang.';

  @override
  String get phoneResumeTaskFailed =>
      'Gagal melanjutkan. Aksi sebelumnya mungkin masih selesai.';

  @override
  String phoneStoppedTask(int task) {
    return 'Tugas ponsel $task dihentikan';
  }

  @override
  String get phoneTaskDrainingHint =>
      'Menunggu aksi sebelumnya dan pembersihan layar latar belakang selesai.';

  @override
  String get phoneTaskCleanupFailedHint =>
      'Pembersihan layar latar belakang tidak dapat dipastikan. Kontrol ponsel tetap diblokir.';

  @override
  String phoneFinishingTask(int task) {
    return 'Tugas ponsel $task sedang selesai';
  }

  @override
  String get phoneCleanupRetry => 'Coba pembersihan lagi';

  @override
  String get phoneCleanupRetryFailed =>
      'Layar latar belakang sebelumnya masih belum terkonfirmasi. Akses layarnya tetap dicadangkan.';

  @override
  String get phoneSelfCheckTitle => 'Periksa kontrol ponsel';

  @override
  String get phoneOperatorModelTitle => 'Kontrol ponsel cepat';

  @override
  String get phoneOperatorModelHint =>
      'Pilih model cepat untuk memutuskan setiap langkah ponsel (pemikiran terendah) saat model obrolan Anda menetapkan tujuan.\n\nJika model obrolan Anda sudah cepat, membiarkan ini mati lebih cepat.';

  @override
  String get phoneOperatorModelOff => 'Mati';

  @override
  String get phoneOperatorModelOffDetail =>
      'Model obrolan mengoperasikan ponselnya sendiri';

  @override
  String get phoneSelfCheckTechnicalDetails => 'Detail teknis';

  @override
  String get phoneLocalOcrSummary =>
      'Pengenalan di perangkat; hasil mungkin dikirim ke model Anda. SDK mengumpulkan statistik penggunaan.';

  @override
  String get phoneLocalOcrPrivacyDetails => 'Detail privasi';

  @override
  String get phoneSelfCheckPartial =>
      'Pemeriksaan sebagian — hanya item yang teramati yang punya hasil';

  @override
  String get phoneTraceSelfCheckScope =>
      'Membaca layar saat ini secara lokal 3 kali dan memverifikasi setiap rekaman waktu yang tersimpan dengan membacanya kembali (tanpa memanggil model). Tidak bergantung pada pemeriksaan mandiri latar belakang di atas.';

  @override
  String get phoneTraceSelfCheckTiming =>
      'T membentang dari awal batch hingga pembacaan benar-benar selesai (tidak termasuk simpan/baca ulang); Σ adalah jumlah dari 3 interval baca; R = T − Σ.\n\nPemeriksaan jumlah hanya lulus jika interval lengkap, berurutan, dan R ≥ 0. Terukur 0 ms tetap nol; nilai bukan nol diperiksa terpisah.';

  @override
  String get phoneSelfCheckScope =>
      'Memakai kanal tersambung yang dipilih dan display presentasi sementara. Peluncuran aplikasi, input teks, tangkapan layar, OCR, dan gangguan MAIN tidak diuji. Pembersihan saja tidak membuktikan display dibuat.';

  @override
  String get phoneSelfCheckStart => 'Mulai pemeriksaan';

  @override
  String get phoneSelfCheckCancel => 'Minta pembatalan';

  @override
  String get phoneSelfCheckRefresh => 'Segarkan status';

  @override
  String get phoneSelfCheckSave => 'Simpan laporan yang disanitasi';

  @override
  String get phoneSelfCheckSaving => 'Menyimpan…';

  @override
  String get phoneSelfCheckSaved => 'Laporan disimpan di Downloads/DSH-Go.';

  @override
  String get phoneSelfCheckSaveFailed => 'Gagal menyimpan laporan.';

  @override
  String get phoneSelfCheckReportHint =>
      'Simpan hanya jika Anda memilih. Laporan lokal berisi hasil tetap, tanpa tangkapan layar, teks yang dikenali, log, data akun, atau pengidentifikasi proses.';

  @override
  String phoneSelfCheckRunState(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'idle': 'Belum dimulai',
      'running': 'Menjalankan pemeriksaan sebagian',
      'cleaning': 'Sedang membersihkan; pembatalan tidak membatalkan input yang terkirim',
      'done': 'Pemeriksaan selesai; lihat Detail teknis untuk hasil',
      'cancelled': 'Dibatalkan; aksi yang teramati tetap tercatat',
      'other': 'Status tidak tersedia',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckStepState(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'not_run': 'Tidak dijalankan / tanpa pengamatan',
      'running': 'Sedang berjalan',
      'pass': 'Teramati berhasil',
      'fail': 'Gagal',
      'skipped': 'Dilewati',
      'unknown': 'Tidak terkonfirmasi',
      'cancelled': 'Dibatalkan',
      'other': 'Tidak terkonfirmasi',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckStage(String stage) {
    String _temp0 = intl.Intl.selectLogic(stage, {
      'device': 'Syarat perangkat',
      'channel': 'Kanal yang dipilih',
      'display': 'Display latar sementara',
      'input_probe': 'Penerima sentuhan',
      'launch': 'Peluncuran aplikasi',
      'tree': 'Pohon aksesibilitas',
      'tap': 'Ketuk tombol aplikasi',
      'scroll': 'Pengguliran aplikasi',
      'back': 'Aksi kembali aplikasi',
      'text_ascii': 'Input ASCII tetap',
      'text_zh': 'Input Mandarin tetap',
      'capture': 'Pengambilan pola lokal',
      'continuity': 'Penyegaran terkendali terbatas',
      'main': 'Pengamatan MAIN terbatas',
      'ocr': 'OCR lokal',
      'cleanup': 'Pembersihan ketat',
      'other': 'Item tidak diketahui',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'busy': 'Ponsel atau kanal sedang sibuk.',
      'unsupported':
          'Perangkat atau rekan ini tidak mendukung pemeriksaan ini.',
      'cancelled': 'Permintaan ini dibatalkan atau dihentikan.',
      'disabled': 'Kontrol ponsel nonaktif.',
      'locked': 'Perangkat terkunci.',
      'identity': 'Proses atau kanal asli tidak cocok lagi.',
      'invalid': 'Permintaan atau hasil tidak dapat diverifikasi.',
      'display': 'Display sementara tidak dapat diverifikasi.',
      'input': 'Penerimaan atau pengiriman input tidak terkonfirmasi. Input yang terkirim tidak dicoba ulang.',
      'cleanup': 'Pembersihan sumber daya tidak terkonfirmasi. Sambungkan ulang kanal, lalu periksa lagi.',
      'denied': 'Sistem menolak operasi.',
      'timeout':
          'Operasi waktu habis; pekerjaan yang terkirim mungkin tetap selesai.',
      'unavailable': 'Status lokal atau kanal yang dipilih tidak tersedia.',
      'target_unavailable': 'Target tetap tidak dapat diverifikasi. Selesaikan pembersihan sebelum mulai lagi.',
      'target_changed':
          'Target asli berubah. Lanjutkan hanya untuk pembersihan.',
      'target_cleanup': 'Pembersihan target tidak terkonfirmasi. Sambungkan ulang kanal, lalu periksa lagi.',
      'target_main': 'Target teramati di MAIN. Langkah berikutnya dihentikan; selesaikan pembersihan.',
      'target_readback': 'Jumlah atau teks target tetap tidak cocok. Jangan ulangi aksi; selesaikan pembersihan.',
      'tree_cleanup': 'Pembersihan sambungan pohon tidak terkonfirmasi. Sambungkan ulang kanal, lalu periksa lagi.',
      'target_launch': 'Peluncuran target ditolak atau tidak terkonfirmasi. Periksa perangkat dan selesaikan pembersihan.',
      'frame_unavailable': 'Tidak ada frame pola lokal yang dapat dipakai. Selesaikan pembersihan sebelum pemeriksaan baru.',
      'frame_mismatch': 'Frame aktual tidak cocok dengan target dan tahap ini. Selesaikan pembersihan.',
      'continuity': 'Sekuens penyegaran terkendali terbatas tidak terkonfirmasi. Ini bukan hasil frame rate.',
      'main_changed': 'Sampel MAIN berubah; bisa jadi termasuk aksi pengguna. Selesaikan pembersihan. Ini tidak menetapkan penyebabnya.',
      'main_unchanged': 'Tidak ada perubahan pada titik pengambilan sampel terbatas ini. Gangguan di antaranya tetap tidak diketahui.',
      'main_incomplete': 'Sampel MAIN tidak lengkap. Sampel itu tidak dapat membuktikan tidak ada gangguan.',
      'not_installed':
          'Pemeriksaan mandiri ini tidak menyertakan OCR. OCR tidak diuji.',
      'other': 'Hasil yang tidak dikenali diterima.',
    });
    return '$_temp0';
  }

  @override
  String get phoneSelfCheckTargetScope =>
      'Memakai display sementara biasa dan target lokal tetap untuk peluncuran, pembacaan pohon, dan satu ketukan tombol. Teks, pengguliran, tangkapan layar, dan OCR tidak diuji. MAIN hanya dapat mencatat kegagalan yang teramati, bukan keberhasilan. Pembersihan saja tidak membuktikan display dibuat.';

  @override
  String get phoneSelfCheckProfileChoice =>
      'Pilih pemeriksaan berikutnya (tidak mengubah laporan di bawah)';

  @override
  String phoneSelfCheckProfile(String profile) {
    String _temp0 = intl.Intl.selectLogic(profile, {
      'probe_b': 'Pemeriksaan penerima input (B)',
      'target_c1': 'Pemeriksaan target tetap (C1)',
      'target_c2': 'Input dan frame tetap (C2)',
      'other': 'Profil tidak diketahui',
    });
    return '$_temp0';
  }

  @override
  String phoneSelfCheckReportProfile(String profile) {
    String _temp0 = intl.Intl.selectLogic(profile, {
      'probe_b': 'Profil laporan: penerima input (B)',
      'target_c1': 'Profil laporan: target tetap (C1)',
      'target_c2': 'Profil laporan: input dan frame tetap (C2)',
      'other': 'Profil laporan: tidak terkonfirmasi',
    });
    return '$_temp0';
  }

  @override
  String get phoneSelfCheckTargetC2Scope =>
      'Memakai target lokal tetap untuk peluncuran, pembacaan pohon, satu ketukan tombol, penggantian dan pembacaan ulang ACTION_SET_TEXT ASCII serta Mandarin, pengambilan pola lokal, serta penyegaran terkendali terbatas. Ini tidak mengukur FPS atau kelancaran. Sampel MAIN yang terbatas tidak dapat membuktikan tidak ada gangguan antarsampel. OCR, penerimaan sentuhan, pengguliran, dan tombol kembali tidak diuji. Pembersihan saja tidak membuktikan display dibuat.';

  @override
  String phoneTaskWaiting(int taskId) {
    return 'Tugas $taskId · Menunggu sumber daya';
  }

  @override
  String phoneTaskWaitingApp(String packageName, int seconds) {
    return 'Menunggu aplikasi $packageName · $seconds detik berlalu.';
  }

  @override
  String phoneTaskWaitingUnknown(int seconds) {
    return 'Menunggu antarmuka (identitas aplikasi belum terkonfirmasi) · $seconds detik berlalu.';
  }

  @override
  String phoneTaskWaitingScreen(String screen, int seconds) {
    return 'Menunggu $screen · $seconds detik berlalu.';
  }

  @override
  String get phoneTaskMainResource => 'layar utama';

  @override
  String get phoneTaskBackgroundResource => 'layar latar belakang';

  @override
  String get phoneInterruptionTitle =>
      'Tugas ponsel sebelumnya tidak mengonfirmasi penyelesaian';

  @override
  String get phoneInterruptionLoading => 'Membaca catatan tugas yang terputus…';

  @override
  String get phoneInterruptionStorageError =>
      'Catatan penyelesaian tugas tidak dapat disimpan atau dibaca. Coba lagi; ini tidak berarti sumber daya latar belakang sudah dilepaskan.';

  @override
  String get phoneInterruptionCorrupt =>
      'Tindakan sebelumnya mungkin sudah dijalankan. Membangun ulang hanya memperbaiki rekaman yang rusak ini dan tidak memutar ulang apa pun.';

  @override
  String get phoneInterruptionRebuild => 'Bangun ulang rekaman';

  @override
  String phoneInterruptionHint(int count) {
    return '$count tugas terputus atau gagal menyimpan penyelesaian. Aksi mungkin sudah berlaku. Periksa dulu. Mengakui hanya menandakan Anda melihat pemberitahuan ini; tidak melanjutkan aksi atau membuktikan sumber daya latar belakang dilepaskan.';
  }

  @override
  String get phoneInterruptionAcknowledge =>
      'Saya sudah memeriksa pemberitahuan gangguan';

  @override
  String get phoneInterruptionRetry => 'Coba simpan atau baca lagi';

  @override
  String get phoneInterruptionActionFailed =>
      'Catatan tugas belum terkonfirmasi. Silakan coba lagi.';

  @override
  String get phoneLocalOcrTitle => 'Pengenalan teks';

  @override
  String get phoneAutoDismissTitle => 'Tutup pop-up secara otomatis';

  @override
  String get phoneAutoDismissSummary =>
      'Mengetuk otomatis tombol seperti “Lewati”, “Nanti saja”, atau “Mengerti” saat menunggu halaman—tanpa memanggil model.';

  @override
  String get phoneLocalOcrUnknown =>
      'Pengaturan ini tidak dapat dibaca. Segarkan dan coba lagi.';

  @override
  String get phoneLocalOcrDisclosure =>
      'Pengenalan berjalan di perangkat ini. Tangkapan layar dan teks tidak dikirim ke Google; SDK Google mengumpulkan statistik penggunaan seperti model perangkat, versi aplikasi, dan waktu pemrosesan.';

  @override
  String get phoneLocalOcrDetails =>
      'Aktif secara bawaan. Saat nonaktif, permintaan pengenalan teks tidak memicu pemuatan atau inisialisasi SDK. Pasangan jarak jauh menginisialisasi SDK bersama secara terpisah saat pemindainya dibuka; itu tidak mengaktifkan pengenalan teks. Tangkapan layar dan teks yang dikenali dapat dikirim ke model yang Anda atur. Menonaktifkan ini mencegah pengenalan lokal baru; pekerjaan yang sudah dimulai mungkin tetap selesai. Ini tidak menghapus instalan SDK atau menjanjikan penghapusan dan penghentian pengiriman statistik SDK yang terkumpul sebelumnya.';

  @override
  String get phoneBackgroundParallelTitle => 'Batas tugas latar belakang';

  @override
  String phoneBackgroundParallelStatus(
    int configured,
    int effective,
    int held,
  ) {
    return 'Dikonfigurasi: $configured · Batas tersedia: $effective · Dipakai: $held';
  }

  @override
  String get phoneBackgroundParallelDescription =>
      'Batas lebih rendah mempertahankan tugas yang sudah ada. Tugas baru tetap menunggu aplikasi dan layar utama tersedia.';

  @override
  String phoneBackgroundParallelChoice(int limit) {
    return '$limit slot tugas latar belakang';
  }

  @override
  String get phoneBackgroundParallelOff =>
      'Kanal latar belakang nonaktif. Menyimpan preferensi ini tidak mengaktifkannya.';

  @override
  String get phoneBackgroundParallelUnsupported =>
      'Operasi latar belakang tidak tersedia di perangkat ini.';

  @override
  String get phoneBackgroundParallelConnection =>
      'Koneksi diperlukan sebelum tugas latar belakang baru dapat dimulai.';

  @override
  String get phoneBackgroundParallelBusy =>
      'Kanal latar belakang sedang disiapkan atau dipelihara. Tugas baru belum dapat dimulai.';

  @override
  String get phoneGateRetest => 'Periksa kanal ini lagi';

  @override
  String get phoneBackgroundParallelSerial =>
      'Koneksi ini mendukung satu slot latar belakang. Preferensi Anda tetap tersimpan.';

  @override
  String get phoneSkillBundlePublishedUnverified =>
      'File telah dipublikasikan, tetapi verifikasi penuh belum berhasil. Jangan simpan lagi.';

  @override
  String get phoneSkillBundleUnknown =>
      'Hasil penyimpanan tidak terkonfirmasi. File mungkin sudah ditulis. Jangan simpan lagi.';

  @override
  String phoneSkillBundleRevision(String revision) {
    return 'Revisi rute: $revision';
  }

  @override
  String get phoneSkillReplayReview => 'Tinjau rute ponsel';

  @override
  String get phoneSkillReplaySourceChanged =>
      'Sesi lokal atau koneksi berubah. Pilih rute lagi dari percakapan lokal saat ini.';

  @override
  String get phoneSkillReplayUnavailable =>
      'Rute ini tidak tersedia untuk eksekusi terkendali di ponsel ini. Templat skill biasa tetap tersedia.';

  @override
  String get phoneSkillReplayConfirm =>
      'Saya telah meninjau rute ini dan aplikasi yang dipilih untuk penggunaan ini.';

  @override
  String get phoneSkillReplayToComposer => 'Sisipkan ke percakapan ini';

  @override
  String phoneSkillReplayStartText(String request) {
    return 'Sebuah rute ponsel telah dipilih dan ditinjau secara lokal. Panggil hanya mcp__phone__replay dengan $request. Jika tidak tersedia atau ditolak, serahkan kembali ke pengguna/model; jangan memutarnya kembali sebagai aksi biasa.';
  }

  @override
  String get phoneSkillReplayQueue => 'Kirim rute (antrean)';

  @override
  String get phoneSkillReplayQueued =>
      'Pesan rute diterima atau masuk antrean. Ini tidak berarti rute berhasil dijalankan.';

  @override
  String get phoneSkillReplaySendUncertain =>
      'Pengiriman pesan rute tidak terkonfirmasi. Pesan itu tidak disiapkan atau diputar ulang lagi. Periksa percakapan asli.';

  @override
  String get phoneIosServiceTitle => 'Layanan otomatisasi iOS';

  @override
  String get phoneIosServiceHint =>
      'Mulai sesuai permintaan setelah persetujuan dan berhenti saat tugas selesai, menutup indikator “Otomatisasi Berjalan” sistem.';

  @override
  String get phoneIosSetupHint =>
      'Biarkan LocalDevVPN tetap tersambung. Pada penggunaan pertama, izinkan kontrol selama 30 menit.';

  @override
  String get phoneIosReturnHint =>
      'Kembali ke percakapan ini saat tugas selesai, lalu hentikan layanan kontrol ponsel.';

  @override
  String get phoneIosNeedsSetup =>
      'Runner belum siap. Periksa engine lokal dan penyiapan pengembang.';

  @override
  String get phoneTaskResultReady => 'Tugas selesai · Lihat hasil';

  @override
  String get phoneTaskEndedResult => 'Tugas berakhir · Lihat hasil';

  @override
  String get phoneBackgroundGuideTitle => 'Konfirmasi dan kembali';

  @override
  String get phoneBackgroundGuideSubtitle =>
      'Lihat konfirmasi dan hasil tugas tepat waktu';

  @override
  String get phoneBackgroundGuideBody =>
      'Saat sebuah langkah memerlukan keputusan Anda, kartu DSH Go akan muncul. Jika kartu tidak tersedia, aplikasi mencoba notifikasi atau kembali ke sini. Izinkan notifikasi kontrol ponsel dan peringatan pop-up di pengaturan sistem.';

  @override
  String get phoneBackgroundOemHint =>
      'Di izin sistem untuk DSH Go, centang “Tampilkan jendela pop-up saat berjalan di latar belakang” jika tersedia. Mengizinkannya dapat membantu aplikasi kembali otomatis. Nama menu berbeda menurut versi sistem.';

  @override
  String get phoneBackgroundReturnHint =>
      'Jika aplikasi tidak kembali saat tugas selesai, ketuk “Tugas selesai · Lihat hasil”. Jika notifikasi sistem atau jendela latar belakang diblokir, Anda mungkin perlu membuka DSH Go sendiri.';

  @override
  String get phoneBackgroundGotIt => 'Mengerti';

  @override
  String get phoneBackgroundOpenSettings => 'Buka pengaturan sistem';

  @override
  String get phoneBackgroundNotificationBlocked =>
      'Izinkan pop-up untuk notifikasi kontrol ponsel';

  @override
  String get phonePrivilegedUpgrade =>
      'Build aplikasi ini tidak mendukung kanal istimewa tersebut. Perbarui DSH Go untuk menggunakannya.';

  @override
  String get phonePrivilegedSui => 'Sui';

  @override
  String get phonePrivilegedRoot => 'Root';

  @override
  String get phonePrivilegedSuiDescription =>
      'Gunakan antarmuka modul Sui. Otorisasi hanya diminta saat Anda mengetuk.';

  @override
  String get phonePrivilegedRootDescription =>
      'Untuk Magisk, KernelSU, atau APatch. Perintah root pertama hanya dijalankan setelah Anda memilih kanal ini.';

  @override
  String get phonePrivilegedRootPrepare => 'Otorisasi root';

  @override
  String get phonePrivilegedRootUnchecked => 'Belum diperiksa';

  @override
  String get phonePrivilegedGrantRoot => 'Beri izin dengan root';

  @override
  String get phonePrivilegedGrantSui => 'Beri izin dengan Sui';

  @override
  String get phonePrivilegedGrantSuiPermission =>
      'Otorisasi Sui, lalu beri izin';

  @override
  String get phonePrivilegedSuggested => 'Disarankan';

  @override
  String get phonePrivilegedRootRiskTitle => 'Beri DSH Go akses root?';

  @override
  String get phonePrivilegedRootRiskBody =>
      'Pengelola root Anda (Magisk, KernelSU, atau APatch) akan meminta konfirmasi. Jika diizinkan, DSH Go menjalankan layanan latar belakangnya sendiri sebagai root. Layanan itu meminta lagi dengan sendirinya setelah terputus atau restart hanya jika “Pertahankan kanal root” aktif.';

  @override
  String phoneKeepTitle(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'shizuku': 'Pertahankan kanal Shizuku',
      'sui': 'Pertahankan kanal Sui',
      'root': 'Pertahankan kanal root',
      'adb': 'Pertahankan kanal Direct ADB',
      'other': 'Pertahankan kanal ini',
    });
    return '$_temp0';
  }

  @override
  String get phoneKeepRootDescription =>
      'Setelah koneksi putus, aplikasi dimulai ulang, atau perangkat reboot, DSH Go akan meminta pengelola root Anda lagi secara otomatis. Pengelola tetap yang memutuskan.';

  @override
  String get phoneKeepSharedDescription =>
      'Setelah koneksi putus, aplikasi dimulai ulang, atau perangkat reboot, DSH Go menyambung ulang dengan izin yang sudah ada. DSH Go tidak pernah meminta izin lagi.';

  @override
  String get phoneKeepAdbDescription =>
      'Setelah koneksi putus, aplikasi dimulai ulang, atau perangkat reboot, DSH Go menyambung ulang melalui Wi‑Fi dengan pasangan yang sudah ada. Dengan izin dari “Pulihkan aksesibilitas otomatis”, DSH Go juga mencoba mengaktifkan debugging nirkabel sekali.';

  @override
  String get phoneKeepRestoring => 'Menyambung ulang';

  @override
  String get phoneKeepWaiting => 'Menunggu kanal';

  @override
  String get phoneKeepWaitingService => 'Menunggu layanan berjalan';

  @override
  String get phoneKeepWaitingPermission =>
      'Tidak diizinkan. Akan menyambung ulang setelah izin diberikan.';

  @override
  String get phoneKeepWaitingNetwork => 'Menunggu Wi‑Fi';

  @override
  String get phoneKeepNotPaired =>
      'Belum dipasangkan. Pasangkan debugging nirkabel terlebih dahulu.';

  @override
  String get phoneKeepFailed =>
      'Gagal menyambung ulang. Akan coba lagi saat aplikasi dibuka atau tugas dimulai.';

  @override
  String get phoneSkillsTitle => 'Keterampilan ponsel';

  @override
  String get phoneSkillImport => 'Impor keterampilan ponsel';

  @override
  String get phoneSkillImportHint => 'Pilih file .md UTF-8';

  @override
  String get phoneSkillImportPreview => 'Pratinjau impor';

  @override
  String get phoneSkillImportPreviewHint =>
      'Ini yang akan disimpan. Mengimpor tidak menjalankan tugas ponsel.';

  @override
  String get phoneSkillImportConfirm => 'Impor keterampilan';

  @override
  String get phoneSkillImportDone => 'Keterampilan ponsel diimpor';

  @override
  String get phoneSkillImportExtension => 'Pilih file .md.';

  @override
  String get phoneSkillImportEncoding => 'File bukan teks UTF-8 yang valid.';

  @override
  String get phoneSkillImportFileTooLarge =>
      'File terlalu besar. Batasnya 96 KiB.';

  @override
  String get phoneSkillImportTextTooLong =>
      'Teks keterampilan terlalu panjang. Batasnya 32.768 unit kode UTF-16.';

  @override
  String get phoneSkillImportReadFailed =>
      'Tidak bisa membaca file. Pilih file lagi.';

  @override
  String get phoneSkillImportInvalid =>
      'Ini bukan keterampilan ponsel yang valid. Periksa metadata dan format isi keterampilan.';

  @override
  String get phoneSkillImportDuplicate =>
      'Keterampilan dengan nama ini sudah ada dan tidak ditimpa. Ubah nama keterampilan di file lalu impor lagi.';

  @override
  String get phoneSkillImportCheckList =>
      'Ada masalah saat menyimpan. Periksa daftar dulu untuk melihat apakah keterampilan sudah diimpor.';

  @override
  String get phoneSkillsSummaryNone =>
      'Hal yang berhasil dilakukan DSH menjadi keterampilan di sini';

  @override
  String phoneSkillsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keterampilan dipelajari',
      one: '1 keterampilan dipelajari',
    );
    return '$_temp0';
  }

  @override
  String phoneSkillsSummaryDrafts(int count, int drafts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keterampilan',
      one: '1 keterampilan',
    );
    return '$_temp0 · $drafts perlu ditinjau';
  }

  @override
  String get phoneSkillsLearn => 'Pelajari dari apa yang dilakukan DSH';

  @override
  String get phoneSkillsLearnHint =>
      'Tugas yang berhasil menjadi draf; DSH hanya memakainya setelah Anda menerimanya';

  @override
  String get phoneSkillsLearnOffHint =>
      'Saat mati, tidak ada draf baru; keterampilan yang diterima tetap berfungsi';

  @override
  String get phoneSkillsTabMine => 'Keterampilan saya';

  @override
  String phoneSkillsTabDrafts(int count) {
    return 'Perlu ditinjau $count';
  }

  @override
  String get phoneSkillsTabDraftsNone => 'Perlu ditinjau';

  @override
  String get phoneSkillsEmpty =>
      'Belum ada keterampilan. Saat kontrol ponsel berhasil melakukan sesuatu, DSH membuat draf keterampilan untuk Anda terima.';

  @override
  String get phoneSkillsDraftsEmpty => 'Tidak ada yang perlu ditinjau';

  @override
  String get phoneSkillsFootnote =>
      'Keterampilan adalah catatan cara melakukan sesuatu bagi DSH: lain kali melakukan hal serupa, DSH membaca catatan itu lebih dulu. Semakin sering dipakai, DSH semakin baik.';

  @override
  String phoneSkillStateActive(int uses) {
    String _temp0 = intl.Intl.pluralLogic(
      uses,
      locale: localeName,
      other: 'Dipakai · dipakai $uses kali',
      one: 'Dipakai · pernah dipakai sekali',
    );
    return '$_temp0';
  }

  @override
  String get phoneSkillStateTrial => 'Dalam uji coba · belum terbukti';

  @override
  String get phoneSkillStateSuspended => 'Dimatikan';

  @override
  String get phoneSkillStateSuspendedMisses =>
      'Dimatikan · akhirnya tidak berfungsi';

  @override
  String get phoneSkillSourceWritten => 'Ditulis atas permintaan Anda';

  @override
  String get phoneSkillUse => 'Pakai keterampilan ini';

  @override
  String get phoneSkillLearnedTitle =>
      'DSH mempelajari cara baru melakukan ini';

  @override
  String phoneSkillUpdateTitle(String name) {
    return 'DSH ingin menyempurnakan “$name”';
  }

  @override
  String get phoneSkillAccept => 'Terima';

  @override
  String get phoneSkillAcceptUpdate => 'Terima perubahan';

  @override
  String get phoneSkillEditDraft => 'Ubah';

  @override
  String get phoneSkillDiscard => 'Buang';

  @override
  String get phoneSkillDiscarded => 'Draf dibuang';

  @override
  String phoneSkillAccepted(String name) {
    return '“$name” diterima; sedang dalam uji coba';
  }

  @override
  String get phoneSkillOpenSource => 'Buka obrolan itu';

  @override
  String get phoneSkillLegacyTitle => 'Tersimpan sebelumnya';

  @override
  String get phoneSkillLegacyHint =>
      'Templat dari versi lama. DSH tidak memakainya; Anda dapat menghapusnya';

  @override
  String get phoneSkillDelete => 'Hapus keterampilan';

  @override
  String phoneSkillDeleteTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String get phoneSkillDeleteBody => 'DSH akan berhenti memakainya.';

  @override
  String get phoneSkillRestore => 'Pulihkan versi sebelumnya';

  @override
  String get phoneSkillRestored => 'Versi sebelumnya dipulihkan';

  @override
  String get phoneSkillUseInChat => 'Pakai dalam obrolan';

  @override
  String get phoneSkillSaved => 'Tersimpan';

  @override
  String get phoneSkillSectionEntry => 'Titik awal';

  @override
  String get phoneSkillSectionSteps => 'Langkah';

  @override
  String get phoneSkillSectionPitfalls => 'Yang perlu diwaspadai';

  @override
  String get phoneSkillSectionSuccess => 'Selesai saat';

  @override
  String get phoneSkillSectionHandoff => 'Berhenti dan serahkan kembali saat';

  @override
  String get phoneSkillFieldName => 'Nama';

  @override
  String get phoneSkillFieldDescription => 'Apa fungsinya';

  @override
  String get phoneSkillFieldWhen => 'Kapan memakainya';

  @override
  String get phoneSkillEditHint =>
      'Tulis nama, angka dan teks tertentu sebagai <placeholder>; DSH mengisinya dari tiap permintaan.';

  @override
  String get phoneSkillRecent => 'Pemakaian terbaru';

  @override
  String get phoneSkillRecentNone => 'Belum dipakai';

  @override
  String get phoneSkillRecentOk => 'berhasil';

  @override
  String get phoneSkillRecentMiss => 'gagal';

  @override
  String get phoneSkillRecentVoid => 'tidak dihitung';

  @override
  String get phoneSkillRecentSeparator => ', ';

  @override
  String get phoneSkillErrorChanged =>
      'Keterampilan berubah sementara itu, jadi pengubahan ini tidak menimpanya. Kembali dan periksa lagi.';

  @override
  String get phoneSkillErrorInvalid =>
      'Ada bagian yang kosong atau salah bentuk; isi semua bagian lalu simpan lagi.';

  @override
  String get phoneSkillErrorSensitive =>
      'Isinya memuat kata sandi atau kode; hapus lalu simpan lagi.';

  @override
  String get phoneSkillErrorUnavailable =>
      'Keterampilan ponsel tidak tersedia saat ini; coba lagi nanti.';

  @override
  String phoneSkillPromoted(String name) {
    return '“$name” berhasil, jadi sekarang dipakai secara tetap';
  }

  @override
  String phoneSkillSuspended(String name) {
    return '“$name” akhirnya tidak berhasil, jadi untuk sementara dimatikan';
  }

  @override
  String get phoneSkillTurnOn => 'Aktifkan';

  @override
  String phoneSkillApps(String apps) {
    return 'Untuk $apps';
  }

  @override
  String get phoneSkillUndo => 'Batalkan';

  @override
  String get searchKwPhoneSkills =>
      'keterampilan,pelajari,kebiasaan,cara melakukan,keterampilan tersimpan';

  @override
  String get phoneSkillScriptTitle => 'Skrip pemutaran ulang';

  @override
  String phoneSkillScriptStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count langkah',
      one: '1 langkah',
    );
    return '$_temp0';
  }

  @override
  String get phoneSkillScriptParameters => 'Parameter';

  @override
  String get phoneSkillScriptStepsTitle => 'Langkah';

  @override
  String phoneSkillScriptParamFrom(String label) {
    return 'Dari kolom “$label”';
  }

  @override
  String get phoneSkillScriptNote =>
      'Skrip ini dipelajari dari tugas yang Anda selesaikan. Pemutaran ulang menjalankan langkah-langkah berurutan di ponsel dan menyerahkan ke model pada langkah pertama yang tidak cocok.';

  @override
  String get phoneSkillScriptRelearn =>
      'Aplikasi telah diperbarui sejak itu. Skrip akan dipelajari ulang saat pemutaran ulang berikutnya keluar jalur.';

  @override
  String phoneSkillStepOpen(String app) {
    return 'Buka $app';
  }

  @override
  String phoneSkillStepTap(String target) {
    return 'Ketuk $target';
  }

  @override
  String phoneSkillStepLongPress(String target) {
    return 'Tekan lama $target';
  }

  @override
  String phoneSkillStepType(String target, String text) {
    return 'Ketik $text ke $target';
  }

  @override
  String phoneSkillStepTypeFocused(String text) {
    return 'Ketik $text';
  }

  @override
  String get phoneSkillStepSubmit => ' dan kirim';

  @override
  String phoneSkillStepScroll(String dir) {
    return 'Gulir $dir';
  }

  @override
  String phoneSkillStepKey(String key) {
    return 'Tekan $key';
  }

  @override
  String phoneSkillStepWait(String condition) {
    return 'Tunggu sampai $condition';
  }

  @override
  String phoneSkillStepCollect(String target) {
    return 'Kumpulkan item di $target';
  }

  @override
  String phoneSkillStepCollectUntil(String target, String until) {
    return 'Kumpulkan item di $target sampai $until muncul';
  }

  @override
  String get phoneSkillStepRead => 'Baca layar';

  @override
  String get phoneSkillStepOptional => ' (jika ada)';

  @override
  String phoneSkillStepExpect(String condition) {
    return 'Lalu: $condition';
  }

  @override
  String phoneSkillConditionExists(String target) {
    return '$target muncul';
  }

  @override
  String phoneSkillConditionGone(String target) {
    return '$target hilang';
  }

  @override
  String phoneSkillConditionApp(String app) {
    return '$app terbuka';
  }

  @override
  String get phoneSkillConditionChanged => 'layar berubah';

  @override
  String phoneSkillConditionTextEquals(String target, String text) {
    return '$target menampilkan $text';
  }

  @override
  String get phoneSkillConditionOr => ' atau ';

  @override
  String get phoneSkillConditionAnd => ' dan ';

  @override
  String phoneSkillQuoted(String text) {
    return '“$text”';
  }

  @override
  String get phoneSkillTargetAny => 'sebuah kontrol';

  @override
  String get phoneSkillTargetFocused => 'kolom yang sedang difokus';

  @override
  String phoneSkillTargetWithin(String target, String container) {
    return '$target di $container';
  }

  @override
  String phoneSkillTargetIndex(String target, int n) {
    return '$target #$n';
  }

  @override
  String get phoneSkillRoleButton => 'tombol';

  @override
  String get phoneSkillRoleInput => 'kolom teks';

  @override
  String get phoneSkillRoleList => 'daftar';

  @override
  String get phoneSkillRoleTab => 'tab';

  @override
  String get phoneSkillRoleSwitch => 'sakelar';

  @override
  String get phoneSkillRoleCheckbox => 'kotak centang';

  @override
  String get phoneSkillRoleImage => 'gambar';

  @override
  String get phoneSkillRoleLink => 'tautan';

  @override
  String get phoneSkillDirUp => 'ke atas';

  @override
  String get phoneSkillDirDown => 'ke bawah';

  @override
  String get phoneSkillDirLeft => 'ke kiri';

  @override
  String get phoneSkillDirRight => 'ke kanan';

  @override
  String get phoneSkillKeyBack => 'Kembali';

  @override
  String get phoneSkillKeyHome => 'Beranda';

  @override
  String get phoneSkillKeyEnter => 'Enter';

  @override
  String phoneSkillConditionGroup(String text) {
    return '($text)';
  }

  @override
  String phoneSkillStepPageCap(int pages) {
    String _temp0 = intl.Intl.pluralLogic(
      pages,
      locale: localeName,
      other: ', hingga $pages halaman',
      one: ', hingga 1 halaman',
    );
    return '$_temp0';
  }

  @override
  String phoneSkillStepScrollIn(String target, String dir) {
    return 'Gulir $dir di $target';
  }

  @override
  String get phoneSkillScriptRemove => 'Hentikan pemutaran ulang';

  @override
  String get phoneSkillScriptRemoveTitle =>
      'Hentikan pemutaran ulang keterampilan ini?';

  @override
  String get phoneSkillScriptRemoveBody =>
      'Skrip dihapus dan keterampilan tetap ada; model akan melakukannya langkah demi langkah. Untuk mengembalikannya, gunakan Pulihkan versi sebelumnya di halaman keterampilan.';

  @override
  String get phoneSkillScriptRemoveConfirm => 'Hentikan pemutaran ulang';

  @override
  String get phoneSkillScriptRemoved =>
      'Model sekarang akan melakukannya langkah demi langkah';

  @override
  String get phoneSkillScriptRenameTitle => 'Nama parameter';

  @override
  String get phoneSkillScriptRenameHint =>
      'Model memberikan nilai dengan nama ini saat memutar ulang';

  @override
  String get phoneSkillScriptRenamed => 'Nama diubah';

  @override
  String get phoneSkillScriptGone =>
      'Keterampilan ini tidak lagi memiliki skrip pemutaran ulang.';

  @override
  String get phoneModeTitle => 'Cara DSH mengonfirmasi';

  @override
  String get phoneModeMessage =>
      'Anda dapat mengubahnya di Pengaturan kapan saja';

  @override
  String get phoneModeAsk => 'Tanyakan pada saya di langkah penting';

  @override
  String get phoneModeAskHint =>
      'Sebelum app baru, pengiriman, penghapusan atau pembayaran';

  @override
  String get phoneModeAuto => 'Otomatis sepenuhnya';

  @override
  String get phoneModeAutoHint => 'Tidak pernah bertanya, tidak pernah menyela';

  @override
  String get phoneModeAutoNoteTitle => 'Ini tetap ada pada Anda';

  @override
  String get phoneModeAutoNote =>
      'Pengaturan sistem dan halaman izin, kata sandi serta kode verifikasi, dan DSH Go sendiri tetap ada pada Anda. App perbankan dan pembayaran dilarang secara bawaan; Anda dapat mengubahnya di Pengaturan.';

  @override
  String get phoneModeAutoUnlockNote =>
      'Agar AI dapat menangani pengaturan sistem, kata sandi dan sejenisnya, aktifkan di Pengaturan › Kontrol ponsel › Cabut batasan.';

  @override
  String get phoneModeConfirmAuto => 'Pakai mode otomatis penuh';

  @override
  String get phoneYoursTitle => 'Ini tetap ada pada Anda';

  @override
  String get phoneYoursSystem => 'Pengaturan sistem dan halaman izin';

  @override
  String get phoneYoursSecrets => 'Kata sandi dan kode verifikasi';

  @override
  String get phoneYoursOwnApp => 'DSH Go sendiri';

  @override
  String get phoneYoursDenyList =>
      'App yang diatur ke Jangan sentuh di Aturan app, perbankan dan pembayaran secara bawaan';

  @override
  String get phoneUnlockTitle => 'Cabut batasan';

  @override
  String get phoneUnlockSubtitle =>
      'Izinkan AI melakukan hal yang secara bawaan menjadi milik Anda';

  @override
  String get phoneUnlockSystem => 'Pengaturan sistem';

  @override
  String get phoneUnlockSystemHint =>
      'Izin, penginstal, pusat keamanan, notifikasi';

  @override
  String get phoneUnlockSecrets => 'Kata sandi dan kode';

  @override
  String get phoneUnlockSecretsHint =>
      'Isi kata sandi, kode verifikasi dan kode pembayaran';

  @override
  String get phoneUnlockOwnApp => 'DSH Go sendiri';

  @override
  String get phoneUnlockOwnAppHint => 'Ketuk dan ketik di dalam DSH Go';

  @override
  String get phoneUnlockBusy =>
      'Tidak dapat diaktifkan saat ada tugas berjalan';

  @override
  String get phoneUnlockFootnote =>
      'Setelah aktif, konsekuensinya menjadi tanggung jawab Anda. Aktifkan hanya saat diperlukan dan matikan setelah selesai.';

  @override
  String get phoneUnlockBanks => 'App perbankan dan pembayaran';

  @override
  String get phoneUnlockBanksHint => 'Ubah di Aturan app';

  @override
  String get phoneUnlockNone => 'Tidak ada yang aktif';

  @override
  String phoneUnlockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktif',
      one: '1 aktif',
    );
    return '$_temp0';
  }

  @override
  String get phoneUnlockedBadge => 'Batasan dicabut';

  @override
  String get phoneUnlockConfirmSystemTitle =>
      'Izinkan AI mengoperasikan pengaturan sistem?';

  @override
  String get phoneUnlockConfirmSecretsTitle =>
      'Izinkan AI mengisi kata sandi dan kode?';

  @override
  String get phoneUnlockConfirmOwnAppTitle =>
      'Izinkan AI mengoperasikan DSH Go sendiri?';

  @override
  String get phoneUnlockCanTitle => 'Setelah aktif, AI dapat';

  @override
  String get phoneUnlockRiskTitle => 'Apa yang bisa salah';

  @override
  String get phoneUnlockDisclaimerTitle => 'Penafian';

  @override
  String get phoneUnlockSystemCan1 =>
      'Membuka dan mengubah pengaturan sistem, termasuk izin, aksesibilitas dan opsi pengembang';

  @override
  String get phoneUnlockSystemCan2 =>
      'Memasang, memperbarui atau menghapus instalan app di penginstal';

  @override
  String get phoneUnlockSystemCan3 =>
      'Mengetuk di pusat keamanan dan panel notifikasi, termasuk tombol pada notifikasi';

  @override
  String get phoneUnlockSystemRisk1 =>
      'Instruksi berbahaya di laman web, pesan atau file dapat membuat AI mematikan perlindungan, memberi izin ke app lain atau memasang app';

  @override
  String get phoneUnlockSystemRisk2 =>
      'Perubahan pada pengaturan jaringan, akun atau keamanan yang terjadi karena kesalahan menjadi tanggung jawab Anda untuk memulihkannya';

  @override
  String get phoneUnlockSecretsCan1 =>
      'Mengetik di kolom kata sandi, kode verifikasi dan kode pembayaran';

  @override
  String get phoneUnlockSecretsCan2 =>
      'Memakai kode yang dilihatnya di obrolan, pesan teks atau notifikasi untuk masuk atau verifikasi';

  @override
  String get phoneUnlockSecretsCan3 =>
      'Log tindakan menampilkan •••• dan tidak pernah menampilkan apa yang diketik';

  @override
  String get phoneUnlockSecretsRisk1 =>
      'Instruksi berbahaya dapat membuat AI memasukkan kode di tempat lain, sehingga orang lain masuk ke akun Anda';

  @override
  String get phoneUnlockSecretsRisk2 =>
      'AI dapat menyelesaikan pembayaran atau transfer yang tidak Anda maksud';

  @override
  String get phoneUnlockOwnAppCan1 =>
      'Mengetuk dan mengetik di dalam DSH Go, termasuk mengubah pengaturan';

  @override
  String get phoneUnlockOwnAppCan2 =>
      'Membaca percakapan dan pengaturan di layar DSH Go';

  @override
  String get phoneUnlockOwnAppRisk1 =>
      'Instruksi berbahaya dapat membuat AI menyetujui permintaannya sendiri atau mematikan konfirmasi';

  @override
  String get phoneUnlockOwnAppRisk2 =>
      'Apa yang tampil di layar tersebut dikirim ke model';

  @override
  String get phoneUnlockDisclaimer1 =>
      'Setelah aktif, AI dapat melakukan hal di atas tanpa konfirmasi dari siapa pun.';

  @override
  String get phoneUnlockDisclaimer2 =>
      'AI dapat disesatkan oleh konten di laman web, pesan atau file.';

  @override
  String get phoneUnlockDisclaimer3 =>
      'Kerugian apa pun pada akun, uang, data atau perangkat Anda yang timbul menjadi tanggung jawab Anda. DSH Go dan pengembangnya tidak bertanggung jawab.';

  @override
  String get phoneUnlockDisclaimer4 =>
      'Aktifkan hanya saat diperlukan dan matikan setelah selesai.';

  @override
  String get phoneUnlockDisclaimer5 =>
      'Kami menyarankan untuk tidak mengaktifkannya pada perangkat yang menyimpan data pembayaran atau perbankan.';

  @override
  String get phoneUnlockHold => 'Saya memahami risikonya, aktifkan';

  @override
  String get phoneUnlockHoldHint => 'Tekan dan tahan sekitar 1,5 detik';

  @override
  String phoneUnlockOnNotice(String name) {
    return '“$name” aktif';
  }

  @override
  String phoneUnlockOffNotice(String name) {
    return '“$name” nonaktif';
  }

  @override
  String get searchKwPhoneUnlock =>
      'cabut batasan,buka kunci,kata sandi,kode,pengaturan sistem,diri sendiri,risiko,penafian';

  @override
  String get pluginConfigUnsaved => 'Belum disimpan';

  @override
  String get pluginConfigSecretSet => 'Sudah diatur';

  @override
  String get pluginConfigAdvanced => 'Lanjutan';

  @override
  String get pluginConfigSearchHint => 'Cari pengaturan';

  @override
  String get pluginConfigNoMatch => 'Tidak ada pengaturan yang cocok';

  @override
  String get pluginConfigOpenWeb => 'Atur di web';

  @override
  String get pluginConfigOpenWebHint => 'Halaman bawaan plugin';

  @override
  String get pluginConfigResetAll => 'Kembalikan semua ke pengaturan bawaan';

  @override
  String get pluginConfigResetAllTitle =>
      'Kembalikan semua ke pengaturan bawaan?';

  @override
  String get pluginConfigReset => 'Kembalikan';

  @override
  String pluginConfigChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perubahan',
      one: '1 perubahan',
    );
    return '$_temp0';
  }

  @override
  String get pluginConfigAppliesOnReload =>
      'Menyimpan akan memuat ulang plugin';

  @override
  String get pluginConfigSaving => 'Menyimpan…';

  @override
  String get pluginConfigReloading => 'Memuat ulang…';

  @override
  String get pluginConfigApplied => 'Diterapkan';

  @override
  String get pluginConfigFailed => 'Gagal diterapkan';

  @override
  String get pluginConfigRestored => 'Pengaturan sebelumnya dipulihkan';

  @override
  String get pluginConfigStopped =>
      'Gagal diterapkan, dan pengaturan sebelumnya tidak dapat dipulihkan';

  @override
  String get pluginConfigRestore => 'Pulihkan pengaturan sebelumnya';

  @override
  String get pluginConfigDiscard => 'Buang';

  @override
  String get pluginConfigNotStarted => 'Plugin gagal dimulai';

  @override
  String get pluginConfigNone => 'Tidak ada yang bisa diatur';

  @override
  String get pluginConfigInvalidOperation =>
      'Perubahan ini tidak dapat diterapkan';

  @override
  String get pluginConfigGone =>
      'Plugin sudah tidak berjalan. Sudah disegarkan.';

  @override
  String get pluginConfigUnknown =>
      'Koneksi terputus. Pengaturan dimuat ulang.';

  @override
  String get pluginConfigUnsupported => 'Belum bisa diatur di sini';

  @override
  String get pluginConfigSecretUnbound => 'Perlu dukungan plugin';

  @override
  String get pluginConfigListFailed =>
      'Gagal membaca daftar plugin. Coba lagi nanti.';

  @override
  String get pluginConfigListUpdating =>
      'Daftar plugin sedang diperbarui. Coba lagi sebentar.';

  @override
  String get pluginConfigFixed => 'Ditetapkan oleh file konfigurasi';

  @override
  String get pluginConfigFixedNote =>
      'Ditetapkan oleh file konfigurasi. Hanya bisa dilihat di sini.';

  @override
  String get pluginConfigReadOnly => 'Hanya baca';

  @override
  String pluginConfigEntryTitle(String bundle, String entry) {
    return '$bundle · $entry';
  }

  @override
  String get pluginConfigNameSpeechToText => 'Pengenalan ucapan';

  @override
  String get pluginConfigNameSenseVoice => 'Pengenalan SenseVoice';

  @override
  String get pluginConfigNameSpeechApi => 'API transkripsi';

  @override
  String get pluginConfigNameTranslator => 'Layanan terjemahan';

  @override
  String get pluginConfigNameSessionIndex => 'Indeks sesi';

  @override
  String get pluginConfigNameSessionSearchTool => 'Alat pencarian sesi';

  @override
  String get pluginConfigNameTerminalService => 'Layanan terminal';

  @override
  String get pluginConfigNameTerminalBash => 'Terminal Bash';

  @override
  String get pluginConfigNameTerminalPwsh => 'Terminal PowerShell';

  @override
  String get pluginConfigNameTerminalTools => 'Alat terminal';

  @override
  String get pluginConfigNameWorktree => 'Pengelola worktree';

  @override
  String get pluginConfigNameWorktreeTools => 'Alat worktree';

  @override
  String get pluginConfigNameRalphWorkflow => 'Engine alur kerja';

  @override
  String get pluginConfigNameRalphTools => 'Alat Ralph';

  @override
  String get plugInputRequired => 'Isi kolom ini';

  @override
  String get plugInputInvalidValue => 'Nilai tidak valid';

  @override
  String get plugInputNumber => 'Masukkan angka yang valid';

  @override
  String plugInputBounds(String min, String max) {
    return 'Masukkan nilai dari $min sampai $max';
  }

  @override
  String plugInputLength(int min, int max) {
    return 'Gunakan $min–$max karakter';
  }

  @override
  String get plugInputPattern => 'Periksa formatnya';

  @override
  String get plugInputDate => 'Pilih tanggal yang valid';

  @override
  String get plugInputTime => 'Pilih waktu yang valid';

  @override
  String get plugInputUnavailable => 'Komponen ini tidak didukung di sini';

  @override
  String get plugInputNoPassword =>
      'Plugin tidak bisa memakai kolom kata sandi';

  @override
  String get plugInputBadBinding =>
      'Ikatan input harus berupa jalur kolom di bawah data';

  @override
  String get plugInputDuplicateBinding =>
      'Setiap kolom hanya bisa terikat pada satu input';

  @override
  String get plugInputNamedPattern => 'Gunakan pola validasi bawaan';

  @override
  String get plugInputNestedForm => 'Form tidak bisa bertingkat';

  @override
  String get plugInputSubmitMissing => 'Form memerlukan aksi kirim';

  @override
  String get plugInputTooLarge =>
      'Konten terlalu banyak. Persingkat lalu coba lagi';

  @override
  String get plugInputCheckFields => 'Periksa kolom yang ditandai';

  @override
  String get plugInputFailed => 'Belum tersimpan. Coba lagi';

  @override
  String get plugInputSubmit => 'Simpan';

  @override
  String get plugInputChoose => 'Pilih';

  @override
  String get plugInputPrevious => 'Sebelumnya';

  @override
  String get plugInputNext => 'Berikutnya';

  @override
  String plugInputDecrease(String label) {
    return 'Kurangi $label';
  }

  @override
  String plugInputIncrease(String label) {
    return 'Tambah $label';
  }

  @override
  String plugInputRating(String label, int value, int max) {
    return '$label: $value dari $max';
  }

  @override
  String get plugInputFormula =>
      'Formula tidak valid atau batas formula terlampaui';

  @override
  String get plugInputDatePicker => 'Tanggal plugin';

  @override
  String get plugInputTimePicker => 'Waktu plugin';

  @override
  String get plugInputChoices => 'Pilihan plugin';

  @override
  String get plugInputGestureRequired =>
      'Efek ini memerlukan ketukan dari pengguna';

  @override
  String get seamsTitle => 'Antarmuka dalam aplikasi';

  @override
  String get seamsOverlay => 'Lapisan obrolan';

  @override
  String get seamsOverlayNote =>
      'Tetap di atas obrolan dan mengalah saat memori ketat';

  @override
  String get seamsSidebarPage => 'Entri bilah samping';

  @override
  String get seamsSettingsPage => 'Halaman pengaturan plugin';

  @override
  String get seamsDetailPage => 'Ekstensi detail plugin';

  @override
  String get pluginsOperationHostChanged =>
      'Host berubah — tidak ada tindakan yang dilakukan';

  @override
  String get pluginsReloadLocal => 'Mulai ulang engine untuk memuat ulang';

  @override
  String get pluginsReloadInterrupts => 'Menghentikan tugas yang berjalan';

  @override
  String pluginsReloadConfirm(String name) {
    return 'Muat ulang “$name”?';
  }

  @override
  String get pluginsReloadExplanation =>
      'Ini memulai ulang engine lokal dan memuat ulang plugin. Tugas yang berjalan akan dihentikan.';

  @override
  String get pluginsReloadProceed => 'Mulai ulang dan muat ulang';

  @override
  String get pluginsReloadRequested => 'Permintaan mulai ulang engine dikirim';

  @override
  String get pluginsReloadChanged =>
      'Host atau status plugin berubah. Coba lagi.';

  @override
  String get pluginsReloadFailed =>
      'Gagal memulai ulang engine. Periksa log engine.';

  @override
  String get pluginsFile => 'File';

  @override
  String get pluginsChat => 'Obrolan';

  @override
  String get pluginsImage => 'Gambar';

  @override
  String get pluginsNamespaceDefaultModel => 'Model default';

  @override
  String get pluginsNamespaceDefaultPreset => 'Preset default';

  @override
  String get pluginsNamespaceAgent => 'Agen';

  @override
  String get pluginsNamespaceSubagent => 'Subagen';

  @override
  String get pluginsNamespaceSubagentModels => 'Model subagen';

  @override
  String get pluginsNamespaceDeepSeekModel => 'Model DeepSeek';

  @override
  String get pluginsNamespaceAccountModel => 'Model akun DeepSeek';

  @override
  String get pluginsNamespaceCustomModels => 'Layanan model kustom';

  @override
  String get pluginsNamespaceNetwork => 'Akses internet';

  @override
  String get pluginsNamespaceWebSearch => 'Pencarian web';

  @override
  String get pluginsNamespaceSearchApi => 'API pencarian web';

  @override
  String get pluginsNamespaceCommands => 'Eksekusi perintah';

  @override
  String get pluginsNamespacePermissions => 'Izin';

  @override
  String get pluginsNamespaceChatLog => 'Log obrolan';

  @override
  String get pluginsNamespaceThinkingTranslation =>
      'Terjemahan proses berpikir';

  @override
  String get pluginsNamespaceTranslation => 'Terjemahan';

  @override
  String get pluginsNamespaceLanguage => 'Bahasa';

  @override
  String get pluginsNamespaceWebAppearance => 'Tampilan web';

  @override
  String get pluginsNamespaceWebChat => 'Obrolan web';

  @override
  String get pluginsNamespaceWebInput => 'Input web';

  @override
  String get pluginsNamespaceWebSettings => 'Pengaturan web';

  @override
  String get pluginsNamespaceWebGeneral => 'Umum web';

  @override
  String get pluginsNamespaceAutoReview => 'Tinjauan otomatis';

  @override
  String get pluginsNamespaceAgentTeam => 'Tim agen';

  @override
  String get pluginsNamespaceVoiceInput => 'Input suara';

  @override
  String get pluginsOfficialPlugin => 'Plugin resmi';

  @override
  String get pluginsLocalUnshareable =>
      'Dipasang secara lokal, tidak dapat dibagikan';

  @override
  String pluginsIncludesPresets(String names) {
    return 'Termasuk preset “$names”';
  }

  @override
  String get pluginsSecretsUnshareable =>
      'Berisi rahasia, tidak dapat dibagikan';

  @override
  String pluginsLineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris',
      one: '1 baris',
    );
    return '$_temp0';
  }

  @override
  String get pluginsEmptyValue => 'Kosong';

  @override
  String get pluginsOnValue => 'Aktif';

  @override
  String get pluginsOffValue => 'Nonaktif';

  @override
  String get pluginsOfficialUnavailable =>
      'Host ini tidak memiliki plugin resmi ini';

  @override
  String get pluginsEnabled => 'Aktif';

  @override
  String get pluginsVersionMismatch =>
      'Versi berbeda dari versi yang dibagikan';

  @override
  String get pluginsCurrentVersion => 'Versi saat ini';

  @override
  String get pluginsNewVersion => 'Versi baru';

  @override
  String pluginsAddedWith(String title) {
    return 'Ditambahkan dengan “$title”';
  }

  @override
  String pluginsApplyAfterInstall(String detail) {
    return 'Diterapkan setelah memasang plugin · $detail';
  }

  @override
  String get pluginsSettingsReadFailed => 'Gagal membaca pengaturan host ini';

  @override
  String get pluginsSettingUnavailable =>
      'Host ini tidak memiliki pengaturan ini';

  @override
  String get pluginsSettingsReadOnly =>
      'Pengaturan host ini bersifat hanya baca';

  @override
  String get pluginsImportLocal => 'Impor dari file lokal';

  @override
  String pluginsImportLocalConfirm(String name, String version) {
    return 'Paket: $name · Versi: $version\n\nKode plugin ini akan berjalan di engine lokal di ponsel ini.\n\nHanya pasang paket yang kamu percaya.';
  }

  @override
  String get pluginsImportLocalInvalid =>
      'Pilih plugin DSH .tgz yang dibuat dengan npm pack.';

  @override
  String get pluginsImportLocalTooLarge =>
      'Paket terlalu besar: arsip maksimal 32 MB terkompresi dan 128 MB setelah dibongkar.';

  @override
  String get pluginsImportLocalReadFailed =>
      'Gagal membaca atau menyimpan paket. Pilih lagi filenya.';

  @override
  String get pluginsImportLocalOnly => 'Hanya dapat diimpor ke ponsel ini';

  @override
  String get pluginsReplaceSkill => 'Ganti keterampilan dengan nama yang sama';

  @override
  String get pluginsReplaceContent => 'Ganti konten yang sudah ada';

  @override
  String get pluginsSafeModeInstallBlocked =>
      'Plugin tidak dapat dipasang dalam Mode Aman';

  @override
  String get pluginsHostInstallBlocked =>
      'Plugin tidak dapat dipasang di host ini dari sini';

  @override
  String get pluginsInstallFailed => 'Pemasangan gagal';

  @override
  String get pluginsAfterRestart => 'Berlaku setelah mulai ulang';

  @override
  String get pluginsPhoneSkillNotCarried =>
      'File diimpor. Keterampilan ponsel tidak ikut terbawa; ponsel ini harus mempelajarinya lagi';

  @override
  String get pluginsSettingsChanged => 'Pengaturan baru saja berubah';

  @override
  String get pluginsWriteFailed => 'Gagal menulis';

  @override
  String get pluginsHostUnreachable => 'Host tidak dapat dijangkau';

  @override
  String get pluginsFileWriteFailed => 'Gagal menulis file';

  @override
  String get pluginsProfileTitle => 'Pengaturan DSH Go';

  @override
  String get pluginsGistTokenInvalid =>
      'Token GitHub tidak valid atau tidak memiliki izin Gist';

  @override
  String pluginsGistCreateHttpFailed(int status) {
    return 'Gagal membuat Gist (HTTP $status)';
  }

  @override
  String get pluginsGistCreateFailed => 'Gagal membuat Gist';

  @override
  String get pluginsGitHubUnreachable => 'GitHub tidak dapat dijangkau';

  @override
  String get pluginsGitHubTimeout => 'Waktu koneksi ke GitHub habis';

  @override
  String get pluginsGistNotFound => 'Gist tidak ditemukan';

  @override
  String get pluginsGistNoProfile =>
      'Gist ini tidak memiliki pengaturan untuk diimpor';

  @override
  String get pluginsGistReadFailed => 'Gagal membaca Gist';

  @override
  String get pluginsListReadFailed => 'Gagal membaca daftar plugin';

  @override
  String get pluginsReadingPlugins => 'Membaca plugin…';

  @override
  String get pluginsDshOfficial => 'Resmi DSH';

  @override
  String get pluginsOfficialToggleOnly =>
      'Komponen resmi hanya dapat diaktifkan atau dinonaktifkan, dan berlaku untuk semua obrolan di host ini';

  @override
  String get pluginsOfficial => 'Resmi';

  @override
  String get pluginsNoThirdParty => 'Belum ada plugin pihak ketiga';

  @override
  String get pluginsPluginsDescription =>
      'Tambahkan alat, memori, dan model ke DSH';

  @override
  String get pluginsBrowseMarket => 'Jelajahi plugin';

  @override
  String get pluginsLoading => 'Memuat';

  @override
  String get pluginsIslandClosed => 'Antarmuka plugin ditutup';

  @override
  String get pluginsReopen => 'Buka ulang';

  @override
  String pluginsOpenBrowserHost(String host) {
    return 'Buka $host di browser Anda?';
  }

  @override
  String get pluginsSearch => 'Cari plugin';

  @override
  String get pluginsMarketLoading => 'Memuat direktori plugin…';

  @override
  String get pluginsMarketLoadFailed => 'Gagal membuka direktori plugin';

  @override
  String get pluginsMarketInvalid => 'Format direktori tidak valid';

  @override
  String get pluginsAll => 'Semua';

  @override
  String pluginsMarketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plugin',
      one: '1 plugin',
    );
    return '$_temp0 · dari dshfind';
  }

  @override
  String get pluginsHideWeb => 'Sembunyikan plugin Web';

  @override
  String pluginsShowWebCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tampilkan $count plugin Web',
      one: 'Tampilkan 1 plugin Web',
    );
    return '$_temp0';
  }

  @override
  String get pluginsNoCategoryPlugins => 'Tidak ada plugin dalam kategori ini';

  @override
  String pluginsNoSearchResults(String query) {
    return 'Tidak ada hasil untuk “$query”';
  }

  @override
  String pluginsFailureDetails(String title) {
    return '$title · Ketuk untuk melihat';
  }

  @override
  String get pluginsFeatured => 'Direkomendasikan';

  @override
  String pluginsInstalledRemoteRestart(String name, String host) {
    return '“$name” terpasang. Mulai ulang DSH di $host untuk menerapkannya.';
  }

  @override
  String pluginsInstalledNamed(String name) {
    return '“$name” terpasang';
  }

  @override
  String get pluginsInstallCancelled => 'Pemasangan dibatalkan';

  @override
  String pluginsInstallFailureNamed(String name, String reason) {
    return '“$name” $reason';
  }

  @override
  String get pluginsRestartRequired => 'Engine perlu dimulai ulang';

  @override
  String pluginsRestartExplanation(String name) {
    return 'Mulai ulang engine untuk menerapkan “$name”. Balasan yang sedang berjalan akan dihentikan.';
  }

  @override
  String get pluginsRestartEngine => 'Mulai ulang engine';

  @override
  String get pluginsAllowBuildScripts => 'Izinkan skrip build?';

  @override
  String get pluginsBuildScriptPackages =>
      'Paket ini menjalankan skrip saat pemasangan:';

  @override
  String pluginsBuildScriptWarning(String host) {
    return 'Skrip berjalan dengan izin DSH di $host dan dapat membaca serta menulis file dan mengakses internet. Izinkan hanya jika Anda mempercayai plugin ini.';
  }

  @override
  String get pluginsThisDevice => 'Perangkat ini';

  @override
  String get pluginsAllowRetry => 'Izinkan dan coba lagi';

  @override
  String pluginsUpdateNamed(String name) {
    return 'Perbarui “$name”?';
  }

  @override
  String pluginsUninstallNamed(String title) {
    return 'Hapus instalan “$title”?';
  }

  @override
  String pluginsUninstallExplanation(String host) {
    return 'Plugin akan dihapus dari $host. Data dan pengaturannya tetap ada.';
  }

  @override
  String get pluginsThisHost => 'Host ini';

  @override
  String get pluginsUninstall => 'Hapus instalan';

  @override
  String pluginsUninstalledNamed(String title) {
    return '“$title” dihapus instalannya';
  }

  @override
  String get pluginsRestartNow => 'Mulai ulang sekarang';

  @override
  String get pluginsUninstallFailed => 'Gagal menghapus instalan';

  @override
  String get pluginsThatComputer => 'Komputer itu';

  @override
  String get pluginsCommandAfterInstall =>
      'Setelah pemasangan, mulai ulang DSH di komputer itu, lalu segarkan di sini';

  @override
  String get pluginsError => 'Kesalahan';

  @override
  String get pluginsInventoryTitle => 'Daftar plugin';

  @override
  String get pluginsGlobalPlugins => 'Plugin global';

  @override
  String get pluginsAgentPresets => 'Preset agen';

  @override
  String get pluginsInventoryReadFailed => 'Gagal membaca daftar plugin';

  @override
  String pluginsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komponen',
      one: '1 komponen',
    );
    return '$_temp0';
  }

  @override
  String pluginsEnabledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktif',
      one: '1 aktif',
    );
    return '$_temp0';
  }

  @override
  String pluginsErrorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kesalahan',
      one: '1 kesalahan',
    );
    return '$_temp0';
  }

  @override
  String get pluginsNoPlugins => 'Tidak ada plugin';

  @override
  String get pluginsNoMatchingPlugins => 'Tidak ada plugin yang cocok';

  @override
  String get pluginsPresetLoadFailed => 'Gagal memuat preset ini';

  @override
  String get pluginsPresetNoPlugins => 'Preset ini tidak memiliki plugin';

  @override
  String get pluginsStandard => 'Standar';

  @override
  String get pluginsMinimal => 'Minimal';

  @override
  String pluginsDefaultPresetName(String name) {
    return '$name (default)';
  }

  @override
  String get pluginsSystemComponents => 'Komponen sistem';

  @override
  String pluginsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get pluginsSource => 'Sumber';

  @override
  String get pluginsDisableCondition => 'Dinonaktifkan saat';

  @override
  String get pluginsProvidedByPreset => 'Disediakan oleh preset';

  @override
  String get pluginsDetailsTitle => 'Detail plugin';

  @override
  String pluginsPackageInfoError(String error) {
    return 'Info paket tidak valid: $error';
  }

  @override
  String get pluginsInstalling => 'Memasang';

  @override
  String get pluginsGet => 'Ambil';

  @override
  String get pluginsLoadingCannotCancel =>
      'Memuat plugin. Langkah ini tidak dapat dibatalkan.';

  @override
  String get pluginsInstallDuration =>
      'Memerlukan satu atau dua menit. Anda dapat meninggalkan halaman ini.';

  @override
  String get pluginsViewInstallLogs => 'Lihat log pemasangan';

  @override
  String get pluginsViewDetails => 'Lihat detail';

  @override
  String get pluginsCopyCommand => 'Salin perintah';

  @override
  String get pluginsCommandCopied => 'Perintah tersalin';

  @override
  String get pluginsMissingFiles =>
      'File plugin tidak ada. Pasang ulang untuk memperbaikinya.';

  @override
  String get pluginsNotDshPlugin => 'Bukan plugin DSH, tidak dapat dimuat';

  @override
  String get pluginsIncompatible =>
      'Tidak kompatibel dengan versi DSH ini, tidak dimuat';

  @override
  String pluginsRequiresDshVersion(
    String requiredVersion,
    String currentVersion,
  ) {
    return 'Memerlukan DSH $requiredVersion, saat ini $currentVersion, tidak dimuat';
  }

  @override
  String pluginsLoadFailure(String reason) {
    return 'Gagal memuat: $reason';
  }

  @override
  String get pluginsUnknownReason => 'Alasan tidak diketahui';

  @override
  String pluginsBundleProblem(String reason) {
    return 'Masalah: $reason';
  }

  @override
  String pluginsRefreshFailure(String reason) {
    return 'Gagal menyegarkan: $reason';
  }

  @override
  String get pluginsTitle => 'Plugin';

  @override
  String get pluginsRefresh => 'Segarkan';

  @override
  String get pluginsMarketTitle => 'Pasar plugin';

  @override
  String get pluginsConnectToManage =>
      'Terhubung ke engine untuk mengelola plugin';

  @override
  String get pluginsSafeModeOperationsBlocked =>
      'Plugin tidak dapat dipasang atau dihapus instalannya dalam Mode Aman';

  @override
  String pluginsRelayToggleOnly(String host) {
    return '$host · Relay hanya mendukung mengaktifkan atau menonaktifkan plugin. Pasang di komputer itu.';
  }

  @override
  String get pluginsInstallThisPhone => 'Pasang ke: Ponsel ini';

  @override
  String pluginsInstallHost(String host) {
    return 'Pasang ke: $host';
  }

  @override
  String get pluginsOfflineDescription =>
      'Plugin yang terpasang muncul saat engine berjalan. Anda dapat menjelajahi pasar sekarang.';

  @override
  String get pluginsIconChanged =>
      'Ikon dipilih. Kembali ke layar utama untuk melihat perubahannya.';

  @override
  String get pluginsIconChangeFailed => 'Gagal mengubah ikon. Coba lagi nanti.';

  @override
  String get pluginsTheme => 'Tema';

  @override
  String get pluginsAppearance => 'Tampilan';

  @override
  String get pluginsColors => 'Warna';

  @override
  String get pluginsFeatureIcons => 'Ikon fitur';

  @override
  String get pluginsAppIcon => 'Ikon aplikasi';

  @override
  String get pluginsPet => 'Peliharaan';

  @override
  String get pluginsCustomColor => 'Kustom';

  @override
  String pluginsColorLabel(String label) {
    return 'Warna: $label';
  }

  @override
  String get pluginsCoral => 'Koral';

  @override
  String get pluginsRouge => 'Merah tua';

  @override
  String get pluginsOchre => 'Oker';

  @override
  String get pluginsMoss => 'Lumut';

  @override
  String get pluginsLake => 'Danau';

  @override
  String get pluginsIndigo => 'Nila';

  @override
  String get pluginsHue => 'Rona';

  @override
  String get pluginsWallpaper => 'Wallpaper';

  @override
  String get pluginsFollowWallpaper => 'Gunakan warna wallpaper';

  @override
  String get pluginsAllowHighPower =>
      'Izinkan penggunaan daya latar belakang tinggi';

  @override
  String pluginsVivoBatteryPath(String app) {
    return 'Baterai › Pengelolaan konsumsi daya latar belakang › $app';
  }

  @override
  String get pluginsXiaomiBatterySetting =>
      'Penghemat baterai: Tanpa pembatasan';

  @override
  String pluginsXiaomiBatteryPath(String app) {
    return 'Kelola aplikasi › $app › Penghemat baterai';
  }

  @override
  String get pluginsHuaweiBatterySetting => 'Izinkan aktivitas latar belakang';

  @override
  String pluginsHuaweiBatteryPath(String app) {
    return 'Baterai › Peluncuran aplikasi › $app';
  }

  @override
  String get pluginsOppoBatterySetting => 'Izinkan aktivitas latar belakang';

  @override
  String pluginsOppoBatteryPath(String app) {
    return 'Baterai › Pengelolaan baterai aplikasi › $app';
  }

  @override
  String get pluginsSamsungBatterySetting => 'Baterai: Tanpa batasan';

  @override
  String pluginsSamsungBatteryPath(String app) {
    return 'Aplikasi › $app › Baterai';
  }

  @override
  String get pluginsVivoBatteryStep =>
      'Aktifkan “Izinkan penggunaan daya latar belakang tinggi”';

  @override
  String pluginsXiaomiBatteryFullPath(String app) {
    return 'Pengaturan aplikasi › Kelola aplikasi › $app › Penghemat baterai › Tanpa pembatasan';
  }

  @override
  String get pluginsXiaomiAutostart =>
      'Aktifkan “Mulai otomatis” di halaman yang sama';

  @override
  String get pluginsHuaweiBatteryStep =>
      'Nonaktifkan “Kelola otomatis” dan aktifkan “Izinkan aktivitas latar belakang”';

  @override
  String get pluginsOppoBatteryStep =>
      'Aktifkan “Izinkan aktivitas latar belakang”';

  @override
  String get pluginsSamsungBatteryStep => 'Pilih “Tanpa batasan”';

  @override
  String get pluginsBackgroundTitle => 'Berjalan di latar belakang';

  @override
  String get pluginsBackgroundDescription =>
      'Biarkan obrolan selesai di latar belakang';

  @override
  String get pluginsSystem => 'Sistem';

  @override
  String get pluginsSystemBatteryOptimization => 'Optimasi baterai sistem';

  @override
  String get pluginsTurnedOff => 'Nonaktif';

  @override
  String get pluginsNotTurnedOff => 'Aktif';

  @override
  String get pluginsStayOnline => 'Tetap daring';

  @override
  String get pluginsKeepEngineNotification =>
      'Pertahankan notifikasi “Engine berjalan”';

  @override
  String pluginsLockInRecents(String app) {
    return 'Kunci $app di aplikasi terbaru';
  }

  @override
  String get pluginsPhoneBrands => 'Merek ponsel';

  @override
  String get pluginsOtherBrands => 'Merek lain';

  @override
  String pluginsConnectedHost(String host) {
    return 'Terhubung ($host)';
  }

  @override
  String pluginsConnectionError(String error) {
    return 'Gagal terhubung: $error';
  }

  @override
  String get pluginsConnecting => 'Menghubungkan';

  @override
  String get pluginsDiagnosticsCopied => 'Diagnostik tersalin';

  @override
  String get pluginsDiagnostics => 'Diagnostik';

  @override
  String get pluginsDiagnosticsDescription =>
      'Sertakan dengan laporan bug. Tidak ada kunci API atau token.';

  @override
  String get pluginsRuntime => 'Runtime';

  @override
  String get pluginsArchitecture => 'Arsitektur';

  @override
  String get pluginsBundledVersion => 'Versi bawaan';

  @override
  String get pluginsInstalledVersion => 'Versi terpasang';

  @override
  String get pluginsErrorLabel => 'Kesalahan';

  @override
  String get pluginsConnection => 'Koneksi';

  @override
  String get pluginsAddress => 'Alamat';

  @override
  String get pluginsClient => 'Klien';

  @override
  String get pluginsConfigured => 'Ditetapkan';

  @override
  String get pluginsExport => 'Ekspor';

  @override
  String get pluginsCopyDiagnostics => 'Salin diagnostik';

  @override
  String get pluginsDiagnosticsContents => 'Hanya versi dan status koneksi';

  @override
  String get pluginsNotificationsPartlyBlocked => 'Sebagian diblokir sistem';

  @override
  String get pluginsNotificationsBlocked => 'Diblokir sistem';

  @override
  String get pluginsTurnedOn => 'Aktif';

  @override
  String get pluginsNotifications => 'Notifikasi';

  @override
  String get pluginsNotificationSettingsFailed =>
      'Gagal membuka pengaturan sistem. Aktifkan notifikasi di Pengaturan → Aplikasi → DSH Go → Notifikasi.';

  @override
  String get pluginsSystemNotificationsOff => 'Notifikasi sistem nonaktif';

  @override
  String get pluginsBackgroundNoAlerts =>
      'Anda tidak akan mendapat notifikasi saat aplikasi di latar belakang';

  @override
  String get pluginsApprovalNotificationsOff =>
      'Notifikasi “Perlu persetujuan” nonaktif';

  @override
  String get pluginsBackgroundNoApprovalAlerts =>
      'Anda tidak akan mendapat notifikasi persetujuan saat aplikasi di latar belakang';

  @override
  String get pluginsDoneNotificationsOff =>
      'Notifikasi “Putaran selesai” nonaktif';

  @override
  String get pluginsBackgroundNoDoneAlerts =>
      'Anda tidak akan mendapat notifikasi selesai atau kesalahan saat aplikasi di latar belakang';

  @override
  String get pluginsTurnOn => 'Aktifkan';

  @override
  String get pluginsNotificationsDescription =>
      'Dapatkan notifikasi saat obrolan selesai atau memerlukan Anda';

  @override
  String get pluginsAllowNotifications => 'Izinkan notifikasi';

  @override
  String get pluginsNotificationsAndBanners =>
      'Notifikasi sistem dan banner atas';

  @override
  String get pluginsAlerts => 'Notifikasi';

  @override
  String get pluginsRemoteAlertsRequirement =>
      'Notifikasi host jarak jauh memerlukan aplikasi berjalan dan terhubung';

  @override
  String get pluginsTurnComplete => 'Putaran selesai';

  @override
  String get pluginsReplyPreview => 'Sertakan awal balasan';

  @override
  String get pluginsErrorOrStopped => 'Kesalahan atau dihentikan';

  @override
  String get pluginsErrorOrStoppedDescription =>
      'Permintaan gagal, engine dimulai ulang, atau dihentikan';

  @override
  String get pluginsApprovalDescription =>
      'Persetujuan diperlukan untuk menjalankan perintah, mengubah file, dan lainnya';

  @override
  String get pluginsQuestions => 'Pertanyaan untuk Anda';

  @override
  String get pluginsQuestionsDescription => 'AI memerlukan jawaban Anda';

  @override
  String get pluginsSystemSettings => 'Pengaturan sistem';

  @override
  String get pluginsLockScreenPrivacy =>
      'Isi obrolan tetap tersembunyi di layar kunci';

  @override
  String get pluginsSoundBannerLockScreen => 'Suara, banner, dan layar kunci';

  @override
  String get pluginsEnableFloatingNotifications =>
      'Aktifkan “Notifikasi mengambang” jika banner tidak muncul';

  @override
  String get pluginsPersonalPreferences => 'Preferensi pribadi';

  @override
  String get pluginsPreferencesDescription =>
      'Obrolan baru akan mengikuti petunjuk ini';

  @override
  String get pluginsPreferencesHint =>
      'Misalnya: Balas dalam bahasa Tionghoa. Saya terutama menulis Flutter.';

  @override
  String get pluginsSaving => 'Menyimpan';

  @override
  String get pluginsShareLink => 'Bagikan tautan';

  @override
  String get pluginsInstallPlugin => 'Pasang plugin';

  @override
  String get pluginsImportProfile => 'Impor pengaturan';

  @override
  String get pluginsImportTo => 'Impor ke';

  @override
  String get pluginsInstallTo => 'Pasang ke';

  @override
  String get pluginsVerification => 'Verifikasi';

  @override
  String get pluginsSize => 'Ukuran';

  @override
  String get pluginsVerified => 'Terverifikasi';

  @override
  String get pluginsVerificationMismatch => 'Verifikasi tidak cocok';

  @override
  String get pluginsCannotVerify => 'Tidak dapat diverifikasi';

  @override
  String get pluginsVerifying => 'Memverifikasi';

  @override
  String get pluginsPresets => 'Preset';

  @override
  String get pluginsSkills => 'Keterampilan';

  @override
  String get pluginsAdded => 'Ditambahkan';

  @override
  String get pluginsModified => 'Diubah';

  @override
  String get pluginsNoChanges => 'Tidak perlu perubahan';

  @override
  String get pluginsUnavailable => 'Tidak tersedia';

  @override
  String get pluginsHostProfileReadFailed =>
      'Gagal membaca pengaturan host ini';

  @override
  String get pluginsAlreadyMatches => 'Host ini sudah sesuai';

  @override
  String get pluginsUnsuccessful => 'Gagal';

  @override
  String get pluginsSkipped => 'Dilewati';

  @override
  String get pluginsView => 'Periksa';

  @override
  String get pluginsImport => 'Impor';

  @override
  String get pluginsHostPluginsReadFailed => 'Gagal membaca plugin host ini';

  @override
  String pluginsUpdateTo(String version) {
    return 'Perbarui ke $version';
  }

  @override
  String pluginsImportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impor $count item',
      one: 'Impor 1 item',
    );
    return '$_temp0';
  }

  @override
  String get pluginsImporting => 'Mengimpor';

  @override
  String get pluginsInstallingActive => 'Memasang';

  @override
  String pluginsImportFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item gagal',
      one: '1 item gagal',
    );
    return '$_temp0';
  }

  @override
  String get pluginsCouldNotInstall => 'Gagal memasang';

  @override
  String get pluginsEngineRestartToApply =>
      'Mulai ulang engine untuk menerapkan';

  @override
  String pluginsRemoteRestartToApply(String host) {
    return 'Mulai ulang DSH di $host untuk menerapkan';
  }

  @override
  String pluginsImportedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item diimpor',
      one: '1 item diimpor',
    );
    return '$_temp0';
  }

  @override
  String get pluginsLocalPluginUnshareable =>
      'Plugin ini dipasang secara lokal dan tidak dapat dibagikan';

  @override
  String get pluginsSharePlugin => 'Bagikan plugin';

  @override
  String pluginsPluginCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plugin',
      one: '1 plugin',
    );
    return '$_temp0';
  }

  @override
  String pluginsSettingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pengaturan',
      one: '1 pengaturan',
    );
    return '$_temp0';
  }

  @override
  String pluginsPresetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preset',
      one: '1 preset',
    );
    return '$_temp0';
  }

  @override
  String pluginsSkillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keterampilan',
      one: '1 keterampilan',
    );
    return '$_temp0';
  }

  @override
  String get pluginsNothingSelected => 'Tidak ada yang dipilih';

  @override
  String get pluginsNext => 'Berikutnya';

  @override
  String get pluginsNothingToShare => 'Tidak ada yang dibagikan';

  @override
  String get pluginsProfileReadFailed => 'Gagal membaca pengaturan';

  @override
  String get pluginsShareProfile => 'Bagikan konfigurasi';

  @override
  String pluginsFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String get pluginsShareNeedsUpdate => 'Perbarui aplikasi untuk membuka ini';

  @override
  String get pluginsShareUnusable => 'Kode berbagi ini tidak dapat dipakai';

  @override
  String get pluginsShareDamaged => 'Kode berbagi ini tidak lengkap atau rusak';

  @override
  String get pluginsShareFileReadFailed => 'Gagal membaca file ini';

  @override
  String get pluginsShareOpenFailed => 'Gagal membuka kode berbagi ini';

  @override
  String get pluginsPluginShareTitle => 'Plugin DSH Go';

  @override
  String get pluginsShareSheetOpenFailed => 'Gagal membuka berbagi';

  @override
  String get pluginsSavePermissionDenied =>
      'Gagal menyimpan tanpa izin penyimpanan';

  @override
  String get pluginsQrCode => 'Kode QR';

  @override
  String get pluginsSaveAsFile => 'Simpan sebagai file';

  @override
  String get pluginsGistLinkReady => 'Tautan Gist dibuat';

  @override
  String get pluginsTooLargeShareFile =>
      'Konten terlalu banyak. Bagikan sebagai file.';

  @override
  String get pluginsGenerateLink => 'Buat tautan';

  @override
  String get pluginsGitHubToken => 'Token GitHub';

  @override
  String get pluginsGistPermissionNeeded => 'Izin Gist diperlukan';

  @override
  String get pluginsGenerateGistLink => 'Buat tautan Gist';

  @override
  String get pluginsShareQrCode => 'Kode QR kode berbagi';

  @override
  String pluginsUpdateCurrentWarning(String to) {
    return 'Versi saat ini akan dihapus instalannya, lalu $to dipasang. Jika pemasangan gagal, plugin perlu dipasang ulang.';
  }

  @override
  String pluginsUpdateVersionWarning(String from, String to) {
    return '$from akan dihapus instalannya, lalu $to dipasang. Jika pemasangan gagal, plugin perlu dipasang ulang.';
  }

  @override
  String pluginsUninstalledRestartLocal(String title) {
    return '“$title” dihapus instalannya. Mulai ulang engine untuk menyelesaikan penghapusannya.';
  }

  @override
  String pluginsUninstalledRestartRemote(String title, String host) {
    return '“$title” dihapus instalannya. Mulai ulang DSH di $host untuk menyelesaikan penghapusannya.';
  }

  @override
  String get pluginsEnableFailed => 'Gagal mengaktifkan';

  @override
  String get pluginsDisableFailed => 'Gagal menonaktifkan';

  @override
  String get pluginsEnabledRestartLocal =>
      'Diaktifkan. Mulai ulang engine untuk menerapkannya.';

  @override
  String pluginsEnabledRestartRemote(String host) {
    return 'Diaktifkan. Mulai ulang DSH di $host untuk menerapkannya.';
  }

  @override
  String get pluginsDisabledRestartLocal =>
      'Dinonaktifkan. Mulai ulang engine untuk menerapkannya.';

  @override
  String pluginsDisabledRestartRemote(String host) {
    return 'Dinonaktifkan. Mulai ulang DSH di $host untuk menerapkannya.';
  }

  @override
  String pluginsRelayCommandInstruction(String host) {
    return 'DSH Remote hanya mendukung mengaktifkan atau menonaktifkan plugin. Jalankan ini di terminal pada $host:';
  }

  @override
  String get pluginsPermissionLocalThirdParty =>
      'Plugin berjalan dengan izin DSH: plugin dapat membaca dan menulis file, menjalankan perintah, serta membaca kunci API dan penyimpanan ponsel yang telah Anda izinkan. Plugin tidak dibatasi oleh sandbox ruang kerja. Disediakan oleh pihak ketiga dan tidak ditinjau oleh DSH.';

  @override
  String get pluginsPermissionLocalTrusted =>
      'Plugin berjalan dengan izin DSH: plugin dapat membaca dan menulis file, menjalankan perintah, serta membaca kunci API dan penyimpanan ponsel yang telah Anda izinkan. Plugin tidak dibatasi oleh sandbox ruang kerja. Pasang hanya plugin yang Anda percayai.';

  @override
  String get pluginsPermissionRemoteThirdParty =>
      'Plugin berjalan dengan izin DSH: plugin dapat membaca dan menulis file, menjalankan perintah, serta membaca kunci API. Plugin tidak dibatasi oleh sandbox ruang kerja. Disediakan oleh pihak ketiga dan tidak ditinjau oleh DSH.';

  @override
  String get pluginsPermissionRemoteTrusted =>
      'Plugin berjalan dengan izin DSH: plugin dapat membaca dan menulis file, menjalankan perintah, serta membaca kunci API. Plugin tidak dibatasi oleh sandbox ruang kerja. Pasang hanya plugin yang Anda percayai.';

  @override
  String pluginsSelectedQrCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipilih',
      one: '1 item dipilih',
    );
    return '$_temp0 · Kode QR tersedia';
  }

  @override
  String pluginsSelectedFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipilih',
      one: '1 item dipilih',
    );
    return '$_temp0 · Bagikan sebagai file';
  }

  @override
  String get pluginsListSeparator => ', ';

  @override
  String pluginsActionFailure(String action, String reason) {
    return '$action: $reason';
  }

  @override
  String pluginsInventorySemantics(String title, String status) {
    return '$title, $status';
  }

  @override
  String pluginsSettingsChanges(String shown, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    return '$shown dan lainnya · $_temp0';
  }

  @override
  String get pluginsLoadStatus => 'Status pemuatan';

  @override
  String get pluginsLoadPartial => 'Aktif sebagian';

  @override
  String get pluginsLoadFailed => 'Gagal memuat';

  @override
  String get pluginsLoadNotReady => 'Belum siap';

  @override
  String get pluginsLoadMetadata => 'Diagnostik metadata';

  @override
  String pluginsLoadRunningCount(int running, int total) {
    return '$running dari $total komponen berjalan';
  }

  @override
  String get pluginsLoadUnreported => 'Belum dilaporkan';

  @override
  String get pluginsLoadNoRuntimeDetail =>
      'Host tidak mengembalikan detail kesalahan runtime. Periksa log engine-nya.';

  @override
  String get pluginsLoadRemoteLogs => 'Periksa log engine di host ini.';

  @override
  String get plugslotsSurfaceComposerTools => 'Alat panel tambah';

  @override
  String get plugslotsSurfaceSessionActions => 'Tindakan obrolan';

  @override
  String get plugslotsSurfaceTurnNote => 'Catatan putaran';

  @override
  String get plugslotsSurfaceComposerActions => 'Tombol penyusun';

  @override
  String get plugslotsSurfaceMessageActions => 'Menu pesan';

  @override
  String get plugslotsSurfaceComposerStrip => 'Baris status';

  @override
  String get plugslotsSurfacePanel => 'Panel';

  @override
  String get plugslotsNativeUi => 'UI asli';

  @override
  String plugslotsIssueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count masalah',
      one: '1 masalah',
    );
    return '$_temp0';
  }

  @override
  String get plugslotsAllGood => 'Tidak ada masalah';

  @override
  String plugslotsViewSize(String size) {
    return 'Lihat $size';
  }

  @override
  String plugslotsInvokeMs(int ms) {
    return '$ms ms';
  }

  @override
  String get plugslotsLastView => 'Tampilan terakhir';

  @override
  String get plugslotsLastInvoke => 'Respons terakhir';

  @override
  String get plugslotsProblems => 'Masalah';

  @override
  String get plugslotsNoProblems => 'Tidak ada masalah';

  @override
  String plugslotsWantsDraft(String plugin) {
    return '$plugin ingin membaca draf Anda';
  }

  @override
  String plugslotsWantsClipboard(String plugin) {
    return '$plugin ingin membaca papan klip Anda';
  }

  @override
  String plugslotsWantsBoth(String plugin) {
    return '$plugin ingin membaca draf dan papan klip Anda';
  }

  @override
  String get plugslotsWantsWhen => 'Hanya saat Anda mengetuknya';

  @override
  String get plugslotsAllow => 'Izinkan';

  @override
  String plugslotsNoResponse(String plugin) {
    return '$plugin tidak merespons';
  }

  @override
  String plugslotsFailed(String plugin) {
    return '$plugin mengalami masalah';
  }

  @override
  String get plugslotsNeedsChat => 'Buka obrolan terlebih dahulu';

  @override
  String plugslotsFromPlugin(String plugin) {
    return 'Dari $plugin';
  }

  @override
  String get plugslotsPanelOffline => 'Tidak dapat menjangkau plugin';

  @override
  String plugslotsIssueTooMany(int max) {
    return 'Maksimal $max; sisanya disembunyikan';
  }

  @override
  String plugslotsIssueTrimmed(int max) {
    return 'Lebih dari $max karakter; dipotong';
  }

  @override
  String plugslotsIssueNeedsApp(String version) {
    return 'Memerlukan DSH Go $version atau lebih baru';
  }

  @override
  String get plugslotsIssueNewerProtocol =>
      'Memerlukan aplikasi yang lebih baru';

  @override
  String get plugslotsIssueUnknownIcon =>
      'Ikon tidak dikenal; menggunakan bawaan';

  @override
  String plugslotsIssueUnknownEffect(String name) {
    return 'Efek tidak didukung \"$name\"';
  }

  @override
  String get plugslotsIssueLate =>
      'Kembali lebih dari 3 dtk setelah ketukan; diabaikan';

  @override
  String get plugslotsIssueHttps => 'Hanya tautan https';

  @override
  String plugslotsIssueUnknownPage(String page) {
    return 'Tidak ada halaman bernama \"$page\"';
  }

  @override
  String get plugslotsIssueThrottled => 'Notifikasi terlalu sering; dilewati';

  @override
  String plugslotsIssueInvoke(String message) {
    return 'Panggilan gagal: $message';
  }

  @override
  String plugslotsIssueStream(String message) {
    return 'Data gagal: $message';
  }

  @override
  String get plugslotsIssueMissing => 'Kolom wajib belum diisi';

  @override
  String get plugslotsIssueDuplicate => 'ID duplikat; dilewati';

  @override
  String get plugslotsIssueNoPlacement =>
      'Tidak ada tempat untuk menampilkannya';

  @override
  String plugslotsWantsMessage(String plugin) {
    return '$plugin ingin membaca balasan ini';
  }

  @override
  String get plugslotsCodeInvalidManifest =>
      'Deklarasi tidak valid; bagian asli dinonaktifkan';

  @override
  String get plugslotsCodeInvalidField => 'Format salah; dilewati';

  @override
  String get plugslotsCodeUnknownField => 'Kolom tidak dikenal; diabaikan';

  @override
  String get plugslotsCodeUnknownSurface => 'Belum didukung di sini; diabaikan';

  @override
  String get plugslotsCodeTooMany =>
      'Terlalu banyak; yang berlebih disembunyikan';

  @override
  String get plugslotsCodeTooLong => 'Terlalu panjang; dipotong';

  @override
  String get plugslotsCodeNoHandler =>
      'Belum ditangani oleh plugin; disembunyikan';

  @override
  String get plugslotsCodeUndeclared =>
      'Terdaftar tetapi tidak dideklarasikan; diabaikan';

  @override
  String get plugslotsCodeViewFile => 'Tidak dapat membaca file tampilan';

  @override
  String get plugslotsCodeBadEffect => 'Tindakan salah format; dilewati';

  @override
  String plugslotsCodeViolation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali',
      one: 'sekali',
    );
    return 'Gagal $_temp0';
  }

  @override
  String get plugslotsCodeDegraded =>
      'Terlalu banyak kesalahan; dinonaktifkan sampai mulai berikutnya';

  @override
  String get plugslotsCodeTimeout => 'Plugin tidak menjawab tepat waktu';

  @override
  String get plugslotsCodeRateLimited => 'Terlalu cepat mengetuk';

  @override
  String get plugslotsCodeNotFound =>
      'Plugin dinonaktifkan atau tidak ditemukan';

  @override
  String get plugslotsCodePluginError => 'Plugin mengalami kesalahan';

  @override
  String get plugslotsCodeInvalidView => 'Tampilan tidak valid';

  @override
  String get plugslotsCodeLimit => 'Terlalu banyak langganan';

  @override
  String get plugslotsCodeOther => 'Masalah lain';

  @override
  String get plugslotsCodeUnknownEffect => 'Tindakan tidak didukung; dilewati';

  @override
  String get plugslotsNotDone => 'Belum selesai';

  @override
  String get plugslotsWorking => 'Sedang berjalan';

  @override
  String get plugslotsTapToCancel => 'Ketuk untuk membatalkan';

  @override
  String get plugslotsCodeTooManyPending => 'Dua masih berjalan';

  @override
  String get plugslotsCodeNoStream => 'Koneksi terputus';

  @override
  String plugslotsVoiceAsk(String plugin) {
    return 'Izinkan $plugin mendengar Anda berbicara?';
  }

  @override
  String get plugslotsVoiceWhen =>
      'Pembacaan berhenti saat Anda mulai berbicara. Suara Anda diperiksa di ponsel ini, tidak pernah disimpan atau dikirim';

  @override
  String get plugslotsVoiceDeny => 'Jangan izinkan';

  @override
  String get plugslotsVoiceSwitch => 'Dengar Anda berbicara';

  @override
  String get plugslotsPickerUnavailable =>
      'Pemilihan file tidak tersedia di perangkat ini';

  @override
  String get plugslotsPickerBusy =>
      'Selesaikan pemilihan file saat ini terlebih dahulu';

  @override
  String plugslotsPickerLimit(int count) {
    return 'Maksimal $count file, masing-masing 8 MiB dan total 16 MiB';
  }

  @override
  String get plugslotsPickerFailed =>
      'Tidak dapat membagikan file ke plugin ini. Coba lagi';

  @override
  String get plugslotsWebPlacesTitle => 'Di DSH Web';

  @override
  String get plugslotsPlaceBesideComposer => 'Di samping penyusun';

  @override
  String get plugslotsPlaceHeader => 'Header percakapan';

  @override
  String get plugslotsPlaceMessages => 'Di dalam pesan';

  @override
  String get plugslotsPlaceOverlay => 'Lapisan mengambang';

  @override
  String get plugslotsPlaceSidebar => 'Bilah samping';

  @override
  String get plugslotsPlaceRightbar => 'Bilah samping kanan';

  @override
  String get plugslotsPlaceFiles => 'Pratinjau file';

  @override
  String get plugslotsPlaceSettings => 'Pengaturan';

  @override
  String get plugslotsPlacePlugins => 'Halaman plugin';

  @override
  String get plugslotsPlaceNewChat => 'Percakapan baru';

  @override
  String get plugslotsPlaceElsewhere => 'Di tempat lain';

  @override
  String get plugslotsPlaceUnknown => 'Antarmuka web-nya';

  @override
  String get plugslotsChatEntry => 'Plugin';

  @override
  String plugslotsChatWebFrom(String names) {
    return 'Plugin web · $names';
  }

  @override
  String get plugViewInvalid => 'Tampilan plugin mengalami kesalahan';

  @override
  String get plugViewEmpty => 'Belum ada data';

  @override
  String get plugViewImageUnavailable => 'Gambar tidak dapat ditampilkan';

  @override
  String get plugViewUnavailableList => 'Daftar tidak dapat ditampilkan';

  @override
  String get plugViewUnavailableKeyValue => 'Detail tidak dapat ditampilkan';

  @override
  String get plugViewUnavailableProgress => 'Progres tidak dapat ditampilkan';

  @override
  String get plugViewUnavailableTable => 'Tabel tidak dapat ditampilkan';

  @override
  String get plugViewUnavailableActions => 'Tombol tidak dapat ditampilkan';

  @override
  String plugViewFrom(String name) {
    return 'Dari $name';
  }

  @override
  String plugViewUnknownTone(String value) {
    return 'Nada $value tidak dikenal, diabaikan; tersedia: good, warn, bad, info, muted';
  }

  @override
  String plugViewBadActionId(String value) {
    return 'ID aksi $value tidak valid; elemen ini tidak dapat diketuk';
  }

  @override
  String plugViewBadAction(String shape) {
    return 'Aksi harus berupa string id atau $shape; diabaikan';
  }

  @override
  String plugViewArgsLimit(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit byte',
      one: '1 byte',
    );
    return 'Argumen aksi melebihi $_temp0; diabaikan';
  }

  @override
  String plugViewUnknownIcon(String value) {
    return 'Ikon $value tidak dikenal; digambar dengan ikon default';
  }

  @override
  String plugViewExpectedItems(String shape) {
    return 'Diharapkan larik $shape';
  }

  @override
  String plugViewSkippedItem(String shape) {
    return 'Diharapkan $shape; item dilewati';
  }

  @override
  String get plugViewBadMax =>
      'max harus berupa angka lebih dari 0; memakai 100';

  @override
  String plugViewColumnLimit(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first kolom',
      one: '1 kolom',
    );
    return '$_temp0, melebihi batas $second';
  }

  @override
  String plugViewFirstColumns(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit kolom',
      one: '1 kolom',
    );
    return 'Hanya menampilkan $_temp0 pertama';
  }

  @override
  String plugViewFirstRows(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit baris',
      one: '1 baris',
    );
    return 'Hanya menampilkan $_temp0 pertama';
  }

  @override
  String get plugViewOnePrimary =>
      'Sebuah tampilan paling banyak memiliki satu tombol utama; tombol ini digambar biasa';

  @override
  String get plugViewBadImageSource =>
      'Gambar memakai aset plugin (asset:<path>, png, jpg, webp, atau gif) atau URL data:image/…';

  @override
  String get plugViewBadAspect =>
      'aspect harus berupa angka dari 0.25 sampai 4; diabaikan';

  @override
  String plugViewImageTooLarge(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit byte',
      one: '1 byte',
    );
    return 'data: gambar melebihi $_temp0';
  }

  @override
  String get plugViewImageDecode =>
      'Gambar tidak dapat didekode (hanya PNG, JPEG, WebP, atau GIF)';

  @override
  String get plugViewImagePixels =>
      'Gambar melebihi batas ukuran: 4096 per sisi, 4 juta piksel secara total';

  @override
  String plugViewTooDeep(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit tingkat',
      one: '1 tingkat',
    );
    return 'JSON bertingkat lebih dari $_temp0';
  }

  @override
  String get plugViewV2Content => 'Konten plugin';

  @override
  String plugViewVersionFallback(String version) {
    return 'Versi tampilan $version tidak didukung; memakai tampilan yang kompatibel';
  }

  @override
  String plugViewStyleInvalid(String values) {
    return 'Gaya tidak valid; diharapkan $values';
  }

  @override
  String get plugViewStyleReserved =>
      'Tampilan ini dikhususkan untuk aplikasi; diabaikan';

  @override
  String get plugViewStyleContainerOnly =>
      'Gaya ini hanya tersedia pada stack dan row';

  @override
  String get plugViewStyleTextOnly =>
      'Gaya ini hanya tersedia pada text, metric, dan callout';

  @override
  String plugViewContrastAdjusted(
    String mode,
    String before,
    String after,
    String minimum,
  ) {
    return '$mode: $before disesuaikan menjadi $after, kontras minimal $minimum:1';
  }

  @override
  String get plugViewRichLimit => 'Teks kaya melebihi batas; dipotong';

  @override
  String plugViewBadTrend(int max) {
    return 'trend memerlukan 2–$max angka (null diperbolehkan); diabaikan';
  }

  @override
  String plugViewGalleryPicture(int index) {
    return 'Gambar $index';
  }

  @override
  String get pullRequestRowTitle => 'PR';

  @override
  String get pullRequestDraft => 'Draf';

  @override
  String get pullRequestMerged => 'Digabung';

  @override
  String get pullRequestClosed => 'Ditutup';

  @override
  String get pullRequestOpen => 'Terbuka';

  @override
  String pullRequestChecksShort(int passed, int total) {
    return 'CI $passed/$total';
  }

  @override
  String get pullRequestConflicts => 'Konflik';

  @override
  String get pullRequestChangesRequested => 'Diminta perubahan';

  @override
  String get pullRequestApproved => 'Disetujui';

  @override
  String get pullRequestReviewRequired => 'Perlu tinjauan';

  @override
  String get pullRequestSignInValue => 'Masuk untuk melihat';

  @override
  String get pullRequestNoAccessValue => 'Tidak ada akses';

  @override
  String get pullRequestRateLimitedValue => 'Batas laju GitHub';

  @override
  String get pullRequestCiFailing => 'Sebagian pemeriksaan gagal';

  @override
  String get pullRequestCiRunning => 'Pemeriksaan berjalan';

  @override
  String get pullRequestCiPassing => 'Semua pemeriksaan lolos';

  @override
  String get pullRequestCiCancelled => 'Sebuah pemeriksaan dibatalkan';

  @override
  String get pullRequestChecks => 'Pemeriksaan';

  @override
  String pullRequestChecksFailed(int count) {
    return '$count gagal';
  }

  @override
  String pullRequestChecksRunning(int count) {
    return '$count berjalan';
  }

  @override
  String pullRequestChecksPassed(int count) {
    return '$count lolos';
  }

  @override
  String pullRequestChecksCancelled(int count) {
    return '$count dibatalkan';
  }

  @override
  String pullRequestChecksSkipped(int count) {
    return '$count dilewati';
  }

  @override
  String get pullRequestChecksNone => 'Tidak ada pemeriksaan pada commit ini';

  @override
  String get pullRequestChecksTruncated => 'Hanya 100 pertama yang ditampilkan';

  @override
  String pullRequestChecksShowRest(int count) {
    return '$count lainnya';
  }

  @override
  String get pullRequestChecksHideRest => 'Tampilkan lebih sedikit';

  @override
  String get pullRequestReview => 'Tinjauan';

  @override
  String get pullRequestReviewNone => 'Belum ada tinjauan';

  @override
  String get pullRequestReviewWaiting => 'Menunggu tinjauan';

  @override
  String get pullRequestMerge => 'Gabung';

  @override
  String get pullRequestMergeReady => 'Siap digabung';

  @override
  String get pullRequestMergeConflicts => 'Ada konflik yang perlu diselesaikan';

  @override
  String get pullRequestMergeBlocked => 'Diblokir oleh perlindungan cabang';

  @override
  String pullRequestMergeBehind(String base) {
    return 'Tertinggal dari $base';
  }

  @override
  String get pullRequestMergeUnknown => 'GitHub masih memeriksa';

  @override
  String get pullRequestOpenOnGitHub => 'Buka di GitHub';

  @override
  String get pullRequestOpenFailed => 'Gagal membuka browser';

  @override
  String get pullRequestRefresh => 'Muat ulang';

  @override
  String get pullRequestStale =>
      'Tidak dapat menjangkau GitHub saat ini. Ini yang terakhir dilaporkan.';

  @override
  String pullRequestRateLimited(String time) {
    return 'Tanpa masuk, GitHub mengizinkan 60 permintaan per jam per jaringan; lebih banyak lagi pada $time. Setelah masuk, batasnya 5000 per jam.';
  }

  @override
  String pullRequestSignInNeeded(String repo) {
    return '$repo mungkin privat. Masuk ke GitHub untuk melihat pull request dan pemeriksaannya.';
  }

  @override
  String pullRequestNoAccess(String login, String repo) {
    return 'Akun GitHub @$login tidak dapat melihat $repo. Organisasi mungkin perlu menyetujui aplikasi ini di GitHub dulu, atau gunakan akun yang punya akses.';
  }

  @override
  String get pullRequestSignIn => 'Masuk ke GitHub';

  @override
  String get pullRequestSwitchAccount => 'Gunakan akun lain';

  @override
  String pullRequestSignedIn(String login) {
    return 'Diperiksa sebagai @$login di GitHub';
  }

  @override
  String get pullRequestAnonymous =>
      'Tidak masuk ke GitHub: hanya repositori publik, dan GitHub mengizinkan 60 permintaan per jam per jaringan';

  @override
  String get pullRequestSignOut => 'Keluar';

  @override
  String get pullRequestSignInTitle => 'Masuk ke GitHub untuk PR';

  @override
  String get pullRequestSignInLead =>
      'Setelah masuk, pull request dan CI repositori privat ikut terlihat. Cakupan repo GitHub juga memberi izin tulis; aplikasi hanya memakainya untuk membaca pull request, pemeriksaan, dan tinjauan. Token tersimpan di perangkat ini dan hanya dikirim ke api.github.com. Kamu bisa mencabutnya kapan saja di Settings › Applications di GitHub.';

  @override
  String get readListUpdating => 'Memperbarui · hasil sebelumnya';

  @override
  String get readListOffline => 'Luring · hasil sebelumnya';

  @override
  String get readListFailed => 'Tidak diperbarui · hasil sebelumnya';

  @override
  String get remoteDshMode => 'Manajemen instansi';

  @override
  String get remoteManaged => 'Dikelola';

  @override
  String get remoteAttachOnly => 'Hanya tersambung';

  @override
  String get remoteManagedHelp =>
      'Mulai atau pakai ulang DSH yang dikelola aplikasi. Instansi yang masih hidup tetapi tidak bisa dipakai ulang tidak akan diganti otomatis.';

  @override
  String get remoteAttachOnlyHelp =>
      'Hanya teruskan ke port tetap 127.0.0.1 di host jarak jauh. Tidak pernah memulai, menghentikan, atau memulai ulang DSH.';

  @override
  String get remoteDshPort => 'Port DSH jarak jauh';

  @override
  String get remoteDshToken => 'Token peluncuran DSH';

  @override
  String get remoteDshTokenHelp =>
      'Masukkan token dari URL peluncuran instansi yang sudah ada. Token disimpan di penyimpanan aman ponsel ini.';

  @override
  String get remoteAttachWorkingDirectoryHelp =>
      'Instansi yang sudah ada tidak diperiksa direktori rumahnya. Gunakan path absolut di host, atau kosongkan untuk memakai bawaan DSH.';

  @override
  String get remoteSshCompression => 'Kompresi SSH';

  @override
  String get remoteSshCompressionHelp =>
      'Aktif secara bawaan. Kompresi dinegosiasi setelah autentikasi; gunakan transmisi tanpa kompresi jika tidak didukung.';

  @override
  String get remoteRestartManaged => 'Mulai ulang DSH yang dikelola';

  @override
  String get remoteRestartManagedWarning =>
      'Ini menghentikan DSH jarak jauh yang tercatat di aplikasi lalu memulainya lagi. Klien lain dan obrolan yang sedang berjalan bisa terputus. Lanjutkan hanya setelah memastikan tidak ada yang menggunakannya. Uji koneksi biasa tidak melakukan ini.';

  @override
  String get remoteErrSharedInstance =>
      'DSH jarak jauh yang dikelola masih berjalan, tetapi perintah mulai atau log peluncurannya berbeda. Untuk melindungi pemakaian bersama, instansi tidak dimulai ulang. Periksa pengaturan, gunakan Hanya tersambung, atau pilih Mulai ulang DSH yang dikelola di Edit host.';

  @override
  String get remoteErrAttachSettings =>
      'Masukkan port DSH jarak jauh dan token peluncuran yang valid';

  @override
  String get remoteDshAttached => 'Terhubung ke DSH yang sudah ada';

  @override
  String get remoteConnectionSettings => 'Pengaturan koneksi';

  @override
  String get remoteAutoConnectOnStartup => 'Hubungkan ke host terakhir';

  @override
  String get remoteAutoConnectOnStartupHint =>
      'Saat nonaktif, mulai dari ponsel ini';

  @override
  String get remoteStepConnect => 'Hubungkan ke server';

  @override
  String get remoteStepVerifyHostKey => 'Verifikasi sidik jari host';

  @override
  String get remoteStepStartDsh => 'Mulai DSH';

  @override
  String get remoteStepTunnel => 'Buat terowongan';

  @override
  String get remoteConnecting => 'Menghubungkan';

  @override
  String get remoteConnected => 'Terhubung';

  @override
  String get remoteReconnecting => 'Menghubungkan kembali';

  @override
  String remoteReconnectAttempt(int count) {
    return 'Menghubungkan kembali · Percobaan $count';
  }

  @override
  String get remoteErrInvalidServer => 'Alamat server tidak valid';

  @override
  String get remoteErrEmailPassword => 'Email atau kata sandi salah';

  @override
  String get remoteErrHostNotInAccount => 'Host ini tidak ada di akunmu';

  @override
  String get remoteHostFallback => 'Host ini';

  @override
  String get remoteErrHostOffline => 'Host sedang luring';

  @override
  String remoteErrHostRemoved(String name) {
    return '$name sudah tidak ada di akun DSH Remote-mu';
  }

  @override
  String get remoteErrRelaySignInExpired => 'Masa masuk DSH Remote habis';

  @override
  String get remoteErrIdentityKeyChanged => 'Kunci identitas host berubah';

  @override
  String get remoteErrIdentityUnconfirmed =>
      'Sidik jari identitas host belum dikonfirmasi';

  @override
  String get remoteErrConnectionReplaced => 'Koneksi jarak jauh digantikan';

  @override
  String get remoteErrHostRejected => 'Host menolak koneksi';

  @override
  String get remoteErrHostNotOwned => 'Host tidak ada di akun DSH Remote-mu';

  @override
  String get remoteErrUpdateNeeded =>
      'Versi tidak cocok. Perbarui DSH Go dan plugin remote di host';

  @override
  String get remoteErrVersionIncompatible =>
      'Perbarui DSH atau plugin remote di host';

  @override
  String get remoteErrSignInTimeout => 'Waktu masuk habis';

  @override
  String get remoteSignInCancelled => 'Masuk dibatalkan';

  @override
  String get remoteErrBrowserSignInUnsupported =>
      'Server tidak mendukung masuk lewat browser';

  @override
  String get remoteErrTooManyRequests => 'Terlalu banyak permintaan';

  @override
  String get remoteErrHostUnreachable =>
      'Tidak dapat menjangkau host jarak jauh';

  @override
  String get remoteErrRemoteConnection => 'Gagal terhubung jarak jauh';

  @override
  String get remoteOnline => 'Daring';

  @override
  String get remoteOffline => 'Luring';

  @override
  String get remoteUnavailable => 'Tidak tersedia';

  @override
  String get remoteErrHostNotFound => 'Host tidak ditemukan';

  @override
  String get remoteConnectionStopped => 'Koneksi jarak jauh dihentikan';

  @override
  String remoteBootstrapReusePort(int port) {
    return 'Memakai DSH yang sudah berjalan (port $port)';
  }

  @override
  String get remoteBootstrapStarting => 'Memulai DSH jarak jauh…';

  @override
  String remoteErrCommandNotFound(String command) {
    return '“$command” tidak ditemukan di host';
  }

  @override
  String get remoteErrDshMissing =>
      'dsh tidak terpasang di host. Pasang lalu coba lagi, atau masukkan path lengkapnya sebagai perintah mulai.';

  @override
  String get remoteStartCommandExample =>
      'Contoh perintah mulai: ~/.nvm/versions/node/v22.0.0/bin/dsh web';

  @override
  String get remoteErrDshStartTimeout => 'DSH jarak jauh terlalu lama mulai';

  @override
  String get remoteErrDshExited =>
      'DSH jarak jauh keluar tepat setelah dimulai';

  @override
  String get remoteErrDshStart => 'Gagal memulai DSH jarak jauh';

  @override
  String remoteExitCode(int code) {
    return 'Kode keluar $code';
  }

  @override
  String get remoteErrNoShell =>
      'Host tidak punya sh. Hanya Linux dan macOS yang didukung.';

  @override
  String get remoteErrFingerprintChanged =>
      'Sidik jari host berubah. Koneksi diputus.';

  @override
  String get remoteErrFingerprintUnconfirmed =>
      'Sidik jari host belum dikonfirmasi';

  @override
  String get remoteHostTrustCancelled => 'Kepercayaan host dibatalkan';

  @override
  String get remoteCheckingDsh => 'Memeriksa DSH jarak jauh…';

  @override
  String get remoteErrDshPort => 'Port DSH jarak jauh tidak dapat dijangkau';

  @override
  String get remoteDshReused => 'Memakai DSH yang sudah berjalan di host';

  @override
  String get remoteDshStarted => 'DSH telah dimulai di host';

  @override
  String get remoteErrDshTokenRejected =>
      'DSH jarak jauh menolak token; instansi tidak dimulai ulang. Periksa token, atau mulai ulang instansi yang dikelola lewat Edit host.';

  @override
  String get remoteErrDshSignIn => 'Gagal masuk ke DSH jarak jauh';

  @override
  String get remoteErrDshTunnel => 'Gagal terhubung ke DSH lewat terowongan';

  @override
  String get remoteErrDshSignInExpired => 'Masa masuk DSH jarak jauh habis';

  @override
  String get remoteErrDshStopped => 'DSH jarak jauh berhenti berjalan';

  @override
  String get remoteErrSshDisconnected => 'SSH terputus';

  @override
  String get remoteErrSshUnresponsive => 'SSH tidak merespons';

  @override
  String remoteRetryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sudah mencoba ulang $count kali',
      one: 'Sudah mencoba ulang sekali',
    );
    return '$_temp0';
  }

  @override
  String get remoteErrSshNetworkChanged =>
      'SSH terputus setelah jaringan berubah';

  @override
  String get remoteErrReadFingerprint => 'Gagal membaca sidik jari host';

  @override
  String get remoteErrNoFingerprint =>
      'Server tidak memberikan sidik jari host';

  @override
  String get remoteErrPasswordMissing => 'Masukkan kata sandi';

  @override
  String remoteErrAddressUnresponsive(String host, int port) {
    return '$host:$port tidak merespons';
  }

  @override
  String get remoteErrPrivateKeyMissing => 'Masukkan kunci privat';

  @override
  String get remoteErrKeyNeedsPassword =>
      'Kunci privat ini memerlukan frasa sandi';

  @override
  String get remoteErrKeyPassword => 'Frasa sandi kunci privat salah';

  @override
  String get remoteErrKeyUnreadable => 'Kunci privat tidak dapat dibaca';

  @override
  String remotePrivateKeyFormats(String error) {
    return 'Mendukung kunci privat Ed25519, RSA, dan ECDSA dalam format OpenSSH dan PEM.\n$error';
  }

  @override
  String remoteErrAddressRejected(String address) {
    return '$address menolak koneksi';
  }

  @override
  String remoteErrSshHostNotFound(String host) {
    return 'Host $host tidak ditemukan';
  }

  @override
  String remoteErrSshAddressUnresponsive(String address) {
    return '$address tidak merespons';
  }

  @override
  String get remoteErrUsernamePassword => 'Nama pengguna atau kata sandi salah';

  @override
  String get remoteErrPrivateKeyRejected =>
      'Server tidak menerima kunci privat ini';

  @override
  String remoteAuthorizedKeysHelp(String username, String error) {
    return 'Pastikan kunci publik ada di ~/.ssh/authorized_keys milik $username.\n$error';
  }

  @override
  String get remoteErrFingerprintUntrusted => 'Sidik jari host tidak dipercaya';

  @override
  String get remoteErrSshHandshakeTimeout => 'Jabat tangan SSH waktu habis';

  @override
  String get remoteErrSshInterrupted => 'Koneksi SSH terputus';

  @override
  String get remoteErrSshConnection => 'Gagal terhubung lewat SSH';

  @override
  String get remoteErrCommandTimeout => 'Perintah jarak jauh waktu habis';

  @override
  String get remoteHostedErrNetwork =>
      'Tidak dapat menjangkau layanan berbagi. Periksa koneksi lalu coba lagi.';

  @override
  String get remoteHostedErrTooLarge =>
      'Obrolan terlalu besar untuk membuat tautan';

  @override
  String get remoteHostedErrRateLimited =>
      'Terlalu sering berbagi. Coba lagi nanti.';

  @override
  String get remoteHostedErrCreate => 'Gagal membuat tautan';

  @override
  String get remoteHostedErrUnavailable =>
      'Layanan berbagi tidak tersedia. Coba lagi nanti.';

  @override
  String get remoteHostedErrGone => 'Tautan kedaluwarsa atau dihapus';

  @override
  String get remoteHostedErrForbidden =>
      'Kamu tidak punya izin menghapus tautan ini';

  @override
  String get remoteHostedErrBroken => 'Tautan tidak lengkap atau rusak';

  @override
  String get remoteChat => 'Obrolan';

  @override
  String get remoteHostedTtlWeek => '7 hari';

  @override
  String get remoteHostedTtlMonth => '30 hari';

  @override
  String get remoteHostedTtlForever => 'Selamanya';

  @override
  String get remoteForumSignIn => 'Masuk ke Forum';

  @override
  String get remoteForumSignInBenefits => 'Posting, balas, dan suka';

  @override
  String get remoteForumFinishSignIn => 'Selesaikan masuk di browsermu';

  @override
  String get remoteReopenBrowser => 'Buka lagi browser';

  @override
  String get remoteForumSettings => 'Pengaturan Forum';

  @override
  String get remoteForumAccount => 'Akun Forum';

  @override
  String get remoteForumTopic => 'Topik';

  @override
  String get remoteForumLikesReceived => 'Suka diterima';

  @override
  String get remoteForumDaysVisited => 'Hari dikunjungi';

  @override
  String get remoteForumNotifications => 'Notifikasi';

  @override
  String remoteForumUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count belum dibaca',
      one: '1 belum dibaca',
    );
    return '$_temp0';
  }

  @override
  String get remoteForumErrAddress => 'Alamat tidak valid';

  @override
  String get remoteForumAddress => 'Alamat Forum';

  @override
  String remoteForumDefaultAddress(String host) {
    return 'Bawaan: $host';
  }

  @override
  String get remoteRestoreDefault => 'Pulihkan bawaan';

  @override
  String get remoteForumUploadingImage => 'Mengunggah gambar…';

  @override
  String get remoteForumErrUploadImage => 'Gagal mengunggah gambar';

  @override
  String get remoteForumTitleRequired => 'Tulis judul dulu';

  @override
  String get remoteForumCategoryRequired => 'Pilih kategori';

  @override
  String get remoteForumBodyRequired => 'Tulis sesuatu sebelum mengirim';

  @override
  String remoteForumReplyCaption(String username, String title) {
    return 'Balas @$username · $title';
  }

  @override
  String get remoteForumNewTopic => 'Topik baru';

  @override
  String get remoteForumTitle => 'Judul';

  @override
  String get remoteForumComposerHint => 'Tulis sesuatu. Markdown didukung.';

  @override
  String get remoteForumPublish => 'Terbitkan';

  @override
  String get remoteForumImage => 'Gambar';

  @override
  String get remoteForumAttachShareCode => 'Lampirkan kode berbagi';

  @override
  String get remoteForumPendingApproval =>
      'Terkirim. Terlihat setelah disetujui.';

  @override
  String get remoteForumLatest => 'Terbaru';

  @override
  String get remoteForumTop => 'Teratas';

  @override
  String get remoteForumErrOpen => 'Gagal membuka Forum';

  @override
  String get remoteForumNoTopics => 'Belum ada topik';

  @override
  String get remoteForumPost => 'Posting';

  @override
  String get remoteForum => 'Forum';

  @override
  String remoteForumNotificationsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifikasi, $count belum dibaca',
      one: 'Notifikasi, 1 belum dibaca',
    );
    return '$_temp0';
  }

  @override
  String get remoteForumSearch => 'Cari';

  @override
  String get remoteForumSearchHint => 'Cari topik dan postingan';

  @override
  String get remoteForumSignedIn => 'Sudah masuk ke Forum';

  @override
  String get remoteForumSignInForNotifications =>
      'Masuk untuk melihat notifikasi';

  @override
  String get remoteForumErrNotifications => 'Gagal memuat notifikasi';

  @override
  String get remoteForumNoNotifications => 'Belum ada notifikasi';

  @override
  String get remoteForumMarkAllRead => 'Tandai semua dibaca';

  @override
  String get remoteForumSomeone => 'Seseorang';

  @override
  String remoteForumNotificationMention(String who) {
    return '$who menyebutmu';
  }

  @override
  String remoteForumNotificationGroupMention(String who) {
    return '$who menyebut grupmu';
  }

  @override
  String remoteForumNotificationReply(String who) {
    return '$who membalasmu';
  }

  @override
  String remoteForumNotificationQuote(String who) {
    return '$who mengutipmu';
  }

  @override
  String remoteForumNotificationEdit(String who) {
    return '$who mengedit postinganmu';
  }

  @override
  String remoteForumNotificationLikes(String who, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$who dan $count orang lainnya menyukai postinganmu',
      one: '$who menyukai postinganmu',
    );
    return '$_temp0';
  }

  @override
  String remoteForumNotificationLike(String who) {
    return '$who menyukai postinganmu';
  }

  @override
  String remoteForumNotificationLikedPosts(String who, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$who menyukai $count postinganmu',
      one: '$who menyukai 1 postinganmu',
    );
    return '$_temp0';
  }

  @override
  String remoteForumNotificationReaction(String who) {
    return '$who bereaksi pada postinganmu';
  }

  @override
  String remoteForumNotificationMessage(String who) {
    return '$who mengirim pesan privat';
  }

  @override
  String remoteForumNotificationMessageInvite(String who) {
    return '$who mengundangmu ke pesan privat';
  }

  @override
  String remoteForumNotificationTopicInvite(String who) {
    return '$who mengundangmu ke topik';
  }

  @override
  String remoteForumNotificationNewReply(String who) {
    return '$who membalas dengan balasan baru';
  }

  @override
  String remoteForumNotificationNewTopic(String who) {
    return '$who membuat topik baru';
  }

  @override
  String remoteForumNotificationLink(String who) {
    return '$who menautkan postinganmu';
  }

  @override
  String remoteForumNotificationBadge(String badge) {
    return 'Mendapat lencana “$badge”';
  }

  @override
  String remoteForumNotificationMoved(String who) {
    return '$who memindahkan postinganmu';
  }

  @override
  String get remoteForumBookmarkReminder => 'Pengingat bookmark';

  @override
  String get remoteForumTopicReminder => 'Pengingat topik';

  @override
  String get remoteForumPostApproved => 'Postinganmu disetujui';

  @override
  String get remoteForumAdminProblems =>
      'Forum punya masalah yang perlu diselesaikan';

  @override
  String get remoteForumNewNotification => 'Notifikasi baru';

  @override
  String get remoteForumUnread => 'Belum dibaca';

  @override
  String get remoteForumErrShareCode => 'Gagal membuka kode berbagi';

  @override
  String get remoteForumPoll => 'Jajak pendapat';

  @override
  String get remoteForumVideo => 'Video';

  @override
  String get remoteForumEmbed => 'Konten tersemat';

  @override
  String get remoteForumVoteOnWeb => 'Pilih di Web';

  @override
  String get remoteForumErrSearch => 'Gagal mencari';

  @override
  String remoteForumNoSearchResults(String term) {
    return 'Tidak ada hasil untuk “$term”';
  }

  @override
  String get remoteForumBookmarkRemoved => 'Bookmark dihapus';

  @override
  String get remoteForumBookmarkAdded => 'Ditandai bookmark';

  @override
  String get remoteLinkCopied => 'Tautan tersalin';

  @override
  String get remoteForumErrTopic => 'Gagal membuka topik ini';

  @override
  String get remoteForumTopicClosed => 'Topik ditutup';

  @override
  String get remoteForumReplyHint => 'Tulis balasan…';

  @override
  String get remoteForumSignInToReply => 'Masuk untuk membalas';

  @override
  String remoteForumReplyTo(String username) {
    return 'Balas @$username';
  }

  @override
  String get remoteForumPostDeleted => 'Postingan dihapus';

  @override
  String get remoteForumPostHidden => 'Postingan disembunyikan';

  @override
  String get remoteForumUnlike => 'Batalkan suka';

  @override
  String get remoteForumLike => 'Suka';

  @override
  String get remoteForumRemoveBookmark => 'Hapus bookmark';

  @override
  String get remoteForumBookmark => 'Bookmark';

  @override
  String get remoteForumActionPinned => 'Topik disematkan';

  @override
  String get remoteForumActionUnpinned => 'Sematannya dilepas';

  @override
  String get remoteForumActionClosed => 'Topik ditutup';

  @override
  String get remoteForumActionReopened => 'Topik dibuka lagi';

  @override
  String get remoteForumActionAutoClosed => 'Topik ditutup otomatis';

  @override
  String get remoteForumActionAutoOpened => 'Topik dibuka otomatis';

  @override
  String get remoteForumActionArchived => 'Topik diarsipkan';

  @override
  String get remoteForumActionUnarchived => 'Arsipnya dilepas';

  @override
  String get remoteForumActionListed => 'Topik dipublikasikan';

  @override
  String get remoteForumActionUnlisted => 'Topik disembunyikan dari daftar';

  @override
  String get remoteForumActionSplit => 'Topik dipecah';

  @override
  String get remoteForumActionBanner => 'Topik dijadikan banner';

  @override
  String get remoteForumActionRemoveBanner => 'Banner dilepas';

  @override
  String get remoteForumActionUpdated => 'Topik diperbarui';

  @override
  String get remoteLoading => 'Memuat';

  @override
  String get remoteForumJustNow => 'Baru saja';

  @override
  String remoteForumMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit lalu',
      one: '1 menit lalu',
    );
    return '$_temp0';
  }

  @override
  String remoteForumHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam lalu',
      one: '1 jam lalu',
    );
    return '$_temp0';
  }

  @override
  String remoteForumDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lalu',
      one: '1 hari lalu',
    );
    return '$_temp0';
  }

  @override
  String remoteForumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count balasan',
      one: '1 balasan',
    );
    return '$_temp0';
  }

  @override
  String remoteForumNewReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count balasan baru',
      one: '1 balasan baru',
    );
    return '$_temp0';
  }

  @override
  String get remoteForumNew => 'Baru';

  @override
  String remoteForumErrorRetry(String error) {
    return '$error · Coba lagi';
  }

  @override
  String get remoteForumNoMore => 'Tidak ada lagi';

  @override
  String get remoteHostKeyTrustTitle => 'Percayai host ini?';

  @override
  String remoteHostKeyFirstConnection(String name, String address) {
    return 'Koneksi pertama ke “$name” ($address). Periksa sidik jari untuk memastikan ini host-mu.';
  }

  @override
  String get remoteHostKeyTrustConnect => 'Percayai dan hubungkan';

  @override
  String get remoteHostKeyChangedTitle => 'Sidik jari identitas berubah';

  @override
  String remoteRelayKeyChangedBody(String name) {
    return 'Kunci identitas “$name” berubah. Lanjutkan hanya jika kamu memasang ulang plugin remote di host ini; bisa jadi ada yang menyamar.';
  }

  @override
  String remoteRelayKeyFirstBody(String name) {
    return 'Koneksi pertama ke “$name”. Sebelum lanjut, periksa apakah sidik jari identitasnya sama dengan yang ditampilkan plugin remote di host.';
  }

  @override
  String get remoteHostKeyChangeWarning =>
      'DSH akan menolak koneksi jika sidik jari berubah.';

  @override
  String get remoteHostKeyTrustAgain => 'Percayai lagi';

  @override
  String get remoteHostKeyReading => 'Membaca sidik jari host…';

  @override
  String remoteHostSwitcherSemantics(String name, String status) {
    return 'Host saat ini: $name, $status. Ganti host';
  }

  @override
  String get remoteSwitchHost => 'Ganti host';

  @override
  String get remoteThisPhoneDsh => 'DSH di ponsel ini';

  @override
  String get remoteRemoteLabel => 'Jarak jauh';

  @override
  String remoteRemotePlatform(String platform) {
    return 'Jarak jauh · $platform';
  }

  @override
  String get remoteRelaySwitchWarning =>
      'DSH Remote hanya terhubung ke satu host pada satu waktu. Mengganti host memutus yang sebelumnya.';

  @override
  String get remoteConnectComputer => 'Hubungkan komputer atau server';

  @override
  String get remoteManageHosts => 'Kelola host jarak jauh';

  @override
  String get remoteConnectionMethods => 'Lewat SSH atau DSH Remote';

  @override
  String get remoteRelayLoginRequired =>
      'Masukkan alamat server, email, dan kata sandi';

  @override
  String get remoteErrSignIn => 'Gagal masuk';

  @override
  String get remoteSelfHostedServer => 'Server mandiri';

  @override
  String get remoteSelfHostedSignInHelp =>
      'Masukkan alamat servermu. Masuk dengan email dan kata sandi, atau gunakan server ini untuk memilih metode masuk lain.';

  @override
  String get remoteUseServer => 'Gunakan server ini';

  @override
  String get remoteServerAddress => 'Alamat server';

  @override
  String get remoteEmail => 'Email';

  @override
  String get remotePassword => 'Kata sandi';

  @override
  String get remoteRestoreServer => 'Pulihkan server bawaan dsh.r2049.cn';

  @override
  String get remoteConsole => 'Konsol jarak jauh';

  @override
  String get remoteHostsIntro =>
      'Terus pakai DSH dari komputer atau server di ponselmu';

  @override
  String get remoteSshHosts => 'Host SSH';

  @override
  String get remoteSshRequirements =>
      'Host perlu mengaktifkan SSH dan memasang DSH';

  @override
  String get remoteAddSshHost => 'Tambah host SSH';

  @override
  String get remoteSshDirect => 'Tanpa server pihak ketiga';

  @override
  String get remoteWebConsole => 'Konsol jarak jauh web';

  @override
  String get remoteWebConsoleProvider => 'dsh.r2049.cn · Halaman pihak ketiga';

  @override
  String remoteActiveHost(String name) {
    return 'Sedang memakai “$name”';
  }

  @override
  String get remoteSwitchToPhone => 'Pakai ponsel ini';

  @override
  String get remoteSignInAgain => 'Masuk lagi';

  @override
  String get remoteHostSettings => 'Pengaturan host';

  @override
  String get remoteReconnect => 'Hubungkan kembali';

  @override
  String get remoteReconnectingEllipsis => 'Menghubungkan kembali…';

  @override
  String remoteReconnectReason(String reason) {
    return 'Menghubungkan kembali · $reason';
  }

  @override
  String get remoteConnectedEncrypted =>
      'Terhubung · Terenkripsi ujung ke ujung';

  @override
  String remoteConnectedVia(String path) {
    return 'Terhubung · $path · Terenkripsi ujung ke ujung';
  }

  @override
  String get remotePathDirect => 'Langsung';

  @override
  String get remotePathTurn => 'TURN';

  @override
  String get remotePathRelay => 'Relay';

  @override
  String remoteConnectedSsh(String address) {
    return 'Terhubung · SSH $address';
  }

  @override
  String get remoteErrRefreshHosts => 'Gagal menyegarkan daftar host';

  @override
  String get remoteSwitchWarning =>
      'Hanya terhubung ke satu host pada satu waktu. Mengganti host memutus yang sebelumnya.';

  @override
  String remoteHostOfflineHint(String name) {
    return '“$name” sedang luring. Buka DSH di komputer itu lalu coba lagi.';
  }

  @override
  String get remoteRefreshHosts => 'Segarkan host';

  @override
  String get remoteSignOut => 'Keluar';

  @override
  String get remoteErrHostsRetry => 'Gagal memuat host · Ketuk untuk coba lagi';

  @override
  String get remoteNoHosts => 'Belum ada host';

  @override
  String get remoteRelaySetupHelp =>
      'Pasang plugin remote di DSH host lalu masuk';

  @override
  String get remoteRelaySignOutTitle => 'Keluar dari DSH Remote?';

  @override
  String get remoteRelaySignOutBody =>
      'Ponsel ini akan dihapus dari akunmu. DSH dan obrolan di host tetap ada. Kamu bisa masuk lagi kapan saja.';

  @override
  String get remoteRelaySignInTitle => 'Masuk ke DSH Remote';

  @override
  String get remoteRelaySignInHelp =>
      'Tanpa pengaturan jaringan. Koneksi terenkripsi ujung ke ujung.';

  @override
  String get remoteBrowserSignIn => 'Masuk di browser';

  @override
  String remoteSignInWithProvider(String provider) {
    return 'Lanjutkan dengan $provider';
  }

  @override
  String get remoteComingSoon => 'Segera hadir';

  @override
  String get remoteSelfHostedEmailSignIn =>
      'Server mandiri · Masuk dengan email';

  @override
  String get remoteBrowserSignInPending => 'Selesaikan masuk di browsermu…';

  @override
  String get remoteCopySignInLink => 'Salin tautan masuk';

  @override
  String get remoteSshAddressRequired =>
      'Masukkan alamat host (IP atau domain)';

  @override
  String get remoteSshUsernameRequired => 'Masukkan nama pengguna';

  @override
  String get remoteSshPasswordRequired =>
      'Masukkan kata sandi SSH, atau gunakan kunci privat';

  @override
  String get remoteSshKeyRequired =>
      'Tempel seluruh kunci privat (diawali -----BEGIN)';

  @override
  String get remoteHostKeyResetTitle => 'Reset sidik jari host?';

  @override
  String get remoteHostKeyResetBody =>
      'Lakukan hanya jika host dipasang ulang atau diganti. Saat koneksi berikutnya, kamu akan diminta memeriksa sidik jarinya.';

  @override
  String get remoteReset => 'Reset';

  @override
  String remoteDeleteHostTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String get remoteDeleteHostBody =>
      'Pengaturan host serta kata sandi dan kunci privat yang disimpan di ponsel ini akan dihapus. DSH dan obrolan di host tetap ada.';

  @override
  String remoteErrReadKey(String error) {
    return 'Gagal membaca: $error';
  }

  @override
  String get remoteErrPublicKeyFile =>
      'Ini bukan kunci privat. Pilih file tanpa .pub (misalnya id_ed25519).';

  @override
  String get remotePrivateKeyImported =>
      'Kunci privat diimpor. File aslinya bisa dihapus.';

  @override
  String get remoteEditHost => 'Edit host';

  @override
  String get remoteSshHostIntro => 'Hubungkan ke DSH di komputer atau servermu';

  @override
  String get remoteHostBasicInfo => 'Informasi dasar';

  @override
  String get remoteHostNameHint => 'Misalnya: komputer, Mac di rumah';

  @override
  String get remoteHost => 'Host';

  @override
  String get remoteHostAddressHint => '192.168.1.20 atau example.com';

  @override
  String get remoteUsername => 'Nama pengguna';

  @override
  String get remotePort => 'Port';

  @override
  String get remoteAuthentication => 'Metode masuk';

  @override
  String get remotePasswordStorageHelp =>
      'Hanya disimpan di ponsel ini, dienkripsi Android Keystore';

  @override
  String get remoteKeyStorageHelp =>
      'Hanya disimpan di ponsel ini, dienkripsi Android Keystore. Mendukung Ed25519, RSA, dan ECDSA.';

  @override
  String get remotePasswordStorageHelpIos =>
      'Hanya disimpan di ponsel ini, dienkripsi keychain sistem';

  @override
  String get remoteKeyStorageHelpIos =>
      'Hanya disimpan di ponsel ini, dienkripsi keychain sistem. Mendukung Ed25519, RSA, dan ECDSA.';

  @override
  String get remotePrivateKey => 'Kunci privat';

  @override
  String get remoteShow => 'Tampilkan';

  @override
  String get remoteImportKeyFile => 'Impor dari file';

  @override
  String get remotePrivateKeyPassword => 'Frasa sandi kunci privat (opsional)';

  @override
  String get remoteStartCommand => 'Perintah mulai';

  @override
  String get remoteStartCommandHelp =>
      'Jika dipasang dengan nvm, kamu bisa memasukkan path lengkapnya';

  @override
  String get remoteWorkingDirectory => 'Direktori kerja (opsional)';

  @override
  String get remoteWorkingDirectoryHelp =>
      'Folder bawaan untuk obrolan baru. Mendukung ~/.';

  @override
  String get remoteHostFingerprint => 'Sidik jari host';

  @override
  String get remoteHostKeyNotConfirmed => 'Belum dikonfirmasi';

  @override
  String get remoteHostKeyFirstCheck =>
      'Saat koneksi pertama, kamu akan diminta memeriksa sidik jarinya';

  @override
  String get remoteDeleteHost => 'Hapus host ini';

  @override
  String get remoteTesting => 'Menguji';

  @override
  String get remoteTestConnection => 'Uji';

  @override
  String get remoteHostedUpdateRequired =>
      'Perbarui DSH untuk membuka tautan ini';

  @override
  String get remoteHostedCannotOpen => 'Tautan ini tidak dapat dibuka';

  @override
  String get remoteOpening => 'Membuka…';

  @override
  String get remoteHostedNeverExpires => 'Tidak pernah kedaluwarsa';

  @override
  String get remoteHostedExpired => 'Kedaluwarsa';

  @override
  String get remoteHostedExpiresToday => 'Kedaluwarsa hari ini';

  @override
  String get remoteHostedExpiresTomorrow => 'Kedaluwarsa besok';

  @override
  String remoteHostedExpiresOn(String date) {
    return 'Kedaluwarsa $date';
  }

  @override
  String get remoteHostedDeleteTitle => 'Hapus tautan ini?';

  @override
  String remoteHostedDeleteBody(String title) {
    return 'Tautan untuk “$title” akan langsung berhenti berfungsi';
  }

  @override
  String get remoteHostedLinkDeleted => 'Tautan dihapus';

  @override
  String get remoteUndo => 'Batalkan';

  @override
  String get remoteHostedMyLinks => 'Tautan bagiku';

  @override
  String get remoteHostedNoLinks => 'Belum ada tautan bagikan';

  @override
  String get remoteHostedErrDeleteNetwork =>
      'Gagal menghapus. Periksa koneksi lalu coba lagi.';

  @override
  String get remoteHostedErrDelete => 'Gagal menghapus. Coba lagi nanti.';

  @override
  String get remoteDirectoryPickerTitle => 'Pilih folder';

  @override
  String get remoteDirectoryChoose => 'Pilih';

  @override
  String get remoteDirectoryDefault => 'Direktori kerja bawaan';

  @override
  String get remoteDirectoryHome => 'Rumah';

  @override
  String get remoteDirectoryPhoneStorage => 'Penyimpanan ponsel';

  @override
  String get remoteDirectoryDownloads => 'Unduhan';

  @override
  String get remoteDirectoryDownloadsPath => 'Penyimpanan ponsel/Download';

  @override
  String get remoteDirectoryDocuments => 'Dokumen';

  @override
  String get remoteDirectoryDocumentsPath => 'Penyimpanan ponsel/Documents';

  @override
  String get remoteDirectoryLocations => 'Lokasi';

  @override
  String get remoteDirectoryRecent => 'Terbaru';

  @override
  String get remoteDirectoryEnterPath => 'Masukkan path';

  @override
  String get remoteDirectoryGo => 'Pergi';

  @override
  String get remoteDirectoryAbsolutePath =>
      'Masukkan path lengkap, seperti /root/workspace atau C:/Users/me';

  @override
  String get remoteDirectoryNewFolder => 'Folder baru';

  @override
  String remoteDirectoryParentCaption(String name) {
    return 'Di “$name”';
  }

  @override
  String get remoteDirectoryFolderName => 'Nama folder';

  @override
  String get remoteDirectoryRoot => 'Akar';

  @override
  String get remoteDirectoryErrCreate => 'Gagal membuat folder';

  @override
  String get remoteDirectoryNoSubfolders => 'Tidak ada subfolder di sini';

  @override
  String get remoteDirectoryHideHidden => 'Sembunyikan folder tersembunyi';

  @override
  String remoteDirectoryShowHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tampilkan $count folder tersembunyi',
      one: 'Tampilkan 1 folder tersembunyi',
    );
    return '$_temp0';
  }

  @override
  String get remoteDirectoryTruncated =>
      'Terlalu banyak folder. Hanya yang pertama yang ditampilkan.';

  @override
  String get remoteWorkspaceAdd => 'Tambah ruang kerja';

  @override
  String remoteWorkspaceAdded(String name) {
    return 'Menambahkan “$name”';
  }

  @override
  String get remoteWorkspaceErrAdd => 'Gagal menambah ruang kerja';

  @override
  String get remoteWorkspaceNoChats => 'Tidak ada obrolan';

  @override
  String remoteWorkspaceChatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan',
      one: '1 obrolan',
    );
    return '$_temp0';
  }

  @override
  String get remoteWorkspaceErrRename => 'Gagal mengganti nama';

  @override
  String remoteWorkspaceRemoved(String name) {
    return 'Menghapus “$name”';
  }

  @override
  String get remoteWorkspaceErrRemove => 'Gagal menghapus ruang kerja';

  @override
  String get remoteWorkspaceRename => 'Ganti nama ruang kerja';

  @override
  String get remoteWorkspaceName => 'Nama ruang kerja';

  @override
  String get remoteWorkspaceNameRequired => 'Beri nama';

  @override
  String remoteWorkspaceRemoveTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String get remoteWorkspaceRemoveBody => 'Folder dan obrolan tetap ada';

  @override
  String get remoteWorkspaceRemove => 'Hapus';

  @override
  String get remoteWorkspace => 'Ruang kerja';

  @override
  String get remoteWorkspaceNewChatHere => 'Obrolan baru di sini';

  @override
  String get remoteWorkspaceUnpin => 'Lepas sematan';

  @override
  String get remoteWorkspaceGroup => 'Grup';

  @override
  String get remoteWorkspaceUngrouped => 'Tanpa grup';

  @override
  String get remoteWorkspaceRemoveAction => 'Hapus ruang kerja';

  @override
  String get remoteWorkspaceNewGroup => 'Grup baru';

  @override
  String get remoteWorkspaceGroupName => 'Nama grup';

  @override
  String remoteDirectoryPhonePath(String path) {
    return 'Penyimpanan ponsel/$path';
  }

  @override
  String get remoteDirectoryInvalidName => 'Nama tidak boleh mengandung “/”';

  @override
  String get remoteWorkspaceErrNameConflict =>
      'Ruang kerja dengan nama ini sudah ada';

  @override
  String get remoteWorkspaceErrInvalidPath =>
      'Folder ini tidak bisa dipakai sebagai ruang kerja';

  @override
  String get remoteWorkspaceErrNotFound => 'Ruang kerja ini sudah tidak ada';

  @override
  String get remoteDirectoryErrUnreadable => 'Folder ini tidak dapat dibuka';

  @override
  String get remoteDirectoryErrExists => 'Folder dengan nama ini sudah ada';

  @override
  String get remoteDirectoryErrUnavailable =>
      'Host ini tidak dapat menjelajah folder di sini';

  @override
  String get remoteWorkspaceErrUnsupported =>
      'Host ini tidak mendukung tindakan ini';

  @override
  String get remoteWorkspaceAllChats => 'Semua obrolan';

  @override
  String remoteWorkspaceSwitcherSemantics(String name) {
    return 'Ruang kerja: $name. Ganti ruang kerja';
  }

  @override
  String get remoteWorkspaceManage => 'Kelola ruang kerja';

  @override
  String get remoteWorkspaceErrLoad => 'Gagal memuat ruang kerja';

  @override
  String get remoteWorkspaceEmpty => 'Belum ada ruang kerja';

  @override
  String get remoteWorkspaceEmptyHint =>
      'Tambahkan folder yang paling sering kamu pakai';

  @override
  String remoteWorkspaceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruang kerja',
      one: '1 ruang kerja',
    );
    return '$_temp0';
  }

  @override
  String remoteDirectoryConfirmFolder(String action, String name) {
    return '$action “$name”';
  }

  @override
  String remoteHostKeyMismatchDetail(
    String saved,
    String received,
    String type,
  ) {
    return 'Jika host dipasang ulang atau diganti, reset sidik jarinya di pengaturan host.\nTersimpan: $saved\nDiterima: $received ($type)';
  }

  @override
  String remoteForumCompactReplies(int count, String label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label balasan',
      one: '$label balasan',
    );
    return '$_temp0';
  }

  @override
  String remoteForumCompactViews(int count, String label) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$label penayangan',
      one: '$label penayangan',
    );
    return '$_temp0';
  }

  @override
  String remoteForumYearDate(int year, String month, int day) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'Jan',
      '2': 'Feb',
      '3': 'Mar',
      '4': 'Apr',
      '5': 'Mei',
      '6': 'Jun',
      '7': 'Jul',
      '8': 'Agu',
      '9': 'Sep',
      '10': 'Okt',
      '11': 'Nov',
      '12': 'Des',
      'other': '$month',
    });
    return '$day $_temp0, $year';
  }

  @override
  String remoteHostedMonthDate(String month, int day) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'Jan',
      '2': 'Feb',
      '3': 'Mar',
      '4': 'Apr',
      '5': 'Mei',
      '6': 'Jun',
      '7': 'Jul',
      '8': 'Agu',
      '9': 'Sep',
      '10': 'Okt',
      '11': 'Nov',
      '12': 'Des',
      'other': '$month',
    });
    return '$day $_temp0';
  }

  @override
  String remoteHostedYearDate(int year, String month, int day) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'Jan',
      '2': 'Feb',
      '3': 'Mar',
      '4': 'Apr',
      '5': 'Mei',
      '6': 'Jun',
      '7': 'Jul',
      '8': 'Agu',
      '9': 'Sep',
      '10': 'Okt',
      '11': 'Nov',
      '12': 'Des',
      'other': '$month',
    });
    return '$day $_temp0, $year';
  }

  @override
  String remoteForumTenThousands(String value) {
    return '$value × 10.000';
  }

  @override
  String get remoteForumSemanticsSeparator => ', ';

  @override
  String remoteHostKeyVerifyCommand(String command) {
    return 'Jalankan $command di host itu untuk melihat sidik jari yang sama. DSH akan menolak koneksi jika berubah.';
  }

  @override
  String remoteSshInstallCommand(String command) {
    return 'DSH belum terpasang? Jalankan $command di host.';
  }

  @override
  String remoteRelayProvider(String project) {
    return 'Layanan oleh $project';
  }

  @override
  String remoteRelayProviderServer(String project, String server) {
    return 'Layanan oleh $project · Server saat ini: $server';
  }

  @override
  String remoteQuotedHostName(String name) {
    return '“$name”';
  }

  @override
  String remoteErrorDetail(String message, String detail) {
    return '$message ($detail)';
  }

  @override
  String get remotePathLan => 'LAN';

  @override
  String get remotePathP2p => 'P2P';

  @override
  String get remoteNetworkDetails => 'Detail jaringan';

  @override
  String get remoteNetworkAutomatic =>
      'Otomatis mencoba LAN → P2P → TURN → Relay, dengan enkripsi ujung ke ujung sepanjang koneksi.';

  @override
  String get remoteNetworkCurrentPath => 'Jalur saat ini';

  @override
  String get remoteNetworkConnectDuration => 'Lama koneksi';

  @override
  String get remoteNetworkRoundTripTime => 'Waktu pergi balik (RTT)';

  @override
  String get remoteNetworkUnmeasured => 'Belum diukur';

  @override
  String get remoteNetworkUnknownPath => 'Belum dikonfirmasi';

  @override
  String remoteNetworkMilliseconds(int value) {
    return '$value ms';
  }

  @override
  String get remoteNetworkMeasure => 'Segarkan jaringan / ukur latensi';

  @override
  String get remoteNetworkMeasuring => 'Mengukur…';

  @override
  String get remoteNetworkMeasureFailed =>
      'Gagal mengukur latensi. Coba lagi nanti.';

  @override
  String get remoteNetworkDisconnected =>
      'Terputus. Hubungkan kembali untuk mengukur latensi.';

  @override
  String get remoteNetworkFallback => 'Alasan jalur cadangan';

  @override
  String get remoteNetworkFallbackUnknown =>
      'Koneksi langsung tidak tersedia; jalur yang tersedia dipilih otomatis.';

  @override
  String get remoteNetworkFallbackWebrtcUnavailable =>
      'WebRTC tidak tersedia di perangkat ini; memakai Relay.';

  @override
  String get remoteNetworkFallbackDirectFailed =>
      'LAN / P2P gagal terhubung; mencoba jalur tersedia berikutnya.';

  @override
  String get remoteNetworkFallbackDirectTimeout =>
      'LAN / P2P waktu habis; mencoba jalur tersedia berikutnya.';

  @override
  String get remoteNetworkFallbackDirectRecentlyFailed =>
      'Upaya langsung baru-baru ini gagal; koneksi ini memakai relay yang tersedia.';

  @override
  String get remoteNetworkFallbackTurnUnavailable =>
      'TURN tidak tersedia; memakai Relay.';

  @override
  String get remoteNetworkFallbackTurnFailed =>
      'TURN gagal terhubung; memakai Relay.';

  @override
  String get remoteNetworkFallbackTurnTimeout =>
      'TURN waktu habis; memakai Relay.';

  @override
  String get remoteNetworkFallbackPathUnverified =>
      'Jenis jalur WebRTC belum dikonfirmasi.';

  @override
  String get remoteNetworkSnapshotHint =>
      'Menampilkan jalur dan latensi yang terakhir dikonfirmasi. Segarkan untuk memeriksa lagi.';

  @override
  String get remoteNetworkObservedAt => 'Terakhir diperiksa';

  @override
  String get remoteHostedLoadFailed =>
      'Gagal membaca tautan tersimpan. Coba lagi.';

  @override
  String get remoteHostedSaveFailed =>
      'Perubahan pada tautan bagikan belum disimpan. Coba lagi.';

  @override
  String get remoteHostedDeleteSaveFailed =>
      'Penghapusan tidak dijadwalkan. Tautan masih aktif. Coba lagi.';

  @override
  String get remoteHostedUndoUnsaved =>
      'Penghapusan dibatalkan untuk sesi ini, tetapi pembatalannya belum disimpan. Penghapusan bisa berlanjut setelah restart. Coba simpan lagi di Tautan bagiku.';

  @override
  String get remoteHostedUndoFailed =>
      'Gagal memulihkan berbagi. Penghapusan mungkin sudah dimulai. Periksa Tautan bagiku.';

  @override
  String get remoteHostedCreatedUnsaved =>
      'Tautan siap disalin dan dipakai, tetapi belum disimpan di perangkat ini. Simpan salinannya dan coba simpan lagi di Tautan bagiku.';

  @override
  String get remoteHostedStopFailed =>
      'Gagal menghentikan berbagi. Tautan masih aktif. Coba lagi.';

  @override
  String get remoteNetworkLocalIpVersion => 'Versi IP ICE ponsel';

  @override
  String get remoteNetworkRemoteIpVersion => 'Versi IP ICE host';

  @override
  String get remoteNetworkIceProtocol => 'Protokol ICE';

  @override
  String get remoteCompactHistory => 'Riwayat ringkas';

  @override
  String get remoteErrHistoryModeChanged =>
      'Host tidak lagi mendukung riwayat ringkas. Ganti ke host lain lalu kembali, atau mulai ulang aplikasi, untuk memuat ulang riwayat.';

  @override
  String get remoteCompactHistoryHint =>
      'Pada Host DSH Remote yang mendukung, detail alat lama dirangkum; balasan dan persetujuan langsung tetap sama. Ganti host atau mulai ulang aplikasi untuk menerapkan. Host lama tetap mengirim riwayat lengkap.';

  @override
  String get searchKwRemoteCompactHistory =>
      'ringkas,padat,riwayat,alat,transfer,bandwidth,remote,compact,slim,lite';

  @override
  String get remotePairEntry => 'Pasangkan komputer dengan memindai';

  @override
  String get remotePairEntryHint =>
      'Pindai kode yang ditampilkan plugin Remote di komputer. Tidak perlu akun Remote; masuk ke DeepSeek terlebih dahulu.';

  @override
  String get remotePairAddComputer => 'Tambah komputer dengan memindai';

  @override
  String get remotePairTitle => 'Pasangkan komputer';

  @override
  String get remotePairSubtitle =>
      'Tidak perlu akun Remote. Kata sandi DeepSeek dan token masuk tidak pernah dikirim.';

  @override
  String get remotePairNeedsDeepSeek => 'Masuk ke DeepSeek terlebih dahulu';

  @override
  String get remotePairNeedsDeepSeekBody =>
      'Pemasangan memerlukan akun DeepSeek yang masuk di DSH Go. Hanya ID akun yang disertakan untuk menandai ponsel ini; tanpa kata sandi, cookie, atau token.';

  @override
  String get remotePairScanHint =>
      'Arahkan kamera ke kode pemasangan yang ditampilkan plugin Remote di komputer';

  @override
  String get remotePairPasteLink => 'Tempel tautan pemasangan';

  @override
  String get remotePairPasteEmpty =>
      'Tidak ada tautan pemasangan di papan klip';

  @override
  String get remotePairScannerFailed =>
      'Pembaca QR tidak tersedia. Tempel tautan pemasangan untuk melanjutkan.';

  @override
  String get remotePairFromImage => 'Dari foto';

  @override
  String get remotePairImageNoCode =>
      'Tidak ada kode QR ditemukan di gambar itu';

  @override
  String get remotePairCameraDenied =>
      'Tidak ada akses kamera. Aktifkan di pengaturan sistem, atau gunakan Dari foto atau Tempel tautan pemasangan.';

  @override
  String get remotePairCameraFailed =>
      'Kamera tidak dapat dibuka. Gunakan Dari foto atau Tempel tautan pemasangan.';

  @override
  String get remotePairSystemScan => 'Pindai';

  @override
  String get remotePairSystemScanHint =>
      'Membuka pemindai sistem; juga bisa membaca tangkapan layar dari foto';

  @override
  String get remotePairReading => 'Membaca kode pemasangan…';

  @override
  String get remotePairConfirmTitle => 'Hubungkan ke komputer ini?';

  @override
  String get remotePairComputer => 'Komputer';

  @override
  String get remotePairServer => 'Server';

  @override
  String get remotePairFingerprint => 'Sidik jari komputer';

  @override
  String get remotePairFingerprintHint =>
      'Pastikan cocok dengan sidik jari di plugin Remote pada komputer sebelum melanjutkan.';

  @override
  String get remotePairConfirm => 'Ini komputer yang benar, pasangkan';

  @override
  String get remotePairNotThis => 'Bukan ini, pindai lagi';

  @override
  String get remotePairClaiming => 'Mendapatkan kode verifikasi…';

  @override
  String get remotePairCodeTitle => 'Masukkan kode 8 digit ini di komputer';

  @override
  String remotePairCodeSemantics(String digits) {
    return 'Kode verifikasi $digits';
  }

  @override
  String get remotePairCodeHint =>
      'Ketik di plugin Remote pada komputer, lalu klik Konfirmasi pengikatan. Tidak ada lagi yang perlu dilakukan di ponsel.';

  @override
  String get remotePairOneAttempt =>
      'Hanya satu kesempatan: kode yang salah mengakhiri pemasangan ini, dan Anda perlu kode baru di komputer.';

  @override
  String remotePairWaiting(String countdown) {
    return 'Menunggu komputer · sisa $countdown';
  }

  @override
  String get remotePairApproved => 'Komputer mengonfirmasi. Menyelesaikan…';

  @override
  String get remotePairCodeExpired =>
      'Kode kedaluwarsa. Tampilkan kode pemasangan baru di komputer.';

  @override
  String remotePairConnecting(String name) {
    return 'Terpasang. Menghubungkan ke $name…';
  }

  @override
  String get remotePairFailedTitle => 'Tidak dapat memasangkan';

  @override
  String remotePairOtherServerBody(String server) {
    return 'Kode ini berasal dari $server, bukan server Remote yang digunakan DSH Go sekarang. Pindah ke sana dan lanjutkan? Setiap server menyimpan masuknya sendiri.';
  }

  @override
  String get remotePairSwitchServer => 'Pindah server dan lanjutkan';

  @override
  String get remotePairScanAgain => 'Pindai lagi';

  @override
  String get remotePairErrInvalidCode => 'Ini bukan kode pemasangan DSH Go';

  @override
  String get remotePairErrOtherServer =>
      'Kode ini berasal dari server Remote lain';

  @override
  String get remotePairErrUnsupported =>
      'Server Remote ini belum mendukung pemasangan dengan memindai';

  @override
  String get remotePairErrExpired =>
      'Kode kedaluwarsa atau sudah digunakan. Tampilkan kode pemasangan baru di komputer.';

  @override
  String get remotePairErrCodeRejected =>
      'Komputer memasukkan kode yang salah, jadi pemasangan ini berakhir. Tampilkan kode pemasangan baru di komputer dan pindai lagi.';

  @override
  String get remotePairErrCancelled => 'Pemasangan dibatalkan';

  @override
  String get remotePairErrAccountConflict =>
      'Ponsel ini masuk ke akun Remote yang berbeda dari komputer. Masuk itu tetap dipertahankan; untuk beralih, keluar dari Remote terlebih dahulu.';

  @override
  String get remotePairErrIdentity =>
      'Informasi pemasangan tidak lagi cocok dengan komputer atau ponsel ini, jadi dihentikan. Tampilkan kode pemasangan baru di komputer.';

  @override
  String get remotePairErrHostLimit =>
      'Akun ini sudah memiliki jumlah komputer maksimum';

  @override
  String get remotePairErrNetwork =>
      'Tidak dapat menjangkau server Remote. Periksa jaringan dan coba lagi.';

  @override
  String get remotePairErrFailed => 'Pemasangan tidak selesai. Pindai lagi.';

  @override
  String remotePairSwitchFailedTitle(String name) {
    return 'Terpasang dengan $name';
  }

  @override
  String get remotePairSwitchFailedBody =>
      'Tetapi beralih ke sana tidak berhasil. Coba lagi, atau pilih di bawah Host jarak jauh.';

  @override
  String get remotePairDone => 'Selesai';

  @override
  String get remotePairErrPinSave =>
      'Sudah terpasang, tetapi ponsel ini tidak dapat menyimpan sidik jari komputer. Tampilkan kode pemasangan baru di komputer dan pindai lagi.';

  @override
  String get stateWorkspaceFilesHint =>
      'File yang diunggah ke ruang kerja saat ini:';

  @override
  String get stateRemoteUploadNameInvalid =>
      'Host menolak nama file. Persingkat atau hapus karakter khusus, lalu coba lagi.';

  @override
  String get stateRemoteUploadWorkspaceUnavailable =>
      'Obrolan ini tidak memiliki direktori kerja yang dapat ditulis';

  @override
  String get stateRemoteUploadWorkspaceChanged =>
      'Direktori kerja berubah. Periksa lagi sebelum mengunggah.';

  @override
  String get stateRemoteUploadLimit =>
      'Host menolak unggahan. Periksa ukuran file atau coba lagi nanti.';

  @override
  String get stateRemoteUploadUnsupported =>
      'Host ini tidak mendukung unggahan file. Perbarui plugin Remote-nya lalu sambungkan ulang.';

  @override
  String get stateRemoteUploadTooLarge =>
      'File melebihi batas ukuran protokol unggah jarak jauh';

  @override
  String get remoteWebTitle => 'DSH Web';

  @override
  String get remoteWebOpening => 'Membuka DSH Web…';

  @override
  String get remoteWebFailed => 'Gagal membuka DSH Web';

  @override
  String get remoteWebRefresh => 'Muat ulang beranda';

  @override
  String get remoteWebBusy =>
      'Terlalu banyak orang yang menggunakannya saat ini. Coba lagi nanti.';

  @override
  String get remoteWebPairingRequired =>
      'Otorisasi koneksi kedaluwarsa. Hubungkan kembali atau pasangkan Host lagi.';

  @override
  String get remoteWebHostNotReady =>
      'Halaman web Host belum siap. Mulai DSH Web dan perbarui plugin Remote ke 0.6.6 atau lebih baru.';

  @override
  String get remoteWebReconnect =>
      'Koneksi terputus. Hubungkan kembali ke Host sebelum membuka ulang.';

  @override
  String get remoteWebUnsafeUrl =>
      'Alamat web tidak dapat diverifikasi. Pembukaan dihentikan. Periksa konfigurasi Host.';

  @override
  String get remoteWebExchangeRejected => 'Verifikasi akses gagal. Coba lagi.';

  @override
  String get remoteWebSessionExpired => 'Koneksi web kedaluwarsa. Coba lagi.';

  @override
  String get remoteWebPlatformUnavailable =>
      'Platform ini belum mendukung masuk ke web ini. Gunakan antarmuka remote native.';

  @override
  String get remoteWebTryAgain =>
      'Halaman tidak dapat dibuka sementara ini. Periksa koneksi Host lalu coba lagi.';

  @override
  String get remoteWebUnavailable =>
      'Tidak dapat dibuka sementara ini. Coba lagi nanti.';

  @override
  String get riskDontShowAgain => 'Jangan tampilkan lagi';

  @override
  String get riskAskAi => 'Tidak yakin? Tanya AI';

  @override
  String get riskConfirmAlwaysAction => 'Lewati konfirmasi';

  @override
  String get riskFullAccessAction => 'Aktifkan akses penuh';

  @override
  String get riskAutoReviewAction => 'Aktifkan tinjauan otomatis';

  @override
  String get riskAllowForChatTitle => 'Izinkan semua dalam obrolan ini?';

  @override
  String get riskAllowForChatBody =>
      'Perintah dan perubahan dalam obrolan ini dijalankan tanpa bertanya. Nonaktifkan kapan saja di atas kolom pesan.';

  @override
  String get riskAllowForChatAction => 'Izinkan semua';

  @override
  String get riskPetOverlayTitle => 'Tampilkan di atas aplikasi lain?';

  @override
  String get riskPetOverlayBody =>
      'Aktifkan “Tampilkan di atas aplikasi lain” untuk DSH Go di pengaturan sistem agar peliharaan Anda bisa muncul di luar aplikasi.';

  @override
  String get riskPetOverlayAction => 'Buka pengaturan';

  @override
  String get askAiTooltip => 'Tanya AI';

  @override
  String get askAiHelpTitle => 'Bantuan';

  @override
  String get askAiHelpSubtitle => 'Tanyakan AI tentang apa saja di sini';

  @override
  String askAiAboutApp(String question) {
    return 'Tentang aplikasi DSH Go: $question';
  }

  @override
  String askAiWithGuide(String question) {
    return 'Tentang aplikasi DSH Go: $question\nJawablah berdasarkan panduan yang terlampir.';
  }

  @override
  String get askAiNoGuide =>
      'Host ini tidak memiliki panduan DSH Go, jadi jawabannya mungkin tidak tepat';

  @override
  String get askAiQuestionOverview =>
      'Apa yang bisa dilakukan DSH Go, dan dari mana saya harus mulai?';

  @override
  String get askAiQuestionPhoneControl =>
      'Bagaimana cara kerja kontrol ponsel, dan apa risikonya?';

  @override
  String get askAiQuestionPhoneAlways =>
      'Apa yang berubah dengan “Selalu lewati konfirmasi” pada kontrol ponsel, dan mengapa lebih berisiko daripada bertanya setiap kali?';

  @override
  String get askAiQuestionAppRules =>
      'Untuk apa daftar aplikasi dalam kontrol ponsel, dan apa risikonya jika mengizinkan aplikasi bank dan pembayaran?';

  @override
  String get askAiQuestionFullAccess =>
      'Apa yang terjadi saat akses penuh aktif, dan apa risikonya?';

  @override
  String get askAiQuestionPhoneFiles =>
      'Dengan “Akses file ponsel” aktif, file mana saja yang bisa dibaca dan diubah AI, dan bagaimana cara mematihannya?';

  @override
  String get askAiQuestionAllowForChat =>
      'Apa saja yang diizinkan oleh “Izinkan untuk obrolan”, dan bagaimana cara mematihannya?';

  @override
  String get askAiQuestionPlugins =>
      'Apa yang bisa dilakukan plugin, dan apa yang perlu diperhatikan pada plugin pihak ketiga?';

  @override
  String get askAiQuestionRemote =>
      'Bagaimana cara menghubungkan komputer atau server saya sendiri, dan apa bedanya dengan ponsel ini?';

  @override
  String get phoneRuntimeUpgradeBase =>
      'Engine baru tidak dapat dipastikan kompatibel dengan lingkungan Linux Anda, jadi pembaruan dihentikan. Lingkungan dan alat yang terpasang tidak dihapus. Buat cadangan penuh lalu hubungi pemelihara untuk migrasi; jangan reset atau hapus instalan app.';

  @override
  String get phoneRuntimeUpgradeManifest =>
      'Manifest pembaruan runtime tidak dapat diidentifikasi dengan aman. Pembaruan dihentikan dan lingkungan Anda tetap dipertahankan. Periksa APK lalu hubungi pemelihara; jangan reset lingkungan.';

  @override
  String get phoneRuntimeUpgradeInterrupted =>
      'Pembaruan runtime belum selesai. Data dan kondisi pemulihan Anda tetap disimpan. Coba lagi pemasangan. Jika masih gagal, ekspor diagnostik dan hubungi pemelihara; jangan reset atau hapus direktori pemulihan.';

  @override
  String get phoneRuntimeUpgradeSymlink =>
      'Sebuah jalur sistem telah diganti dengan tautan kustom, jadi lingkungan tidak dapat diperbarui dengan aman. Lingkungan Anda tetap dipertahankan. Buat cadangan lalu hubungi pemelihara.';

  @override
  String get phoneRuntimeUpgradeRunning =>
      'Engine atau proses yang tertinggal belum dipastikan berhenti. Pembaruan belum dimulai. Hentikan engine lokal dan tunggu proses selesai dibersihkan sebelum mencoba lagi; jangan reset lingkungan.';

  @override
  String get schemaDocumentationTitle => 'Deskripsi kolom';

  @override
  String get schemaDocumentationOverview => 'Ringkasan';

  @override
  String get schemaDocumentationEach => 'Setiap item';

  @override
  String schemaDocumentationPosition(int position) {
    return 'Item $position';
  }

  @override
  String schemaDocumentationOption(int option) {
    return 'Opsi $option';
  }

  @override
  String get searchApiKey => 'Kunci API';

  @override
  String get searchNeedsLocal => 'Tersedia di engine ponsel ini';

  @override
  String get searchNeedsPhoneControl => 'Tersedia setelah kontrol ponsel aktif';

  @override
  String get searchNeedsNativeUi => 'Tersedia di antarmuka native';

  @override
  String get searchNeedsEngineField => 'Tersedia jika host memilikinya';

  @override
  String get searchNeedsAnimations => 'Tersedia saat animasi aktif';

  @override
  String get searchNeedsWorkshop => 'Build ini tidak menyertakan Workshop';

  @override
  String get searchNeedsChat => 'Tersedia saat ada obrolan dibuka';

  @override
  String get searchKwTheme => 'tampilan,warna,aksen,ikon,tema';

  @override
  String get searchKwPets => 'peliharaan,hewan,teman,paus,overlay';

  @override
  String get searchKwPerformance => 'baterai,halus,lag,ringan,penuh,kecepatan';

  @override
  String get searchKwVoice =>
      'pengenalan ucapan,dikte,mikrofon,mic,suara,bacakan dengan suara,panggilan suara,panggilan,TTS,ucapan';

  @override
  String get searchKwVoiceReading =>
      'bacakan dengan suara,suara membaca,TTS,suara,Stella,Tide,ucapan';

  @override
  String get searchKwNotifications => 'pemberitahuan,push,spanduk,suara';

  @override
  String get searchKwReplyPrefs => 'tentang saya,gaya,nada,instruksi,AGENTS.md';

  @override
  String get searchKwSharedLinks => 'tautan,bagikan,bersama,tautan publik';

  @override
  String get searchKwPhone => 'aksesibilitas,otomatisasi,ketuk,kontrol ponsel';

  @override
  String get searchKwAppRules =>
      'aplikasi,daftar blokir,daftar izin,tolak,daftar aplikasi';

  @override
  String get searchKwDnd => 'dnd,shizuku,sui,root,adb,latar belakang';

  @override
  String get searchKwEngine => 'engine,runtime,mulai,hentikan,mulai ulang,DSH';

  @override
  String get searchKwBackground =>
      'tetap aktif,aktivitas latar belakang,optimasi baterai,autostart,terhenti';

  @override
  String get searchKwSystemAccess =>
      'izin,berikan,overlay,tampil di atas aplikasi lain,aksesibilitas,pop-up latar belakang,mikrofon,akses file,izin notifikasi,pengaturan terbatas';

  @override
  String get searchKwDiagnostics =>
      'log,memecahkan masalah,laporan,bug,kesalahan';

  @override
  String get searchKwModels =>
      'penyedia model,penyedia,penyedia,ganti model,OpenRouter,ChatGPT,Claude';

  @override
  String get searchKwEngineParams =>
      'pengaturan engine,lanjut,parameter,subagen,perintah';

  @override
  String get searchKwSubagent =>
      'pengaturan subagen,kedalaman,konkurensi,subtugas';

  @override
  String get searchKwAgentLoop => 'loop,paralel,panggilan alat';

  @override
  String get searchKwShell =>
      'perintah,batas waktu,keluaran,terminal,shell,bash';

  @override
  String get searchKwWebSearch => 'cari,internet,jelajahi,kunci API';

  @override
  String get searchKwGeneral => 'umum,pengaturan web';

  @override
  String get searchKwPluginInventory => 'daftar,plugin terpasang,paket';

  @override
  String get searchKwPlugins => 'ekstensi,pasar,pasang,pasar plugin';

  @override
  String get searchKwAllFeatures => 'fitur,katalog,semua';

  @override
  String get searchKwAccount =>
      'akun,saldo,isi saldo,masuk,keluar,kunci API,penggunaan,DeepSeek';

  @override
  String get searchKwRemote =>
      'jarak jauh,ssh,komputer,server,DSH Remote,hubungkan';

  @override
  String get searchKwPermission =>
      'izin,persetujuan,jangan tanya,hanya baca,akses penuh,jalankan perintah otomatis';

  @override
  String get searchKwAgentPresets => 'preset,mode,mode agen';

  @override
  String get searchKwUiMode => 'native,web,mode web,antarmuka';

  @override
  String get searchKwLanguage => 'bahasa Tionghoa,bahasa Inggris,locale';

  @override
  String get searchKwAutoCommands =>
      'jangan tanya,setujui otomatis,akses penuh,tanpa konfirmasi';

  @override
  String get searchKwPhoneFiles => 'penyimpanan,file,unduhan,foto';

  @override
  String get searchKwVisualReplies => 'grafik,kartu,visual,opsi';

  @override
  String get searchKwTextSize =>
      'font,ukuran font,ukuran teks,teks lebih besar';

  @override
  String get searchKwTableTint =>
      'tabel,warna,header,garis,baris,latar belakang';

  @override
  String get searchKwFoldTurns => 'lipat,putaran,langkah';

  @override
  String get searchKwWebPhoneLayout => 'tata letak ponsel web,tata letak';

  @override
  String get searchKwShareConfig => 'bagikan,ekspor,kode berbagi,konfigurasi';

  @override
  String get searchKwOpenWeb => 'web,browser,antarmuka web';

  @override
  String get searchKwSafeMode =>
      'mode aman,keluar dari mode aman,memecahkan masalah';

  @override
  String get searchKwVersion => 'versi,tentang,build';

  @override
  String get searchKwUpdate => 'pembaruan,tingkatkan,versi baru';

  @override
  String get searchKwUpdateAuto => 'pembaruan otomatis,pembaruan';

  @override
  String get searchKwHelp => 'bantuan,panduan,tanya AI,cara';

  @override
  String get searchKwCommunity => 'grup,forum,umpan balik,grup obrolan';

  @override
  String get searchKwStar => 'github,bintang';

  @override
  String get searchKwLicenses => 'lisensi,sumber terbuka';

  @override
  String get searchKwDarkMode =>
      'gelap,terang,mode gelap,malam,tema,sistem,tampilan';

  @override
  String get searchKwAccent => 'warna,aksen,palet,wallpaper';

  @override
  String get searchKwTileStyle => 'gaya ikon,pin';

  @override
  String get searchKwAppIcon => 'ikon peluncur,ikon';

  @override
  String get searchKwPetSize => 'ukuran peliharaan';

  @override
  String get searchKwPetQuiet => 'diam,peliharaan diam';

  @override
  String get searchKwPetOutside =>
      'overlay,peliharaan mengambang,di luar aplikasi';

  @override
  String get searchKwPetDisplayWhen => 'tampilan peliharaan,kapan ditampilkan';

  @override
  String get searchKwPetOverlayShows =>
      'teman mengambang,teman di ruang kerja,peliharaan piksel,live2d';

  @override
  String get searchKwPetOverlayFraming =>
      'bingkai,seluruh tubuh,setengah tubuh';

  @override
  String get searchKwWorkshop =>
      'Workshop,unduh peliharaan,unduh teman,bagikan peliharaan,kirim';

  @override
  String get searchKwBlur => 'buram,kaca,buram kaca';

  @override
  String get searchKwAnimations => 'animasi,gerak,kurangi gerak';

  @override
  String get searchKwFluidMotion => 'cair,spring,memantul,cahaya,halus';

  @override
  String get searchKwNotifyEnabled => 'notifikasi aktif,matikan notifikasi';

  @override
  String get searchKwNotifyDone => 'balasan selesai,selesai';

  @override
  String get searchKwNotifyFailed => 'kesalahan,gagal,terhenti';

  @override
  String get searchKwNotifyApproval => 'persetujuan,menunggu Anda';

  @override
  String get searchKwNotifyQuestion => 'pertanyaan,bertanya pada Anda';

  @override
  String get searchKwNotifyLive =>
      'dynamic island,live update,aktivitas langsung,chip status bilah,now bar,pemberitahuan langsung,progres layar kunci';

  @override
  String get searchKwNotifySystem => 'suara,spanduk,layar kunci,sistem';

  @override
  String get searchKwPhoneConfirm =>
      'jangan tanya,konfirmasi,selalu tanya,tanpa konfirmasi';

  @override
  String get searchKwPhoneAutoCollapse => 'bilah mengambang,lipat,gelembung';

  @override
  String get searchKwPhoneEdgeGlow => 'cahaya tepi,cahaya,lampu,efek,pinggiran';

  @override
  String get searchKwPhoneSystemIsland =>
      'island,dynamic island,live update,bilah mengambang,kapsul';

  @override
  String get searchKwPhoneReturn => 'kembali,datang kembali';

  @override
  String get searchKwPhoneBackgroundGuide =>
      'konfirmasi latar belakang,kembali';

  @override
  String get searchKwAutoStart => 'mulai otomatis,jalankan';

  @override
  String get searchKwAutoSafe => 'mode aman,mode aman otomatis';

  @override
  String get searchKwEngineReset => 'atur ulang,hapus semua,pulihkan';

  @override
  String get searchKwEngineUninstall => 'hapus instalan,hapus,bebaskan ruang';

  @override
  String get searchKwWorkspaceRecovery =>
      'ruang kerja,indeks,pemulihan,penyelamatan,obrolan hilang,obrolan tidak bisa dibuka';

  @override
  String get searchKwAddProvider =>
      'tambah model,penyedia baru,model kustom,base url';

  @override
  String get searchKwSubagentDepth => 'kedalaman,tingkat';

  @override
  String get searchKwParallelCalls => 'paralel,panggilan bersamaan';

  @override
  String get searchKwCommandTimeout => 'batas waktu,batasan waktu';

  @override
  String get searchKwWebSearchKey => 'kunci penelusuran,kunci penelusuran web';

  @override
  String get searchKwChatLogUpload => 'privasi,log,unggah log,telemetri';

  @override
  String get searchKwAddSshHost => 'ssh,tambah host,hubungkan komputer';

  @override
  String get searchKwRemoteAutoConnect => 'sambung otomatis,saat diluncurkan';

  @override
  String get searchKwPermissionCurrent =>
      'izinkan untuk obrolan ini,obrolan ini';

  @override
  String get searchKwPermissionDefault =>
      'izin bawaan,hanya baca,ruang kerja,akses penuh,jalankan perintah otomatis,jangan tanya';

  @override
  String get searchSettingsHint => 'Cari pengaturan';

  @override
  String get searchSuggestDark => 'Mode gelap';

  @override
  String get searchSuggestBackground => 'Latar belakang';

  @override
  String get searchSuggestPermission => 'Izin';

  @override
  String get searchSuggestTextSize => 'Ukuran teks';

  @override
  String get searchCommon => 'Umum';

  @override
  String get searchRecent => 'Terbaru';

  @override
  String get searchFeatures => 'Fitur';

  @override
  String get searchNoResults => 'Tidak ada pengaturan yang cocok';

  @override
  String searchAskAi(String query) {
    return 'Tanya AI: “$query”';
  }

  @override
  String get searchKwPersonalization => 'personalisasi,preferensi,gaya';

  @override
  String get searchKwInterface => 'native,web,mode web,aplikasi web,umum';

  @override
  String get searchKwPrivacy => 'privasi,data,log,berbagi,statistik';

  @override
  String get searchKwAbout => 'tentang,versi,pembaruan,lisensi';

  @override
  String get searchKwPhoneConfirmEntry =>
      'konfirmasi,kontrol ponsel,jangan tanya';

  @override
  String get searchKwWebCodingView => 'tampilan coding,tampilan kerja,web';

  @override
  String get searchKwWebCollapse => 'langkah kerja,lipat,web';

  @override
  String get searchKwWebBusySend => 'kirim,antrean,saat AI bekerja';

  @override
  String get searchKwPluginsMarket => 'pasar plugin,pasang plugin,pasar';

  @override
  String get searchKwUsageStats =>
      'statistik,stat,data penggunaan,analitik,telemetri,anonim,privasi,data';

  @override
  String get searchKwQuickPanel =>
      'geser,geser ke kiri,pintasan,gestur,panel cepat,akses cepat';

  @override
  String get selfUpdateTransport => 'Rute instalasi';

  @override
  String get selfUpdateSystem => 'Instalasi normal (default)';

  @override
  String get selfUpdateShizuku => 'Shizuku';

  @override
  String get selfUpdateAdb => 'ADB lokal';

  @override
  String get selfUpdateSecurityNote =>
      'Setiap rute tetap tunduk pada tanda tangan APK serta kebijakan keamanan Android/vendor. Tidak ada jaminan pemindaian dilewati. Root tidak didukung; rute tidak pernah berganti otomatis setelah kegagalan.';

  @override
  String get selfUpdateNativeConfirm =>
      'Hanya pembaruan terverifikasi untuk aplikasi ini yang dipasang, dengan konfirmasi native tetap diperlukan. Memberi izin Shizuku bukan berarti menyetujui instalasi. Kontrol ponsel dan AI Shell boleh tetap nonaktif.';

  @override
  String get selfUpdateAuthorize => 'Minta izin Shizuku untuk pembaruan';

  @override
  String get selfUpdateRefresh => 'Segarkan status kanal';

  @override
  String selfUpdateShizukuStatus(String status) {
    return 'Shizuku: $status';
  }

  @override
  String get selfUpdateReady => 'Diizinkan';

  @override
  String get selfUpdatePermissionRequired =>
      'Pasang, jalankan, dan izinkan Shizuku terlebih dahulu';

  @override
  String get selfUpdateUnsupportedIdentity =>
      'Hanya UID shell 2000 yang didukung; root dan identitas lain tidak didukung';

  @override
  String get selfUpdateAdbHint =>
      'Gunakan identitas wireless debugging ponsel ini yang sudah dipasangkan; koneksi dimulai hanya saat Anda menekan Pasang. Jika belum dipasangkan, buka halaman pemasangan Android Shell yang sudah ada tanpa mengaktifkan Kontrol ponsel atau AI Shell. Kode pemasangan dan port tidak disimpan atau dicatat.';

  @override
  String get selfUpdatePairing => 'Buka panduan pemasangan Android Shell';

  @override
  String get selfUpdateAdbPaired => 'ADB lokal dipasangkan';

  @override
  String get selfUpdateAdbNotPaired => 'ADB lokal belum dipasangkan';

  @override
  String get selfUpdatePendingTitle => 'Memverifikasi hasil instalasi';

  @override
  String get selfUpdatePendingMessage =>
      'Instalasi mungkin masih berjalan. Tidak ada retry otomatis atau pergantian rute. Periksa prompt sistem, lalu baca status instalasi sebenarnya.';

  @override
  String get selfUpdateUnknownTitle => 'Hasil instalasi tidak diketahui';

  @override
  String get selfUpdateUnknownMessage =>
      'Waktu habis, koneksi terputus, atau proses keluar tidak membuktikan kegagalan. Tidak ada retry otomatis atau pergantian rute. Baca status instalasi sebenarnya terlebih dahulu.';

  @override
  String get selfUpdateReadResult => 'Baca status instalasi sebenarnya';

  @override
  String get selfUpdateVerifiedTitle => 'Versi terpasang terverifikasi';

  @override
  String selfUpdateVerifiedVersion(String version, int code) {
    return 'Versi saat ini $version (build $code), diverifikasi oleh lapisan native.';
  }

  @override
  String get selfUpdateFailedTitle => 'Instalasi tidak selesai';

  @override
  String get selfUpdateFailedMessage =>
      'Lapisan native melaporkan instalasi ini gagal. Periksa prompt sistem dan kode kesalahan, lalu pilih rute instalasi secara eksplisit.';

  @override
  String selfUpdateErrorCode(String code) {
    return 'Kode kesalahan: $code';
  }

  @override
  String get selfUpdateEndWaiting => 'Akhiri penantian ini';

  @override
  String get selfUpdateEndWaitingNote =>
      'Akhiri penantian ini hanya setelah memastikan sistem tidak lagi melakukan instalasi. Menghapus catatan tidak membatalkan instalasi sistem atau retry/pergantian rute. Konfirmasi native diperlukan lagi.';

  @override
  String get backupRecordFailed =>
      'Ponsel gagal menyimpan catatan pemulihan. Simpan ID percakapan di atas dan periksa target; jangan impor ulang.';

  @override
  String get backupSearchKeywords =>
      'cadangan,pulihkan,migrasi,salin percakapan,sinkron,backup,restore';

  @override
  String get backupTitle => 'Cadangan percakapan';

  @override
  String get backupHint =>
      'Cadangkan ke ponsel ini, lalu ganti host untuk memulihkan ke ruang kerja yang sudah ada. Setiap pemulihan membuat percakapan baru; lampiran, file sumber, dan relasi antar sesi tidak disertakan.';

  @override
  String get backupCancelled =>
      'Dibatalkan. Cadangan yang sudah diverifikasi dan disimpan tetap tersedia.';

  @override
  String get backupUnknown =>
      'Hasil perlu diperiksa. Hubungkan kembali ke target awal untuk menanyakan hasilnya, atau periksa dulu di host tersebut. Tidak ada impor ulang otomatis.';

  @override
  String backupFailed(String code) {
    return 'Operasi gagal ($code). Periksa koneksi atau penyimpanan sebelum mencoba lagi.';
  }

  @override
  String backupSaved(int count) {
    return 'Tersimpan $count cadangan.';
  }

  @override
  String backupSavedCloseFailed(int count) {
    return 'Tersimpan $count cadangan. Handle ekspor di sumber gagal ditutup; koneksi terputus atau tidak ada aktivitas akan melepaskannya.';
  }

  @override
  String backupRestoreConfirm(String title, String workspace) {
    return 'Pulihkan “$title” ke “$workspace”? Ini membuat percakapan baru tanpa menggabungkan atau menimpa riwayat yang ada.';
  }

  @override
  String backupRestored(String id) {
    return 'Dipulihkan. Percakapan baru: $id';
  }

  @override
  String backupRestoredDetached(String id) {
    return 'Riwayat dipulihkan tetapi tidak terhubung ke ruang kerja. ID percakapan: $id. Cari di target; jangan impor ulang.';
  }

  @override
  String get backupOriginalDevice =>
      'Gunakan identitas perangkat Remote yang sama untuk terhubung ke target awal dan menanyakan hasil pengiriman.';

  @override
  String get backupStorageFailed =>
      'Cadangan tidak dapat dibaca. Periksa penyimpanan aplikasi dan kunci sistem. Cadangan yang ada tidak akan direset atau ditimpa.';

  @override
  String get backupConnectHost =>
      'Hubungkan host Remote yang sudah dipasangkan untuk mencadangkan atau memulihkan percakapan.';

  @override
  String get backupNoWorkspace =>
      'Menunggu ruang kerja dari host. Jika belum ada, buat dulu di host.';

  @override
  String get backupWorkspace => 'Seluruh ruang kerja';

  @override
  String get backupToPhone => 'Cadangkan ke ponsel';

  @override
  String get backupExportUnsupported =>
      'Host ini tidak menyediakan ekspor sesi. Perbarui plugin Remote-nya.';

  @override
  String get backupImportUnsupported =>
      'Host ini tidak menyediakan impor sesi. Perbarui plugin Remote-nya.';

  @override
  String get backupPending => 'Pemulihan yang perlu diperiksa';

  @override
  String get backupCheck => 'Periksa';

  @override
  String get backupAcknowledge => 'Sudah diperiksa di target';

  @override
  String get backupAcknowledgeConfirm =>
      'Sudah diperiksa di target? Menghapus catatan tertunda ini mengizinkan impor manual lagi, yang dapat membuat percakapan ganda.';

  @override
  String get backupOnPhone => 'Cadangan di ponsel ini';

  @override
  String get backupEmpty =>
      'Belum ada cadangan. Cadangan hanya disimpan di ponsel ini dan akan hilang saat aplikasi dihapus.';

  @override
  String get backupRestore => 'Pulihkan ke ruang kerja saat ini';

  @override
  String get backupDeleteConfirm =>
      'Hapus cadangan lokal ini dan catatan pemulihannya? Percakapan di host tidak akan dihapus.';

  @override
  String get shellDeletePermanently => 'Hapus permanen';

  @override
  String get shellDeleteNoUndo =>
      'Tidak dapat dibatalkan; ini bukan pengarsipan';

  @override
  String get shellDeleteChecking =>
      'Memeriksa apakah host ini mendukung penghapusan permanen…';

  @override
  String get shellDeleteUnsupported =>
      'Host ini tidak mendukung penghapusan permanen yang aman. Pengarsipan tetap tersedia.';

  @override
  String get shellDeleteUnavailable =>
      'Penghapusan permanen yang aman tidak tersedia. Sambungkan ulang atau perbarui host ini; tidak ada yang diarsipkan sebagai gantinya.';

  @override
  String shellDeleteChatConfirmation(String title) {
    return 'Hapus permanen “$title”?';
  }

  @override
  String shellDeleteChatsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hapus permanen $count obrolan?',
      one: 'Hapus permanen 1 obrolan?',
    );
    return '$_temp0';
  }

  @override
  String get shellDeleteWarning =>
      'Riwayat obrolan yang dipilih akan dihapus permanen dari host ini. Tindakan ini tidak dapat dibatalkan dan bukan pengarsipan.\n\nDirektori kerja, file yang dihasilkan, fork, lampiran bersama, dan tautan berbagi cloud yang diterbitkan tetap disimpan. Tautan berbagi cloud harus dihapus terpisah. Obrolan subagen ikut dihapus bersama obrolan ini. Host menolak obrolan yang sedang berjalan atau yang memiliki tugas terjadwal.';

  @override
  String get shellDeleteOwnerChanged =>
      'Host atau koneksi berubah. Batalkan dan mulai penghapusan lagi; konfirmasi lama sudah tidak berlaku.';

  @override
  String get shellDeletingChats => 'Menghapus obrolan…';

  @override
  String shellChatsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan dihapus permanen',
      one: '1 obrolan dihapus permanen',
    );
    return '$_temp0';
  }

  @override
  String shellDeletePartial(int deleted, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      deleted,
      locale: localeName,
      other: '$deleted obrolan dihapus',
      one: '1 obrolan dihapus',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed gagal',
      one: '1 gagal',
    );
    return '$_temp0; $_temp1';
  }

  @override
  String get shellDeleteRunning =>
      'Hentikan pekerjaan yang berjalan sebelum menghapus. Host juga memeriksa tugas aktif dan jadwal.';

  @override
  String get shellDeleteRelated =>
      'Obrolan ini masih memiliki tugas terjadwal. Host menolak penghapusan untuk melindunginya.';

  @override
  String get shellDeleteWriterHeld =>
      'Proses lain sedang menggunakan obrolan ini. Tutup di sana lalu coba lagi.';

  @override
  String get shellDeleteNotFound =>
      'Obrolan sudah tidak ada di host ini. Muat ulang daftar.';

  @override
  String get shellDeleteConnectionLost =>
      'Koneksi terputus dan hasil penghapusan belum terkonfirmasi. Muat ulang daftar obrolan sebelum tindakan lebih lanjut.';

  @override
  String get shellDeleteArchivePending =>
      'Operasi pengarsipan sedang tertunda. Selesaikan atau batalkan sebelum menghapus.';

  @override
  String get shellDeleteInventoryChanged =>
      'Daftar obrolan berubah. Muat ulang dan pilih lagi obrolannya.';

  @override
  String get shellDeleteProtocolError =>
      'Hasil penghapusan belum terkonfirmasi. Muat ulang daftar obrolan sebelum tindakan lebih lanjut.';

  @override
  String get shellDeleteNotAttempted =>
      'Tidak dicoba. Periksa daftar obrolan sebelum mencoba lagi.';

  @override
  String get shellDeleteFailed =>
      'Host tidak dapat mengonfirmasi penghapusan. Muat ulang sebelum coba lagi.';

  @override
  String get setupAppearanceTitle => 'Pilih tampilan';

  @override
  String get setupAppearanceMessage => 'Bisa diubah kapan saja di Pengaturan';

  @override
  String get setupLightMode => 'Mode ringan';

  @override
  String get setupCapsulePreparing => 'Menyiapkan runtime';

  @override
  String setupCapsuleProgress(int percent) {
    return 'Runtime $percent%';
  }

  @override
  String setupCapsuleProgressSemantics(int percent) {
    return 'Menyiapkan runtime, $percent% selesai';
  }

  @override
  String get setupCapsuleReady => 'Runtime siap';

  @override
  String get setupCapsuleFailed => 'Instalasi gagal';

  @override
  String get setupWaitingBody => 'Lanjut otomatis setelah siap';

  @override
  String get setupNotifyWhenDone => 'Kami akan memberi notifikasi saat selesai';

  @override
  String get setupAwaitSignIn => 'Masuk DeepSeek dibuka setelah siap';

  @override
  String get shellApiKeyPrefixWarning =>
      'Kunci DeepSeek biasanya diawali sk-. Periksa apakah kunci yang disalin sudah benar.';

  @override
  String get shellApiKeyIncompleteWarning =>
      'Kunci ini tampaknya tidak lengkap. Periksa apakah semuanya tersalin.';

  @override
  String get shellBrowserUrlCopied => 'Gagal membuka browser. URL disalin.';

  @override
  String get shellSaveTryAgain => 'Gagal menyimpan. Coba lagi.';

  @override
  String get shellApiKeyUpdated => 'Kunci API diperbarui';

  @override
  String get shellReplaceApiKey => 'Ganti kunci API';

  @override
  String get shellEnterApiKey => 'Masukkan kunci API';

  @override
  String get shellApiKeyBilling =>
      'Ditagih oleh platform DeepSeek berdasarkan penggunaan';

  @override
  String get shellSaving => 'Menyimpan';

  @override
  String get shellSaveContinue => 'Simpan dan lanjutkan';

  @override
  String get shellSetUpLater => 'Siapkan nanti';

  @override
  String get shellClearField => 'Kosongkan';

  @override
  String get shellShow => 'Tampilkan';

  @override
  String get shellApiKeyEncrypted => 'Terenkripsi di ponsel ini';

  @override
  String get shellGetApiKey => 'Dapatkan kunci API';

  @override
  String get shellConnectDeepSeek => 'Hubungkan DeepSeek';

  @override
  String get shellConnectDeepSeekMessage =>
      'Masuk ke DeepSeek untuk mulai. Kunci API tidak diperlukan.';

  @override
  String get shellAccountSignInUnsupported =>
      'Engine ini tidak mendukung masuk dengan akun';

  @override
  String get shellSignInDeepSeek => 'Masuk dengan DeepSeek';

  @override
  String get shellUseApiKey => 'Pakai kunci API';

  @override
  String get shellOtherProviders => 'Penyedia lain';

  @override
  String shellOnboardingStep(int step, int steps) {
    return 'Langkah $step dari $steps';
  }

  @override
  String get shellRuntimeUpdating => 'Memperbarui runtime';

  @override
  String get shellRuntimePreparing => 'Menyiapkan runtime';

  @override
  String get shellRuntimeReady => 'Siap';

  @override
  String get shellRuntimeIncomplete => 'Pemasangan belum selesai';

  @override
  String get shellRuntimeFilesKept => 'Obrolan dan file Anda tetap ada';

  @override
  String get shellRuntimeFirstSetup =>
      'Pemasangan pertama memakan satu atau dua menit';

  @override
  String get shellRuntimeContinuing => 'Segera dilanjutkan';

  @override
  String get shellRuntimeRestoreFailed => 'Gagal memulihkan konten tersimpan';

  @override
  String get shellRuntimeExtractFailed => 'Gagal mengekstrak file';

  @override
  String get shellInstallLogs => 'Log pemasangan';

  @override
  String get shellRuntimeLocalOnly => 'Semua berjalan di ponsel ini';

  @override
  String get shellRuntimeContinueWithoutKept => 'Lanjutkan tanpa memulihkan';

  @override
  String get shellRuntimeAlmostDone => 'Hampir selesai';

  @override
  String shellRuntimeSecondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sekitar $count detik',
      one: 'Sekitar 1 detik',
    );
    return '$_temp0';
  }

  @override
  String shellRuntimeMinutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sekitar $count menit',
      one: 'Sekitar 1 menit',
    );
    return '$_temp0';
  }

  @override
  String get shellEngineLogs => 'Log engine';

  @override
  String get shellWelcomeMessage => 'Agen DeepSeek,\ndi saku Anda';

  @override
  String get shellGetStarted => 'Mulai';

  @override
  String get shellUsagePrivacyNotice => 'Pemberitahuan penggunaan dan privasi';

  @override
  String get shellUsageTermsTitle => 'Lisensi sumber terbuka dan penggunaan';

  @override
  String get shellUsageTermsBody =>
      'DSH Go adalah aplikasi tidak resmi yang dibangun di atas DeepSeek Harness. Kode sumbernya dirilis dengan lisensi AGPL-3.0. Model, host jarak jauh, dan plugin yang Anda pilih tunduk pada ketentuan masing-masing.';

  @override
  String get shellUsageDisclaimerTitle => 'Risiko dan penafian';

  @override
  String get shellUsageDisclaimerBody =>
      'Jawaban dan tindakan AI bisa salah. Periksa tindakan penting sebelum menjalankan perintah, mengubah file, atau mengontrol ponsel, dan berikan hanya izin yang diperlukan. Perangkat lunak disediakan apa adanya sejauh diizinkan oleh hukum, tanpa membatasi hak hukum Anda.';

  @override
  String get shellUsagePrivacyTitle => 'Pemberitahuan privasi';

  @override
  String get shellUsagePrivacyBody =>
      'Menjalankan engine di ponsel ini tidak berarti model berjalan luring. Model cloud, host jarak jauh, dan plugin pihak ketiga dapat memproses data melalui layanan yang Anda pilih. Jika Anda mengaktifkan fitur seperti pembacaan layar, konten terkait juga dapat dikirim ke model yang Anda pakai.';

  @override
  String get shellUsagePrivacyStats =>
      'Statistik penggunaan anonim DSH Go aktif secara bawaan dan tidak berisi obrolan, file, atau informasi akun. Sakelarnya bisa diubah di Pengaturan › Privasi & Berbagi.';

  @override
  String get shellUsagePrivacyAndroid =>
      'Android tetap melaporkan aktivitas harian dasar meski statistik penggunaan anonim dimatikan. Pengenalan teks dan pairing QR memakai Google ML Kit, yang SDK-nya dapat mengirim metrik penggunaan sendiri ke Google, terlepas dari sakelar statistik DSH Go.';

  @override
  String get shellSearchChats => 'Cari obrolan';

  @override
  String get shellCollapseChatList => 'Ciutkan daftar obrolan';

  @override
  String get shellExpandChatList => 'Luaskan daftar obrolan';

  @override
  String get shellChatList => 'Obrolan';

  @override
  String get shellChatDetails => 'Detail obrolan';

  @override
  String get shellCollapseDetails => 'Ciutkan detail';

  @override
  String get shellExpand => 'Luaskan';

  @override
  String get shellUndo => 'Batalkan';

  @override
  String shellFolderDeleted(String name) {
    return '“$name” dihapus';
  }

  @override
  String shellMovedToFolder(String name) {
    return 'Dipindahkan ke “$name”';
  }

  @override
  String get shellMovedOutOfFolder => 'Dipindahkan keluar dari folder';

  @override
  String get shellUnpinFailed => 'Gagal melepas pin. Coba lagi nanti.';

  @override
  String get shellPinFailed => 'Gagal menyematkan. Coba lagi nanti.';

  @override
  String shellChatsUnpinned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan dilepas pinnya',
      one: '1 obrolan dilepas pinnya',
    );
    return '$_temp0';
  }

  @override
  String shellChatsPinned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan disematkan',
      one: '1 obrolan disematkan',
    );
    return '$_temp0';
  }

  @override
  String get shellArchiveFailed => 'Gagal mengarsipkan. Coba lagi nanti.';

  @override
  String shellChatsStoppedArchived(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan dihentikan dan diarsipkan',
      one: '1 obrolan dihentikan dan diarsipkan',
    );
    return '$_temp0';
  }

  @override
  String shellChatsArchived(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan diarsipkan',
      one: '1 obrolan diarsipkan',
    );
    return '$_temp0';
  }

  @override
  String shellFilterLabel(String label) {
    return 'Filter: $label';
  }

  @override
  String get shellFolders => 'Folder';

  @override
  String get shellNoRunningChats => 'Tidak ada obrolan yang berjalan';

  @override
  String get shellNoPendingChats =>
      'Tidak ada obrolan yang menunggu persetujuan';

  @override
  String get shellNoUnreadChats => 'Tidak ada obrolan belum dibaca';

  @override
  String get shellNoChatsYet => 'Belum ada obrolan';

  @override
  String shellFolderLabel(String name) {
    return 'Folder “$name”';
  }

  @override
  String shellFolderChatCount(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Folder “$name”, $count obrolan',
      one: 'Folder “$name”, 1 obrolan',
    );
    return '$_temp0';
  }

  @override
  String get shellSort => 'Urutkan';

  @override
  String get shellRecentActivity => 'Aktivitas terbaru';

  @override
  String get shellCreatedTime => 'Tanggal dibuat';

  @override
  String get shellNewFolder => 'Folder baru';

  @override
  String get shellManageFolders => 'Kelola folder';

  @override
  String get shellMultiSelect => 'Pilih';

  @override
  String get shellFolderNameExists => 'Folder dengan nama ini sudah ada';

  @override
  String get shellEditFolder => 'Ubah folder';

  @override
  String get shellFolderMark => 'Tandai';

  @override
  String shellFolderColor(int number) {
    return 'Warna $number';
  }

  @override
  String get shellMoveToFolder => 'Pindahkan ke folder';

  @override
  String get shellMoveOutOfFolder => 'Pindahkan keluar dari folder';

  @override
  String get shellDeleteFolder => 'Hapus folder';

  @override
  String get shellDragToReorder => 'Tarik untuk mengurutkan ulang';

  @override
  String get shellSelectChats => 'Pilih obrolan';

  @override
  String shellSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dipilih',
      one: '1 dipilih',
    );
    return '$_temp0';
  }

  @override
  String get shellDeselectAll => 'Batalkan semua pilihan';

  @override
  String get shellSelectAll => 'Pilih semua';

  @override
  String get shellUnpin => 'Lepas pin';

  @override
  String get shellArchive => 'Arsipkan';

  @override
  String get shellCurrentlyRunning => 'Berjalan';

  @override
  String get shellUnread => 'Belum dibaca';

  @override
  String get shellPinned => 'Disematkan';

  @override
  String get shellEngineNotRunning => 'Engine tidak berjalan';

  @override
  String shellHostNotConnected(String name) {
    return 'Belum terhubung ke “$name”';
  }

  @override
  String get shellSearchAfterConnecting => 'Hubungkan untuk mencari';

  @override
  String get shellChatsLoadFailed => 'Gagal memuat obrolan';

  @override
  String shellSearchHostChats(String name) {
    return 'Cari obrolan di “$name”';
  }

  @override
  String get shellSearchTitlesHint => 'Cari judul, termasuk obrolan terarsip';

  @override
  String get shellSearchContentHint =>
      'Cari judul dan isi, termasuk obrolan terarsip';

  @override
  String get shellLoadingChatsEllipsis => 'Memuat obrolan…';

  @override
  String get shellNoMatchingChats => 'Tidak ada obrolan yang cocok';

  @override
  String get shellSearchDifferentKeywords =>
      'Coba kata kunci lain, atau pisahkan kata dengan spasi';

  @override
  String get shellArchived => 'Terarsip';

  @override
  String get shellRestoreBeforeOpening =>
      'Pulihkan obrolan terarsip ini untuk membukanya';

  @override
  String get shellRestoreAndOpen => 'Pulihkan dan buka';

  @override
  String get shellRestoreFailed => 'Gagal memulihkan. Coba lagi nanti.';

  @override
  String get shellSearchingMessages => 'Mencari isi pesan…';

  @override
  String get shellHostTitleSearchOnly =>
      'Host ini hanya mendukung pencarian judul';

  @override
  String get shellContentSearchFailed =>
      'Gagal mencari isi. Hanya menampilkan hasil pencarian judul.';

  @override
  String get shellContentSearchLimit =>
      'Pencarian isi menampilkan 20 obrolan paling relevan';

  @override
  String get shellMoveToOtherFolder => 'Pindahkan ke folder lain';

  @override
  String get shellArchiveStopsTurn => 'Putaran saat ini akan dihentikan';

  @override
  String get shellRenameFailed => 'Gagal mengubah nama. Coba lagi nanti.';

  @override
  String shellChatStoppedArchived(String title) {
    return '“$title” dihentikan dan diarsipkan';
  }

  @override
  String shellChatArchived(String title) {
    return '“$title” diarsipkan';
  }

  @override
  String get shellRenameChat => 'Ubah nama obrolan';

  @override
  String get shellChatTitle => 'Judul obrolan';

  @override
  String shellUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count belum dibaca',
      one: '1 belum dibaca',
    );
    return '$_temp0';
  }

  @override
  String get shellLoadingChats => 'Memuat obrolan';

  @override
  String get shellWorkspaceNoChats => 'Belum ada obrolan di sini';

  @override
  String get shellWorkspaceNewChatsHint =>
      'Obrolan baru dibuat di ruang kerja ini. Obrolan lama tidak dipindahkan otomatis; cari di Semua obrolan.';

  @override
  String get shellNewChatsHint => 'Obrolan baru tampil di sini';

  @override
  String get shellEngineStarting => 'Engine sedang dimulai';

  @override
  String get shellChatsAfterStarting =>
      'Obrolan tampil setelah engine berjalan';

  @override
  String get shellStartEngine => 'Jalankan engine';

  @override
  String get shellEngineStatusHint => 'Lihat status di “Engine”';

  @override
  String shellHostUnreachable(String name) {
    return '“$name” tidak dapat dijangkau';
  }

  @override
  String shellHostReconnecting(String name) {
    return 'Menyambung ulang ke “$name”…';
  }

  @override
  String get shellRetryNow => 'Coba lagi sekarang';

  @override
  String shellHostConnecting(String name) {
    return 'Menghubungkan ke “$name”…';
  }

  @override
  String get shellHostChatsAfterConnecting =>
      'Obrolan host ini tampil setelah terhubung';

  @override
  String shellCurrentHostLabel(String name, String view) {
    return 'Host saat ini: $name, $view. Ganti host';
  }

  @override
  String get shellChatGone => 'Obrolan ini sudah tidak ada';

  @override
  String get shellAccentMist => 'Kabut';

  @override
  String get shellAccentDaiqing => 'Hijau biru';

  @override
  String get shellAccentDusk => 'Senja';

  @override
  String get shellAccentTurquoise => 'Akuamar';

  @override
  String get shellAccentAmber => 'Ambar';

  @override
  String get shellAccentGraphite => 'Batu tulis';

  @override
  String get shellHideTurnFooter => 'Bagian bawah putaran';

  @override
  String get shellHideTokenCount => 'Jumlah token';

  @override
  String get shellHideReasoning => 'Proses berpikir';

  @override
  String get shellHideActivityStrip => 'Strip aktivitas';

  @override
  String get shellHideWhaleTail => 'Ekor paus';

  @override
  String get shellHideTodoPill => 'Bilah daftar tugas';

  @override
  String get shellHideGoalBar => 'Bilah tujuan';

  @override
  String get shellToday => 'Hari ini';

  @override
  String get shellThisWeek => 'Minggu ini';

  @override
  String get shellEarlier => 'Sebelumnya';

  @override
  String get shellSeatNative => 'Native';

  @override
  String get shellSeatIsland => 'Web tersemat';

  @override
  String get shellSeatWeb => 'Buka di DSH Web';

  @override
  String get shellPlugins => 'Plugin';

  @override
  String get shellHeaderActions => 'Tombol header';

  @override
  String get shellAllHidden => 'Semua disembunyikan';

  @override
  String shellSettingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get shellQuickActions => 'Tindakan cepat';

  @override
  String get shellSuggestionCards => 'Kartu saran';

  @override
  String shellSuggestionCardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kartu',
      one: '1 kartu',
    );
    return '$_temp0';
  }

  @override
  String get shellDrawerGroups => 'Grup laci';

  @override
  String get shellDrawerSort => 'Urutan grup laci';

  @override
  String get shellDrawerFilter => 'Filter laci';

  @override
  String get shellPending => 'Menunggu';

  @override
  String get shellAll => 'Semua';

  @override
  String get shellDensity => 'Kepadatan';

  @override
  String get shellCompact => 'Ringkas';

  @override
  String get shellSpacious => 'Longgar';

  @override
  String get shellThemeMode => 'Mode tampilan';

  @override
  String get shellAccentColor => 'Warna aksen';

  @override
  String get shellPet => 'Peliharaan';

  @override
  String get shellConfigured => 'Ditetapkan';

  @override
  String get shellShortcuts => 'Pintasan keyboard';

  @override
  String get shellConfigFileTooLarge => 'File melebihi 64 KiB';

  @override
  String get shellConfigRootNotObject => 'Level teratas harus berupa objek';

  @override
  String get shellConfigVersionMissing => 'Versi tidak ditemukan';

  @override
  String get shellConfigVersionNotInt => 'version harus berupa bilangan bulat';

  @override
  String get shellConfigVersionTooLow => 'version mulai dari 1';

  @override
  String shellConfigVersionTooHigh(int version) {
    return 'Perbarui aplikasi untuk memakai versi $version';
  }

  @override
  String get shellConfigNotObject => 'Diharapkan objek';

  @override
  String get shellConfigNotArray => 'Diharapkan larik';

  @override
  String get shellConfigNotString => 'Diharapkan string';

  @override
  String get shellConfigNotBool => 'Diharapkan true atau false';

  @override
  String get shellConfigEmpty => 'Tidak boleh kosong';

  @override
  String get shellConfigUnknownKey => 'Kunci tidak dikenal, diabaikan';

  @override
  String get shellConfigDuplicateKey =>
      'Kunci ganda, hanya yang terakhir yang dipakai';

  @override
  String get shellConfigDuplicateItem => 'Duplikat, diabaikan';

  @override
  String shellConfigMissing(String key) {
    return 'Kurang $key';
  }

  @override
  String shellConfigTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Melebihi $count karakter, dipotong',
      one: 'Melebihi 1 karakter, dipotong',
    );
    return '$_temp0';
  }

  @override
  String shellConfigTooLong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Melebihi $count karakter',
      one: 'Melebihi 1 karakter',
    );
    return '$_temp0';
  }

  @override
  String shellConfigTooMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maksimal $count item, sisanya diabaikan',
      one: 'Maksimal 1 item, sisanya diabaikan',
    );
    return '$_temp0';
  }

  @override
  String get shellConfigValueNoun => 'nilai';

  @override
  String shellConfigUnsupportedValue(String noun, String value) {
    return '$noun “$value” tidak didukung';
  }

  @override
  String get shellConfigHeaderItem => 'Diharapkan ID tombol atau objek';

  @override
  String get shellConfigHeaderId =>
      'ID boleh memakai huruf, angka, dan -, diawali huruf kecil';

  @override
  String get shellConfigIdTaken => 'ID ganda';

  @override
  String get shellConfigCommandSlash =>
      'Nama perintah tidak mengandung /, dihapus';

  @override
  String get shellConfigCommandName =>
      'Nama perintah hanya boleh memakai huruf, angka, dan : . _ -';

  @override
  String get shellConfigNoNewline => 'Baris baru tidak diizinkan';

  @override
  String get shellConfigHttpsOnly => 'Hanya tautan HTTPS yang didukung';

  @override
  String get shellConfigBadUrl => 'Format tautan tidak valid';

  @override
  String get shellConfigAccentFormat => 'Pakai #RRGGBB untuk warna';

  @override
  String get shellConfigAccentBoth =>
      'Pilih salah satu dari ini atau accentPreset; accentPreset yang dipakai';

  @override
  String get shellConfigPetId =>
      'ID hanya boleh memakai huruf kecil, angka, dan -';

  @override
  String get shellConfigKeysFormat => 'Format tidak valid, misalnya ctrl+k';

  @override
  String get shellConfigSystemKey => 'Tombol sistem tidak diizinkan';

  @override
  String get shellConfigNeedModifier => 'Sertakan ctrl atau alt';

  @override
  String get shellConfigReservedKey => 'Dipakai oleh sistem atau keyboard';

  @override
  String shellConfigDuplicateShortcut(String pointer) {
    return 'Ganda dengan $pointer';
  }

  @override
  String get shellConfigSlotName => 'Format nama slot tidak valid';

  @override
  String get shellConfigUnknownSlot =>
      'Slot ini belum ada di DSH, disimpan untuk nanti';

  @override
  String get shellConfigUnseatableSlot => 'Plugin tidak didukung di sini';

  @override
  String get shellConfigPackageName => 'Format nama paket tidak valid';

  @override
  String get shellConfigActionNoun => 'tindakan';

  @override
  String get shellConfigPageNoun => 'halaman';

  @override
  String get shellConfigButtonNoun => 'tombol';

  @override
  String get shellConfigIconNoun => 'ikon';

  @override
  String get shellConfigNotTextFile => 'Bukan file teks';

  @override
  String shellJsonPosition(int line, int column, String reason) {
    return 'Baris $line, kolom $column: $reason';
  }

  @override
  String get shellJsonEmptyFile => 'File kosong';

  @override
  String get shellJsonExtraContent => 'Ada konten tambahan di akhir';

  @override
  String get shellJsonIncompleteFile => 'File belum lengkap';

  @override
  String get shellJsonCommentsUnsupported => 'Komentar tidak didukung';

  @override
  String get shellJsonDoubleQuotes => 'String memerlukan tanda kutip ganda';

  @override
  String get shellJsonMissingValue => 'Nilai tidak ditemukan di sini';

  @override
  String shellJsonUnknownContent(String value) {
    return 'Konten tidak dikenal “$value”';
  }

  @override
  String get shellJsonTooDeep => 'Sarang terlalu dalam';

  @override
  String get shellJsonExtraComma => 'Koma tambahan';

  @override
  String get shellJsonQuotedKey => 'Kunci memerlukan tanda kutip ganda';

  @override
  String get shellJsonExpectedKey => 'Diharapkan kunci di sini';

  @override
  String get shellJsonMissingColon => 'Kurang titik dua setelah kunci';

  @override
  String get shellJsonMissingComma => 'Kurang koma di sini';

  @override
  String shellJsonUnexpectedContent(String value) {
    return '“$value” tidak terduga di sini';
  }

  @override
  String get shellJsonUnterminatedString => 'String tidak ditutup';

  @override
  String get shellJsonBadEscape => 'Escape string tidak valid';

  @override
  String get shellJsonStringNewline =>
      'String tidak boleh memuat baris baru langsung';

  @override
  String get shellJsonControlCharacter => 'String memuat karakter kontrol';

  @override
  String get shellJsonBadNumber => 'Format angka tidak valid';

  @override
  String shellSkillInstallPrompt(String skill) {
    return 'Pasang keterampilan antarmuka DSH Go $skill di host ini:';
  }

  @override
  String shellSkillInstallDirectory(String skill) {
    return '1. Buat folder tujuan `\$DSH_HOME/skills/$skill/` jika perlu (atau `~/.dsh/skills/$skill/` jika DSH_HOME tidak disetel).';
  }

  @override
  String get shellSkillInstallFiles =>
      '2. Tulis setiap file di bawah pada jalur relatif yang ditentukan, dengan isi persis seperti diberikan.';

  @override
  String get shellSkillInstallConfirm => '4. Beri tahu saya setelah terpasang.';

  @override
  String shellSkillInstallFile(String path) {
    return 'File `$path`:';
  }

  @override
  String get shellFromUiJson => 'Dari ui.json';

  @override
  String get shellViewSource => 'Lihat sumber';

  @override
  String get shellSourcePosition => 'Lokasi';

  @override
  String get shellRestoreDefaults => 'Kembalikan ke bawaan';

  @override
  String get shellConfigNotApplied => 'Tidak diterapkan';

  @override
  String shellConfigDroppedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count masalah tidak diterapkan',
      one: '1 masalah tidak diterapkan',
    );
    return '$_temp0';
  }

  @override
  String shellConfigAppliedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item diterapkan',
      one: '1 item diterapkan',
    );
    return '$_temp0';
  }

  @override
  String get shellInterfaceConfig => 'Konfigurasi UI';

  @override
  String get shellSkillNotInstalled => 'Keterampilan belum terpasang';

  @override
  String get shellInstallInterfaceSkill => 'Pasang keterampilan antarmuka';

  @override
  String get shellInstallInterfaceSkillMessage =>
      'Setelah terpasang, AI dapat mengatur antarmuka aplikasi sesuai permintaan Anda';

  @override
  String get shellNoUiJson => 'Tidak ada ui.json';

  @override
  String get shellConfigUsingPrevious =>
      'Tidak diterapkan, konfigurasi sebelumnya tetap dipakai';

  @override
  String get shellConfigDroppedHeading => 'Tidak diterapkan';

  @override
  String get shellConfigNotesHeading => 'Peringatan';

  @override
  String get shellConfigAppliedHeading => 'Diterapkan';

  @override
  String shellConfigValueOptions(String noun, String value, String options) {
    return '$noun “$value” tidak didukung, opsi: $options';
  }

  @override
  String get shellListSeparator => ', ';

  @override
  String shellSkillInstallCheck(String command) {
    return '3. Jalankan $command setelah menulis file. Jika berhasil, pemasangan selesai (pesan bahwa ui.json belum ada adalah hal wajar).';
  }

  @override
  String get shellSemanticsSeparator => ', ';

  @override
  String shellChatsArchivedPartial(int count, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan diarsipkan',
      one: '1 obrolan diarsipkan',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: 'gagal mengarsipkan $failed obrolan',
      one: 'gagal mengarsipkan 1 obrolan',
    );
    return '$_temp0; $_temp1';
  }

  @override
  String get shellPanelOverview => 'Info';

  @override
  String get shellPanelWorkspace => 'Ruang kerja';

  @override
  String get shellPanelModel => 'Model';

  @override
  String get shellPanelHost => 'Host';

  @override
  String get shellPanelOpenFull => 'Buka halaman penuh';

  @override
  String get shellPanelNoPlugins => 'Belum ada panel plugin untuk obrolan ini';

  @override
  String shellPanelTokensUsed(String tokens) {
    return '$tokens token terpakai';
  }

  @override
  String shellPanelMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagi',
      one: '1 lagi',
    );
    return '$_temp0';
  }

  @override
  String shellPanelTodosLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tugas lagi',
      one: '1 tugas lagi',
    );
    return '$_temp0';
  }

  @override
  String get shellQuickPanel => 'Pintasan';

  @override
  String shellQuickPanelHint(String path) {
    return 'Ubah ini di $path';
  }

  @override
  String get speechReadAloud => 'Bacakan';

  @override
  String get speechReadAloudStop => 'Hentikan bacaan';

  @override
  String get speechReadSection => 'Bacakan';

  @override
  String get speechReadFooter =>
      'Dipakai tombol bacakan di bawah balasan, ruang pendamping, dan panggilan suara.';

  @override
  String get speechVoiceTitle => 'Suara pembaca';

  @override
  String get speechVoiceHello => 'Halo, ini suara pembaca.';

  @override
  String get speechVoiceDeepseek => 'DeepSeek';

  @override
  String get speechVoiceDeepseekHint =>
      'Dibayar oleh akun DeepSeek yang sedang masuk; kunci API di Pengaturan dipakai saat belum masuk atau saat akun tidak bisa membayar layanan suara. Tidak perlu pengaturan tambahan';

  @override
  String get speechVoiceDeepseekFooter =>
      'Ditagih per jumlah karakter yang dibacakan; lihat platform DeepSeek untuk harga. Blok kode, tabel, dan alamat tautan tidak dibacakan.';

  @override
  String get speechVoiceStella => 'Stella (perempuan)';

  @override
  String get speechVoiceTide => 'Tide (laki-laki)';

  @override
  String get speechVoiceStellaShort => 'Stella';

  @override
  String get speechVoiceTideShort => 'Tide';

  @override
  String get speechVoiceFollow => 'Sama seperti bacakan';

  @override
  String get speechVoiceFollowHint => 'Suara pembaca di Pengaturan › Suara';

  @override
  String get speechNotSetUp =>
      'Suara pembaca belum diatur. Lihat Pengaturan › Suara';

  @override
  String get speechNoCredential =>
      'Masuk ke DeepSeek atau tambahkan kunci API di Pengaturan dulu';

  @override
  String get speechAccountUnusable =>
      'Akun yang sedang masuk tidak bisa membayar suara DeepSeek di sini: DSH yang terhubung lebih lama (pembaruan mengatasinya), atau koneksi melewati DSH Remote. Tambahkan kunci API DeepSeek di Pengaturan untuk menggunakannya';

  @override
  String get speechSignIn =>
      'Akun DeepSeek tidak bisa membayar layanan suara (masa masuk habis, atau suara hanya menerima kunci API). Masuk lagi, atau tambahkan kunci API di Pengaturan';

  @override
  String get speechUnauthorized =>
      'Kunci API DeepSeek ditolak. Periksa di Pengaturan';

  @override
  String get speechBalance => 'Saldo DeepSeek tidak cukup';

  @override
  String get speechRateLimited =>
      'Terlalu banyak permintaan. Coba lagi sebentar';

  @override
  String get speechNothingToRead =>
      'Balasan ini tidak ada teks untuk dibacakan';

  @override
  String get speechNotHeard => 'Tidak terdengar jelas. Ulangi, ya';

  @override
  String get speechTooLong =>
      'Rekaman terlalu panjang. Coba bagi menjadi bagian yang lebih pendek';

  @override
  String get speechBusy => 'Layanan suara sedang sibuk. Coba lagi sebentar';

  @override
  String get speechNetwork =>
      'Tidak dapat menjangkau layanan suara. Periksa jaringan';

  @override
  String get speechReadFailed => 'Gagal membacakan';

  @override
  String get speechListenFailed => 'Gagal mengenali';

  @override
  String get speechCloudNotice =>
      'Suara Anda dikirim ke DeepSeek untuk dikenali. Agar pengenalan dilakukan di ponsel, ganti ke model suara.';

  @override
  String get speechCloudNotSetUp => 'Layanan pengenalan cloud belum diatur';

  @override
  String get speechCallTile => 'Panggilan suara';

  @override
  String get speechCallSection => 'Panggilan suara';

  @override
  String get speechCallFooter =>
      'Saat panggilan, berhenti sejenak setelah bicara lalu ucapan dikirim; balasan dibacakan selagi ditulis.';

  @override
  String get speechCallBargeIn => 'Potong dengan suara';

  @override
  String get speechCallBargeInHint =>
      'Saat Anda bicara bersamaan dengan AI, suaranya mengecil; “iya” membuatnya lanjut, ucapan lain menghentikannya';

  @override
  String get speechCallSpoken => 'Balasan percakapan';

  @override
  String get speechCallSpokenHint =>
      'Pesan pertama dalam panggilan meminta balasan yang singkat dan percakapan';

  @override
  String get speechCallSpeaker => 'Speaker aktif secara bawaan';

  @override
  String get speechCallSpeakerHint =>
      'Headphone selalu dipakai saat tersambung';

  @override
  String get speechCallHint =>
      '(Ini panggilan suara; ucapanku dikenali lewat pengenalan suara. Tolong jawab singkat dan natural, tanpa Markdown, daftar, tabel, atau blok kode.)';

  @override
  String speechCallCutNote(String heard) {
    return '(Aku memotongmu saat kamu mengatakan “$heard”; sisanya tidak kudengar.)';
  }

  @override
  String get speechCallCutEarly =>
      '(Aku memotongmu sebelum kamu mengatakan apa pun; balasan itu tidak kudengar.)';

  @override
  String get speechCallCue => 'Suara tanda berpikir';

  @override
  String get speechCallCueHint => 'Dering halus saat balasan agak lama mulai';

  @override
  String get speechCallBackground => 'Tetap panggilan di latar belakang';

  @override
  String get speechCallBackgroundHint =>
      'Tetap bicara saat berpindah aplikasi atau mengunci layar; berakhir jika dimatikan atau dibatasi oleh sistem';

  @override
  String get speechLiveSection => 'Subtitle langsung';

  @override
  String get speechLiveName => 'Pengenal streaming';

  @override
  String get speechLiveSystemName => 'Pengenal sistem (Mandarin)';

  @override
  String get speechLiveSystemReadyNote =>
      'Disediakan HarmonyOS, tidak perlu mengunduh model; panggilan otomatis memakainya';

  @override
  String get speechLiveSystemBusy => 'Sedang digunakan';

  @override
  String get speechLiveSystemBusyNote =>
      'Input suara atau pengenalan lain sedang memakainya; ketuk Coba lagi setelah selesai';

  @override
  String speechLiveSystemFailedNote(String reason) {
    return 'Pengenalan sistem tidak tersedia di ponsel ini saat ini: $reason';
  }

  @override
  String get speechLiveSystemFooter =>
      'Subtitle dan deteksi potongan ucapan berjalan di ponsel lewat pengenal HarmonyOS; teks yang dikirim ke AI tetap berasal dari pengenalan yang dipilih di atas, dan pilihan cloud mengunggah rekaman.';

  @override
  String speechLiveAbsentNote(String mb) {
    return 'Unduh agar panggilan menampilkan kata-kata Anda selagi bicara dan berhenti lebih cepat saat Anda menyela. Sekitar $mb; berjalan di ponsel';
  }

  @override
  String speechLiveReadyNote(String mb) {
    return 'Memakai $mb. Panggilan otomatis menggunakannya';
  }

  @override
  String get speechLiveBlocked => 'Nonaktif';

  @override
  String get speechLiveBlockedNote =>
      'Pernah bermasalah di ponsel ini, jadi subtitle langsung dinonaktifkan; panggilan tetap berjalan seperti biasa. Hapus lalu unduh lagi untuk mencoba sekali lagi.';

  @override
  String get speechLiveFooter =>
      'Subtitle dan penyelaan berjalan di ponsel; teks yang dikirim ke AI tetap berasal dari pengenalan yang dipilih di atas, dan pengenalan cloud mengunggah rekaman.';

  @override
  String get speechLiveDeleteTitle => 'Hapus pengenal streaming?';

  @override
  String get speechLiveDeleteBody =>
      'Panggilan tidak lagi menampilkan subtitle langsung. Anda dapat mengunduhnya lagi kapan saja.';

  @override
  String get speechCallStarting => 'Menghubungkan';

  @override
  String get speechCallListening => 'Mendengarkan';

  @override
  String get speechCallHearing => 'Anda sedang bicara';

  @override
  String get speechCallThinking => 'Berpikir';

  @override
  String get speechCallSpeaking => 'Sedang bicara. Ketuk cahaya untuk melewati';

  @override
  String get speechCallMuted => 'Dibisukan';

  @override
  String get speechCallEnded => 'Panggilan berakhir';

  @override
  String get speechCallEndPermission => 'Tidak ada izin mikrofon';

  @override
  String get speechCallEndMicrophone =>
      'Mikrofon sedang digunakan atau tidak dapat dibuka';

  @override
  String get speechCallEndNoRecognizerSignedIn =>
      'Panggilan memerlukan cara mengenali ucapan. Akun yang sedang masuk tidak bisa membayar suara DeepSeek di sini (DSH yang terhubung lebih lama, atau melewati DSH Remote): tambahkan kunci API DeepSeek di Pengaturan, atau unduh model suara di Pengaturan › Suara';

  @override
  String get speechCallEndNoRecognizer =>
      'Panggilan memerlukan pengenal yang menerima rekaman: masuk ke DeepSeek, tambahkan kunci API, atau unduh model suara';

  @override
  String get speechCallEndBackground =>
      'Panggilan berakhir saat aplikasi ke latar belakang';

  @override
  String get speechCallEndFailed => 'Rekaman gagal; panggilan telah berakhir';

  @override
  String get speechCallSendFailed => 'Itu tidak terkirim. Ulangi, ya';

  @override
  String get speechCallSkipHint => 'Lewati balasan ini';

  @override
  String get speechCallTranscript => 'Subtitle';

  @override
  String get speechCallTranscriptHint =>
      'Semua yang dikatakan dalam panggilan ini';

  @override
  String get speechCallTranscriptEmpty =>
      'Belum ada yang dikatakan. Semua yang Anda berdua ucapkan ditulis di sini, baris demi baris.';

  @override
  String get speechCallTranscriptCut => 'Anda menyela di sini';

  @override
  String get speechCallMute => 'Bisukan';

  @override
  String get speechCallUnmute => 'Nyalakan suara';

  @override
  String get speechCallHangUp => 'Tutup panggilan';

  @override
  String get speechCallSpeakerOn => 'Speaker';

  @override
  String get speechCallEarpiece => 'Earphone';

  @override
  String get speechBackdropTitle => 'Latar panggilan';

  @override
  String get speechCallSettings => 'Pengaturan panggilan';

  @override
  String get speechCallPause => 'Jeda sebelum dia menjawab';

  @override
  String get speechCallPauseQuick => 'Singkat';

  @override
  String get speechCallPauseNormal => 'Sedang';

  @override
  String get speechCallPausePatient => 'Lama';

  @override
  String get speechCallPauseHint =>
      'Pilih Lama kalau dia menyela saat Anda berjeda; Singkat kalau dia terasa lambat menjawab.';

  @override
  String get speechCallSpeechSection => 'Suara dan pengenalan';

  @override
  String get speechCallVoice => 'Suara dia';

  @override
  String get speechCallSpeechHint =>
      'Perubahan berlaku mulai kalimat berikutnya.';

  @override
  String get speechBackdropSea => 'Laut dalam';

  @override
  String get speechBackdropImage => 'Gambar saya';

  @override
  String get speechBackdropImagePick => 'Pilih gambar';

  @override
  String get speechBackdropCompanion => 'Pendamping';

  @override
  String get speechBackdropHint =>
      'Gambar dilembutkan dan digelapkan agar subtitle tetap terbaca. Bersama pendamping, dia ikut berbicara mengikuti suara.';

  @override
  String get speechBackdropHintChange =>
      'Ketuk Gambar saya lagi untuk menggantinya. Bersama pendamping, dia ikut berbicara mengikuti suara.';

  @override
  String get speechBackdropNoCompanion =>
      'Atur dia dulu di ruang pendamping agar bisa ikut ke dalam panggilan.';

  @override
  String get speechBackdropReplace => 'Ganti gambar';

  @override
  String get speechBackdropPickFailed =>
      'Gambar ini tidak bisa dipakai. Coba yang lain';

  @override
  String get speechCallVisual => 'Cahaya';

  @override
  String get speechCallVisualRing => 'Lingkaran';

  @override
  String get speechCallVisualMono => 'Garis';

  @override
  String get speechCallVisualGlass => 'Bola';

  @override
  String get speechInsecure =>
      'Alamat layanan itu bukan https; kunci tidak bisa dikirim begitu';

  @override
  String starPromptTitle(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Aku sudah menemani kamu di DSH Go selama $hours jam⁠~',
      one: 'Aku sudah menemani kamu di DSH Go selama satu jam⁠~',
      zero: 'Aku sudah menemani kamu di DSH Go selama setengah jam⁠~',
    );
    return '$_temp0';
  }

  @override
  String get starPromptBody =>
      'DSH Go gratis dan sumber terbuka. Kalau aplikasi ini membuat ponselmu sedikit lebih nyaman dipakai, beri Star, ya — ikan kecil ini sangat berterima kasih!';

  @override
  String get starPromptPlea => 'Tolong, ya~ Ini benar-benar berarti!!';

  @override
  String get starPromptBody2 =>
      'Kayaknya kamu suka di sini! Cuma butuh beberapa detik untuk memberi Star, dan itu membantu lebih banyak orang menemukan DSH Go serta membuat ikan kecil ini makin semangat!';

  @override
  String get starPromptPlea2 => 'Cuma kurang satu bintang darimu~';

  @override
  String get starPromptBody3 =>
      'DSH Go gratis dan tanpa iklan — Star adalah cara agar lebih banyak orang melihatnya. Kalau aplikasi ini membantumu, mau beri ikan kecil ini satu bintang?';

  @override
  String get starPromptPlea3 => 'Ikan kecil ini menunggu dengan mata berbinar~';

  @override
  String get starPromptBody4 =>
      'Aku sudah di sini sejak awal. Kalau DSH Go sekarang jadi aplikasi yang kamu buka setiap hari, Star adalah ucapan terima kasih terbaik bagi penulisnya.';

  @override
  String get starPromptPlea4 => 'Tolong, cuma satu ketukan~';

  @override
  String get starPromptBody5 =>
      'Ini terakhir kalinya aku bertanya. Mau kasih Star atau tidak, aku tetap akan menemani kamu. Tapi kalau kamu mau, satu Star akan membuat ikan kecil ini sangat senang!';

  @override
  String get starPromptPlea5 => 'Terakhir, tolong, ya!';

  @override
  String get starPromptStar => 'Beri Star di GitHub';

  @override
  String get starPromptDone => 'Sudah diberi Star';

  @override
  String get starPromptLater => 'Nanti saja';

  @override
  String get starSettingsTitle => 'Beri Star DSH Go di GitHub';

  @override
  String get starMonthTitle => 'DSH Go genap sebulan⁠~';

  @override
  String get starMonthBody =>
      'Selama bulan pertama uji terbuka, DSH Go merilis lebih dari 20 versi dan banyak fitur baru, dan tetap gratis serta sumber terbuka. Makin banyak Star, makin banyak orang menemukannya — pada ulang tahun pertamanya, mau beri satu?';

  @override
  String get starMonthPlea =>
      'Lebih dari 35.000 orang sudah memberi Star — tinggal kamu yang belum⁠~ Bantu wujudkan AI untuk semua!';

  @override
  String get hubStartPage => 'Halaman awal';

  @override
  String get hubChatSuggestions => 'Saran obrolan';

  @override
  String get hubChatSuggestionsHint =>
      'Tampilkan saran obrolan di halaman awal';

  @override
  String get searchKwChatSuggestions =>
      'halaman awal,halaman kosong,obrolan baru,saran obrolan,kartu saran';

  @override
  String get phoneStartupFailureStopping => 'Gagal memulai; menghentikan';

  @override
  String phoneStartupFailureStoppingDetail(String reason) {
    return 'Gagal memulai; menghentikan. $reason';
  }

  @override
  String get phoneStartupTokenTimeout =>
      'Waktu mulai habis: tidak ada token awal yang diterima dalam 180 detik. Periksa log.';

  @override
  String get phoneStartupPortNotReady =>
      'Token awal sudah diterima, tetapi port layanan lokal belum siap. Periksa log.';

  @override
  String get stateDiagnosticsSubject => 'Paket diagnostik DSH Go';

  @override
  String get stateStoragePermission =>
      'Tidak ada izin penyimpanan untuk menyimpan ke Unduhan';

  @override
  String get stateDiagnosticsStorageFull =>
      'Penyimpanan tidak cukup untuk membuat paket diagnostik';

  @override
  String get stateDiagnosticsExportFailed =>
      'Gagal mengekspor paket diagnostik';

  @override
  String get stateForumUnreachable => 'Tidak bisa terhubung ke forum';

  @override
  String get stateSignInExpired => 'Sesi masuk kedaluwarsa. Masuk lagi.';

  @override
  String get stateForbidden => 'Izin ditolak';

  @override
  String get stateForumContentMissing =>
      'Konten tidak ditemukan atau sudah dihapus';

  @override
  String get stateTooManyActions => 'Terlalu banyak tindakan. Coba lagi nanti.';

  @override
  String get stateForumSendFailed => 'Gagal mengirim';

  @override
  String get stateForumServerError => 'Forum sedang bermasalah';

  @override
  String get stateBrowserOpenFailed => 'Gagal membuka browser';

  @override
  String get stateSignInStartFailed => 'Gagal memulai proses masuk';

  @override
  String get stateSignInIncompleteRetry =>
      'Proses masuk belum selesai. Coba lagi.';

  @override
  String get statePluginLabel => 'Plugin';

  @override
  String get stateConfigLabel => 'Konfigurasi';

  @override
  String get stateConfigShare => 'Konfigurasi bersama';

  @override
  String get stateShareCode => 'Kode berbagi';

  @override
  String get stateCopyShareCodeFirst => 'Salin kode berbagi dari Bagikan dulu';

  @override
  String get stateFileOpenFailed => 'Tidak bisa membuka file ini';

  @override
  String get stateLinkOpenFailed => 'Tidak bisa membuka tautan ini';

  @override
  String get stateAlertPublicDone => 'Satu putaran selesai';

  @override
  String get stateAlertPublicFailed => 'Satu putaran gagal';

  @override
  String get stateAlertPublicStopped => 'Satu putaran dihentikan';

  @override
  String get stateAlertPublicApproval =>
      'Satu langkah memerlukan persetujuan Anda';

  @override
  String get stateAlertPublicQuestion =>
      'Ada pertanyaan yang menunggu jawaban Anda';

  @override
  String get stateAlertTurnDone => 'Putaran ini selesai';

  @override
  String get stateAlertOutputLimit => 'Berakhir · Batas output tercapai';

  @override
  String get stateAlertTurnBlocked => 'Putaran ini diblokir';

  @override
  String get stateAlertEngineRestarted => 'Terinterupsi · Engine dimulai ulang';

  @override
  String get stateAlertMissingKey => 'Kesalahan · Kunci API belum diatur';

  @override
  String get stateAlertTurnFailed => 'Putaran ini gagal';

  @override
  String get stateRunCommand => 'Jalankan perintah';

  @override
  String get stateWriteFile => 'Tulis file';

  @override
  String get stateEditFile => 'Ubah file';

  @override
  String get stateOpenPage => 'Buka halaman web';

  @override
  String get stateWebSearch => 'Pencarian web';

  @override
  String get stateAlertQuestion => 'Ada pertanyaan untuk Anda';

  @override
  String get stateSizeSmall => 'Kecil';

  @override
  String get stateSizeStandard => 'Standar';

  @override
  String get stateSizeLarge => 'Besar';

  @override
  String get stateSizeCustom => 'Kustom';

  @override
  String get statePetDone => 'Selesai';

  @override
  String get statePetFailed => 'Ada yang salah';

  @override
  String get statePhoneNotReady => 'Kontrol ponsel belum siap';

  @override
  String get stateBackgroundRestricted =>
      'Akses jaringan di latar belakang dibatasi';

  @override
  String get stateBackgroundFinish =>
      'Biarkan obrolan selesai di latar belakang';

  @override
  String get stateDeepSeekAccount => 'Akun DeepSeek';

  @override
  String get stateAccountUnreachable => 'Tidak bisa terhubung ke DeepSeek';

  @override
  String get stateAccountUnavailable => 'Masuk DeepSeek tidak tersedia';

  @override
  String get stateSignInIncomplete => 'Proses masuk belum selesai';

  @override
  String get stateSignInTimeout => 'Proses masuk waktu habis';

  @override
  String get stateSignInSaveFailed => 'Gagal menyimpan data masuk';

  @override
  String get stateEngineNotReady => 'Engine belum siap';

  @override
  String get stateSignInInterrupted => 'Proses masuk terinterupsi';

  @override
  String get stateAccountUnsupported =>
      'Engine ini tidak mendukung masuk dengan akun';

  @override
  String get stateCheckPhoneNetwork => 'Periksa jaringan ponsel lalu coba lagi';

  @override
  String get stateServiceUnavailableRetry =>
      'Layanan tidak tersedia. Coba lagi nanti.';

  @override
  String get stateAuthorizationFailed => 'Otorisasi gagal. Masuk lagi.';

  @override
  String get stateAuthorizationExpired =>
      'Halaman otorisasi kedaluwarsa. Masuk lagi.';

  @override
  String get stateRestartEngineRetry =>
      'Mulai ulang dari Engine, lalu coba lagi';

  @override
  String get stateEngineStartingRetry =>
      'Engine sedang dimulai. Coba lagi nanti.';

  @override
  String get stateEngineDisconnectedSignIn => 'Engine terputus. Masuk lagi.';

  @override
  String get stateUpdateRuntimeOrKey =>
      'Perbarui runtime atau gunakan kunci API';

  @override
  String get stateEngineDisconnected => 'Engine terputus';

  @override
  String get stateAgentError => 'Kesalahan';

  @override
  String get stateNotRunning => 'Tidak berjalan';

  @override
  String get stateAgentOneShot => 'Sekali jalan';

  @override
  String get stateAgentContinuable => 'Dapat dilanjutkan';

  @override
  String get stateAgentExternal => 'Tugas eksternal';

  @override
  String get stateSubagent => 'Subagen';

  @override
  String get stateParentChat => 'Obrolan induk';

  @override
  String get statePreparing => 'Menyiapkan';

  @override
  String get stateIconMist => 'Biru kabut';

  @override
  String get stateIconNight => 'Malam';

  @override
  String get stateIconFrost => 'Putih es';

  @override
  String get stateIconInk => 'Tinta';

  @override
  String get stateAppDisclaimer =>
      'Dibangun di atas DeepSeek Harness · Aplikasi DeepSeek tidak resmi';

  @override
  String get stateWallpaper => 'Wallpaper';

  @override
  String get stateFileMissing =>
      'File tidak ditemukan. Mungkin sudah dihapus atau dipindahkan.';

  @override
  String get stateFileNoApp =>
      'Tidak ada aplikasi di ponsel ini yang bisa membuka jenis file ini';

  @override
  String get stateFileConnectionLimit => 'File terlalu besar untuk koneksi ini';

  @override
  String get stateFileReadUnsupported => 'Koneksi ini tidak bisa membaca file';

  @override
  String get stateArtifactImage => 'Gambar';

  @override
  String get stateArtifactDocument => 'Dokumen';

  @override
  String get stateArtifactSheet => 'Spreadsheet';

  @override
  String get stateArtifactSlides => 'Presentasi';

  @override
  String get stateArtifactArchive => 'Arsip';

  @override
  String get stateArtifactAudio => 'Audio';

  @override
  String get stateArtifactVideo => 'Video';

  @override
  String get stateArtifactWeb => 'Halaman web';

  @override
  String get stateArtifactText => 'Teks';

  @override
  String get stateArtifactFile => 'File';

  @override
  String get statePrivateKeyTooLarge =>
      'File terlalu besar untuk menjadi kunci privat';

  @override
  String get stateBotTeamBusy => 'DSH lain sedang memakai tim ini';

  @override
  String get stateBotOperationFailed => 'Gagal menyelesaikan. Coba lagi.';

  @override
  String get stateBotMissing => 'Host ini tidak memiliki DS Bot';

  @override
  String get stateHostAuthFailed => 'Autentikasi host gagal';

  @override
  String get stateUnexpectedError => 'Ada yang salah';

  @override
  String get stateGroupChat => 'Obrolan grup';

  @override
  String get stateBotNewMessage => 'Pesan bot baru';

  @override
  String get stateChatAgentBusy => 'AI sedang sibuk. Coba lagi nanti.';

  @override
  String get stateChatWriterHeld => 'Obrolan ini sedang dipakai di tempat lain';

  @override
  String get stateChatModelUnavailable => 'Model ini tidak tersedia';

  @override
  String get stateChatAttachmentInvalid => 'Lampiran ini tidak bisa dikirim';

  @override
  String get stateChatForkUnavailable => 'Tidak bisa bercabang di sini';

  @override
  String get stateChatImagesTooLarge =>
      'Gambar terlalu besar. Kirim lebih sedikit sekaligus.';

  @override
  String get stateChatSyncInterrupted => 'Sinkronisasi obrolan terinterupsi';

  @override
  String get stateChatSynchronizing => 'Menyinkronkan obrolan';

  @override
  String get stateChatSyncRetry => 'Sinkronkan lagi';

  @override
  String get stateChatSyncRequired =>
      'Obrolan belum tersinkron. Sinkronkan lagi lalu coba.';

  @override
  String get stateChatAutoApproveFailed => 'Gagal mengizinkan secara otomatis';

  @override
  String get stateCommandMissing => 'Perintah tidak ditemukan';

  @override
  String get stateCommandFailed => 'Perintah tidak berjalan';

  @override
  String get stateChatStopSteered =>
      'Gagal menghentikan putaran ini. Dikirim sebagai sisipan.';

  @override
  String get stateChatTextOnlyModel =>
      'Dikirim sebagai file: model ini tidak mencantumkan masukan gambar. Ganti model atau atur Input menjadi Teks + gambar.';

  @override
  String get stateAttachmentUploadFailed => 'Gagal mengunggah lampiran';

  @override
  String get stateChatImageModelRequired =>
      'Model ini tidak mencantumkan masukan gambar. Ganti model atau atur Input menjadi Teks + gambar lalu kirim ulang.';

  @override
  String get stateSendFailed => 'Gagal mengirim';

  @override
  String get stateChatStopFailed => 'Gagal menghentikan. Coba lagi.';

  @override
  String get stateChatTurnEnded =>
      'Putaran ini telah berakhir. Pesan Anda akan memulai putaran baru.';

  @override
  String get stateChatSteerFailed => 'Gagal menyisipkan';

  @override
  String get stateChatUndoTooLate => 'Terlambat. AI sudah membaca pesan ini.';

  @override
  String get stateChatUndoFailed => 'Gagal membatalkan';

  @override
  String get stateChatApprovalFailed => 'Gagal mengirim persetujuan';

  @override
  String get stateChatAnswerFailed => 'Gagal mengirim jawaban';

  @override
  String get stateChatModelSwitchFailed => 'Gagal mengganti model';

  @override
  String get stateChatHistoryFailed => 'Gagal memuat riwayat';

  @override
  String get stateChatBranchLastReply =>
      'Bercabang dari balasan terakhir putaran yang sudah selesai';

  @override
  String get stateChatBranchFailed => 'Gagal bercabang';

  @override
  String get stateChatEarlierHistoryFailed => 'Gagal memuat riwayat sebelumnya';

  @override
  String get stateChatNoEarlierHistory =>
      'Tidak ada riwayat sebelum pesan ini. Mulai obrolan baru.';

  @override
  String get stateCommandNewDescription => 'Mulai obrolan baru';

  @override
  String get stateModelLabel => 'Model';

  @override
  String get stateCommandModelDescription =>
      'Ganti model dan kedalaman berpikir';

  @override
  String get stateCommandExportLabel => 'Ekspor log';

  @override
  String get stateCommandExportDescription =>
      'Ekspor seluruh riwayat obrolan ini sebagai ZIP untuk dibagikan atau disimpan ke Unduhan';

  @override
  String get stateAllFeatures => 'Semua fitur';

  @override
  String get stateCommandFeaturesDescription => 'Akses semua fitur di DSH Web';

  @override
  String get stateCompactLabel => 'Pemadatkan';

  @override
  String get stateCommandCompactDescription =>
      'Padatkan obrolan di atas untuk mengosongkan konteks';

  @override
  String get statePermissionLabel => 'Izin';

  @override
  String get stateCommandPermissionDescription =>
      'Ganti preset izin (mode sandbox + kebijakan persetujuan)';

  @override
  String get stateCommandPermissionHint => '<nama preset>';

  @override
  String get statePlanLabel => 'Rencana';

  @override
  String get stateCommandPlanDescription =>
      'Masuk atau keluar dari Mode rencana';

  @override
  String get stateGoalLabel => 'Tujuan';

  @override
  String get stateCommandGoalDescription =>
      'Atur atau lihat tujuan tugas jangka panjang';

  @override
  String get stateFeedbackLabel => 'Masukan';

  @override
  String get stateCommandFeedbackDescription =>
      'Kirim masukan tentang obrolan ini';

  @override
  String get stateCommandFeedbackHint => '<pesan>';

  @override
  String get stateShareFileTooLarge =>
      'Ada file yang terlalu besar dan tidak ditambahkan';

  @override
  String get stateShareFileUnreadable => 'Gagal membaca file';

  @override
  String get stateShareImagesOnly => 'Host ini hanya bisa mengirim gambar';

  @override
  String get stateComposerInserted => 'Ditambahkan ke kolom input';

  @override
  String get stateCordisPending => 'Menunggu';

  @override
  String get stateCordisStarting => 'Memulai';

  @override
  String get stateCordisRunFailed => 'Jalankan gagal';

  @override
  String get stateCordisNoApproval => 'Izin menjalankan tidak diberikan';

  @override
  String get stateCordisBackendFailed =>
      'Gagal memulai komponen latar belakang';

  @override
  String get stateCordisClientLoadFailed => 'Gagal memuat antarmuka';

  @override
  String get stateCordisRenderFailed => 'Gagal menampilkan antarmuka';

  @override
  String get stateCordisFailed => 'Gagal dijalankan';

  @override
  String get stateDrawerAll => 'Semua';

  @override
  String get stateDrawerUnread => 'Belum dibaca';

  @override
  String get stateDrawerToday => 'Hari ini';

  @override
  String get stateDrawerThisWeek => 'Pekan ini';

  @override
  String get stateDrawerEarlier => 'Lebih awal';

  @override
  String get stateEngineAuthFailed => 'Autentikasi engine gagal';

  @override
  String get stateChatMissing => 'Obrolan ini sudah tidak ada';

  @override
  String get stateChatFormatUnsupported =>
      'Engine ini tidak bisa membaca format log obrolan ini. Ekspor diagnostik untuk diselidiki.';

  @override
  String get stateEngineUnsupported => 'Tidak didukung versi engine ini';

  @override
  String get stateEngineServiceUnavailable =>
      'Layanan engine yang dibutuhkan belum siap. Periksa log engine atau ekspor diagnostik.';

  @override
  String get stateEngineOperationUnavailable =>
      'Engine tidak bisa menjalankan operasi ini saat ini. Periksa log engine.';

  @override
  String get stateSettingsRefreshed =>
      'Diubah di tempat lain. Sudah disegarkan.';

  @override
  String get stateCredentialFromEnvironment =>
      'Kunci ini berasal dari lingkungan engine dan tidak bisa diubah di sini';

  @override
  String get stateSettingsFromFile => 'Ditetapkan oleh file konfigurasi';

  @override
  String get stateSettingsInteger => 'Masukkan bilangan bulat';

  @override
  String get stateSettingsInvalidFormat => 'Format tidak valid';

  @override
  String get stateSettingsReadOnly => 'Pengaturan engine bersifat baca-saja';

  @override
  String get statePluginDisabled => 'Plugin dinonaktifkan';

  @override
  String get stateSettingsRestartRequired =>
      'Mulai ulang engine untuk mengubah ini';

  @override
  String get stateSettingsInvalidValue => 'Nilai tidak valid';

  @override
  String get stateSettingsRejected => 'Engine tidak menerima nilai ini';

  @override
  String get stateInventoryEnabled => 'Aktif';

  @override
  String get stateInventoryDisabled => 'Nonaktif';

  @override
  String get stateLoading => 'Memuat';

  @override
  String get stateInventoryWaiting => 'Menunggu dependensi';

  @override
  String get stateInventoryConditional => 'Bersyarat';

  @override
  String get stateBundleBuiltIn => 'Bawaan DSH';

  @override
  String get stateBundleHeadless => 'Tanpa antarmuka';

  @override
  String get stateConfigFile => 'File konfigurasi';

  @override
  String get stateGoalEmpty => 'Tujuan tidak boleh kosong';

  @override
  String get stateGoalPauseFailed => 'Gagal menjeda';

  @override
  String get stateGoalResumeFailed => 'Gagal melanjutkan';

  @override
  String get stateGoalClearOffline =>
      'Gagal menghapus: Tidak bisa terhubung ke engine';

  @override
  String get stateGoalClearFailed => 'Gagal menghapus';

  @override
  String get stateGoalStale => 'Tujuan berubah. Coba lagi.';

  @override
  String get stateGoalMissing => 'Tujuan sudah tidak ada';

  @override
  String get stateGoalChatNotReady => 'Obrolan belum siap. Coba lagi nanti.';

  @override
  String get stateGoalTurnsExhausted => 'Putaran habis';

  @override
  String get stateGoalStateChanged => 'Status tujuan berubah';

  @override
  String get stateSshHost => 'Host SSH';

  @override
  String get stateHostBrowserFailed =>
      'Gagal membuka browser. Salin tautan masuk dan buka di browser.';

  @override
  String get stateSignInFailed => 'Gagal masuk';

  @override
  String get stateMarketTooLarge =>
      'Katalog plugin terlalu besar. Pengunduhan dihentikan.';

  @override
  String get stateMarketUnreachable => 'Tidak bisa terhubung ke katalog plugin';

  @override
  String get stateMarketInsecure =>
      'Gagal terhubung dengan aman ke katalog plugin';

  @override
  String get stateMarketTimeout => 'Katalog plugin waktu habis';

  @override
  String get stateMarketInterrupted =>
      'Pengunduhan katalog plugin terinterupsi';

  @override
  String get stateRegistryDefault => 'Registry default';

  @override
  String get stateRegistryNpm => 'Registry npm resmi';

  @override
  String get stateRegistryMirror => 'Mirror npmmirror';

  @override
  String get statePluginIncompatible =>
      'Plugin ini tidak mendukung versi DSH saat ini.';

  @override
  String get statePluginInstallCancelled => 'Instalasi dibatalkan';

  @override
  String get statePluginNoChanges => 'Tidak ada yang diubah';

  @override
  String get statePluginIncompatibleTitle => 'Tidak kompatibel dengan DSH ini';

  @override
  String get statePluginNetworkFailed => 'Tidak bisa terhubung';

  @override
  String get statePluginSourceUnreachable =>
      'Tidak bisa terhubung ke situs sumber plugin';

  @override
  String get statePluginDownloadTimeout => 'Unduhan waktu habis';

  @override
  String get statePluginRegistryUnavailable => 'Registry tidak merespons';

  @override
  String get statePluginPnpmMissing => 'pnpm tidak ada';

  @override
  String get statePluginPhonePnpmMissing => 'pnpm tidak ada di ponsel ini';

  @override
  String get statePluginHostPnpmMissing => 'pnpm tidak ada di host ini';

  @override
  String get statePluginNotFound => 'Plugin tidak ditemukan';

  @override
  String get statePluginPackageMissing => 'Paket tidak ditemukan di registry';

  @override
  String get statePluginTooNew => 'Versi terlalu baru';

  @override
  String get statePluginWaitForRelease => 'Bisa dipasang 24 jam setelah rilis';

  @override
  String get statePluginVersionMissing => 'Versi tidak ditemukan';

  @override
  String get statePluginRegistryVersionMissing =>
      'Versi ini belum ada di registry';

  @override
  String get stateDeviceStorageFull => 'Penyimpanan perangkat tidak cukup';

  @override
  String get statePluginNoWritePermission => 'Tidak ada izin menulis';

  @override
  String get statePluginConfigReadOnly =>
      'Direktori konfigurasi engine tidak bisa ditulis';

  @override
  String get statePluginIntegrityFailed => 'Verifikasi file gagal';

  @override
  String get statePluginDownloadIncomplete => 'File yang diunduh tidak lengkap';

  @override
  String get statePluginBuildScripts => 'Skrip build diperlukan';

  @override
  String get statePluginBuildApproval => 'Skrip build memerlukan persetujuan';

  @override
  String get statePluginAlreadyInstalled => 'Sudah dipasang';

  @override
  String get statePluginUninstallFirst =>
      'Hapus instalan dulu sebelum mengganti versi';

  @override
  String get statePluginInvalid => 'Bukan plugin DSH';

  @override
  String get statePluginNoEntry =>
      'Paket ini tidak memiliki entri plugin. Instalasi dibatalkan.';

  @override
  String get statePluginInUse => 'Plugin sedang digunakan';

  @override
  String get statePluginHasDependents => 'Plugin lain bergantung padanya';

  @override
  String get statePluginManagedElsewhere => 'Tidak bisa diubah di sini';

  @override
  String get statePluginEngineManaged => 'Plugin ini dikelola oleh engine';

  @override
  String get statePluginAuthorizationExpired => 'Otorisasi kedaluwarsa';

  @override
  String get statePluginBuildChanged =>
      'Skrip build berubah. Pasang ulang plugin.';

  @override
  String get statePluginInvalidAddress => 'URL instalasi tidak valid';

  @override
  String get statePluginCatalogInvalidAddress =>
      'URL instalasi katalog tidak valid';

  @override
  String get statePluginOperationIncomplete => 'Operasi belum selesai';

  @override
  String get statePluginRemoteForbidden =>
      'Host ini tidak mengizinkan instalasi jarak jauh';

  @override
  String get statePluginRelayToggleOnly =>
      'Koneksi relay hanya bisa mengaktifkan atau menonaktifkan plugin';

  @override
  String get statePluginManagementUnsupported =>
      'Host tidak mendukung pengelolaan plugin';

  @override
  String get statePluginEngineUnsupported =>
      'Engine ini tidak mendukung pengelolaan plugin';

  @override
  String get statePluginResultMissing => 'Gagal mendapatkan hasil instalasi';

  @override
  String get statePluginResultPending => 'Hasil instalasi masih menunggu';

  @override
  String get statePluginDisconnected => 'Terputus';

  @override
  String get statePluginQueued => 'Dalam antrean';

  @override
  String get statePluginRemoving => 'Menghapus instalan versi lama';

  @override
  String get statePluginInstalling => 'Mengunduh dan memasang';

  @override
  String get statePluginApplying => 'Mengaktifkan';

  @override
  String get statePluginCancelling => 'Membatalkan';

  @override
  String get statePluginInstalledRestart =>
      'Terpasang. Mulai ulang untuk menerapkan.';

  @override
  String get statePluginInstallFailed => 'Gagal memasang';

  @override
  String get statePluginConnectFirst => 'Hubungkan untuk memasang plugin';

  @override
  String get stateProviderOpenAi => 'Kompatibel dengan OpenAI';

  @override
  String get stateProviderAnthropic => 'Kompatibel dengan Anthropic';

  @override
  String get stateProviderUrlRequired => 'Masukkan Base URL';

  @override
  String get stateProviderUrlInvalid =>
      'Masukkan URL lengkap yang diawali http:// atau https://';

  @override
  String get stateProviderUrlSuffix => 'Hapus bagian setelah ? atau #';

  @override
  String get stateProviderKeyRequired => 'Masukkan kunci API';

  @override
  String get stateProviderKeyOnly =>
      'Tempel hanya kuncinya, tanpa nama variabel';

  @override
  String get stateProviderKeyQuotes => 'Hapus tanda kutip di kedua sisi';

  @override
  String get stateProviderKeyInvalid => 'Kunci mengandung karakter tidak valid';

  @override
  String get stateProviderModelRequired => 'Masukkan ID model';

  @override
  String get stateProviderModelSpaces =>
      'ID model tidak boleh mengandung spasi';

  @override
  String get stateProviderAlreadyAdded => 'Sudah ditambahkan';

  @override
  String get stateProviderConflict =>
      'Penyedia berubah. Kembali lalu coba lagi.';

  @override
  String get stateProviderUnsupported =>
      'Versi engine ini tidak mendukung tindakan ini';

  @override
  String get stateProviderKeyRejected =>
      'Kunci API tidak valid atau tidak memiliki izin';

  @override
  String get stateProviderModelsMissing =>
      'Daftar model tidak ditemukan. Periksa Base URL; beberapa layanan tidak mencantumkan model, jadi model bisa ditambahkan manual.';

  @override
  String get stateProviderRateLimited =>
      'Terlalu banyak permintaan. Coba lagi nanti.';

  @override
  String get stateProviderResponseTooLarge => 'Respons terlalu besar';

  @override
  String get stateProviderUnreachable =>
      'Tidak bisa terhubung ke alamat ini. Periksa Base URL dan jaringan.';

  @override
  String get stateProviderModelsUnreadable =>
      'Gagal membaca daftar model. Periksa Base URL.';

  @override
  String get stateProviderManualModels =>
      'Protokol ini tidak bisa mencantumkan model. Tambahkan manual.';

  @override
  String get stateProviderConfigRejected =>
      'Engine menolak konfigurasi ini. Periksa protokol dan model.';

  @override
  String get stateProviderOffline => 'Tidak bisa terhubung ke engine';

  @override
  String get stateSafeStartupFailed => 'Gagal memulai';

  @override
  String get stateSafeCrashedEarly => 'Mogok tak lama setelah dimulai';

  @override
  String get stateSafeCrashedLate => 'Mogok saat berjalan';

  @override
  String get stateSafeKilled => 'Dihentikan oleh sistem';

  @override
  String get stateSafeManualEntry => 'Saya masuk ke mode aman secara manual';

  @override
  String get stateScheduleNotCreated =>
      'Obrolan berakhir tanpa membuat otomatisasi';

  @override
  String get stateScheduleChatFailed => 'Obrolan gagal';

  @override
  String get stateScheduleResultPending => 'Masih menunggu hasil';

  @override
  String get statePlanPending => 'Rencana menunggu tinjauan';

  @override
  String get stateQuestionPending => 'Menunggu jawaban';

  @override
  String get stateExportRelayUnsupported =>
      'Ekspor belum tersedia melalui Relay';

  @override
  String get stateExportChatMissing => 'Obrolan tidak ditemukan';

  @override
  String get stateExportFailed => 'Gagal mengekspor';

  @override
  String get stateSizeExtraLarge => 'Sangat besar';

  @override
  String get stateSubscriptionUnsupported =>
      'Engine ini tidak mendukung masuk dengan langganan';

  @override
  String get stateSubscriptionUnreachable =>
      'Tidak bisa terhubung ke layanan masuk. Periksa jaringan lalu coba lagi.';

  @override
  String get stateSubscriptionSignInFailed =>
      'Gagal menyelesaikan proses masuk. Coba lagi.';

  @override
  String get stateSubscriptionTimeout =>
      'Permintaan waktu habis. Periksa jaringan lalu coba lagi.';

  @override
  String get stateSubscriptionDisconnected =>
      'Engine terputus. Coba lagi nanti.';

  @override
  String get stateTerminalLimit => 'Batas terminal tercapai';

  @override
  String get stateTerminalStartFailed => 'Gagal memulai terminal';

  @override
  String get stateTerminalDisabledOnHost =>
      'Komputer ini mematikan terminal jarak jauh. Aktifkan “Terminal” di pengaturan Remote pada komputer, lalu coba lagi.';

  @override
  String get stateTileDuotone => 'Duotone';

  @override
  String get stateTileGeometric => 'Geometris';

  @override
  String get stateTileGlassy => 'Kaca';

  @override
  String get stateUiNative => 'Native';

  @override
  String get stateDefaultWorkspace => 'Ruang kerja default';

  @override
  String stateDiagnosticsSaved(String where) {
    return 'Disimpan ke $where';
  }

  @override
  String get stateDownloadsPrefix => 'Unduhan/';

  @override
  String stateSharePluginCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plugin',
      one: '1 plugin',
    );
    return '$_temp0';
  }

  @override
  String stateShareSkillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keterampilan',
      one: '1 keterampilan',
    );
    return '$_temp0';
  }

  @override
  String stateShareSettingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grup pengaturan',
      one: '1 grup pengaturan',
    );
    return '$_temp0';
  }

  @override
  String stateAlertCompletedReply(String reply) {
    return 'Selesai · $reply';
  }

  @override
  String stateAlertErrorDetail(String detail) {
    return 'Kesalahan · $detail';
  }

  @override
  String stateAlertUseTool(String name) {
    return 'Gunakan alat $name';
  }

  @override
  String stateAlertApprovalAction(String action) {
    return 'Butuh persetujuan: $action';
  }

  @override
  String stateAlertApprovalReason(String action, String reason) {
    return 'Butuh persetujuan: $action · $reason';
  }

  @override
  String stateAlertQuestions(String question, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pertanyaan untuk Anda: $question (total $count)',
      one: 'Pertanyaan untuk Anda: $question (total 1)',
    );
    return '$_temp0';
  }

  @override
  String stateAlertQuestionText(String question) {
    return 'Pertanyaan untuk Anda: $question';
  }

  @override
  String statePetChatsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan selesai',
      one: '1 obrolan selesai',
    );
    return '$_temp0';
  }

  @override
  String statePetChatsFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan gagal',
      one: '1 obrolan gagal',
    );
    return '$_temp0';
  }

  @override
  String statePetChatsApproval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan butuh persetujuan',
      one: '1 obrolan butuh persetujuan',
    );
    return '$_temp0';
  }

  @override
  String statePetChatsQuestion(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrolan butuh jawaban Anda',
      one: '1 obrolan butuh jawaban Anda',
    );
    return '$_temp0';
  }

  @override
  String stateAttachmentEmpty(String name) {
    return '“$name” kosong';
  }

  @override
  String stateAttachmentImageLimit(String name) {
    return 'Gambar “$name” melebihi 20 MB';
  }

  @override
  String stateAttachmentFileLimit(String name) {
    return 'File “$name” melebihi 200 MB';
  }

  @override
  String get stateAttachmentTotalLimit => 'Total lampiran melebihi 400 MB';

  @override
  String stateBotFinished(String name) {
    return '$name selesai bekerja';
  }

  @override
  String stateBotQuestion(String name, String text) {
    return '$name bertanya: $text';
  }

  @override
  String stateBotApproval(String name, String text) {
    return '$name butuh persetujuan: $text';
  }

  @override
  String get stateCommandPlanHint => '[off | request]';

  @override
  String get stateCommandGoalHint => '[goal | clear | pause | resume]';

  @override
  String stateShareReadFailed(String name) {
    return 'Gagal membaca “$name”';
  }

  @override
  String stateShareAttachmentLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maksimal $count lampiran per pesan',
      one: 'Maksimal 1 lampiran per pesan',
    );
    return '$_temp0';
  }

  @override
  String stateShareNamedFileTooLarge(String name) {
    return '“$name” terlalu besar dan tidak ditambahkan';
  }

  @override
  String stateShareTextTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Teks terlalu panjang. $count karakter pertama disimpan.',
      one: 'Teks terlalu panjang. Karakter pertama disimpan.',
    );
    return '$_temp0';
  }

  @override
  String stateSettingsMinimum(String bound) {
    return 'Harus minimal $bound';
  }

  @override
  String stateSettingsMaximum(String bound) {
    return 'Harus maksimal $bound';
  }

  @override
  String stateSettingsMultiple(String bound) {
    return 'Harus kelipatan $bound';
  }

  @override
  String stateSettingsMinLength(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minimal $count karakter',
      one: 'Minimal 1 karakter',
    );
    return '$_temp0';
  }

  @override
  String stateSettingsMaxLength(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maksimal $count karakter',
      one: 'Maksimal 1 karakter',
    );
    return '$_temp0';
  }

  @override
  String stateEngineHttpRejected(int status) {
    return 'Engine menolak permintaan ($status)';
  }

  @override
  String stateGoalActionOffline(String action) {
    return '$action: Tidak bisa terhubung ke engine';
  }

  @override
  String stateHostRemoteLabel(String name) {
    return '$name · Jarak jauh';
  }

  @override
  String stateMarketHttpError(int status) {
    return 'Tidak bisa membuka katalog plugin (HTTP $status)';
  }

  @override
  String statePluginRuntimeIncompatible(String version) {
    return 'Plugin ini tidak mendukung versi DSH saat ini ($version).';
  }

  @override
  String statePluginRequiredVersion(String wanted, String current) {
    return 'Plugin ini memerlukan DSH $wanted. Versi saat ini: $current.';
  }

  @override
  String get statePluginRegistryUnreachable =>
      'Tidak bisa terhubung ke registry';

  @override
  String statePluginNamedRegistryUnreachable(String registry) {
    return 'Tidak bisa terhubung ke registry ($registry)';
  }

  @override
  String statePluginBuildsPending(String builds) {
    return 'Butuh persetujuan: $builds';
  }

  @override
  String statePluginRegistryProgress(
    String registry,
    int attempt,
    int attempts,
  ) {
    return 'Mengunduh dari $registry (registry $attempt/$attempts)';
  }

  @override
  String stateProviderServiceUnavailable(int status) {
    return 'Layanan tidak tersedia ($status)';
  }

  @override
  String stateProviderServiceStatus(int status) {
    return 'Layanan mengembalikan $status';
  }

  @override
  String stateProviderKeySaveFailed(String reason) {
    return 'Penyedia tersimpan, tetapi kuncinya tidak: $reason';
  }

  @override
  String stateSafeSuspectPlugins(String what, String plugins) {
    return '$what, plugin yang dicurigai: $plugins';
  }

  @override
  String stateSafePreflightFailed(String what, String checks) {
    return '$what, pemeriksaan awal gagal: $checks';
  }

  @override
  String get stateListSeparator => ', ';

  @override
  String stateSafeRepairPrompt(String what) {
    return 'DSH saya bermasalah dalam mode normal ($what). Ikuti petunjuk mode aman untuk menemukan penyebabnya. Perbaiki konfigurasi web dengan perubahan yang bisa dibatalkan, verifikasi startup dengan dsh-app-plugins trial, lalu beri tahu saya apa yang berubah.';
  }

  @override
  String stateScheduleCreatePrompt(String title, String rule, String args) {
    return 'Buat otomatisasi “$title”: $rule.\nPanggil schedule_create tepat sekali, dengan argumen ini apa adanya. Jangan jalankan tugasnya sekarang.\n\n```json\n$args\n```';
  }

  @override
  String stateActionReason(String action, String reason) {
    return '$action: $reason';
  }

  @override
  String stateAlertPreviewRun(String value) {
    return 'Jalankan: $value';
  }

  @override
  String stateAlertPreviewWrite(String value) {
    return 'Tulis: $value';
  }

  @override
  String stateAlertPreviewEdit(String value) {
    return 'Ubah: $value';
  }

  @override
  String stateAlertPreviewOpen(String value) {
    return 'Buka: $value';
  }

  @override
  String stateAlertPreviewUse(String value) {
    return 'Gunakan alat: $value';
  }

  @override
  String get stateUiWeb => 'Web';

  @override
  String statePluginRegistryProgressUnknown(String registry, int attempt) {
    return 'Mengunduh dari $registry (registry $attempt/null)';
  }

  @override
  String get stateProviderTokenCountInvalid => 'Masukkan angka, misalnya 128K';

  @override
  String get appSlogan => 'Kapan saja, di mana saja. Just Go!';

  @override
  String get statePasteEmpty => 'Clipboard tidak memiliki teks untuk ditempel.';

  @override
  String get statePasteDenied =>
      'Penempelan tidak diizinkan. Ketuk tombol Tempel lagi.';

  @override
  String get statePasteBusy =>
      'Jendela tempel masih aktif atau sedang ditutup. Selesaikan atau batalkan, lalu coba lagi.';

  @override
  String get statePasteFailed =>
      'Tidak bisa membaca clipboard. Coba lagi atau masukkan teks manual.';

  @override
  String get systemActionsTitle => 'Tindakan sistem';

  @override
  String get systemActionsSubtitle =>
      'Izinkan AI membuka aplikasi dan halaman sistem untuk Anda. Nonaktifkan kapan saja';

  @override
  String get systemActionsReady => 'Aktif';

  @override
  String get systemActionsWaitingEngine => 'Aktif, menunggu engine lokal';

  @override
  String get systemActionsOffScreen =>
      'Aktif, bekerja setelah kembali ke DSH Go';

  @override
  String get systemActionsConnecting => 'Menghubungkan';

  @override
  String get systemActionsUnavailable =>
      'Aktif, belum bisa terhubung sekarang, mencoba lagi';

  @override
  String get systemActionsUnsupported => 'Tidak tersedia di versi ini';

  @override
  String get systemActionsToggleFailed => 'Gagal menyimpan. Coba lagi';

  @override
  String get systemActionsRemoteTitle => 'Terhubung ke host jarak jauh';

  @override
  String get systemActionsRemoteHint =>
      'Tindakan sistem hanya bekerja di obrolan engine lokal';

  @override
  String get systemActionsOnScreenTitle =>
      'Hanya bekerja saat DSH Go tampil di layar';

  @override
  String get systemActionsOnScreenBody =>
      'Sistem tidak mengizinkan aplikasi latar belakang melakukan ini. Setelah AI membuka aplikasi lain, proses lanjut hanya setelah Anda kembali ke DSH Go.';

  @override
  String get systemActionsCanTitle => 'Yang bisa dilakukan';

  @override
  String get systemActionsCanOpen => 'Buka aplikasi atau tautan';

  @override
  String get systemActionsCanOpenHint =>
      'Aplikasi berdasarkan nama paket, bukan nama tampilan';

  @override
  String get systemActionsCanPages => 'Kalender, dialer, bagikan, navigasi';

  @override
  String get systemActionsCanPagesHint =>
      'Membuka halaman sistem; langkah terakhir ada pada Anda';

  @override
  String get systemActionsCanSettings => 'Beberapa halaman pengaturan sistem';

  @override
  String get systemActionsCanSettingsHint =>
      'Jaringan seluler, tampilan, suara, NFC, dan notifikasi aplikasi ini';

  @override
  String get systemActionsCanNotify => 'Kirim notifikasi';

  @override
  String get systemActionsCanNotifyHint =>
      'Terkirim tidak berarti sudah Anda lihat';

  @override
  String get systemActionsCanClipboard => 'Tulis ke clipboard';

  @override
  String get systemActionsCanClipboardHint =>
      'Hanya menulis, tidak pernah membaca';

  @override
  String get systemActionsCanHandoff => 'Serahkan kembali kepada Anda';

  @override
  String get systemActionsCanHandoffHint =>
      'Anda melakukan langkah seperti masuk atau kode, lalu tekan Lanjutkan';

  @override
  String get systemActionsCannotTitle => 'Yang tidak bisa dilakukan';

  @override
  String get systemActionsCannotScreen =>
      'Melihat layar atau mengetuk di dalam aplikasi lain';

  @override
  String get systemActionsCannotScreenHint => 'Sistem tidak mengizinkan';

  @override
  String get systemActionsCannotOther =>
      'Membaca clipboard, mencari aplikasi berdasarkan nama, SMS';

  @override
  String get systemActionsCannotOtherHint =>
      'Tidak ada API publik yang andal; AI diberi tahu bahwa ini tidak didukung';

  @override
  String get systemActionsConfirmTitle => 'Konfirmasi';

  @override
  String get systemActionsConfirmValue => 'Mengikuti izin';

  @override
  String get systemActionsConfirmHint =>
      'Mengikuti izin obrolan: biasanya meminta setiap kali, kecuali dengan akses penuh';

  @override
  String get systemActionsPermissionNote =>
      'Tindakan sistem juga mengikuti izin ini: tidak bertanya dengan akses penuh, selain itu bertanya setiap kali.';

  @override
  String get systemActionsLogHint =>
      'Mencatat apa yang dijalankan dan bagaimana akhirnya, bukan isinya';

  @override
  String get systemActionsLogEmptyHint =>
      'Tindakan sistem yang dipakai AI tercantum di sini';

  @override
  String get systemActionsOpenedUi => 'Halaman dibuka';

  @override
  String get systemActionsResultUnknown => 'Hasil tidak diketahui';

  @override
  String get systemActionsNotSupported => 'Tidak didukung';

  @override
  String get systemActionsNotRun => 'Tidak dijalankan';

  @override
  String get systemActionsDisclosureTitle =>
      'Sebelum mengaktifkan tindakan sistem';

  @override
  String get systemActionsDisclosureIntro =>
      'Setelah aktif, AI dapat membuka aplikasi dan halaman sistem untuk Anda dari obrolan. Perlu diketahui lebih dulu:';

  @override
  String get systemActionsDisclosureWhatTitle => 'Apa yang dilakukannya';

  @override
  String get systemActionsDisclosureWhatBody =>
      'Membuka aplikasi atau tautan, halaman kalender, dialer, bagikan, dan navigasi, mengirim notifikasi, menulis ke clipboard, serta menyerahkan langkah kembali kepada Anda. Di versi ini, jika tersedia pengingat sistem, AI juga bisa menetapkan alarm dan timer.';

  @override
  String get systemActionsDisclosureWhenTitle => 'Kapan';

  @override
  String get systemActionsDisclosureWhenBody =>
      'Hanya saat obrolan memerlukannya dan DSH Go tampil di layar. Secara bawaan AI bertanya setiap kali, kecuali di obrolan dengan akses penuh.';

  @override
  String get systemActionsDisclosureWhoTitle => 'Ke mana hasilnya pergi';

  @override
  String get systemActionsDisclosureWhoBody =>
      'Hasilnya dikirim kembali ke obrolan dan model yang Anda pilih.';

  @override
  String get systemActionsDisclosureNeverTitle => 'Yang tidak pernah dilakukan';

  @override
  String get systemActionsDisclosureNeverBody =>
      'AI tidak melihat layar, mengetuk di aplikasi lain, atau membaca clipboard. Memanggil nomor, berbagi, dan menyimpan acara tetap perlu konfirmasi Anda.';

  @override
  String get systemActionsDisclosureStopTitle => 'Cara menghentikan';

  @override
  String get systemActionsDisclosureStopBody =>
      'Nonaktifkan di sini kapan saja. Permintaan serah kembali memiliki tombol Hentikan.';

  @override
  String get systemActionsHandoffTitle => 'Giliran Anda';

  @override
  String get systemActionsHandoffNote =>
      'Setelah selesai, kembali ke DSH Go dan tekan Lanjutkan. Tindakan itu hanya menyatakan konfirmasi; AI tidak melihat apa yang terjadi di aplikasi lain.';

  @override
  String get systemActionsHandoffFailed =>
      'Itu tidak terhitung. Jika permintaan masih tampil, tekan lagi';

  @override
  String get systemActionsResultOpened =>
      'Halaman sudah dibuka. Tidak diketahui apakah tugasnya selesai di sana.';

  @override
  String get systemActionsResultContinued =>
      'Anda menekan Lanjutkan. Itu hanya konfirmasi, bukan tanda tugas di aplikasi lain selesai.';

  @override
  String get systemActionsResultNotified =>
      'Notifikasi sudah dikirim. Tidak diketahui apakah Anda melihatnya.';

  @override
  String get systemActionsResultReminder =>
      'Diserahkan ke pengingat sistem, yang berbunyi sendiri. Engine tidak dijalankan untuk ini.';

  @override
  String get systemActionsResultClipboard => 'Teks ada di clipboard.';

  @override
  String get systemActionsResultUnknownDetail =>
      'Panggilan sistem mungkin sudah dikirim dan hasilnya tidak diketahui. Tidak akan dicoba lagi, jadi periksa sendiri.';

  @override
  String get systemActionsResultUnsupported =>
      'HarmonyOS tidak mendukung tindakan ini. Tidak ada yang dijalankan.';

  @override
  String get systemActionsResultOffScreen =>
      'DSH Go tidak tampil di layar. Tidak ada yang dijalankan.';

  @override
  String get systemActionsResultUnavailable =>
      'Tindakan sistem nonaktif atau belum bisa terhubung. Tidak ada yang dijalankan. Lihat Pengaturan > Tindakan sistem.';

  @override
  String get systemActionsResultStopped => 'Dihentikan.';

  @override
  String get systemActionsResultTimeout => 'Waktu habis tanpa hasil.';

  @override
  String get systemActionsResultNotRun => 'Tidak ada yang dijalankan.';

  @override
  String get catalogSystemActions => 'Tindakan sistem';

  @override
  String get catalogSystemActionsSummary => 'Buka aplikasi dan halaman sistem';

  @override
  String get searchKwSystemActions =>
      'kontrol ponsel,kendalikan ponsel,buka aplikasi,buka tautan,kalender,dialer,bagikan,navigasi,notifikasi,clipboard,serahkan kembali,alarm,timer';

  @override
  String get tavernTitle => 'Tavern';

  @override
  String get tavernImport => 'Impor';

  @override
  String get tavernEmptyTitle => 'Belum ada karakter';

  @override
  String get tavernEmptyMessage =>
      'Bawa obrolan dari DeepSeek, atau impor kartu karakter';

  @override
  String get tavernContinue => 'Lanjutkan';

  @override
  String get tavernCharacters => 'Karakter';

  @override
  String tavernImported(String name) {
    return 'Mengimpor “$name”';
  }

  @override
  String get tavernImportLorebook =>
      'Ini adalah lorebook, bukan kartu karakter';

  @override
  String get tavernImportFailed => 'Tidak dapat membaca kartu ini';

  @override
  String get tavernCharacterGone => 'Karakter ini sudah tidak ada';

  @override
  String get tavernDeleteCharacter => 'Hapus karakter';

  @override
  String tavernDeleteCharacterTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String get tavernDeleteCharacterMessage => 'Obrolannya juga ikut dihapus.';

  @override
  String get tavernGreeting => 'Sapaan';

  @override
  String tavernGreetingOf(int index, int count) {
    return 'Sapaan $index/$count';
  }

  @override
  String get tavernStart => 'Mulai';

  @override
  String get tavernContinueLast => 'Lanjutkan dari terakhir kali';

  @override
  String get tavernStartNew => 'Obrolan baru dari sapaan ini';

  @override
  String get tavernChats => 'Obrolan';

  @override
  String tavernMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan',
      one: '1 pesan',
    );
    return '$_temp0';
  }

  @override
  String get tavernCreatorNotes => 'Catatan pembuat';

  @override
  String get tavernDefinition => 'Definisi';

  @override
  String tavernComposerHint(String name) {
    return 'Katakan sesuatu ke $name…';
  }

  @override
  String get tavernReplying => 'Membalas…';

  @override
  String get tavernReady => 'Siap';

  @override
  String get tavernPreviewStatus => 'Pratinjau · balasan contoh';

  @override
  String get tavernRegenerate => 'Buat ulang';

  @override
  String get tavernContinueReply => 'Lanjutkan menulis';

  @override
  String get tavernDeleteFrom => 'Hapus ini dan semua setelahnya';

  @override
  String get tavernPrevious => 'Balasan sebelumnya';

  @override
  String get tavernNext => 'Balasan berikutnya';

  @override
  String get tavernErrorNoKey =>
      'Tambahkan kunci API DeepSeek di Pengaturan terlebih dahulu';

  @override
  String get tavernKeyMissing => 'Belum ada kunci API DeepSeek';

  @override
  String get tavernKeyMissingAction => 'Tambah kunci';

  @override
  String get tavernErrorBadKey => 'Kunci API ditolak; periksa di Pengaturan';

  @override
  String get tavernErrorBusy => 'Model sedang sibuk; coba lagi sebentar lagi';

  @override
  String get tavernErrorNetwork =>
      'Tidak dapat terhubung; periksa jaringan dan coba lagi';

  @override
  String get tavernErrorTooLong => 'Obrolan lebih panjang dari konteks model';

  @override
  String get tavernCutShort =>
      'Balasan mencapai batas balasan. Lanjutkan, atau naikkan batas di preset yang digunakan obrolan ini.';

  @override
  String get tavernFiltered =>
      'Filter konten menghentikan sebagian balasan ini.';

  @override
  String get tavernErrorBalance =>
      'Saldo DeepSeek Anda terlalu rendah. Isi ulang, lalu coba lagi';

  @override
  String get tavernErrorParameters =>
      'Model tidak menerima parameter permintaan ini';

  @override
  String tavernErrorParametersDetail(String detail) {
    return 'Model tidak menerima parameter permintaan ini: $detail';
  }

  @override
  String tavernErrorDetail(String detail) {
    return 'Terjadi kesalahan: $detail';
  }

  @override
  String get tavernSettings => 'Pengaturan Tavern';

  @override
  String get tavernSettingsModel => 'Model';

  @override
  String get tavernModelFlash => 'Flash';

  @override
  String get tavernModelPro => 'V4 Pro';

  @override
  String get tavernThinking => 'Berpikir';

  @override
  String get tavernThinkingSubtitle => 'Berpikir sebelum membalas';

  @override
  String get tavernApiKey => 'Kunci API DeepSeek';

  @override
  String get tavernApiKeySet => 'Sudah diisi';

  @override
  String get tavernApiKeyMissing => 'Belum diisi';

  @override
  String get tavernDeleteChat => 'Hapus obrolan';

  @override
  String get tavernDeleteChatTitle => 'Hapus obrolan ini?';

  @override
  String get tavernDeleteChatMessage => 'Tidak dapat dikembalikan.';

  @override
  String tavernDeleteFromTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hapus $count pesan ini?',
      one: 'Hapus pesan ini?',
    );
    return '$_temp0';
  }

  @override
  String get tavernDeleteFromMessage =>
      'Dari yang ini sampai yang terbaru, beserta balasan alternatif dan cabangnya. Tidak dapat dikembalikan.';

  @override
  String get tavernSwitchedBranch => 'Beralih ke cabang lain';

  @override
  String get tavernUndo => 'Urungkan';

  @override
  String get tavernSettingsDisplay => 'Tampilan';

  @override
  String get tavernPresets => 'Preset';

  @override
  String get tavernPresetImport => 'Impor preset';

  @override
  String get tavernPresetStDefault => 'Preset bawaan SillyTavern';

  @override
  String get tavernPresetStDefaultNote =>
      'Digunakan saat tidak ada preset dipilih';

  @override
  String get tavernPresetDefault => 'Bawaan';

  @override
  String get tavernPresetSetDefault => 'Jadikan bawaan';

  @override
  String get tavernPresetUnsetDefault => 'Berhenti jadikan bawaan';

  @override
  String get tavernPresetExport => 'Ekspor preset';

  @override
  String get tavernPresetDelete => 'Hapus preset';

  @override
  String tavernPresetDeleteTitle(String name) {
    return 'Hapus preset “$name”?';
  }

  @override
  String get tavernPresetDeleteMessage =>
      'Obrolan yang menggunakannya beralih ke preset bawaan. Tidak dapat dikembalikan.';

  @override
  String tavernPresetImported(String name) {
    return 'Mengimpor “$name”';
  }

  @override
  String tavernPresetImportedWithIssues(String name, int count) {
    return 'Mengimpor “$name”, dengan $count catatan';
  }

  @override
  String tavernPresetImportFailed(String reason) {
    return 'Tidak dapat mengimpor: $reason';
  }

  @override
  String get tavernPresetNotText => 'File ini bukan teks';

  @override
  String get tavernPresetsEmptyMessage =>
      'Preset yang diekspor dari SillyTavern sebagai JSON, dan paket berbagi dsh-preset-enhance, dapat diimpor.';

  @override
  String get tavernPresetEnvelope => 'Paket berbagi';

  @override
  String tavernPresetCount(int count) {
    return '$count';
  }

  @override
  String get tavernRegex => 'Regex';

  @override
  String get tavernRegexImport => 'Impor regex';

  @override
  String get tavernRegexOn => 'Aktif';

  @override
  String get tavernRegexOff => 'Nonaktif';

  @override
  String get tavernRegexEnable => 'Aktifkan';

  @override
  String get tavernRegexDisable => 'Nonaktifkan';

  @override
  String get tavernRegexExport => 'Ekspor regex';

  @override
  String get tavernRegexDelete => 'Hapus regex';

  @override
  String tavernRegexDeleteTitle(String name) {
    return 'Hapus regex “$name”?';
  }

  @override
  String tavernRegexImported(int count) {
    return 'Mengimpor $count skrip regex';
  }

  @override
  String get tavernRegexIncompatible =>
      'Tidak dapat dijalankan di sini; dilewati';

  @override
  String get tavernRegexEmpty => 'Belum ada regex global';

  @override
  String get tavernRegexEmptyMessage =>
      'JSON regex yang diekspor dari SillyTavern, satu skrip atau daftar, dapat diimpor.';

  @override
  String get tavernRegexUnnamed => 'Tanpa judul';

  @override
  String tavernRegexCount(int count) {
    return '$count';
  }

  @override
  String get tavernLorebooks => 'Lorebook';

  @override
  String get tavernLorebookImport => 'Impor lorebook';

  @override
  String get tavernLorebookGlobal => 'Global';

  @override
  String get tavernLorebookBindGlobal => 'Gunakan di semua obrolan';

  @override
  String get tavernLorebookUnbindGlobal => 'Berhenti gunakan di semua obrolan';

  @override
  String get tavernLorebookExport => 'Ekspor lorebook';

  @override
  String get tavernLorebookDelete => 'Hapus lorebook';

  @override
  String tavernLorebookDeleteTitle(String name) {
    return 'Hapus lorebook “$name”?';
  }

  @override
  String get tavernLorebookDeleteMessage =>
      'Di mana pun terikat, lorebook akan dilewati. Tidak dapat dikembalikan.';

  @override
  String tavernLorebookImported(String name, int count) {
    return 'Mengimpor “$name”, $count entri';
  }

  @override
  String get tavernLorebooksEmpty => 'Belum ada lorebook mandiri';

  @override
  String get tavernLorebooksEmptyMessage =>
      'JSON lorebook yang diekspor dari SillyTavern dapat diimpor.';

  @override
  String tavernLorebookCount(int count) {
    return '$count';
  }

  @override
  String get tavernPresetEdit => 'Edit preset';

  @override
  String get tavernPresetParams => 'Angka';

  @override
  String get tavernPresetPrompts => 'Prompt, sesuai urutan dikirim';

  @override
  String get tavernPresetMarker => 'Placeholder';

  @override
  String get tavernPresetPromptsEmpty =>
      'Preset ini tidak mengatur urutan prompt; urutan bawaan SillyTavern digunakan.';

  @override
  String get tavernReport => 'Pemeriksaan impor';

  @override
  String get tavernVerdictUsable => 'Berfungsi';

  @override
  String get tavernVerdictPartial => 'Sebagian berfungsi';

  @override
  String get tavernVerdictPreserve => 'Disimpan, tidak dijalankan';

  @override
  String tavernReportChecked(String time) {
    return 'Diperiksa $time';
  }

  @override
  String get tavernReportStale => 'Berubah sejak pemeriksaan ini';

  @override
  String get tavernReportRecheck => 'Periksa lagi';

  @override
  String get tavernReportNone => 'Belum diperiksa';

  @override
  String get tavernReportNoneMessage =>
      'Ini diimpor sebelum pemeriksaan ada; periksa sekarang.';

  @override
  String get tavernReportCheckNow => 'Periksa sekarang';

  @override
  String get tavernReportRender0 => 'Tampilan yang disarankan: asli';

  @override
  String get tavernReportRender1 =>
      'Tampilan yang disarankan: tampilan web di dalam pesan';

  @override
  String get tavernReportRender2 =>
      'Tampilan yang disarankan: kanvas satu halaman penuh';

  @override
  String get tavernReportCounts => 'Berisi';

  @override
  String get tavernReportFindings =>
      'Tidak dijalankan, atau perlu diperhatikan';

  @override
  String get tavernReportNoFindings => 'Tidak ada yang perlu diperhatikan';

  @override
  String get tavernPresetForChat => 'Preset obrolan ini';

  @override
  String get tavernPresetFollow => 'Bawaan';

  @override
  String tavernPresetFollowDefault(String name) {
    return 'Bawaan ($name)';
  }

  @override
  String get tavernPresetPickerEmpty =>
      'Impor preset di Pustaka › Preset untuk memberi obrolan ini preset lain.';

  @override
  String get tavernSectionShelf => 'Rak';

  @override
  String get tavernSectionChats => 'Obrolan';

  @override
  String get tavernSectionLibrary => 'Pustaka';

  @override
  String get tavernSectionMe => 'Saya';

  @override
  String get tavernNoChats => 'Belum ada obrolan';

  @override
  String get tavernNoChatsMessage =>
      'Buka karakter di rak untuk memulai obrolan pertama.';

  @override
  String get tavernSettingsGeneration => 'Generasi';

  @override
  String get tavernMaxContext => 'Batas konteks';

  @override
  String get tavernMaxReply => 'Batas balasan';

  @override
  String get tavernTemperature => 'Temperatur';

  @override
  String get tavernGenerationNote =>
      'Konteks lebih panjang mengingat lebih banyak dan lebih mahal setiap putaran; angka dalam token. Ini mengubah preset bawaan; obrolan yang membawa preset sendiri tetap menggunakannya.';

  @override
  String get tavernLayout => 'Tata letak';

  @override
  String get tavernLayoutBubble => 'Gelembung';

  @override
  String get tavernLayoutNovel => 'Novel';

  @override
  String get tavernYou => 'Anda';

  @override
  String get tavernSearchHint => 'Cari karakter, pembuat, tag';

  @override
  String get tavernAllTags => 'Semua';

  @override
  String get tavernNoMatch => 'Tidak ada karakter yang cocok';

  @override
  String get tavernLayoutVisualNovel => 'Novel visual';

  @override
  String get tavernCharacterDetails => 'Detail karakter';

  @override
  String get tavernChatLayout => 'Tata letak obrolan ini';

  @override
  String get tavernFollowSettings => 'Ikuti pengaturan tavern';

  @override
  String get tavernLog => 'Catatan';

  @override
  String get tavernEditCharacter => 'Edit karakter';

  @override
  String get tavernNameNeeded => 'Nama diperlukan';

  @override
  String get tavernFieldsBasics => 'Dasar';

  @override
  String get tavernFieldNickname => 'Nama panggilan';

  @override
  String get tavernFieldNicknameHelp =>
      'Jika diisi, obrolan memanggil karakter dengan ini';

  @override
  String get tavernFieldTags => 'Tag';

  @override
  String get tavernFieldTagsHelp => 'Pisahkan dengan koma';

  @override
  String get tavernFieldCreator => 'Pembuat';

  @override
  String get tavernFieldVersion => 'Versi';

  @override
  String get tavernFieldDescription => 'Deskripsi';

  @override
  String get tavernFieldPersonality => 'Kepribadian';

  @override
  String get tavernFieldScenario => 'Skenario';

  @override
  String tavernGreetingNumber(int n) {
    return 'Sapaan $n';
  }

  @override
  String get tavernFieldGreetingsNote =>
      'Obrolan baru dapat dimulai dari salah satu sapaan ini.';

  @override
  String get tavernAddGreeting => 'Tambah sapaan';

  @override
  String get tavernMoreFields => 'Bidang lainnya';

  @override
  String get tavernMoreFieldsSubtitle =>
      'Contoh dialog, prompt sistem, instruksi pasca-riwayat';

  @override
  String get tavernFieldExamples => 'Contoh dialog';

  @override
  String get tavernFieldExamplesHelp =>
      'Mulai setiap contoh dengan baris <START>';

  @override
  String get tavernFieldPrompts => 'Prompt';

  @override
  String get tavernFieldPromptsNote =>
      'Jika diisi, ini menggantikan bagian preset yang sesuai; kosongkan untuk memakai milik preset.';

  @override
  String get tavernFieldSystemPrompt => 'Prompt sistem';

  @override
  String get tavernFieldPostHistory => 'Instruksi pasca-riwayat';

  @override
  String get tavernFieldNotesNote =>
      'Untuk orang yang membaca kartu; tidak dikirim ke model.';

  @override
  String tavernEditKeeps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Kartu ini memiliki $count item lagi yang tidak dapat diedit di sini (lorebook, ekstensi…). Menyimpan tetap mempertahankannya apa adanya, dan obrolan yang ada tidak berubah.',
      one: 'Kartu ini memiliki 1 item lagi yang tidak dapat diedit di sini (lorebook, ekstensi…). Menyimpan tetap mempertahankannya apa adanya, dan obrolan yang ada tidak berubah.',
    );
    return '$_temp0';
  }

  @override
  String get tavernEditKeepsChats =>
      'Menyimpan tidak mengubah obrolan yang ada.';

  @override
  String get tavernPersonas => 'Persona';

  @override
  String get tavernPersona => 'Persona';

  @override
  String get tavernPersonaNew => 'Persona baru';

  @override
  String get tavernPersonasEmpty => 'Belum ada persona';

  @override
  String get tavernPersonasEmptyMessage =>
      'Persona adalah siapa Anda dalam obrolan: nama dan beberapa baris, agar karakter tahu siapa Anda.';

  @override
  String get tavernPersonasNote =>
      'Tekan lama untuk menjadikannya bawaan atau menghapusnya.';

  @override
  String get tavernPersonaUnsetDefault => 'Berhenti jadikan bawaan';

  @override
  String get tavernPersonaSetDefault => 'Jadikan bawaan';

  @override
  String tavernPersonaDeleteTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String get tavernPersonaDeleteMessage =>
      'Obrolan yang menggunakannya beralih ke persona bawaan; yang sudah ditulis tetap ada.';

  @override
  String get tavernPersonaEdit => 'Edit persona';

  @override
  String get tavernPersonaPickAvatar => 'Ubah gambar';

  @override
  String get tavernPersonaRemoveAvatar => 'Hapus gambar';

  @override
  String get tavernPersonaAvatarFailed => 'Tidak dapat menggunakan gambar itu';

  @override
  String get tavernPersonaNameHint => 'Apa karakter memanggil Anda';

  @override
  String get tavernPersonaDescriptionHelp =>
      'Siapa Anda, seperti apa Anda, bagaimana Anda mengenal karakter';

  @override
  String get tavernPersonaDescriptionHint =>
      'mis. Dokter baru di kota: pendiam, selalu membawa tas kulit tua.';

  @override
  String get tavernPersonaDefaultSubtitle =>
      'Obrolan tanpa persona sendiri menggunakannya';

  @override
  String get tavernPersonaDelete => 'Hapus persona';

  @override
  String get tavernPersonaNone => 'Tanpa persona';

  @override
  String tavernPersonaAs(String name) {
    return 'Sebagai $name';
  }

  @override
  String get tavernPersonaForChat => 'Di obrolan ini Anda adalah';

  @override
  String get tavernPersonaFollowDefault => 'Ikuti bawaan';

  @override
  String get tavernPersonasManage => 'Kelola persona';

  @override
  String get tavernSettingsYou => 'Anda';

  @override
  String get tavernDefaultPersona => 'Persona bawaan';

  @override
  String get tavernPersonaNotSet => 'Belum diatur';

  @override
  String get tavernLibraryNone => 'Tidak ada';

  @override
  String get tavernFieldName => 'Nama';

  @override
  String get tavernOpenFailed => 'Tavern tidak dapat dibuka';

  @override
  String get tavernOpenFailedMessage =>
      'Data karakter dan obrolan tidak dapat dibuka. Coba lagi; jika masih gagal, mulai ulang aplikasi.';

  @override
  String get tavernExportPng => 'Ekspor kartu (PNG)';

  @override
  String get tavernExportPngSubtitle =>
      'SillyTavern dan tavern lain dapat mengimpornya';

  @override
  String get tavernExportJson => 'Ekspor sebagai JSON';

  @override
  String get tavernExportFailed => 'Tidak dapat mengekspor kartu ini';

  @override
  String get tavernInspectTitle => 'Apa yang dikirim putaran ini';

  @override
  String get tavernInspectMenu => 'Lihat apa yang dikirim';

  @override
  String get tavernInspectLatest => 'Apa yang dikirim putaran terakhir';

  @override
  String get tavernInspectNone => 'Tidak ada catatan';

  @override
  String get tavernInspectNoneMessage =>
      'Sapaan, pesan dari sebelum engine, dan balasan contoh tidak memiliki catatan.';

  @override
  String get tavernInspectSummary => 'Ringkasan';

  @override
  String get tavernInspectKind => 'Jenis';

  @override
  String get tavernTurnSend => 'Kirim';

  @override
  String get tavernTurnImpersonate => 'Tuliskan untuk saya';

  @override
  String get tavernInspectStatus => 'Hasil';

  @override
  String get tavernInspectPreparing => 'Menyiapkan';

  @override
  String get tavernInspectReady => 'Terkirim';

  @override
  String get tavernInspectCompleted => 'Selesai';

  @override
  String get tavernInspectFailed => 'Gagal';

  @override
  String get tavernInspectPrompt => 'Prompt';

  @override
  String tavernTokens(int count) {
    return '$count token';
  }

  @override
  String tavernTokensAbout(int count) {
    return 'sekitar $count token';
  }

  @override
  String get tavernInspectBudget => 'Sisa anggaran konteks';

  @override
  String get tavernInspectUsage => 'Penggunaan yang dilaporkan model';

  @override
  String get tavernInspectNoUsage => 'Tidak dilaporkan';

  @override
  String tavernInspectUsageValue(int prompt, int hit, int completion) {
    return 'Masuk $prompt (cache $hit) · keluar $completion';
  }

  @override
  String get tavernInspectCost => 'Perkiraan biaya';

  @override
  String get tavernInspectCostPeak => 'Pada harga resmi DeepSeek, jam puncak';

  @override
  String get tavernInspectCostOffPeak =>
      'Pada harga resmi DeepSeek, jam sepi (setengah harga)';

  @override
  String tavernInspectSegments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bagian terkirim',
      one: '1 bagian terkirim',
    );
    return '$_temp0';
  }

  @override
  String get tavernInspectSegmentsNote =>
      'Sesuai urutan terkirim. Ketuk untuk teks lengkap; tekan lama untuk menyalin.';

  @override
  String tavernInspectWorld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entri lorebook cocok',
      one: '1 entri lorebook cocok',
    );
    return '$_temp0';
  }

  @override
  String tavernInspectWorldKey(String key) {
    return 'kunci “$key”';
  }

  @override
  String tavernInspectExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bagian tidak disertakan',
      one: '1 bagian tidak disertakan',
    );
    return '$_temp0';
  }

  @override
  String get tavernExcludeDisabled => 'Dinonaktifkan';

  @override
  String get tavernExcludeTrigger => 'Bukan untuk jenis putaran ini';

  @override
  String get tavernExcludeHidden => 'Disembunyikan dari model';

  @override
  String get tavernExcludeSystem => 'Pesan sistem';

  @override
  String get tavernExcludeHistoryBudget => 'Melebihi anggaran konteks';

  @override
  String get tavernExcludeExampleBudget => 'Contoh melebihi anggaran';

  @override
  String get tavernRoleSystem => 'Sistem';

  @override
  String get tavernRoleUser => 'Anda';

  @override
  String get tavernRoleCharacter => 'Karakter';

  @override
  String get tavernSourcePreset => 'Preset';

  @override
  String get tavernSourceCard => 'Kartu';

  @override
  String get tavernSourceWorld => 'Lorebook';

  @override
  String get tavernSourcePersona => 'Persona';

  @override
  String get tavernSourceHistory => 'Obrolan';

  @override
  String get tavernSourceControl => 'Kontrol';

  @override
  String get tavernWriteForMe => 'Tuliskan untuk saya';

  @override
  String get tavernHide => 'Sembunyikan dari model';

  @override
  String get tavernUnhide => 'Tampilkan ke model';

  @override
  String get tavernHiddenFromModel => 'Model tidak dapat melihat ini';

  @override
  String get tavernTrySample => 'Coba kartu contoh';

  @override
  String get tavernImportChats => 'Impor obrolan';

  @override
  String get tavernImportChatsSubtitle =>
      'File .jsonl SillyTavern, satu atau beberapa';

  @override
  String get tavernOnlyJsonl => 'Hanya file obrolan .jsonl yang dapat diimpor';

  @override
  String tavernImportChatsFailed(String detail) {
    return 'Tidak dapat mengimpor: $detail';
  }

  @override
  String tavernImportedChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mengimpor $count obrolan',
      one: 'Mengimpor 1 obrolan',
    );
    return '$_temp0';
  }

  @override
  String get tavernImportNoticesTitle => 'Catatan dari impor';

  @override
  String get tavernExportChat => 'Ekspor obrolan';

  @override
  String get tavernExportChatFailed => 'Tidak dapat mengekspor obrolan ini';

  @override
  String get tavernLorebook => 'Lorebook';

  @override
  String get tavernLorebookSubtitle => 'Entri milik kartu sendiri';

  @override
  String tavernLorebookEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entri',
      one: '1 entri',
    );
    return '$_temp0';
  }

  @override
  String get tavernLorebookNote =>
      'Saat kunci muncul di obrolan, entrinya masuk ke prompt; entri \'Selalu\' masuk setiap kali.';

  @override
  String tavernLorebookKeys(String keys) {
    return 'Kunci: $keys';
  }

  @override
  String get tavernLorebookConstant => 'Selalu';

  @override
  String get tavernLorebookOff => 'Mati';

  @override
  String get tavernLorebookEmpty => 'Kartu ini tidak memiliki lorebook';

  @override
  String get tavernImportFromFile => 'Dari file';

  @override
  String get tavernImportFromFileSubtitle =>
      'Kartu, preset, lorebook, dan lainnya, dikenali untuk Anda';

  @override
  String get tavernImportFromLink => 'Dari tautan';

  @override
  String get tavernImportFromLinkSubtitle =>
      'Chub, RisuRealm, atau tautan ke file kartu';

  @override
  String get tavernLinkInvalid => 'Itu bukan alamat web';

  @override
  String get tavernLinkFailed =>
      'Tidak dapat mengunduh; periksa koneksi atau tautan';

  @override
  String tavernLinkStatus(int status) {
    return 'Tidak dapat mengunduh (HTTP $status)';
  }

  @override
  String get tavernLinkIsPage =>
      'Itu halaman web, bukan file kartu. Halaman karakter di Chub dan RisuRealm bisa langsung dipakai; di tempat lain, cari tautan unduh .png atau .json lalu coba itu.';

  @override
  String get tavernLinkSiteMissing =>
      'Situs tidak memiliki karakter itu; mungkin dihapus atau privat';

  @override
  String get tavernQuickReplies => 'Balasan cepat';

  @override
  String get tavernQuickRepliesEmpty => 'Belum ada balasan cepat';

  @override
  String get tavernQuickRepliesNote =>
      'Muncul di atas input di setiap obrolan: ketuk untuk kirim, tekan lama untuk memasukkannya ke kotak dulu.';

  @override
  String get tavernQuickReplyAdd => 'Tambah satu';

  @override
  String get tavernQuickReplyHint =>
      'mis. *melihat sekitar mencari orang lain*';

  @override
  String tavernQuickReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris',
      one: '1 baris',
    );
    return '$_temp0';
  }

  @override
  String get tavernEditMessage => 'Edit pesan';

  @override
  String get tavernBackground => 'Gambar latar';

  @override
  String get tavernBackgroundNone => 'Tidak ada';

  @override
  String get tavernBackgroundChange => 'Ubah';

  @override
  String get tavernBackgroundRemove => 'Hapus gambar';

  @override
  String get tavernDice => 'Lempar dadu';

  @override
  String get tavernDiceCount => 'Dadu';

  @override
  String get tavernDiceModifier => 'Pengubah';

  @override
  String get tavernDiceFewer => 'Satu dadu lebih sedikit';

  @override
  String get tavernDiceMore => 'Satu dadu lagi';

  @override
  String get tavernDiceModifierDown => 'Pengubah −1';

  @override
  String get tavernDiceModifierUp => 'Pengubah +1';

  @override
  String get tavernDiceRoll => 'Lempar';

  @override
  String get tavernDiceAgain => 'Lempar lagi';

  @override
  String get tavernDiceUse => 'Masukkan ke kotak';

  @override
  String tavernDiceLine(String notation, int total, String working) {
    return '🎲 $notation menghasilkan $total$working';
  }

  @override
  String tavernDiceWorking(String working) {
    return ' ($working)';
  }

  @override
  String get tavernStorybook => 'Buku cerita';

  @override
  String get tavernStorybookMenu => 'Ekspor sebagai buku cerita';

  @override
  String get tavernStorybookTitle => 'Judul';

  @override
  String tavernStorybookDefaultTitle(String name) {
    return 'Cerita bersama $name';
  }

  @override
  String tavernStorybookByline(String character, String you) {
    return '$character dan $you';
  }

  @override
  String get tavernStorybookWhole => 'Seluruh cerita';

  @override
  String tavernStorybookWholeNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris',
      one: '1 baris',
    );
    return '$_temp0; pesan tersembunyi tidak disertakan.';
  }

  @override
  String get tavernStorybookEpub => 'E-book (EPUB)';

  @override
  String get tavernStorybookText => 'Teks biasa (TXT)';

  @override
  String get tavernStorybookImage => 'Gambar panjang';

  @override
  String get tavernStorybookLatest => 'Yang terbaru';

  @override
  String tavernStorybookLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris',
      one: '1 baris',
    );
    return '$_temp0';
  }

  @override
  String get tavernStorybookSave => 'Simpan ke foto';

  @override
  String get tavernStorybookShare => 'Bagikan gambar';

  @override
  String tavernStorybookEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris sebelumnya',
      one: '1 baris sebelumnya',
    );
    return '$_temp0 tidak dimasukkan ke gambar; ekspor e-book untuk semuanya.';
  }

  @override
  String tavernStorybookEarlierShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris',
      one: '1 baris',
    );
    return '… $_temp0 sebelum ini …';
  }

  @override
  String get tavernStorybookMadeWith => 'Ditulis di tavern DSH Go';

  @override
  String get tavernStorybookContents => 'Daftar isi';

  @override
  String tavernStorybookChapter(int n) {
    return 'Bab $n';
  }

  @override
  String get tavernStorybookSaved => 'Disimpan ke foto';

  @override
  String get tavernStorybookFailed => 'Tidak dapat mengekspor; coba lagi';

  @override
  String get tavernLive2d => 'Model Live2D';

  @override
  String get tavernLive2dSubtitle =>
      'Menggantikan gambar kartu di tata letak novel visual';

  @override
  String get tavernLive2dNone => 'Tidak ada';

  @override
  String get tavernLive2dSet => 'Sudah diimpor';

  @override
  String get tavernLive2dImported =>
      'Diimpor. Ubah obrolan ke tata letak novel visual untuk melihatnya.';

  @override
  String get tavernLive2dReplace => 'Ganti';

  @override
  String get tavernLive2dRemove => 'Hapus model';

  @override
  String get tavernLive2dNoRuntime =>
      'Belum ada runtime Live2D di ponsel ini: siapkan di ruang pendamping dulu, atau impor paket lengkap.';

  @override
  String get tavernTextSize => 'Ukuran teks';

  @override
  String get tavernTextSmall => 'S';

  @override
  String get tavernTextMedium => 'M';

  @override
  String get tavernTextLarge => 'L';

  @override
  String get tavernTextHuge => 'XL';

  @override
  String get tavernLineHeight => 'Spasi baris';

  @override
  String get tavernLineTight => 'Rapat';

  @override
  String get tavernLineNormal => 'Normal';

  @override
  String get tavernLineLoose => 'Longgar';

  @override
  String get tavernReadingSample =>
      '*Dia mendorong cangkir tanah liat ke arahmu; cahaya api melompat di matanya.*\n\n\"Masih di jalan selarut ini? Salju tidak akan berhenti malam ini. Kalau kamu bepergian, tunggu sampai siang.\"';

  @override
  String get tavernPalette => 'Warna';

  @override
  String get tavernPalettePlain => 'Polos';

  @override
  String get tavernPaletteEmber => 'Hangat';

  @override
  String get tavernPaletteOcean => 'Dingin';

  @override
  String get tavernPaletteRose => 'Mawar';

  @override
  String get tavernTextSpeed => 'Kecepatan teks';

  @override
  String get tavernTextSlow => 'Lambat';

  @override
  String get tavernTextNormal => 'Sedang';

  @override
  String get tavernTextFast => 'Cepat';

  @override
  String get tavernTextInstant => 'Instan';

  @override
  String get tavernVnAuto => 'Otomatis';

  @override
  String get tavernVnSkip => 'Lewati';

  @override
  String get tavernStage => 'Panggung';

  @override
  String get tavernStageSession => 'Obrolan ini';

  @override
  String get tavernSessionUsing => 'Sedang dipakai';

  @override
  String get tavernSessionLook => 'Tampilan';

  @override
  String get tavernSessionMore => 'Lainnya';

  @override
  String get tavernAudio => 'Musik dan suara';

  @override
  String get tavernAudioBgm => 'Musik';

  @override
  String get tavernAudioAmbient => 'Efek suara';

  @override
  String get tavernAudioNothing => 'Tidak sedang diputar';

  @override
  String get tavernAudioPlay => 'Putar';

  @override
  String get tavernAudioPause => 'Jeda';

  @override
  String get tavernAudioMode => 'Mode putar';

  @override
  String get tavernAudioModeOne => 'Satu';

  @override
  String get tavernAudioModeAll => 'Semua';

  @override
  String get tavernAudioModeShuffle => 'Acak';

  @override
  String get tavernAudioModeOnce => 'Sekali';

  @override
  String get tavernAudioVolume => 'Volume';

  @override
  String get tavernAudioAllow => 'Izinkan kartu memutar';

  @override
  String get tavernAudioAdd => 'Tambah musik latar';

  @override
  String get tavernAudioAddTitle => 'Tautan ke musik';

  @override
  String get tavernAudioAddNote =>
      'Alamat web file audio (mp3, ogg…). Bergabung ke daftar musik obrolan ini, bersama milik kartu.';

  @override
  String get tavernAudioAddConfirm => 'Tambah';

  @override
  String get tavernAudioAddInvalid => 'Diawali dengan http:// atau https://';

  @override
  String get tavernStageState => 'Status';

  @override
  String get tavernStageDirector => 'Sutradara';

  @override
  String get tavernStageTurn => 'Putaran ini';

  @override
  String get tavernStageStateEmpty => 'Kartu ini belum menyimpan status';

  @override
  String get tavernStageStateNote =>
      'Saat kartu mendefinisikan statusnya, relasi, angka, dan barang muncul di sini.';

  @override
  String get tavernStageDirectorEmpty => 'Belum ada sutradara';

  @override
  String get tavernStageDirectorNote =>
      'Sutradara membaca cerita, memberi petunjuk untuk putaran berikutnya, dan menawarkan tiga saran di atas kotak.';

  @override
  String get tavernStageTurnNone => 'Belum ada putaran untuk dilihat';

  @override
  String get tavernStageTokensIn => 'Prompt';

  @override
  String get tavernStageCache => 'Cache kena';

  @override
  String get tavernStageTokensOut => 'Balasan';

  @override
  String get tavernStageWorld => 'Entri lorebook putaran ini';

  @override
  String get tavernStageWorldNone => 'Tidak ada entri yang terpicu putaran ini';

  @override
  String get tavernStageInspect => 'Lihat pemeriksaan lengkap';

  @override
  String get tavernLorebookNone => 'Tidak ada';

  @override
  String get tavernLorebooksBound => 'Lorebook terikat';

  @override
  String get tavernLorebooksBoundCharacter =>
      'Digunakan di setiap obrolan dengan karakter ini';

  @override
  String get tavernLorebooksBoundPersona =>
      'Digunakan di setiap obrolan saat Anda menjadi persona ini';

  @override
  String get tavernLorebookForChat => 'Lorebook untuk obrolan ini';

  @override
  String tavernLorebookForCharacter(String name) {
    return 'Lorebook untuk $name';
  }

  @override
  String tavernLorebookForPersona(String name) {
    return 'Lorebook sebagai $name';
  }

  @override
  String get tavernLorebookChatNote =>
      'Hanya obrolan ini. Yang global aktif di setiap obrolan.';

  @override
  String get tavernLorebookCharacterNote =>
      'Setiap obrolan dengan karakter ini menggunakannya, bersama lorebook milik kartu.';

  @override
  String get tavernLorebookPersonaNote =>
      'Setiap obrolan saat Anda menjadi persona ini menggunakannya.';

  @override
  String get tavernLorebookPickEmpty => 'Belum ada lorebook di pustaka';

  @override
  String get tavernLorebookOpenLibrary => 'Impor satu di pustaka';

  @override
  String get tavernLorebookMissing => 'Lorebook yang dihapus';

  @override
  String get tavernLorebookMissingSubtitle =>
      'Masih terikat dan dilewati saat membalas; matikan untuk melepas ikatan';

  @override
  String get tavernPresetOrder => 'Susun ulang';

  @override
  String get tavernPresetOrderNote =>
      'Seret dengan pegangan di kanan. Prompt dikirim ke model dalam urutan ini; yang dimatikan tetap di tempatnya.';

  @override
  String get tavernPresetPromptOff => 'Mati';

  @override
  String get tavernPrefill => 'Praisi';

  @override
  String get tavernPrefillOn => 'Mulai balasan dengan ini';

  @override
  String get tavernPrefillOnSubtitle => 'Model melanjutkan menulis darinya';

  @override
  String get tavernPrefillText => 'Teks pembuka';

  @override
  String get tavernPrefillTextEmpty => 'Belum ditulis';

  @override
  String get tavernPrefillTarget => 'Masuk ke';

  @override
  String get tavernPrefillContent => 'Balasan';

  @override
  String get tavernPrefillReasoning => 'Berpikir';

  @override
  String get tavernPrefillNote =>
      'Di mode Berpikir hanya berlaku saat berpikir aktif; jika tidak, masuk ke balasan. Melanjutkan balasan tidak menggunakannya.';

  @override
  String get tavernPresetPromptEmpty => 'Kosong';

  @override
  String tavernThinkingSeconds(int seconds) {
    return '$seconds dtk';
  }

  @override
  String tavernDeletedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menghapus $count pesan',
      one: 'Menghapus 1 pesan',
    );
    return '$_temp0';
  }

  @override
  String get tavernDeleteFromUndoable =>
      'Dari yang ini sampai yang terbaru, beserta alternatif dan cabangnya. Anda dapat mengurungkan selama beberapa detik setelahnya.';

  @override
  String get tavernUndoFailed => 'Tidak dapat mengurungkan';

  @override
  String get tavernShowUsage =>
      'Tampilkan penggunaan dan biaya di bawah setiap balasan';

  @override
  String get tavernShowUsageSubtitle =>
      'Token masuk dan keluar seperti dilaporkan model; untuk model DeepSeek, biaya pada harga resmi, jam puncak dan sepi terpisah';

  @override
  String tavernUsageLine(int input, int output) {
    final intl.NumberFormat inputNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String inputString = inputNumberFormat.format(input);
    final intl.NumberFormat outputNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String outputString = outputNumberFormat.format(output);

    return 'Masuk $inputString · keluar $outputString';
  }

  @override
  String tavernUsageLineCached(int input, int cached, int output) {
    final intl.NumberFormat inputNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String inputString = inputNumberFormat.format(input);
    final intl.NumberFormat cachedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String cachedString = cachedNumberFormat.format(cached);
    final intl.NumberFormat outputNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String outputString = outputNumberFormat.format(output);

    return 'Masuk $inputString ($cachedString cache) · keluar $outputString';
  }

  @override
  String tavernUsageCost(String usd) {
    return 'sekitar $usd';
  }

  @override
  String tavernUsageCostUnder(String usd) {
    return 'kurang dari $usd';
  }

  @override
  String get tavernCostAlert => 'Pengingat biaya per putaran';

  @override
  String get tavernCostAlertSubtitle =>
      'Saat satu putaran lebih mahal dari ini pada harga resmi DeepSeek, beri tahu di atas penyusun; model lain tidak diperkirakan';

  @override
  String get tavernCostAlertOff => 'Mati';

  @override
  String tavernCostAlertNotice(String cost, String line) {
    return 'Putaran ini $cost, melebihi garis pengingat Anda $line';
  }

  @override
  String get tavernSearchChat => 'Cari di obrolan ini';

  @override
  String get tavernSearchChatHint => 'Satu baris, satu kata';

  @override
  String get tavernSearchChatIdle =>
      'Mencari di setiap cabang obrolan ini, termasuk pesan tersembunyi, tetapi bukan proses berpikir. Ketuk hasil untuk membaca keseluruhannya.';

  @override
  String tavernSearchChatNone(String query) {
    return 'Tidak ditemukan “$query”';
  }

  @override
  String tavernSearchChatFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ditemukan, terbaru dulu',
      one: '1 ditemukan',
    );
    return '$_temp0';
  }

  @override
  String get tavernDeleteOne => 'Hapus yang ini saja';

  @override
  String get tavernDeleteOneTitle => 'Hapus hanya pesan ini?';

  @override
  String get tavernDeleteOneMessage =>
      'Pesan setelahnya tetap ada, disambung ke yang sebelumnya. Ini tidak dapat diurungkan.';

  @override
  String get tavernLorebookAdd => 'Tambah entri';

  @override
  String get tavernLorebookStart =>
      'Kartu ini belum punya lorebook sendiri. Tambah entri: saat obrolan menyebut salah satu kuncinya, teksnya masuk ke prompt.';

  @override
  String get tavernLorebookEntryNew => 'Entri baru';

  @override
  String get tavernLorebookEntryEdit => 'Edit entri';

  @override
  String get tavernLorebookFieldName => 'Nama entri';

  @override
  String get tavernLorebookFieldNameHelp =>
      'Hanya untuk Anda, untuk menemukannya; tidak dikirim ke model.';

  @override
  String get tavernLorebookFieldKeys => 'Kunci';

  @override
  String get tavernLorebookFieldKeysHelp =>
      'Saat obrolan menyebut salah satunya, teks masuk ke prompt. Pisahkan dengan koma.';

  @override
  String get tavernLorebookFieldSecondary => 'Kunci sekunder';

  @override
  String get tavernLorebookFieldSecondaryHelp =>
      'Jika diisi, entri juga diperiksa terhadapnya seperti diatur di bawah.';

  @override
  String get tavernLorebookFieldContent => 'Teks';

  @override
  String get tavernLorebookFieldConstantSubtitle =>
      'Selalu disertakan, ada kunci atau tidak';

  @override
  String get tavernLorebookFieldEnabled => 'Aktif';

  @override
  String get tavernLorebookFieldPosition => 'Posisi';

  @override
  String get tavernLorebookBeforeChar => 'Sebelum karakter';

  @override
  String get tavernLorebookAfterChar => 'Setelah karakter';

  @override
  String get tavernLorebookFieldOrder => 'Urutan';

  @override
  String get tavernLorebookFieldOrderHelp =>
      'Angka lebih besar didahulukan, dan masuk lebih dulu.';

  @override
  String get tavernLorebookEntryDelete => 'Hapus entri ini';

  @override
  String tavernLorebookEntryDeleteTitle(String name) {
    return 'Hapus entri “$name”?';
  }

  @override
  String get tavernLorebookEntryDeleteMessage =>
      'Entri ini akan hilang dari kartu selamanya.';

  @override
  String get tavernNarrator => 'Narator';

  @override
  String get tavernSendOptions => 'Cara kirim lain';

  @override
  String get tavernSendOnly => 'Kirim tanpa balasan';

  @override
  String get tavernNarrate => 'Kirim sebagai narasi';

  @override
  String get tavernSendFailed => 'Tidak dapat mengirim';

  @override
  String get tavernStateVariables => 'Variabel';

  @override
  String get tavernStateVariablesNote =>
      'Variabel yang disimpan oleh makro seperti {{setvar}}, sampai pesan saat ini. Ketuk satu untuk melihat atau mengubahnya.';

  @override
  String get tavernData => 'Data';

  @override
  String get tavernBackup => 'Cadangkan seluruh tavern';

  @override
  String get tavernBackupSubtitle =>
      'Kartu, obrolan, preset, lorebook, persona, dan pengaturan, dalam satu zip';

  @override
  String get tavernBackingUp => 'Mencadangkan…';

  @override
  String tavernBackedUp(int count, String size) {
    return 'Dicadangkan: $count file, $size';
  }

  @override
  String tavernBackupFailed(String error) {
    return 'Tidak dapat mencadangkan: $error';
  }

  @override
  String get tavernRestore => 'Pulihkan dari cadangan';

  @override
  String get tavernRestoreSubtitle => 'Ganti tavern ini dengan cadangan';

  @override
  String get tavernRestoreTitle => 'Ganti tavern ini dengan cadangan ini?';

  @override
  String get tavernRestoreMessage =>
      'Kartu, obrolan, preset, dan pengaturan di sini semuanya diganti dengan milik cadangan. Untuk menyimpan yang ada di sini, cadangkan dulu. Cadangan yang salah atau rusak tidak mengubah apa pun.';

  @override
  String get tavernRestoreAction => 'Pulihkan';

  @override
  String get tavernRestoring => 'Memulihkan…';

  @override
  String tavernRestored(int count) {
    return 'Dipulihkan: $count file';
  }

  @override
  String tavernRestoreFailed(String error) {
    return 'Tidak dapat memulihkan; tidak ada yang berubah di sini: $error';
  }

  @override
  String get tavernLoreTest => 'Coba';

  @override
  String get tavernLoreTestTitle => 'Coba lorebook';

  @override
  String get tavernLoreTestInput => 'Katakan sesuatu';

  @override
  String get tavernLoreTestHint => 'Satu baris yang Anda harapkan memicu entri';

  @override
  String get tavernLoreTestNote =>
      'Hanya baris ini, ditambah entri yang selalu aktif; pesan sebelumnya, sticky, dan cooldown tidak dihitung. Tidak ada model yang dipanggil.';

  @override
  String tavernLoreTestHits(int count) {
    return 'Masuk ke prompt ($count)';
  }

  @override
  String get tavernLoreTestNone => 'Baris ini tidak memicu entri apa pun.';

  @override
  String get tavernLoreTestOverflow =>
      'Melebihi anggaran lorebook; entri berikutnya tidak dimasukkan.';

  @override
  String tavernLoreTestFailed(String error) {
    return 'Tidak dapat mencoba: $error';
  }

  @override
  String tavernLoreReasonKeys(String keys) {
    return 'Kata kunci $keys';
  }

  @override
  String get tavernLoreReasonSticky => 'Sticky, masih aktif';

  @override
  String get tavernLoreReasonDecorator => 'Dekorator';

  @override
  String tavernLoreAtDepth(int depth) {
    return 'Pada kedalaman $depth';
  }

  @override
  String get tavernLoreNearNote => 'Dekat catatan penulis';

  @override
  String get tavernLoreNearExamples => 'Dekat contoh dialog';

  @override
  String get tavernLoreOutlet => 'Outlet';

  @override
  String tavernLoreOrder(String order) {
    return 'Urutan $order';
  }

  @override
  String get tavernBranches => 'Cabang';

  @override
  String get tavernBranchesNote =>
      'Setiap baris adalah bagian tanpa percabangan. Baris yang menjorok adalah jalan lain keluar dari akhir baris di atasnya. Ketuk baris untuk beralih atau menamainya; yang tidak sedang dijalani juga dapat dihapus.';

  @override
  String get tavernBranchesEmpty => 'Belum ada pesan di obrolan ini.';

  @override
  String tavernBranchCount(int count) {
    return '$count pesan';
  }

  @override
  String tavernBranchUntil(String text) {
    return 'sampai “$text”';
  }

  @override
  String get tavernBranchCurrent => 'Saat ini';

  @override
  String get tavernBranchSwitch => 'Beralih ke cabang ini';

  @override
  String get tavernBranchSwitchSubtitle =>
      'Melanjutkan dari tempat terakhir berhenti';

  @override
  String get tavernBranchName => 'Beri nama cabang ini';

  @override
  String get tavernBranchRename => 'Ubah nama';

  @override
  String get tavernBranchNameHint => 'mis. Jalur ruang bawah tanah';

  @override
  String get tavernBranchNameCaption =>
      'Hanya untuk Anda, untuk menemukannya lagi; kosongkan untuk menghapusnya.';

  @override
  String get tavernBranchSwitched => 'Beralih ke cabang ini';

  @override
  String tavernBranchFailed(String error) {
    return 'Tidak dapat melakukannya: $error';
  }

  @override
  String get tavernCardTheme => 'Gunakan tampilan milik kartu';

  @override
  String get tavernCardThemeSubtitle =>
      'Aksen, warna nama, tata letak, dan latar yang diatur kartu; mati, halaman ini yang menentukan';

  @override
  String get tavernShelfSort => 'Urutkan';

  @override
  String get tavernShelfOrderRecent => 'Baru dimainkan';

  @override
  String get tavernShelfOrderName => 'Nama';

  @override
  String get tavernShelfOrderImported => 'Baru diimpor';

  @override
  String get tavernFavorite => 'Favorit';

  @override
  String get tavernUnfavorite => 'Hapus dari favorit';

  @override
  String get tavernFavorited => 'Difavoritkan';

  @override
  String get tavernChatSearchHint =>
      'Cari obrolan: siapa, judul, baris terakhir';

  @override
  String get tavernNoChatMatch => 'Tidak ada obrolan yang cocok';

  @override
  String get tavernCharacterTabChats => 'Obrolan';

  @override
  String get tavernCharacterTabCard => 'Kartu';

  @override
  String get tavernCharacterTabSetup => 'Pengaturan';

  @override
  String get tavernCharacterNoDefinition =>
      'Kartu ini tidak memiliki definisi atau catatan.';

  @override
  String get tavernNovelIndent => 'Indentasi paragraf di Novel';

  @override
  String get tavernNovelIndentSubtitle =>
      'Setiap paragraf dimulai dua karakter masuk, seperti di buku';

  @override
  String get tavernShelfSelect => 'Pilih';

  @override
  String tavernShelfPicked(int count) {
    return '$count dipilih';
  }

  @override
  String get tavernShelfExport => 'Ekspor kartu yang dipilih';

  @override
  String tavernDeleteCharactersTitle(int count) {
    return 'Hapus $count karakter ini?';
  }

  @override
  String get tavernQuickRepliesAll => 'Semua';

  @override
  String get tavernQuickRepliesManage => 'Kelola balasan cepat';

  @override
  String tavernSpeakNext(String name) {
    return 'Biarkan $name melanjutkan';
  }

  @override
  String get tavernSettingsConnection => 'Model & koneksi';

  @override
  String get tavernDefaultPreset => 'Preset bawaan';

  @override
  String get tavernDefaultPresetPick => 'Preset yang digunakan obrolan baru';

  @override
  String tavernGenerationInPreset(String name) {
    return 'Ubah pengaturan $name';
  }

  @override
  String tavernGenerationPresetNote(String name) {
    return 'Obrolan baru menggunakan $name: ubah konteks, panjang balasan, dan temperatur di preset itu. Obrolan dengan preset sendiri tetap menggunakannya.';
  }

  @override
  String get tavernStorage => 'Penyimpanan';

  @override
  String get tavernStorageCounting => 'Menghitung…';

  @override
  String get tavernStorageCharacters => 'Kartu karakter';

  @override
  String get tavernStorageChats => 'Obrolan, preset, dan persona';

  @override
  String get tavernStorageLive2d => 'Figur Live2D';

  @override
  String get tavernStorageOther => 'Latar, lorebook, regex, dan pengaturan';

  @override
  String get tavernStorageNote =>
      'Semua ini hanya ada di perangkat ini; sebelum ganti ponsel atau hapus instalan, cadangkan seluruh tavern.';

  @override
  String get tavernDefaultPresetEmpty =>
      'Impor preset di Pustaka › Preset untuk memilih yang lain.';

  @override
  String tavernQuickRepliesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menambah $count balasan cepat',
      one: 'Menambah 1 balasan cepat',
    );
    return '$_temp0';
  }

  @override
  String tavernQuickRepliesAddedSkipped(int count, int skipped) {
    return 'Menambah $count balasan cepat; $skipped adalah perintah garis miring ST dan tidak disertakan';
  }

  @override
  String get tavernImportChatNoName =>
      'Obrolan ini tidak menyebutkan milik siapa; impor dari halaman karakter';

  @override
  String tavernImportChatNoCharacter(String name) {
    return 'Tidak ada “$name” tunggal di rak; impor obrolan ini dari halaman karakter';
  }

  @override
  String tavernImportedChatsTo(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mengimpor $count obrolan ke “$name”',
      one: 'Mengimpor 1 obrolan ke “$name”',
    );
    return '$_temp0';
  }

  @override
  String tavernImportUnknown(String name) {
    return 'Tidak dapat mengenali apa $name';
  }

  @override
  String tavernImportFileFailed(String name, String reason) {
    return 'Tidak dapat mengimpor $name: $reason';
  }

  @override
  String get tavernIslands => 'Halaman web di pesan';

  @override
  String get tavernIslandsSubtitle =>
      'HTML dan gaya yang ditulis kartu di pesannya (bilah status, panel) ditampilkan di halaman web sendiri; mati, sebagai teks';

  @override
  String get tavernSettingsSafety => 'Keamanan';

  @override
  String get tavernIslandNoScripts => 'Tanpa skrip kartu di halaman itu';

  @override
  String get tavernSPresetExternal => 'Preset memuat SPreset sendiri';

  @override
  String get tavernSPresetExternalSubtitle =>
      'Secara bawaan SPreset bawaan berjalan dan tidak ada yang dimuat dari situs pembuat preset; aktifkan untuk membiarkan preset memuat miliknya sendiri';

  @override
  String get tavernIslandNoScriptsSubtitle =>
      'JavaScript milik kartu tidak berjalan; bilah status yang membutuhkannya akan diam';

  @override
  String get tavernIslandOffline => 'Jaga halaman itu offline';

  @override
  String get tavernIslandOfflineSubtitle =>
      'Hanya gambar dan font di dalam kartu; tidak ada yang dimuat dari internet';

  @override
  String get tavernSessionUsage => 'Penggunaan obrolan ini';

  @override
  String tavernSessionUsageNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count balasan di cabang ini',
      one: '1 balasan di cabang ini',
    );
    return '$_temp0, dijumlahkan; alternatif yang diganti tidak dihitung';
  }

  @override
  String get tavernSessionUsageNone =>
      'Model belum melaporkan penggunaan apa pun';

  @override
  String tavernSessionUsageCost(String usd) {
    return 'Sekitar $usd pada harga resmi DeepSeek, jam puncak dan sepi terpisah; hari libur nasional Tiongkok seharian jam sepi, jadi hari-hari itu sedikit lebih tinggi di sini';
  }

  @override
  String tavernStageCost(String usd) {
    return 'Sekitar $usd pada harga resmi DeepSeek';
  }

  @override
  String tavernSessionUsageUnpriced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count balasan menggunakan model yang tidak ada di daftar harga dan tidak masuk biaya',
      one: '1 balasan menggunakan model yang tidak ada di daftar harga dan tidak masuk biaya',
    );
    return '$_temp0';
  }

  @override
  String get tavernComposerNoKey => 'Tambah kunci untuk memulai';

  @override
  String get tavernWriteOwn => 'Tulis karakter sendiri';

  @override
  String get tavernWriteOwnSubtitle => 'Mulai dari kartu kosong';

  @override
  String get tavernNewCharacterName => 'Karakter baru';

  @override
  String get tavernSearchGoTo => 'Pergi ke sana di obrolan';

  @override
  String get tavernBookmarks => 'Penanda';

  @override
  String get tavernBookmarkAdd => 'Tandai';

  @override
  String get tavernBookmarkRemove => 'Hapus penanda';

  @override
  String get tavernBookmarkAdded =>
      'Ditandai; temukan di Panggung › Obrolan ini › Penanda';

  @override
  String get tavernBookmarkRemoved => 'Penanda dihapus';

  @override
  String get tavernBookmarksEmpty => 'Belum ada penanda';

  @override
  String get tavernBookmarksEmptyMessage => 'Tekan lama pesan dan pilih Tandai';

  @override
  String get tavernBookmarkGone =>
      'Baris itu sudah tidak ada; penandanya dihapus';

  @override
  String get tavernUsageStats => 'Penggunaan';

  @override
  String get tavernUsageStatsSubtitle =>
      'Berapa token yang dipakai setiap obrolan, dan kira-kira biayanya';

  @override
  String get tavernUsageAllNote =>
      'Balasan di baris saat ini setiap obrolan, dijumlahkan; alternatif yang diganti tidak dihitung';

  @override
  String tavernUsageChatReplies(int count, String completion) {
    return '$count balasan · $completion keluar';
  }

  @override
  String get tavernSlashNoReply => 'Belum ada balasan untuk melakukan itu';

  @override
  String get tavernRegexTest => 'Coba';

  @override
  String get tavernRegexTestFind => 'Temukan';

  @override
  String get tavernRegexTestReplace => 'Ganti dengan';

  @override
  String get tavernRegexTestInput => 'Teks';

  @override
  String get tavernRegexTestHint => 'Tempel balasan untuk mencobanya';

  @override
  String get tavernRegexTestNote =>
      'Hanya aturan ini, di perangkat ini, tanpa panggilan model; berjalan di sini apa pun targetnya dan aktif atau tidak.';

  @override
  String get tavernRegexTestMacros =>
      'Makro seperti {{char}} tidak diisi di sini; dibaca apa adanya.';

  @override
  String get tavernRegexTestNone => 'Tidak ada kecocokan; teks tetap sama';

  @override
  String tavernRegexTestResult(int count) {
    return 'Setelah ($count diganti)';
  }

  @override
  String tavernRegexTestFailed(String reason) {
    return 'Tidak dapat mencoba: $reason';
  }

  @override
  String get tavernStateNote =>
      'Sampai pesan saat ini. Ketuk satu untuk melihat atau mengubahnya; perubahan ikut kembali dengan pesan ini.';

  @override
  String get tavernStatePreview =>
      'Belum ada yang disimpan; ini adalah nilai awal.';

  @override
  String get tavernStateChanged => 'berubah';

  @override
  String get tavernStateHidden => 'Spoiler · ketuk untuk melihat';

  @override
  String get tavernStateWhole => 'Semua';

  @override
  String get tavernStateEdit => 'Ubah';

  @override
  String get tavernStateEditText => 'Teks disimpan apa adanya';

  @override
  String get tavernStateEditJson =>
      'Tulis JSON: angka, true / false, \"teks berkutip\", […], {…}';

  @override
  String get tavernStateEditBad =>
      'Itu bukan JSON yang valid; tidak ada yang berubah';

  @override
  String get tavernStateEditSaved => 'Diubah';

  @override
  String get tavernStateEditSame => 'Sudah seperti itu';

  @override
  String tavernStateEditRefused(String reason) {
    return 'Tidak diubah: $reason';
  }

  @override
  String get tavernDirectorAuto => 'Sutradara berjalan sendiri';

  @override
  String get tavernDirectorAutoNote =>
      'Hanya obrolan ini. Setiap beberapa putaran model diminta sekali lagi, memakai sedikit lebih banyak.';

  @override
  String get tavernDirectorRun => 'Minta sutradara sekarang';

  @override
  String get tavernDirectorRunning => 'Sutradara sedang berpikir…';

  @override
  String get tavernDirectorBeat => 'Ketukan berikutnya';

  @override
  String get tavernDirectorSuggestions => 'Anda mungkin…';

  @override
  String get tavernDirectorSuggestionsNote =>
      'Ketuk satu untuk memasukkannya ke kotak';

  @override
  String get tavernDirectorNotes => 'Catatan sutradara';

  @override
  String get tavernDirectorStale =>
      'Dipikirkan untuk momen sebelumnya; disimpan untuk dibaca.';

  @override
  String tavernDirectorFailed(String reason) {
    return 'Percobaan terakhir tidak berhasil: $reason';
  }

  @override
  String tavernDirectorRunFailed(String reason) {
    return 'Tidak dapat melakukannya: $reason';
  }

  @override
  String get tavernBranchHere => 'Cabang dari sini';

  @override
  String get tavernBranchedHere =>
      'Kembali ke pesan ini; yang setelahnya disimpan di Cabang';

  @override
  String get tavernBranchHereFailed => 'Tidak dapat kembali ke pesan ini';

  @override
  String tavernStateItems(int count) {
    return '$count item';
  }

  @override
  String get tavernStateSearch => 'Cari nilai';

  @override
  String get tavernStateNoMatch => 'Tidak ada yang cocok';

  @override
  String get tavernRuns => 'Log latar';

  @override
  String get tavernRunsNote =>
      'Setiap perubahan status oleh Anda, model, atau aturan kartu, dan setiap jalannya sutradara, peristiwa kartu, dan cerita; terbaru dulu, hingga 100. Ketuk satu untuk catatan mentah.';

  @override
  String get tavernRunsEmpty => 'Belum ada apa pun';

  @override
  String get tavernRunsEmptyMessage =>
      'Perubahan status dan jalannya sutradara muncul di sini.';

  @override
  String get tavernRunUser => 'Anda';

  @override
  String get tavernRunModel => 'Model';

  @override
  String get tavernRunRules => 'Aturan kartu';

  @override
  String get tavernRunStopped => 'Putaran terputus';

  @override
  String get tavernRunDirector => 'Sutradara';

  @override
  String get tavernRunDirectorFailed => 'Sutradara gagal';

  @override
  String get tavernRunEvent => 'Peristiwa kartu';

  @override
  String get tavernRunStory => 'Cerita';

  @override
  String get tavernRunSecret => 'Rahasia';

  @override
  String get tavernRunNotKept => 'Tidak disimpan';

  @override
  String get tavernRunGone => 'Pesannya sudah tidak ada';

  @override
  String tavernRunMore(int count) {
    return 'dan $count lagi';
  }

  @override
  String get tavernInspectCache => 'Cache';

  @override
  String get tavernInspectCacheKept => 'Awal sama dengan putaran terakhir';

  @override
  String tavernInspectCacheBroken(int index) {
    return 'Berubah dari bagian $index';
  }

  @override
  String tavernInspectCacheMiss(int tokens) {
    return 'Bagian ini dan sekitar $tokens token setelahnya tidak kena cache; bagian sebelumnya sama dengan putaran terakhir. Biasanya entri lorebook di dekat atas berubah putaran ini.';
  }

  @override
  String get tavernInspectCacheBreak => 'Cache putus di sini';

  @override
  String get tavernPaletteSt => 'ST';

  @override
  String tavernStTheme(String name) {
    return 'Tema ST: $name';
  }

  @override
  String get tavernStThemeNote =>
      'Dengan 「ST」 sebagai warna, kutipan dan *aksi* memakai warnanya; yang terlalu pudar untuk dibaca di sini disesuaikan sampai terbaca.';

  @override
  String get tavernStThemeImport => 'Impor tema ST';

  @override
  String get tavernStThemeImportNote =>
      'Mengambil warna kutipan dan miring, serta CSS kustomnya, dari file tema yang diekspor dari SillyTavern.';

  @override
  String get tavernStThemeCss => 'Gunakan CSS kustomnya';

  @override
  String get tavernStThemeCssSubtitle =>
      'Dengan 「ST」 sebagai warna, masuk ke kanvas seluruh cerita dan menimpa tampilan bawaan, seperti di ST. Matikan jika halaman berantakan; warnanya tetap.';

  @override
  String get tavernStThemeRemove => 'Hapus';

  @override
  String tavernStThemeImported(String name) {
    return 'Sekarang menggunakan warna tema ST “$name”';
  }

  @override
  String tavernStThemeNoColors(String name) {
    return '“$name” tidak memiliki warna kutipan atau miring atau CSS kustom yang bisa digunakan';
  }

  @override
  String get tavernPromptContent => 'Konten';

  @override
  String get tavernPromptRole => 'Diucapkan sebagai';

  @override
  String get tavernPromptRoleSystem => 'Sistem';

  @override
  String get tavernPromptRoleUser => 'Pengguna';

  @override
  String get tavernPromptRoleAssistant => 'Asisten';

  @override
  String get tavernPromptPosition => 'Posisi';

  @override
  String get tavernPromptRelative => 'Berurutan';

  @override
  String get tavernPromptInChat => 'Di obrolan';

  @override
  String get tavernPromptDepth => 'Kedalaman';

  @override
  String tavernPromptDepthNote(int depth) {
    return 'Masuk ke riwayat obrolan, $depth pesan dari akhir (0 adalah paling akhir), seperti In-Chat ST.';
  }

  @override
  String get tavernPromptRelativeNote =>
      'Dikirim di tempat urutan preset menaruhnya, seperti Relative ST.';

  @override
  String tavernPromptPlace(int depth) {
    return 'Di obrolan · kedalaman $depth';
  }

  @override
  String get tavernPromptOrder => 'Urutan di kedalaman ini';

  @override
  String get tavernPromptOrderNote =>
      'Saat beberapa ada di satu kedalaman, angka lebih kecil didahulukan (100 secara bawaan).';

  @override
  String get tavernPromptForbid => 'Jangan biarkan kartu menggantinya';

  @override
  String get tavernPromptForbidMain =>
      'Prompt sistem milik kartu tidak akan menggantikan yang ini.';

  @override
  String get tavernPromptForbidJailbreak =>
      'Instruksi pasca-riwayat milik kartu tidak akan menggantikan yang ini.';

  @override
  String get tavernLoreCommon => 'Umum';

  @override
  String get tavernLoreMore => 'Lainnya';

  @override
  String get tavernLorePosAnTop => 'Sebelum catatan penulis';

  @override
  String get tavernLorePosAnBottom => 'Setelah catatan penulis';

  @override
  String get tavernLorePosExampleTop => 'Sebelum contoh';

  @override
  String get tavernLorePosExampleBottom => 'Setelah contoh';

  @override
  String get tavernLorePosOutlet => 'Outlet';

  @override
  String get tavernLoreLogic => 'Cara kunci sekunder dihitung';

  @override
  String get tavernLoreLogicAndAny => 'Salah satu';

  @override
  String get tavernLoreLogicAndAll => 'Semua';

  @override
  String get tavernLoreLogicNotAny => 'Tidak satu pun';

  @override
  String get tavernLoreLogicNotAll => 'Tidak semua';

  @override
  String get tavernLoreProbability => 'Peluang';

  @override
  String get tavernLoreCase => 'Peka huruf besar/kecil';

  @override
  String get tavernLoreWhole => 'Kata utuh';

  @override
  String get tavernLoreDefault => 'Bawaan';

  @override
  String get tavernLoreYes => 'Ya';

  @override
  String get tavernLoreNo => 'Tidak';

  @override
  String get tavernLorePosDepth => 'Pada kedalaman';

  @override
  String get tavernLibraryBookOpen => 'Entri';

  @override
  String get tavernLibraryBookNote =>
      'Perubahan ditulis kembali ke buku ini; di mana pun terikat, perubahan dipakai dari putaran berikutnya.';

  @override
  String get tavernBranchDelete => 'Hapus cabang ini';

  @override
  String get tavernBranchDeleteTitle => 'Hapus cabang ini?';

  @override
  String tavernBranchDeleteMessage(int count) {
    return '$count pesannya, dan setiap cabang yang tumbuh darinya, akan hilang; Anda dapat mengembalikannya selama beberapa detik. Jalur cerita yang sedang dijalani tidak tersentuh.';
  }

  @override
  String tavernLetterFrom(String from) {
    return 'Surat dari $from';
  }

  @override
  String get tavernLetter => 'Sebuah surat';

  @override
  String get tavernComponentMore => 'Tampilkan semua';

  @override
  String get tavernComponentLess => 'Tampilkan lebih sedikit';

  @override
  String get tavernItemTaken => 'Didapat';

  @override
  String get tavernClue => 'Petunjuk';

  @override
  String tavernPhoneFrom(String from) {
    return 'Pesan dari $from';
  }

  @override
  String get tavernPhoneMessage => 'Sebuah pesan';

  @override
  String tavernRollCheck(String skill) {
    return 'Pemeriksaan: $skill';
  }

  @override
  String get tavernRoll => 'Lempar';

  @override
  String get tavernRollSuccess => 'Berhasil';

  @override
  String get tavernRollFailure => 'Gagal';

  @override
  String get tavernGameHere =>
      'Mini-game ada di sini; belum bisa dimainkan di sini';

  @override
  String tavernCanvasReplied(String name) {
    return '$name membalas';
  }

  @override
  String get tavernMvuIssues => 'Variabel kartu ini mengalami masalah';

  @override
  String get tavernMvuUnfinished =>
      'Variabel pesan ini belum sepenuhnya diperbarui; teksnya disimpan';

  @override
  String get tavernRegexEdit => 'Edit aturan';

  @override
  String get tavernRegexFieldName => 'Nama';

  @override
  String get tavernRegexFieldFindHelp =>
      'Ditulis /pola/bendera, mis. /(hai|bye)/gi';

  @override
  String get tavernRegexFieldReplaceHelp =>
      '\$1 adalah grup pertama; {{match}} adalah seluruh kecocokan';

  @override
  String get tavernRegexFieldTrim => 'Potong dulu';

  @override
  String get tavernRegexFieldTrimHelp =>
      'Satu per baris, dipotong dari kecocokan sebelum diganti';

  @override
  String get tavernRegexPlacement => 'Berlaku untuk';

  @override
  String get tavernRegexPlaceUser => 'Pesan Anda';

  @override
  String get tavernRegexPlaceAi => 'Balasan';

  @override
  String get tavernRegexPlaceSlash => 'Perintah garis miring';

  @override
  String get tavernRegexPlaceWorld => 'Info dunia';

  @override
  String get tavernRegexPlaceReasoning => 'Penalaran';

  @override
  String get tavernRegexPhase => 'Mengubah';

  @override
  String get tavernRegexPhaseWrite => 'Teks';

  @override
  String get tavernRegexPhaseDisplay => 'Tampilan';

  @override
  String get tavernRegexPhasePrompt => 'Prompt';

  @override
  String get tavernRegexPhaseBoth => 'Keduanya';

  @override
  String get tavernRegexPhaseNote =>
      'Teks: menulis ulang pesan tersimpan. Tampilan: hanya yang Anda lihat. Prompt: hanya yang dikirim ke model.';

  @override
  String get tavernRegexMinDepth => 'Dari kedalaman';

  @override
  String get tavernRegexMaxDepth => 'Ke kedalaman';

  @override
  String get tavernRegexDepthHelp =>
      'Kosong berarti apa saja; 0 adalah pesan terbaru';

  @override
  String get tavernRegexSubstitute => 'Makro di pola';

  @override
  String get tavernRegexSubstituteNone => 'Biarkan';

  @override
  String get tavernRegexSubstituteRaw => 'Perluas';

  @override
  String get tavernRegexSubstituteEscaped => 'Perluas dengan escape';

  @override
  String get tavernRegexRunOnEdit => 'Juga saat pesan diedit';

  @override
  String get tavernRegexFieldEnabled => 'Gunakan aturan ini';

  @override
  String get tavernRegexSavedIncompatible =>
      'Disimpan. Aturan ini tidak dapat dijalankan di sini, jadi dilewati';

  @override
  String get tavernRegexGone => 'Aturan ini sudah tidak ada; kembali ke daftar';

  @override
  String get tavernRegexDeferred =>
      'Menggunakan makro; apakah berjalan hanya diketahui saat dijalankan';

  @override
  String get tavernRegexTryDraft => 'Coba seperti yang diisi';

  @override
  String get tavernRegexDepthAny => 'Apa saja';

  @override
  String get tavernCanvas => 'Kanvas satu halaman penuh (uji coba)';

  @override
  String tavernCardScriptsHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skrip kartu memerlukan Kanvas satu halaman penuh',
      one: '1 skrip kartu memerlukan Kanvas satu halaman penuh',
    );
    return '$_temp0';
  }

  @override
  String get tavernCardScriptsHintAction => 'Aktifkan';

  @override
  String get tavernRender => 'Cara tampil';

  @override
  String get tavernRenderSubtitle =>
      'Hanya obrolan milik karakter ini. Bilah status dan gaya butuh halaman atau kanvas; skrip hanya berjalan di kanvas';

  @override
  String get tavernRenderText => 'Teks';

  @override
  String get tavernRenderIslands => 'Halaman';

  @override
  String get tavernRenderCanvas => 'Kanvas';

  @override
  String get tavernCanvasSubtitle =>
      'Seluruh obrolan dalam satu halaman web yang ditata seperti SillyTavern, agar gaya ST kartu menjangkau lintas pesan. Skrip kartu berjalan di sini; aktifkan \"Tanpa skrip kartu di halaman itu\" untuk menghentikannya. Tidak untuk novel visual.';

  @override
  String get tavernCanvasReloaded => 'Halaman dimuat ulang';

  @override
  String get tavernLowPower => 'Halaman hemat daya';

  @override
  String get tavernLowPowerSubtitle =>
      'Tanpa blur atau animasi berulang di halaman web kartu, agar ponsel berjalan lebih lancar';

  @override
  String tavernGroupSpeaking(String name) {
    return '$name sedang berbicara';
  }

  @override
  String tavernGroupThen(String names) {
    return 'lalu $names';
  }

  @override
  String get tavernGroupNoSpeakers =>
      'Tidak ada yang mengambil putaran ini. Ketuk nama di atas agar mereka berbicara.';

  @override
  String get tavernGroupSpeakNext => 'Biarkan mereka melanjutkan';

  @override
  String get tavernGroupNew => 'Obrolan grup baru';

  @override
  String get tavernGroupMembers => 'Siapa di dalamnya';

  @override
  String get tavernGroupMembersNote =>
      'Sesuai urutan dipilih; yang pertama menjadi host.';

  @override
  String get tavernGroupHost => 'Host';

  @override
  String get tavernGroupTitle => 'Nama';

  @override
  String get tavernGroupActivation => 'Bergiliran';

  @override
  String get tavernGroupNatural => 'Alami';

  @override
  String get tavernGroupListOrder => 'Berurutan';

  @override
  String get tavernGroupRandom => 'Acak';

  @override
  String get tavernGroupManual => 'Manual';

  @override
  String get tavernGroupDirector => 'Sutradara';

  @override
  String get tavernGroupNaturalNote =>
      'Seperti SillyTavern: yang disebut namanya bicara dulu, sisanya sesuai seberapa banyak bicara masing-masing.';

  @override
  String get tavernGroupListOrderNote =>
      'Setiap putaran menuruni daftar dari atas (yang dibisukan dilewati).';

  @override
  String get tavernGroupRandomNote =>
      'Setiap putaran memilih satu yang belum bicara sejak baris terakhir Anda.';

  @override
  String get tavernGroupManualNote =>
      'Tidak ada yang bicara sendiri; ketuk nama di atas kotak agar mereka bicara.';

  @override
  String get tavernGroupDirectorNote =>
      'Sutradara memilih siapa yang bicara berikutnya, sesuai cerita.';

  @override
  String get tavernGroupPickTwo => 'Pilih setidaknya dua';

  @override
  String tavernGroupCreate(int count) {
    return 'Buat ($count)';
  }

  @override
  String tavernGroupCreateFailed(String reason) {
    return 'Tidak dapat membuat grup: $reason';
  }

  @override
  String get tavernGroupTag => 'Grup';

  @override
  String tavernGroupMemberCount(int count) {
    return '$count anggota';
  }

  @override
  String get tavernGroupSettings => 'Pengaturan grup';

  @override
  String get tavernGroupMaxSpeakers => 'Maksimal per putaran';

  @override
  String get tavernGroupSelfResponses => 'Boleh menjawab diri sendiri';

  @override
  String get tavernGroupSelfResponsesNote =>
      'Yang terakhir bicara boleh bicara lagi putaran ini.';

  @override
  String tavernGroupHostNote(String name) {
    return 'Dihost oleh $name: status bersama cerita ada di kartu itu.';
  }

  @override
  String get tavernGroupMuted => 'Dibisukan';

  @override
  String get tavernGroupMutedNote =>
      'Tidak akan bicara sendiri; tetap bicara saat disebut.';

  @override
  String get tavernGroupTalkativeness => 'Kecerewetan';

  @override
  String get tavernGroupTalkativenessNote =>
      'Di putaran alami, semakin tinggi semakin mungkin bicara.';

  @override
  String get tavernGroupHelperModel => 'Model pembantu';

  @override
  String get tavernGroupHelperModelNote =>
      'Berbicara dengan model pembantu (otomatis: flash tanpa berpikir di DeepSeek, model utama di tempat lain): untuk karakter sampingan.';

  @override
  String get tavernGroupMoveUp => 'Pindah ke atas';

  @override
  String get tavernGroupMoveDown => 'Pindah ke bawah';

  @override
  String get tavernGroupRemove => 'Hapus dari grup';

  @override
  String get tavernGroupAdd => 'Tambah karakter';

  @override
  String get tavernGroupNoOthers => 'Semua di rak sudah ada di dalamnya';

  @override
  String get tavernGroupUnavailable => 'Kartu hilang';

  @override
  String tavernGroupSaveFailed(String reason) {
    return 'Tidak dapat menyimpan: $reason';
  }

  @override
  String get tavernGroupErrorNotGroup => 'Ini bukan lagi obrolan grup';

  @override
  String get tavernGroupErrorCharacterNotFound =>
      'Kartu karakter itu sudah tidak ada';

  @override
  String get tavernGroupErrorMemberExists => 'Karakter itu sudah ada di grup';

  @override
  String get tavernGroupErrorMemberNotFound =>
      'Karakter itu sudah tidak ada di grup';

  @override
  String get tavernGroupErrorInvalidMembers =>
      'Anggota tidak boleh berulang, dan grup butuh setidaknya satu karakter';

  @override
  String get tavernGroupErrorInvalidTalkativeness =>
      'Kecerewetan dari 0 sampai 1';

  @override
  String get tavernGroupErrorInvalidLimit =>
      'Setidaknya satu anggota bicara setiap ronde';

  @override
  String get tavernGroupErrorInvalidOrder =>
      'Urutan itu tidak cocok dengan anggota; buka lagi dan susun ulang';

  @override
  String get tavernGroupErrorHostInUse =>
      'Karakter ini menjadi host obrolan grup; hapus obrolan itu dulu';

  @override
  String get tavernGroupErrorInvalidTitle =>
      'Nama obrolan grup tidak boleh kosong';

  @override
  String tavernToolRollUnsettled(String dice) {
    return '🎲 $dice: hasil belum dikonfirmasi';
  }

  @override
  String tavernToolRollNotDone(String dice) {
    return '🎲 $dice: tidak dilempar';
  }

  @override
  String tavernToolRollPass(int target) {
    return 'target $target, lulus';
  }

  @override
  String tavernToolRollFail(int target) {
    return 'target $target, tidak lulus';
  }

  @override
  String tavernToolMemory(String text) {
    return 'Ingin mengingat: \"$text\"';
  }

  @override
  String get tavernToolMemoryAccept => 'Ingat';

  @override
  String get tavernToolMemoryReject => 'Tidak';

  @override
  String get tavernToolMemoryStaged => 'Diputuskan setelah putaran ini ditulis';

  @override
  String tavernToolMemoryIneligible(String reason) {
    return 'Tidak dapat diputuskan sekarang: $reason';
  }

  @override
  String get tavernToolMemoryAccepted => 'Diingat';

  @override
  String get tavernToolMemoryAuto => 'Diingat oleh pengaturan otomatis';

  @override
  String get tavernToolMemoryRejected => 'Tidak diingat';

  @override
  String get tavernToolMemoryInactive =>
      'Putaran ini tidak selesai normal; tidak diingat';

  @override
  String get tavernToolMemoryWaiting => 'Keputusan terakhir Anda belum selesai';

  @override
  String tavernToolMemoryNotApplied(String reason) {
    return 'Tidak diingat: $reason';
  }

  @override
  String tavernToolMemoryFailed(String detail) {
    return 'Tidak berhasil: $detail';
  }

  @override
  String get tavernToolReasonRevision =>
      'sudah berubah; segarkan dan putuskan lagi';

  @override
  String get tavernToolReasonResolved => 'sudah diputuskan';

  @override
  String get tavernToolReasonContext => 'obrolan sudah berubah';

  @override
  String get tavernToolReasonDeleted => 'balasan itu dihapus';

  @override
  String get tavernToolReasonChanged => 'balasan itu diedit';

  @override
  String get tavernToolReasonBranch => 'tidak di cabang saat ini';

  @override
  String get tavernToolReasonInactive => 'tidak lagi aktif';

  @override
  String get tavernToolReasonUnknown => 'alasan tidak diketahui';

  @override
  String get tavernToolPolicy => 'Alat';

  @override
  String get tavernToolPolicyRoll => 'Izinkan karakter melempar dadu';

  @override
  String get tavernToolPolicyRollSubtitle =>
      'Saat balasan butuh lemparan, tavern melemparnya dan menyimpan hasilnya';

  @override
  String get tavernToolPolicyRemember => 'Izinkan karakter menyimpan catatan';

  @override
  String get tavernToolPolicyRememberSubtitle =>
      'Yang dianggap layak diingat karakter masuk ke memori, sesuai pengaturan di bawah';

  @override
  String get tavernToolPolicyMode => 'Menyimpan catatan';

  @override
  String get tavernToolPolicyModeAsk => 'Tanya saya dulu';

  @override
  String get tavernToolPolicyModeAuto => 'Otomatis';

  @override
  String get tavernToolPolicyDiagnostics =>
      'Sebagian pengaturan ini tidak dapat dibaca; alat yang terkait dimatikan untuk sementara';

  @override
  String get tavernToolPolicyNote =>
      'Balasan hanya menggunakan ini dengan DeepSeek dan berpikir mati; perubahan berlaku dari putaran berikutnya, dan kartu karakter dapat mematikannya';

  @override
  String tavernToolPolicyFailed(String detail) {
    return 'Tidak berubah: $detail';
  }

  @override
  String get tavernChatTools => 'Alat di obrolan ini';

  @override
  String get tavernChatToolFollow => 'Seperti diatur';

  @override
  String get tavernChatToolOn => 'Aktif';

  @override
  String get tavernChatToolOff => 'Mati';

  @override
  String tavernChatToolNow(String roll, String remember) {
    return 'Di obrolan ini: dadu $roll, ingatan $remember';
  }

  @override
  String get tavernChatToolHeld =>
      'Yang dimatikan di pengaturan tavern tetap mati, meski aktif di sini';

  @override
  String tavernInspectRequests(int count) {
    return '$count permintaan';
  }

  @override
  String tavernInspectUsageTotals(
    String prompt,
    String hit,
    String completion,
  ) {
    return 'Masuk $prompt (cache $hit) · keluar $completion';
  }

  @override
  String get tavernReqUsagePrompt => 'Masuk';

  @override
  String get tavernReqUsageCache => 'Cache';

  @override
  String get tavernReqUsageCompletion => 'Keluar';

  @override
  String tavernReqUsageLine(String field, String parts) {
    return '$field: $parts';
  }

  @override
  String get tavernReqUsageJoin => ', ';

  @override
  String tavernReqUsageKnown(String known) {
    return '$known diketahui';
  }

  @override
  String tavernReqUsageUnknown(int count) {
    return '$count tidak diketahui';
  }

  @override
  String tavernReqUsageMissing(int count) {
    return '$count tidak dilaporkan';
  }

  @override
  String tavernReqUsageInvalid(int count) {
    return '$count dilaporkan salah';
  }

  @override
  String get tavernToolFailBudget =>
      'Putaran ini sudah memakai habis permintaan alatnya dan berhenti di sini; dadu yang sudah dilempar tetap dihitung';

  @override
  String get tavernToolFailBatch =>
      'Model meminta terlalu banyak alat sekaligus; batch itu tidak dijalankan';

  @override
  String get tavernToolFailProtocol =>
      'Panggilan alat model salah format dan tidak dijalankan';

  @override
  String get tavernToolFailSnapshot =>
      'Balasan model ini tidak dapat dilanjutkan dengan alat, jadi berhenti di sini';

  @override
  String get tavernToolFailReceipt =>
      'Hasil alat tidak dapat disimpan; periksa putaran ini lagi sebentar lagi';

  @override
  String get tavernToolFailAnchor =>
      'Obrolan berubah selama putaran ini, jadi tidak dilanjutkan';

  @override
  String get tavernToolFail => 'Terjadi kesalahan dengan alat';

  @override
  String tavernToolFailDetail(String detail) {
    return 'Terjadi kesalahan dengan alat: $detail';
  }

  @override
  String get tavernDiceUnsettled => 'Hasil belum dikonfirmasi; periksa lagi';

  @override
  String get tavernDicePending => 'Lemparan terakhir Anda belum dikonfirmasi';

  @override
  String get tavernDiceRecheck => 'Periksa lagi';

  @override
  String get tavernDiceForget => 'Lepaskan';

  @override
  String get tavernDiceBusy =>
      'Sedang sibuk; lempar setelah putaran ini ditulis';

  @override
  String get tavernDiceOff => 'Dadu dimatikan di pengaturan tavern';

  @override
  String tavernDiceFailed(String detail) {
    return 'Tidak dapat melempar: $detail';
  }

  @override
  String tavernDiceNotSaved(String detail) {
    return 'Tidak berhasil: $detail';
  }

  @override
  String get tavernChannel => 'Kanal';

  @override
  String get tavernChannelDeepSeek => 'DeepSeek';

  @override
  String get tavernChannelDeepSeekNote => 'Menggunakan kunci DeepSeek aplikasi';

  @override
  String get tavernChannelAdd => 'Tambah kanal';

  @override
  String get tavernChannelEdit => 'Edit kanal';

  @override
  String get tavernChannelsNote =>
      'Layanan apa pun yang kompatibel dengan OpenAI bisa dipakai: relay, OpenRouter, model yang berjalan di komputer sendiri. Kunci tetap di penyimpanan aman ponsel ini. Perkiraan biaya hanya tahu harga DeepSeek; kanal lain menampilkan jumlah token.';

  @override
  String get tavernChannelName => 'Nama';

  @override
  String get tavernChannelNameHint => 'Kosongkan untuk memakai alamat';

  @override
  String get tavernChannelBaseUrlInvalid =>
      'Diawali dengan http:// atau https://';

  @override
  String get tavernChannelKeyOptional =>
      'Server lokal tanpa kunci boleh dikosongkan';

  @override
  String get tavernChannelKeyKept =>
      'Kunci sudah disimpan; kosongkan untuk mempertahankannya';

  @override
  String get tavernChannelFetchModels => 'Ambil daftar';

  @override
  String get tavernChannelFetching => 'Mengambil…';

  @override
  String tavernChannelFetchFailed(String detail) {
    return 'Tidak dapat mengambil daftar model ($detail). Anda dapat mengetik nama model.';
  }

  @override
  String get tavernChannelNoModels =>
      'Layanan ini tidak mencantumkan model. Ketik nama model.';

  @override
  String get tavernChannelModelHint =>
      'Nama model yang diberikan penyedia Anda';

  @override
  String get tavernChannelModelMissing => 'Masukkan nama model';

  @override
  String get tavernChannelPickModel => 'Pilih model';

  @override
  String get tavernChannelSearchModels => 'Cari model';

  @override
  String get tavernChannelDeepSeekApi => 'Kirim sebagai API DeepSeek';

  @override
  String get tavernChannelDeepSeekApiNote =>
      'Menggunakan kelanjutan DeepSeek dan sakelar Berpikir. Aktifkan hanya untuk DeepSeek itu sendiri atau relay yang meneruskannya apa adanya.';

  @override
  String get tavernChannelDelete => 'Hapus kanal';

  @override
  String tavernChannelDeleteTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String get tavernChannelDeleteMessage =>
      'Kuncinya juga ikut dihapus. Jika sedang dipakai, DeepSeek mengambil alih.';

  @override
  String get tavernChannelCopyFromApp => 'Salin dari kanal aplikasi';

  @override
  String get tavernModelName => 'Nama model';

  @override
  String get tavernNumberCustom => 'Kustom';

  @override
  String get tavernNumberType => 'Masukkan angka';

  @override
  String tavernNumberRange(String min, String max) {
    return 'Masukkan angka dari $min sampai $max';
  }

  @override
  String tavernNumberRangeWhole(String min, String max) {
    return 'Masukkan bilangan bulat dari $min sampai $max';
  }

  @override
  String get tavernTopP => 'Top P';

  @override
  String get tavernPresencePenalty => 'Penalti kehadiran';

  @override
  String get tavernFrequencyPenalty => 'Penalti frekuensi';

  @override
  String get tavernPresetSampling => 'Sampling';

  @override
  String get tavernChannelHeaders => 'Header permintaan (opsional)';

  @override
  String get tavernChannelHeadersNote =>
      'Satu per baris, sebagai “Nama: nilai”. Disimpan di penyimpanan aman ponsel ini, seperti kunci.';

  @override
  String get tavernChannelHeadersInvalid =>
      'Tulis setiap baris sebagai “Nama: nilai”';

  @override
  String get tavernAuxiliary => 'Model pembantu';

  @override
  String get tavernAuxiliaryNote =>
      'Digunakan untuk sutradara, memilih siapa yang bicara di grup, dan rahasia';

  @override
  String get tavernAuxiliaryAuto => 'Otomatis';

  @override
  String get tavernAuxiliaryAutoNote =>
      'Mengikuti kanal utama: Flash di DeepSeek, model yang sama di tempat lain';

  @override
  String get tavernAuxiliaryDeepSeek => 'DeepSeek Flash';

  @override
  String get tavernChannelKeyClear => 'Hapus';

  @override
  String get tavernChannelKeyCleared => 'Kunci dihapus saat Anda menyimpan';

  @override
  String get tavernDrafts => 'Draf';

  @override
  String get tavernDraftsSubtitle =>
      'Perubahan menunggu di draf sampai Anda memilih apa yang masuk ke yang asli';

  @override
  String get tavernDraftsForCard => 'Ubah kartu ini dengan AI';

  @override
  String get tavernDraftsEmpty => 'Belum ada draf';

  @override
  String get tavernDraftsEmptyOwn =>
      'Mulai draf dan beri tahu AI cara mengubah kartu ini.';

  @override
  String get tavernDraftsEmptyAll =>
      'Mulai satu dari halaman karakter, atau dari file: tetap menjadi draf, tidak ada yang diimpor.';

  @override
  String get tavernDraftNew => 'Draf baru';

  @override
  String get tavernDraftFromFile => 'Draf dari file';

  @override
  String tavernDraftSeedUnsupported(String name) {
    return '$name bukan kartu atau lorebook';
  }

  @override
  String get tavernDraft => 'Draf';

  @override
  String get tavernDraftSubtitle => 'Belum ada yang masuk ke yang asli';

  @override
  String get tavernDraftGone => 'Draf ini sudah tidak ada';

  @override
  String get tavernDraftKindCharacter => 'Kartu';

  @override
  String get tavernDraftKindPreset => 'Preset';

  @override
  String tavernDraftNewSource(String name) {
    return '$name (belum disimpan)';
  }

  @override
  String get tavernDraftGreetings => 'Sapaan lain';

  @override
  String tavernDraftEntry(int n) {
    return 'Entri $n';
  }

  @override
  String get tavernDraftNoChanges => 'Belum ada perubahan';

  @override
  String get tavernDraftNoChangesHint =>
      'Beri tahu AI di bawah apa yang ingin diubah';

  @override
  String get tavernDraftBefore => 'Sebelumnya';

  @override
  String get tavernDraftAfter => 'Menjadi';

  @override
  String get tavernDraftAbsent => '(tidak ada)';

  @override
  String get tavernDraftRemoved => 'Dihapus';

  @override
  String get tavernDraftAppliedChange => 'Diterapkan';

  @override
  String tavernDraftDependsOn(int n) {
    return 'Bersama $n perubahan sebelumnya';
  }

  @override
  String get tavernDraftRemoveChange => 'Keluarkan ini dari draf';

  @override
  String tavernDraftApply(int n) {
    return 'Terapkan $n';
  }

  @override
  String get tavernDraftSaveNew => 'Simpan sebagai baru';

  @override
  String get tavernDraftSavedNew => 'Disimpan sebagai baru';

  @override
  String get tavernDraftChecked => 'Diperiksa: tidak ada yang ditemukan';

  @override
  String get tavernDraftCannotApply =>
      'Draf regex dan preset dapat dipratinjau, belum dapat diterapkan';

  @override
  String tavernDraftApplied(String name) {
    return 'Diterapkan ke $name';
  }

  @override
  String get tavernDraftNoChange =>
      'Sama seperti sekarang: tidak ada yang diubah';

  @override
  String tavernDraftNotApplied(String reason) {
    return 'Tidak diterapkan: $reason';
  }

  @override
  String get tavernDraftUnconfirmed =>
      'Penulisan belum dikonfirmasi. Jangan ulangi; periksa riwayat sebentar lagi.';

  @override
  String tavernDraftApplyUnknown(String reason) {
    return 'Tidak ada jawaban ($reason); mengetuk lagi melanjutkan yang sama';
  }

  @override
  String tavernDraftBehind(String name) {
    return '$name berubah setelah draf ini dimulai (mungkin baru saja, karena diterapkan). Lanjutkan darinya dan periksa perubahan lagi.';
  }

  @override
  String get tavernDraftCatchUp => 'Lanjutkan dari sekarang';

  @override
  String get tavernDraftChangedMeanwhile =>
      'Draf baru saja berubah; dimuat ulang';

  @override
  String get tavernDraftPending =>
      'Penulisan terakhir belum dikonfirmasi; belum dapat diterapkan lagi';

  @override
  String get tavernDraftDelete => 'Hapus draf';

  @override
  String get tavernDraftDeleteTitle => 'Hapus draf ini?';

  @override
  String get tavernDraftDeleteBody =>
      'Hanya draf yang hilang; yang sudah diterapkan tetap ada.';

  @override
  String get tavernDraftAskHint =>
      'Apa yang ingin diubah? mis. sapaan yang lebih dingin';

  @override
  String get tavernDraftAiSend => 'Minta AI';

  @override
  String get tavernDraftAiStop => 'Hentikan';

  @override
  String get tavernDraftAiTitle => 'AI';

  @override
  String get tavernDraftAiRunning => 'Sedang bekerja…';

  @override
  String get tavernDraftAiDone =>
      'Selesai: perubahan ada di atas; pilih dan terapkan';

  @override
  String get tavernDraftAiStopped => 'Dihentikan';

  @override
  String get tavernDraftAiConflict => 'Draf berubah sementara itu; AI berhenti';

  @override
  String get tavernDraftAiBudget =>
      'Empat permintaan terpakai; berhenti di sini';

  @override
  String get tavernDraftAiFailed => 'Terjadi kesalahan';

  @override
  String get tavernDraftAiInterrupted => 'Terputus (aplikasi ditutup)';

  @override
  String get tavernDraftEarlier => 'Ditanya sebelumnya';

  @override
  String tavernDraftRunReceipts(int changes, int requests) {
    return '$changes edit · $requests permintaan';
  }

  @override
  String get tavernDraftHistory => 'Versi';

  @override
  String get tavernDraftHistoryEmpty => 'Belum ada versi tercatat';

  @override
  String get tavernDraftHistoryNote =>
      'Kembali menyimpannya sebagai versi baru; yang setelahnya tetap ada. Gambar dan obrolan tidak tersentuh.';

  @override
  String tavernDraftVersion(int n) {
    return 'Versi $n';
  }

  @override
  String get tavernDraftVersionCurrent => 'Saat ini';

  @override
  String get tavernDraftRestore => 'Kembali ke ini';

  @override
  String tavernDraftRestoreTitle(int n) {
    return 'Kembali ke versi $n?';
  }

  @override
  String get tavernDraftRestoreBody => 'Disimpan sebagai versi baru.';

  @override
  String tavernDraftRestored(int n) {
    return 'Kembali ke versi $n';
  }

  @override
  String get tavernDraftRestoreMoved => 'Berubah sementara itu; coba lagi';

  @override
  String get tavernDraftPrompt => 'Prompt dengan draf';

  @override
  String get tavernDraftPromptSubtitle =>
      'Apa yang akan dikirim putaran berikutnya dengan perubahan yang dicentang; tidak ada yang dikirim';

  @override
  String get tavernDraftPromptFrom => 'Setelah obrolan mana';

  @override
  String get tavernDraftPromptFirst => 'Obrolan baru';

  @override
  String get tavernDraftPromptText => 'Baris berikutnya (opsional)';

  @override
  String get tavernDraftPromptTextHint => 'Apa yang akan Anda katakan';

  @override
  String get tavernDraftPromptShow => 'Tampilkan prompt';

  @override
  String get tavernDraftPromptComplete => 'Prompt';

  @override
  String get tavernDraftPromptUnsupported =>
      'Sebagian kartu ini tidak dapat dirakit secara setia dalam pratinjau';

  @override
  String get tavernDraftPromptNote =>
      'Skrip kartu tidak berjalan dalam pratinjau.';

  @override
  String tavernDraftUsagePartial(String prompt, String completion) {
    return 'Dilaporkan: masuk $prompt · keluar $completion (beberapa permintaan tidak melaporkan apa pun)';
  }

  @override
  String get tavernDraftTrial => 'Coba';

  @override
  String get tavernDraftTrialSubtitle =>
      'Beberapa baris dengan draf di obrolan sendiri; obrolan nyata tidak tersentuh';

  @override
  String get tavernDraftTrialNote =>
      'Model benar-benar diminta dan ditagih sesuai penggunaan; maksimal empat baris.';

  @override
  String tavernDraftTrialLine(int n) {
    return 'Baris $n';
  }

  @override
  String get tavernDraftTrialMore => 'Tambah baris';

  @override
  String get tavernDraftTrialPlay => 'Mulai';

  @override
  String get tavernDraftTrialRunning => 'Mencoba…';

  @override
  String get tavernDraftTrialDone => 'Selesai';

  @override
  String get tavernDraftTrialUnsupported => 'Draf ini belum dapat dicoba';

  @override
  String get tavernImportFromDeepSeek => 'Bawa dari DeepSeek';

  @override
  String get tavernImportFromDeepSeekSubtitle =>
      'Pilih ZIP yang diekspor di pengaturan DeepSeek';

  @override
  String get tavernDeepSeekTitle => 'Bawa obrolan dari DeepSeek';

  @override
  String tavernDeepSeekFound(int count) {
    return '$count obrolan ditemukan. Centang yang ingin dilanjutkan.';
  }

  @override
  String tavernDeepSeekMessages(int count) {
    return '$count pesan';
  }

  @override
  String get tavernDeepSeekUntitled => 'Obrolan tanpa judul';

  @override
  String get tavernDeepSeekAlready => 'Sudah ada di sini; ketuk untuk membuka';

  @override
  String tavernDeepSeekMore(int count) {
    return 'Tampilkan lebih banyak ($count tersisa)';
  }

  @override
  String tavernDeepSeekTake(int count) {
    return 'Bawa ($count)';
  }

  @override
  String get tavernDeepSeekTaking => 'Membawa…';

  @override
  String get tavernDeepSeekNotExport => 'Ini bukan ekspor obrolan DeepSeek';

  @override
  String get tavernDeepSeekNotExportMessage =>
      'Pilih ZIP yang diberikan DeepSeek saat Anda mengekspor semua obrolan';

  @override
  String get tavernDeepSeekFailed => 'Tidak dapat membawanya; coba lagi';

  @override
  String tavernDeepSeekTaken(int count) {
    return '$count obrolan dibawa; sisanya ada di daftar obrolan';
  }

  @override
  String get tavernIslandStoryWaiting => 'Memuat data pesan ini…';

  @override
  String tavernIslandStoryFailed(String reason) {
    return 'Tidak dapat membaca data pesan ini: $reason';
  }

  @override
  String get tavernPacks => 'Paket gameplay';

  @override
  String get tavernPacksSubtitle =>
      'Paket berlaku setelah ditambahkan secara global, ke karakter, atau ke obrolan.';

  @override
  String get tavernPacksEmpty => 'Belum ada paket gameplay';

  @override
  String get tavernPacksEmptyNote =>
      'Impor file .dshpack. Mengimpor hanya menyimpannya: tidak mengaktifkan apa pun dan tidak membuat karakter.';

  @override
  String get tavernPackImport => 'Impor paket';

  @override
  String tavernPackInstalled(String title, String version) {
    return 'Mengimpor $title $version';
  }

  @override
  String tavernPackAlreadyInstalled(String title, String version) {
    return '$title $version sudah terpasang dengan isi yang sama';
  }

  @override
  String tavernPackVersionCount(int n) {
    return '$n versi';
  }

  @override
  String tavernPackWithdrawnShort(String version) {
    return '$version (ditarik)';
  }

  @override
  String get tavernPackWithdrawnLabel => 'Ditarik';

  @override
  String get tavernPackShowWithdrawn => 'Tampilkan versi yang ditarik';

  @override
  String get tavernPackScopeGlobal => 'Aktif di semua tempat';

  @override
  String get tavernPackScopeCharacter => 'Paket karakter ini';

  @override
  String get tavernPackScopeChat => 'Paket obrolan ini';

  @override
  String get tavernPackForCardSubtitle =>
      'Dipakai semua obrolan dengan kartu ini';

  @override
  String get tavernPackBindingsSubtitle =>
      'Perubahan berlaku setelah disimpan; pratinjau untuk melihat hasil gabungannya';

  @override
  String get tavernPackOrderNote =>
      'Digabung dari atas ke bawah; pratinjau menunjukkan paket mana yang menang di setiap kolom. Ketuk satu baris untuk mengubah versi, urutan, atau karakternya.';

  @override
  String get tavernPackAdd => 'Tambah paket';

  @override
  String get tavernPackUnsaved => 'Belum disimpan';

  @override
  String get tavernPackResetPending =>
      'Status sekali pakai direset saat disimpan';

  @override
  String tavernPackCastMappedCount(int n) {
    return '$n karakter tertaut';
  }

  @override
  String get tavernPackRemovedBindings => 'Dihapus';

  @override
  String get tavernPackPickVersion => 'Ubah versi';

  @override
  String get tavernPackMoveUp => 'Naik';

  @override
  String get tavernPackMoveDown => 'Turun';

  @override
  String get tavernPackResetOnce => 'Reset status sekali pakai';

  @override
  String get tavernPackRestore => 'Pulihkan';

  @override
  String get tavernPackRemoveBinding => 'Hapus';

  @override
  String get tavernPackSaved => 'Tersimpan';

  @override
  String tavernPackUnanswered(String reason) {
    return 'Tidak ada jawaban: $reason. Menyimpan lagi mencoba operasi yang sama';
  }

  @override
  String get tavernPackVersion => 'Versi';

  @override
  String get tavernPackAddGlobal => 'Aktifkan di semua tempat';

  @override
  String get tavernPackAddNote =>
      'Untuk satu karakter atau obrolan: tambahkan di halaman karakter atau panel panggung';

  @override
  String get tavernPackCast => 'Karakter';

  @override
  String get tavernPackCastNote =>
      'Mengimpor membuat karakter baru; kartu aslinya tidak berubah.';

  @override
  String get tavernPackCastFromCard => 'Kartu karakter lengkap';

  @override
  String get tavernPackCastImportAction => 'Impor sebagai karakter';

  @override
  String tavernPackCastImportTitle(String name) {
    return 'Impor $name sebagai karakter baru?';
  }

  @override
  String get tavernPackCastImportNote =>
      'Karakter baru masuk ke pustaka. Mengubah versi paket ini nanti tidak akan menggantinya.';

  @override
  String tavernPackCastImported(String name) {
    return 'Mengimpor $name';
  }

  @override
  String get tavernPackCastNotAdopted =>
      'Tidak ada karakter yang dibuat kali ini';

  @override
  String tavernPackCastUnknown(String state) {
    return 'Belum terkonfirmasi ($state); cek pustaka sebentar lagi';
  }

  @override
  String get tavernPackCastMapping => 'Karakter tertaut';

  @override
  String get tavernPackCastMapped => 'Tertaut';

  @override
  String get tavernPackResources => 'Sumber daya';

  @override
  String tavernPackIssueCount(int n) {
    return '$n catatan';
  }

  @override
  String get tavernPackDeclaration => 'Pemeriksaan deklarasi';

  @override
  String get tavernPackDeclarationNote =>
      'Hasil temuan saat impor. Terpasang tidak berarti setiap blok berjalan; bagian conditional dan opaque bergantung pada kasusnya.';

  @override
  String get tavernPackNothingNoted => 'Tidak ada catatan';

  @override
  String get tavernPackExportOriginal => 'Ekspor file asli';

  @override
  String get tavernPackWithdraw => 'Tarik versi ini';

  @override
  String tavernPackWithdrawTitle(String version) {
    return 'Tarik $version?';
  }

  @override
  String get tavernPackWithdrawNote =>
      'Versi ini tidak bisa dipilih lagi; tempat yang sudah menggunakannya tetap apa adanya. File dan riwayatnya disimpan dan masih bisa diekspor.';

  @override
  String get tavernPackPreview => 'Pratinjau';

  @override
  String get tavernPackPreviewSubtitle =>
      'Digabung dengan perubahan saat ini; tidak ada yang disimpan atau dijalankan';

  @override
  String get tavernPackPreviewSources => 'Sumber';

  @override
  String get tavernPackPreviewDefinitions => 'Definisi';

  @override
  String get tavernPackPreviewConflicts => 'Konflik';

  @override
  String get tavernPackPreviewFields => 'Sumber kolom';

  @override
  String get tavernPackPreviewState => 'Nilai saat ini';

  @override
  String get tavernPackPreviewNote =>
      'Hanya baca: tidak ada binding yang disimpan, variabel tidak disiapkan, model tidak diminta.';

  @override
  String get tavernPackStateUnavailable =>
      'Obrolan ini belum punya status yang bisa diperiksa';

  @override
  String get tavernPackStateNotValidated =>
      'Nilai saat ini tidak divalidasi kali ini; lihat definisi dan konflik';

  @override
  String get tavernPackStateValid =>
      'Nilai saat ini sesuai definisi hasil gabungan';

  @override
  String get tavernPackStateInvalid =>
      'Nilai saat ini tidak sesuai definisi hasil gabungan';

  @override
  String get tavernPackStateMissing => 'Obrolan ini tidak punya nilai tersebut';

  @override
  String get tavernPackCardExport => 'Ekspor dengan paket';

  @override
  String get tavernPackCardExportMenuSubtitle =>
      'Gabungkan sumber daya paket pilihan ke dalam kartu';

  @override
  String get tavernPackCardExportSubtitle =>
      'Pratinjau dulu; ekspor setelah tidak ada yang menghalangi';

  @override
  String get tavernPackExportFormat => 'Format';

  @override
  String get tavernPackExportCopyMedia => 'Sertakan gambar dari kartu';

  @override
  String get tavernPackExportFlattenNote =>
      'Di dalam satu kartu, cakupan, urutan, anggaran, dan waktu dapat berbeda dari sini';

  @override
  String get tavernPackExportNoResources =>
      'Paket yang aktif untuk kartu ini tidak punya sumber daya yang bisa dimasukkan ke kartu';

  @override
  String get tavernPackExportFindings => 'Pratinjau';

  @override
  String tavernPackExportMappings(int ids, int resources) {
    return '$ids identitas dan $resources sumber daya ditulis ulang';
  }

  @override
  String get tavernPackExportGo => 'Ekspor';

  @override
  String get tavernPackExportPreviewFirst => 'Pratinjau dulu';

  @override
  String get tavernPackExportBlocked => 'Ada yang menghalangi ekspor';

  @override
  String get tavernPackDraftExport => 'Ekspor sebagai paket';

  @override
  String tavernPackDraftExportSubtitle(int n) {
    return 'File .dshpack baru dari definisi karakter draf ini dan semua $n perubahan';
  }

  @override
  String get tavernPackDraftId => 'ID paket';

  @override
  String get tavernPackDraftRoots => 'Jalur status yang disertakan';

  @override
  String get tavernPackDraftRootsHint =>
      'mis. /hp /items; kosongkan untuk semuanya';

  @override
  String get tavernPackInstallMade => 'Pasang di sini';

  @override
  String get tavernPackCommitted =>
      'Perubahan berlaku, tetapi pemberitahuan berikutnya gagal';

  @override
  String get tavernPackVersionConflict =>
      'ID dan versi paket ini sudah punya isi berbeda; gunakan nama versi baru';

  @override
  String get tavernPackRevisionConflict =>
      'Diubah di tempat lain. Sudah dimuat ulang: silakan lakukan perubahan ini lagi';

  @override
  String get tavernPackOperationConflict =>
      'ID operasi ini sudah pernah dipakai; silakan lakukan lagi';

  @override
  String get tavernPackVersionNotFound => 'Versi tidak ditemukan';

  @override
  String get tavernPackVersionRemoved =>
      'Versi ini sudah ditarik dan tidak bisa dipilih lagi';

  @override
  String get tavernPackTimerConflict =>
      'Pemutakhiran ini mengubah pengaturan sticky atau cooldown: reset status sekali pakai bersamaan, atau tambahkan instance baru';

  @override
  String get tavernPackTargetGone =>
      'Karakter, obrolan, atau binding sudah tidak ada';

  @override
  String get tavernPackAuthorityConflict =>
      'Sumber karakter berubah; muat ulang lalu konfirmasi lagi';

  @override
  String get tavernPackCastUnproven =>
      'Tidak bisa memastikan karakter ini diimpor dari paket ini';

  @override
  String get tavernPackCastOtherVersion =>
      'Karakter yang tertaut berasal dari versi lain paket ini';

  @override
  String get tavernPackExportChanged =>
      'Sumber atau opsi ekspor berubah; pratinjau lagi';

  @override
  String get tavernScripts => 'Pustaka skrip';

  @override
  String get tavernScriptsEmpty => 'Belum ada skrip global';

  @override
  String get tavernScriptsEmptyMessage =>
      'Impor JSON skrip dari Tavern Helper; skrip yang aktif berjalan di kanvas seluruh halaman.';

  @override
  String get tavernScriptsImport => 'Impor skrip';

  @override
  String tavernScriptsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menambahkan $count skrip ke pustaka',
      one: 'Menambahkan skrip ke pustaka',
    );
    return '$_temp0';
  }

  @override
  String get tavernScriptsExportAll => 'Ekspor semua';

  @override
  String get tavernScriptsOrder => 'Atur urutan';

  @override
  String get tavernScriptsOrderNote =>
      'Skrip berjalan dari atas ke bawah. Tarik pegangan di kanan untuk memindahkannya.';

  @override
  String tavernScriptCount(int count) {
    return '$count';
  }

  @override
  String get tavernScriptUnnamed => 'Skrip tanpa nama';

  @override
  String get tavernScriptOpenFolder => 'Buka folder';

  @override
  String get tavernScriptExport => 'Ekspor';

  @override
  String get tavernScriptDelete => 'Hapus';

  @override
  String tavernScriptDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get tavernScriptDeleteMessage =>
      'Variabel dan tombolnya ikut terhapus. Tidak bisa dikembalikan.';

  @override
  String get tavernChatScripts => 'Skrip';

  @override
  String get tavernChatScriptsNote => 'Sesuai urutan berjalan';

  @override
  String get tavernScriptSourceGlobal => 'Global';

  @override
  String get tavernScriptSourcePreset => 'Preset';

  @override
  String get tavernScriptSourceCard => 'Kartu';

  @override
  String tavernChatScriptsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skrip tidak berjalan',
      one: '1 skrip tidak berjalan',
    );
    return '$_temp0';
  }

  @override
  String get updateCheck => 'Periksa pembaruan';

  @override
  String get updateAutoCheck => 'Periksa otomatis';

  @override
  String get updateAutoCheckDaily => 'Sekali sehari';

  @override
  String get updateTileDownloading => 'Mengunduh';

  @override
  String updateTileDownloadingPercent(int percent) {
    return 'Mengunduh $percent%';
  }

  @override
  String get updateTileVerifying => 'Memverifikasi';

  @override
  String get updateTileReady => 'Siap dipasang';

  @override
  String get updateTileInstalling => 'Memasang';

  @override
  String updateTileSkipped(String version) {
    return 'Dilewati $version';
  }

  @override
  String updateTileNewVersion(String version) {
    return 'Baru: $version';
  }

  @override
  String get updateTileUpToDate => 'Sudah terbaru';

  @override
  String get updateTileUnavailable => 'Tidak dapat memeriksa sekarang';

  @override
  String get updateUpToDate => 'Sudah menggunakan versi terbaru';

  @override
  String get updateCheckUnavailable =>
      'Tidak dapat memeriksa pembaruan sekarang. Coba lagi nanti.';

  @override
  String get updateDownloadInterrupted => 'Unduhan terputus';

  @override
  String get updateDownloadInterruptedMessage =>
      'Jaringan terputus atau terlalu lambat. Coba lagi untuk melanjutkan.';

  @override
  String get updateDownloadUnavailable => 'Tautan unduhan tidak tersedia';

  @override
  String get updateDownloadUnavailableMessage =>
      'Coba lagi nanti, atau unduh dari halaman rilis.';

  @override
  String get updateChecksumFailed => 'Verifikasi paket gagal';

  @override
  String get updateChecksumFailedMessage =>
      'File tidak sesuai dengan rilis dan sudah dihapus. Coba lagi.';

  @override
  String get updateChecksumMissing => 'Informasi verifikasi tidak ada';

  @override
  String get updateChecksumMissingMessage =>
      'Demi keamanan, unduh dari halaman rilis untuk memasangnya.';

  @override
  String get updateStorageWriteFailed => 'Gagal menyimpan paket';

  @override
  String get updateStorageWriteFailedMessage =>
      'Penyimpanan mungkin penuh. Kosongkan ruang dan coba lagi.';

  @override
  String get updateFreeSpaceRetry => 'Kosongkan ruang dan coba lagi.';

  @override
  String updateSpaceRequired(String size) {
    return 'Perlu sekitar $size ruang kosong. Kosongkan ruang dan coba lagi.';
  }

  @override
  String get updateSettingsOpenFailed => 'Gagal membuka pengaturan sistem';

  @override
  String get updateSettingsOpenFailedMessage =>
      'Izinkan “Instal aplikasi tak dikenal” di Pengaturan → Aplikasi → DSH Go, lalu kembali untuk memasang.';

  @override
  String get updateInstallCancelled => 'Pemasangan dibatalkan';

  @override
  String get updateInstallCancelledMessage =>
      'Paket sudah disimpan. Anda dapat memasangnya kapan saja.';

  @override
  String get updateInstallUnconfirmed => 'Hasil pemasangan belum terkonfirmasi';

  @override
  String get updateInstallUnconfirmedMessage =>
      'Paket sudah disimpan. Periksa prompt sistem, lalu coba lagi atau buka dengan penginstal sistem.';

  @override
  String get updateSignatureMismatch => 'Tanda tangan aplikasi tidak cocok';

  @override
  String get updateSignatureMismatchMessage =>
      'DSH Go di ponsel Anda memiliki tanda tangan berbeda (biasanya build uji). Hapus instalan sebelum memasang versi ini. Menghapus instalan akan menghilangkan obrolan, lingkungan Linux, dan pengaturan Anda.';

  @override
  String get updateWrongPackage => 'Ini bukan paket DSH';

  @override
  String get updateWrongPackageMessage =>
      'File yang terunduh salah dan sudah dihapus. Coba lagi nanti.';

  @override
  String get updateDowngradeBlocked => 'Tidak dapat memasang versi lebih lama';

  @override
  String get updateDowngradeBlockedMessage =>
      'DSH di ponsel Anda lebih baru daripada paket ini.';

  @override
  String get updateIncompatible => 'Tidak kompatibel dengan ponsel ini';

  @override
  String get updateIncompatibleMessage =>
      'Versi Android atau arsitektur prosesor yang dibutuhkan paket tidak sesuai dengan ponsel Anda.';

  @override
  String get updatePackageCorrupt => 'Paket rusak';

  @override
  String get updatePackageCorruptMessage => 'Paket sudah dihapus. Unduh lagi.';

  @override
  String get updateInstallBlocked => 'Pemasangan diblokir';

  @override
  String get updateInstallBlockedMessage =>
      'Izinkan pemasangan di prompt sistem. Jika sistem langsung memblokirnya (Xiaomi dan lainnya), coba Shizuku atau ADB di ponsel di bawah Rute pemasangan; cara itu tidak memerlukan tanda tangan baru.';

  @override
  String get updateInstallIncomplete => 'Pemasangan tidak selesai';

  @override
  String get updateInstallIncompleteMessage =>
      'Coba lagi, atau unduh dari halaman rilis.';

  @override
  String updateBrowserOpenFailed(String host, String path) {
    return 'Gagal membuka browser. Kunjungi $host$path secara manual.';
  }

  @override
  String updateUpToDateVersion(String version) {
    return 'Sudah menggunakan versi terbaru: $version';
  }

  @override
  String updateCurrentVersion(String version) {
    return 'Saat ini $version';
  }

  @override
  String get updateNewVersionFound => 'Versi baru tersedia';

  @override
  String get updateReleaseNotes => 'Apa yang baru';

  @override
  String get updateNoReleaseNotes => 'Tidak ada catatan rilis untuk versi ini.';

  @override
  String get updateInstallKeepsData =>
      'DSH Go akan ditutup untuk pemasangan. Obrolan dan pengaturan Anda tetap tersimpan.';

  @override
  String get updateNoCompatiblePackage => 'Tidak ada paket untuk ponsel ini';

  @override
  String get updateDownloading => 'Mengunduh';

  @override
  String updateDownloadSource(String source) {
    return 'Melalui $source';
  }

  @override
  String get updateDownloadInBackgroundNote =>
      'Unduhan berlanjut setelah jendela ini ditutup';

  @override
  String get updateVerifyingPackage => 'Memverifikasi paket…';

  @override
  String get updateVerifyingPackageNote =>
      'Memeriksa kesesuaian file dengan rilis';

  @override
  String get updateInstalling => 'Memasang…';

  @override
  String get updateConfirmInstallNote =>
      'Konfirmasi pemasangan di prompt sistem';

  @override
  String get updatePackageDownloaded => 'Paket terunduh';

  @override
  String get updateReadyToInstall => 'Terverifikasi dan siap dipasang.';

  @override
  String get updateAllowInstall => 'Izinkan DSH Go memasang aplikasi';

  @override
  String get updateAllowInstallMessage =>
      'Aktifkan “Instal aplikasi tak dikenal” di pengaturan sistem. Pemasangan berlanjut saat Anda kembali.';

  @override
  String get updateOpenReleasePage => 'Buka halaman rilis';

  @override
  String get updateUpdateNow => 'Perbarui sekarang';

  @override
  String get updateSkipVersion => 'Lewati versi ini';

  @override
  String get updateInstallWithSystem => 'Pasang dengan penginstal sistem';

  @override
  String get updateSystemInstallerFailed => 'Gagal membuka penginstal sistem';

  @override
  String get updateExportApk => 'Simpan paket';

  @override
  String get updateExportApkTitle => 'Simpan paket?';

  @override
  String get updateExportApkMessage =>
      'Menyalin paket yang baru diunduh dan diverifikasi ke Downloads/DSH-Go, agar Anda bisa menandatanganinya sendiri (MT Manager dan sejenisnya) lalu memasangnya.\n\nPaket yang Anda tandatangani memiliki tanda tangan berbeda dari paket kami: pembaruan dalam aplikasi akan selalu melaporkan ketidaksesuaian tanda tangan, dan setiap versi berikutnya harus ditandatangani dan dipasang manual.\n\nJika sistem hanya memblokir pemasangan (Xiaomi dan vendor lain), coba Shizuku atau ADB di ponsel di bawah Rute pemasangan terlebih dahulu; cara itu tidak memerlukan penandatanganan ulang.';

  @override
  String updateExportApkDone(String path) {
    return 'Tersimpan di Downloads/$path';
  }

  @override
  String get updateExportApkFailed => 'Gagal menyimpan paket';

  @override
  String get updateStarProject => 'Beri bintang';

  @override
  String get updateCancelDownload => 'Batalkan unduhan';

  @override
  String get updateDownloadInBackground => 'Unduh di latar belakang';

  @override
  String get updateVerifying => 'Memverifikasi…';

  @override
  String get updateInstallingBusy => 'Memasang…';

  @override
  String get updateOpenPermissionSettings => 'Aktifkan';

  @override
  String updateNoAbiPackage(String abi) {
    return 'Belum ada paket $abi untuk rilis ini. Periksa halaman rilis.';
  }

  @override
  String get updateNoPackage =>
      'Belum ada paket untuk rilis ini. Periksa halaman rilis.';

  @override
  String updateDownloadingPercent(int percent) {
    return 'Mengunduh $percent%';
  }

  @override
  String get usageStatsTitle => 'Kirim statistik penggunaan anonim';

  @override
  String get usageStatsSection => 'Tingkatkan DSH Go';

  @override
  String get usageStatsFooter =>
      'Sakelar ini hanya mengontrol statistik milik dsh-go: jumlah penggunaan fitur (termasuk pesan tavern, kunjungan ruang pendamping, dan panggilan suara), jumlah token yang dilaporkan balasan model, versi, merek dan model ponsel, serta versi sistem. Tidak mencakup obrolan, kartu karakter, file, atau akun, dan tidak mengontrol statistik Google ML Kit SDK.';

  @override
  String get usageNoticeBody =>
      'Tanpa obrolan atau info pribadi.\nMatikan kapan saja.';

  @override
  String get usageUpgradeNotice =>
      'Baru: statistik penggunaan anonim, untuk membantu meningkatkan DSH Go.\nTanpa obrolan atau info pribadi.';

  @override
  String get usageV4Welcome =>
      'Penggunaan harian dan jumlah token. Tanpa obrolan. Matikan kapan saja.';

  @override
  String get usageV4Notice =>
      'Statistik anonim merangkum hasil fitur, penggunaan model, dan keluar tidak normal. Tanpa obrolan.';

  @override
  String get usageUpgradeLearn => 'Pelajari selengkapnya';

  @override
  String get usageUpgradeOff => 'Matikan';

  @override
  String get usageStatsAndroidFooter =>
      'Statistik anonim melaporkan cara beberapa fitur digunakan (tanpa obrolan, file, atau info akun). Saat dimatikan, Android hanya mengumpulkan data aktivitas harian.';

  @override
  String viewArtifactSaved(String value) {
    return 'Disimpan ke $value';
  }

  @override
  String get viewDownloadFolder => 'Unduhan/';

  @override
  String get viewArtifactNoPreview => 'Tidak dapat dipratinjau';

  @override
  String get viewArtifactNotText => 'Bukan file teks';

  @override
  String get viewArtifactLarge => 'File besar';

  @override
  String get viewArtifactMissing => 'File ini tidak lagi tersedia';

  @override
  String get viewArtifactNotFile => 'Ini bukan file';

  @override
  String get viewArtifactOpenFailed => 'Gagal membuka';

  @override
  String get viewArtifactMore => 'Tindakan lainnya';

  @override
  String get viewWorkspace => 'Ruang kerja';

  @override
  String get viewArtifactEmpty => 'File kosong';

  @override
  String viewArtifactLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris',
      one: '1 baris',
    );
    return 'File besar. Menampilkan $_temp0 pertama';
  }

  @override
  String viewArtifactRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris',
      one: '1 baris',
    );
    return 'Menampilkan $_temp0 pertama';
  }

  @override
  String get viewArtifactColumns => 'Menampilkan 200 kolom pertama';

  @override
  String viewArtifactWorksheet(int value) {
    return 'Lembar $value';
  }

  @override
  String get viewArtifactEmptySheet => 'Lembar kosong';

  @override
  String get viewArtifactEmptyTable => 'Tabel kosong';

  @override
  String get viewArtifactConvertFailed => 'Gagal mengonversi';

  @override
  String get viewArtifactConverting => 'Mengonversi ke PDF…';

  @override
  String get viewArtifactImageFailed => 'Gambar ini tidak dapat ditampilkan';

  @override
  String get viewArtifactPhoneOpen => 'Buka di aplikasi di ponsel ini';

  @override
  String get viewArtifactPdfFailed =>
      'PDF ini tidak dapat dibuka. Coba aplikasi lain.';

  @override
  String viewArtifactPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count halaman',
      one: '1 halaman',
    );
    return '$_temp0';
  }

  @override
  String viewArtifactPage(int value) {
    return 'Halaman $value';
  }

  @override
  String get viewBalanceInvalidKey =>
      'Kunci tidak valid. Saldo tidak dapat diperiksa.';

  @override
  String get viewBalancePrefix => 'Saldo ';

  @override
  String get viewBalanceLowSuffix => ' · Saldo rendah';

  @override
  String get viewBalanceUnavailableSuffix => ' · Panggilan tidak tersedia';

  @override
  String get viewBalanceTopUp => 'Isi saldo';

  @override
  String get viewBalanceTitle => 'Saldo DeepSeek';

  @override
  String get viewBalanceKeyRequired =>
      'Masukkan kunci API untuk memeriksa saldo';

  @override
  String get viewBalanceKeyInvalid =>
      'Kunci API tidak valid. Saldo tidak dapat diperiksa.';

  @override
  String viewBalancePaid(String value) {
    return 'Dibayar $value';
  }

  @override
  String viewBalanceGranted(String value) {
    return 'Bonus $value';
  }

  @override
  String get viewBalanceLow => 'Saldo rendah';

  @override
  String get viewBalanceUnavailable => 'Panggilan tidak tersedia';

  @override
  String get viewBalanceChecking => 'Memeriksa saldo…';

  @override
  String get viewBalanceCheckFailed => 'Saldo tidak dapat diperiksa sekarang';

  @override
  String get viewBalanceNoAlert => 'Nonaktif';

  @override
  String get viewBalanceBannerHidden =>
      'Pemberitahuan saldo disembunyikan sampai DSH Go dimulai ulang';

  @override
  String get viewBalanceTurnOff => 'Matikan';

  @override
  String viewBalanceBelow(String value) {
    return 'Di bawah $value';
  }

  @override
  String get viewBalanceAlert => 'Pemberitahuan saldo rendah';

  @override
  String get viewBalanceThreshold => 'Ambang pemberitahuan';

  @override
  String get viewBalanceGoTopUp => 'Isi saldo';

  @override
  String viewBalanceRemaining(String value) {
    return 'Sisa $value';
  }

  @override
  String get viewBalanceModelDisabled =>
      'Saldo tidak cukup. Model dinonaktifkan.';

  @override
  String get viewBalanceRestore => 'Isi saldo untuk melanjutkan';

  @override
  String get viewUiIncomplete => 'Tampilan masih dibuat';

  @override
  String get viewUiInvalid => 'Tampilan ini memiliki kesalahan format';

  @override
  String get viewUiResend => 'Minta kirim ulang';

  @override
  String viewChartUnit(String value) {
    return 'Satuan: $value';
  }

  @override
  String viewChartSeries(int value) {
    return 'Seri $value';
  }

  @override
  String get viewChartTotal => 'Total';

  @override
  String get viewChartBar => 'Diagram batang';

  @override
  String get viewChartHorizontalBar => 'Diagram batang horizontal';

  @override
  String get viewChartLine => 'Diagram garis';

  @override
  String get viewChartDonut => 'Diagram donat';

  @override
  String viewUiResendMessage(Object value) {
    return 'Tampilan dsh-ui sebelumnya tidak dapat ditampilkan: $value. Perbaiki lalu kirim ulang.';
  }

  @override
  String viewUiBytesLimit(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first byte',
      one: 'byte kedua',
    );
    String _temp1 = intl.Intl.pluralLogic(
      second,
      locale: localeName,
      other: '$second byte',
      one: 'byte kedua',
    );
    return 'Tampilan berukuran $_temp0, melebihi batas $_temp1';
  }

  @override
  String get viewUiEmptyCode => 'Blok kode kosong';

  @override
  String viewUiInvalidJson(String message) {
    return 'JSON tidak valid ($message)';
  }

  @override
  String get viewUiJsonRepaired => 'Komentar atau koma di akhir diabaikan';

  @override
  String get viewUiExpectedObject => 'Diharapkan objek komponen';

  @override
  String viewUiDepthLimit(int first, int second) {
    return 'Kedalaman $first melebihi batas $second';
  }

  @override
  String get viewUiMissingType => 'Jenis tidak ditemukan';

  @override
  String viewUiUnknownComponent(String value) {
    return 'Komponen tidak dikenal $value';
  }

  @override
  String viewUiAvailableTypes(String first, String second) {
    return '$first; tersedia: $second';
  }

  @override
  String viewUiExpectedChildren(int limit) {
    return 'Diharapkan larik berisi 1 sampai $limit komponen';
  }

  @override
  String viewUiHiddenItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item lagi disembunyikan',
      one: '1 item lagi disembunyikan',
    );
    return 'Dipotong: $_temp0';
  }

  @override
  String viewUiNodeLimit(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first komponen',
      one: 'komponen kedua',
    );
    String _temp1 = intl.Intl.pluralLogic(
      second,
      locale: localeName,
      other: '$second item dipotong',
      one: 'item kedua dipotong',
    );
    return 'Melebihi $_temp0; $_temp1 terakhir';
  }

  @override
  String viewUiChildLimit(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first item',
      one: 'item kedua',
    );
    String _temp1 = intl.Intl.pluralLogic(
      second,
      locale: localeName,
      other: '$second item dipotong',
      one: 'item kedua dipotong',
    );
    return 'Melebihi $_temp0; $_temp1 terakhir';
  }

  @override
  String get viewUiExpectedString => 'Diharapkan string';

  @override
  String viewUiTextLimit(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first karakter',
      one: 'karakter kedua',
    );
    return '$_temp0, melebihi batas $second';
  }

  @override
  String get viewUiTextTruncated => 'Dipotong: teks terlalu panjang';

  @override
  String get viewUiExpectedFinite => 'Diharapkan angka hingga';

  @override
  String get viewUiYes => 'Ya';

  @override
  String get viewUiNo => 'Tidak';

  @override
  String get viewUiExpectedStringNumber => 'Diharapkan string atau angka';

  @override
  String viewUiUnknownTone(String value) {
    return 'Nada tidak dikenal $value, diabaikan; tersedia: good, warn, bad';
  }

  @override
  String viewUiUnknownChart(String value) {
    return 'Diagram tidak dikenal $value, digambar sebagai batang; tersedia: bar, hbar, line, donut';
  }

  @override
  String get viewUiExpectedCategories =>
      'Diharapkan larik label yang tidak kosong';

  @override
  String viewUiCategoryLimit(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first kategori',
      one: 'kategori kedua',
    );
    return '$_temp0, melebihi batas $second';
  }

  @override
  String viewUiFirstPoints(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit titik',
      one: '1 titik',
    );
    return 'Hanya menampilkan $_temp0 pertama';
  }

  @override
  String viewUiExpectedSeries(String shape) {
    return 'Diharapkan larik objek $shape yang tidak kosong';
  }

  @override
  String get viewUiSkippedSeries => 'Diharapkan larik angka; seri dilewati';

  @override
  String viewUiValuesCategories(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first nilai',
      one: 'nilai kedua',
    );
    String _temp1 = intl.Intl.pluralLogic(
      second,
      locale: localeName,
      other: '$second kategori',
      one: 'kategori kedua',
    );
    return '$_temp0 untuk $_temp1; nilai lebih dibuang, nilai kurang dibiarkan kosong';
  }

  @override
  String viewUiNonFiniteValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nilai tak terbatas',
      one: '1 nilai tak terbatas',
    );
    return '$_temp0 dibiarkan kosong';
  }

  @override
  String get viewUiNoSeries => 'Tidak ada seri untuk digambar';

  @override
  String viewUiDonutSeries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seri lain diabaikan',
      one: '1 seri lain diabaikan',
    );
    return 'Diagram donat memakai satu seri; $_temp0';
  }

  @override
  String get viewUiFirstSeries => 'Hanya seri pertama yang digambar';

  @override
  String viewUiSeriesLimit(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first seri',
      one: 'seri kedua',
    );
    return '$_temp0, melebihi batas $second';
  }

  @override
  String viewUiFirstSeriesCount(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit seri',
      one: '1 seri',
    );
    return 'Hanya menampilkan $_temp0 pertama';
  }

  @override
  String get viewUiNoFiniteValues => 'Tidak ada nilai berupa angka';

  @override
  String viewUiTruncated(String value) {
    return 'Dipotong: $value';
  }

  @override
  String viewUiExpectedCompare(int limit, String shape) {
    return 'Diharapkan larik 2 sampai $limit objek $shape';
  }

  @override
  String viewUiItemLimit(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first item',
      one: 'item kedua',
    );
    return '$_temp0, melebihi batas $second';
  }

  @override
  String viewUiFirstItems(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit item',
      one: '1 item',
    );
    return 'Hanya menampilkan $_temp0 pertama';
  }

  @override
  String viewUiSkippedCompare(String shape) {
    return 'Diharapkan $shape; item dilewati';
  }

  @override
  String get viewUiSkippedItemLabel =>
      'Diharapkan string tidak kosong; item dilewati';

  @override
  String viewUiRowLimit(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first baris',
      one: 'baris kedua',
    );
    return '$_temp0, melebihi batas $second';
  }

  @override
  String get viewUiSkippedRow => 'Diharapkan [name, value]; baris dilewati';

  @override
  String get viewUiNoItems => 'Tidak ada item untuk digambar';

  @override
  String viewUiFirstRows(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit baris',
      one: '1 baris',
    );
    return 'Hanya menampilkan $_temp0 pertama per item';
  }

  @override
  String viewUiExpectedSteps(String shape) {
    return 'Diharapkan larik objek $shape yang tidak kosong';
  }

  @override
  String viewUiStepLimit(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first langkah',
      one: 'langkah kedua',
    );
    return '$_temp0, melebihi batas $second';
  }

  @override
  String viewUiFirstSteps(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit langkah',
      one: '1 langkah',
    );
    return 'Dipotong: hanya menampilkan $_temp0 pertama';
  }

  @override
  String viewUiSkippedStep(String shape) {
    return 'Diharapkan $shape; langkah dilewati';
  }

  @override
  String viewUiUnknownStatus(String value) {
    return 'Status tidak dikenal $value, digambar sebagai todo; tersedia: done, current, todo, failed';
  }

  @override
  String get viewUiNoSteps => 'Tidak ada langkah untuk digambar';

  @override
  String viewUiUnknownCalloutTone(String value) {
    return 'Nada tidak dikenal $value, digambar sebagai info; tersedia: info, good, warn, bad';
  }

  @override
  String viewUiExpectedOptions(int limit, String shape) {
    return 'Diharapkan larik 1 sampai $limit opsi $shape';
  }

  @override
  String viewUiOptionLimit(int first, int second) {
    String _temp0 = intl.Intl.pluralLogic(
      first,
      locale: localeName,
      other: '$first opsi',
      one: 'opsi kedua',
    );
    return '$_temp0, melebihi batas $second';
  }

  @override
  String viewUiFirstOptions(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit opsi',
      one: '1 opsi',
    );
    return 'Dipotong: hanya menampilkan $_temp0 pertama';
  }

  @override
  String viewUiDuplicateLabel(String value) {
    return 'Label ganda $value; dilewati';
  }

  @override
  String get viewUiNoOptions => 'Tidak ada opsi yang bisa dipakai';

  @override
  String viewUiSummaryBody(String value) {
    return '[Tampilan] $value';
  }

  @override
  String viewUiSummaryTitleBody(String first, String second) {
    return '[Tampilan] $first: $second';
  }

  @override
  String get viewUiSummaryInvalid =>
      '[Tampilan] (kesalahan format, tidak dapat ditampilkan)';

  @override
  String viewUiSummaryText(String value) {
    return 'Teks: $value';
  }

  @override
  String viewUiSummaryChart(String summary) {
    return 'Diagram: $summary';
  }

  @override
  String viewUiSummaryCompare(String value) {
    return 'Bandingkan: $value';
  }

  @override
  String viewUiSummarySteps(String value) {
    return 'Langkah: $value';
  }

  @override
  String viewUiSummaryCallout(String value) {
    return 'Catatan: $value';
  }

  @override
  String viewUiSummaryOptions(String value) {
    return 'Opsi: $value';
  }

  @override
  String viewUiSummaryConfirm(String first, String second) {
    return 'Konfirmasi: $first/$second';
  }

  @override
  String viewUiReplyChoice(String value) {
    return 'Pilih: $value';
  }

  @override
  String viewUiReplyConfirm(String value) {
    return 'Konfirmasi: $value';
  }

  @override
  String viewUiReplyCancel(String value) {
    return 'Batal: $value';
  }

  @override
  String viewUiReplyOther(String value) {
    return 'Lainnya: $value';
  }

  @override
  String get viewUiFreeTextHint => 'Lainnya (ketik sendiri)';

  @override
  String viewUiChosenOther(String value) {
    return 'Menulis: $value';
  }

  @override
  String viewUiChosen(String value) {
    return 'Terpilih: $value';
  }

  @override
  String get viewUiConfirmed => 'Dikonfirmasi';

  @override
  String viewUiConfirmedValue(String value) {
    return 'Dikonfirmasi: $value';
  }

  @override
  String viewUiCancelledValue(String value) {
    return 'Dibatalkan: $value';
  }

  @override
  String get viewUiReplied => 'Dibalas';

  @override
  String get viewUiGenerating => 'Membuat tampilan';

  @override
  String get viewUiReplyAfterEnd => 'Pilih setelah balasan selesai';

  @override
  String get viewUiExpired => 'Kedaluwarsa';

  @override
  String get viewUiNotStarted => 'Belum dimulai';

  @override
  String get viewUiMultiple => 'Pilih beberapa';

  @override
  String get viewSuggestWorkspace => 'Jelajahi ruang kerja';

  @override
  String get viewSuggestWorkspacePrompt =>
      'Periksa file dan proyek apa saja yang ada di ruang kerja, lalu beri saya ringkasan singkat.';

  @override
  String get viewSuggestWordCount => 'Tulis skrip';

  @override
  String get viewSuggestWordCountPrompt =>
      'Tulis skrip Python yang mencari 20 kata paling sering dalam file teks, lalu jalankan dan tunjukkan hasilnya.';

  @override
  String get viewSuggestNode => 'Proyek baru';

  @override
  String get viewSuggestNodePrompt =>
      'Buat proyek Node.js di ruang kerja dengan TypeScript dan unit test minimal.';

  @override
  String get viewSuggestGit => 'Jelaskan Git';

  @override
  String get viewSuggestGitPrompt =>
      'Pakai contoh konkret untuk menjelaskan perbedaan git rebase dan git merge, serta kapan memakai masing-masing.';

  @override
  String get viewSuggestWorkspaceHint => 'Daftar file dan proyek';

  @override
  String get viewSuggestWordCountHint => 'Hitung kata, lalu jalankan';

  @override
  String get viewSuggestNodeHint => 'Node.js dengan tes';

  @override
  String get viewSuggestGitHint => 'Rebase atau merge?';

  @override
  String get viewTipNext => 'Tips berikutnya';

  @override
  String viewTipLabel(String value) {
    return 'Tips: $value';
  }

  @override
  String get viewTipSteer =>
      'Saat bekerja, tahan Send untuk mengarahkan, mengantre, atau menyela';

  @override
  String get viewTipMidRun =>
      'Anda bisa mengirim pesan saat proses berjalan — dibaca pada langkah berikutnya';

  @override
  String get viewTipSlash =>
      'Ketik / untuk perintah: ringkas konteks, ganti model, dan lain-lain';

  @override
  String get viewTipMention =>
      'Ketik @ untuk merujuk file ruang kerja atau obrolan lain';

  @override
  String get viewTipReplyMenu =>
      'Tahan balasan untuk menyalin, mengutip, atau membuat ulang';

  @override
  String get viewTipEditResend =>
      'Tahan pesan Anda sendiri untuk mengubah dan mengirim ulang — yang asli tetap ada';

  @override
  String get viewTipQuote =>
      'Pilih bagian balasan lalu ketuk Kutip untuk bertanya hanya tentang bagian itu';

  @override
  String get viewTipTitleDetails =>
      'Ketuk judul obrolan untuk melihat perubahan, file, dan terminal';

  @override
  String get viewTipContextRing =>
      'Lingkaran di dekat Send menunjukkan pemakaian konteks — ketuk untuk detail';

  @override
  String get viewTipDrawerMenu =>
      'Tahan obrolan di bilah samping untuk menyematkan, mengubah nama, atau mengarsipkan';

  @override
  String get viewTipSearch =>
      'Di host yang mendukung, pencarian obrolan mencocokkan isi pesan, bukan hanya judul';

  @override
  String get viewTipSettingsSearch =>
      'Tahan Pengaturan di bilah samping untuk mencari pengaturan';

  @override
  String get viewTipQuickPanel =>
      'Geser obrolan ke kiri untuk membuka panel cepat';

  @override
  String get viewTipFolderNewChat =>
      'Tahan folder di bilah samping untuk memulai obrolan di dalamnya';

  @override
  String get viewTipSwitchHost =>
      'Ketuk nama host di bawah bilah samping untuk beralih ke DSH di komputer Anda';

  @override
  String get viewTipPasteImage =>
      'Tangkap layar dan stiker dari keyboard bisa langsung masuk ke kolom input';

  @override
  String get viewTipLauncher =>
      'Tahan ikon aplikasi untuk bertanya lewat suara atau memulai obrolan baru';

  @override
  String get viewTipPetBubble =>
      'Saat peliharaan mengeluarkan gelembung, ketuk untuk lompat ke obrolan yang menunggu';

  @override
  String get viewTipPetPlay =>
      'Ketuk peliharaan tiga kali untuk menggelitiknya; tahan untuk menggantinya';

  @override
  String get viewTipActivityStrip =>
      'Saat bekerja, ketuk strip status untuk melihat jejak lengkap putaran ini';

  @override
  String get viewTipImageZoom =>
      'Di penampil gambar, ketuk dua kali atau cubit untuk memperbesar; tahan untuk menyimpan';

  @override
  String get viewTipQueuedRecall =>
      'Pesan yang antre bisa ditarik kembali ke kolom input untuk diubah';

  @override
  String get viewTipKeyboard =>
      'Dengan keyboard: Ctrl+Enter mengirim, Esc dua kali menghentikan';

  @override
  String get viewTipShareIn =>
      'Bagikan teks atau gambar ke DSH Go dari aplikasi lain untuk memulai obrolan baru';

  @override
  String get viewTipShareSelect =>
      'Saat membagikan obrolan, tahan dan geser untuk memilih beberapa pesan sekaligus';

  @override
  String get viewTipChartDrag =>
      'Tarik melintasi diagram dalam balasan untuk membaca tiap titik';

  @override
  String get viewTipCopyPath =>
      'Tahan file di kartu perubahan untuk menyalin jalannya';

  @override
  String get viewTipCompanion => 'Ruang Teman ada di lembar Ganti Host';

  @override
  String get viewTipAnswerInline =>
      'Saat AI bertanya, ketik saja jawabannya di kolom input';

  @override
  String get viewTipWallpaper =>
      'Wallpaper bisa ditarik, diperbesar, diburamkan, dan diredupkan';

  @override
  String get viewTipModelHere =>
      'Pilih model, preset, dan izin di sini — hanya untuk obrolan ini';

  @override
  String get viewNewChatFolder => 'Folder';

  @override
  String get viewNewChatPresetTitle => 'Preset untuk obrolan ini';

  @override
  String get viewNewChatPermissionTitle => 'Izin untuk obrolan ini';

  @override
  String get viewNewChatDefault => 'Bawaan';

  @override
  String get viewNewChatUnavailable => 'Tidak tersedia';

  @override
  String get viewNewChatChange => 'Ubah';

  @override
  String get viewNewChatModesFailed =>
      'Gagal menetapkan preset atau izin. Pesan tidak terkirim.';

  @override
  String get viewGreetingMorning => 'Selamat pagi';

  @override
  String get viewGreetingNoon => 'Selamat siang';

  @override
  String get viewGreetingAfternoon => 'Selamat sore';

  @override
  String get viewGreetingEvening => 'Selamat malam';

  @override
  String get viewGreetingNight => 'Sudah larut';

  @override
  String get viewEmptySubtitle => 'Apa yang ingin Anda lakukan hari ini?';

  @override
  String get viewEmptyStarting => 'Menjalankan engine…';

  @override
  String get viewEmptyConnecting => 'Menghubungkan ke engine…';

  @override
  String get viewEmptyDisconnected => 'Engine tidak terhubung';

  @override
  String get viewEmptyReconnect => 'Sambungkan ulang';

  @override
  String viewEmptyWorkspace(String value) {
    return 'Di “$value”';
  }

  @override
  String get viewEmptySwitchWorkspace => 'Ganti ruang kerja';

  @override
  String get viewEmptyHostDefaultDirectory => 'Folder bawaan host';

  @override
  String get viewScheduleTitle => 'Otomatisasi';

  @override
  String get viewScheduleRefreshFailed => 'Gagal memuat ulang';

  @override
  String get viewScheduleNone => 'Tidak ada otomatisasi aktif';

  @override
  String viewScheduleNext(String value) {
    return 'Berikutnya $value';
  }

  @override
  String get viewScheduleUntitled => 'Otomatisasi tanpa judul';

  @override
  String get viewScheduleSendFailed => 'Gagal mengirim';

  @override
  String get viewScheduleEnded => 'Selesai';

  @override
  String get viewScheduleUpcoming => 'Akan datang';

  @override
  String get viewScheduleSending => 'Mengirim…';

  @override
  String get viewScheduleRunNow => 'Jalankan sekarang';

  @override
  String get viewScheduleManage => 'Kelola';

  @override
  String viewScheduleToday(String value) {
    return 'Hari ini $value';
  }

  @override
  String viewScheduleTomorrow(String value) {
    return 'Besok $value';
  }

  @override
  String viewScheduleYesterday(String value) {
    return 'Kemarin $value';
  }

  @override
  String viewScheduleWeekday(String first, String second) {
    return '$first $second';
  }

  @override
  String get viewScheduleDue => 'Jatuh tempo sekarang';

  @override
  String viewScheduleDaysAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
      one: '1 hari',
    );
    return 'Dalam $_temp0';
  }

  @override
  String viewScheduleDaysOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
      one: '1 hari',
    );
    return '$_temp0 terlambat';
  }

  @override
  String viewScheduleSingleLabel(String title) {
    return 'Otomatisasi: $title';
  }

  @override
  String viewScheduleCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count otomatisasi',
      one: '1 otomatisasi',
    );
    return '$_temp0';
  }

  @override
  String get viewModelSelect => 'Pilih model';

  @override
  String get viewModelThinkingOff => 'Nonaktif';

  @override
  String get viewModelThinkingMinimal => 'Minimal';

  @override
  String get viewModelThinkingLow => 'Rendah';

  @override
  String get viewModelThinkingMedium => 'Sedang';

  @override
  String get viewModelThinkingHigh => 'Tinggi';

  @override
  String get viewModelThinkingMax => 'Maksimal';

  @override
  String viewModelLabel(String value) {
    return 'Model: $value';
  }

  @override
  String viewModelEffortLabel(String value) {
    return 'Upaya berpikir $value';
  }

  @override
  String get viewModelLoadFailed => 'Gagal memuat model';

  @override
  String get viewModelDisconnected => 'Engine tidak terhubung';

  @override
  String get viewModelConnectHint => 'Hubungkan untuk memilih model';

  @override
  String get viewModelEffort => 'Upaya berpikir';

  @override
  String get viewModelKeyRequired => 'Kunci API diperlukan';

  @override
  String get viewModelProvidersHint =>
      'Mendukung DeepSeek dan penyedia model lain';

  @override
  String get viewModelEnterKey => 'Masukkan kunci API';

  @override
  String get viewModelAddProvider => 'Tambah penyedia';

  @override
  String get viewModelNone => 'Tidak ada model tersedia';

  @override
  String get viewModelKeyHint =>
      'Kunci mungkin tidak aktif atau sudah kedaluwarsa';

  @override
  String get viewModelManageProviders => 'Kelola penyedia';

  @override
  String get viewContinuePrompt =>
      'Lanjutkan obrolan yang dilampirkan di sini:';

  @override
  String viewContinueRange(int first, int second, int third) {
    String _temp0 = intl.Intl.pluralLogic(
      third,
      locale: localeName,
      other: '$third putaran',
      one: '1 putaran',
    );
    return 'Putaran $first–$second dari $_temp0';
  }

  @override
  String viewContinueHeader(String value) {
    return '> Obrolan DSH Go yang dibagikan · $value\n';
  }

  @override
  String get viewContinueUser => '\n## Pengguna\n\n';

  @override
  String viewImageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gambar',
      one: '1 gambar',
    );
    return '$_temp0';
  }

  @override
  String viewContinueAttachments(String value) {
    return '\n(Lampiran: $value)\n';
  }

  @override
  String get viewContinueAssistant => '\n## Asisten\n\n';

  @override
  String get viewContinueInterrupted => '\n(Balasan terhenti)\n';

  @override
  String get viewContinueFailed => '(Gagal)';

  @override
  String get viewContinueDeclined => '(Ditolak)';

  @override
  String get viewContinueCancelled => '(Dibatalkan)';

  @override
  String get viewLinkWeek => '7 hari';

  @override
  String get viewLinkMonth => '30 hari';

  @override
  String get viewLinkForever => 'Selamanya';

  @override
  String get viewShareChat => 'Obrolan';

  @override
  String get viewShareNoPermission =>
      'Tidak ada izin penyimpanan. Gagal menyimpan.';

  @override
  String get viewShareOpenFailed => 'Gagal membuka panel berbagi';

  @override
  String get viewShareLinkFailed => 'Gagal membuat tautan. Coba lagi nanti.';

  @override
  String viewShareLinkText(String first, String second) {
    return '“$first” · Obrolan DSH Go\n$second';
  }

  @override
  String get viewShareEmpty => 'Obrolan ini belum memiliki isi';

  @override
  String viewShareMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan',
      one: '1 pesan',
    );
    return '$_temp0';
  }

  @override
  String viewShareToolCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count panggilan alat',
      one: '1 panggilan alat',
    );
    return '$_temp0';
  }

  @override
  String get viewShareFileHint => 'Putar ulang dan lanjutkan di DSH Go';

  @override
  String get viewShareWebHint => 'Terbuka di browser mana pun, bahkan luring';

  @override
  String get viewShareMarkdownHint => 'Teks biasa, bisa dibaca di mana saja';

  @override
  String get viewShareLinkHint =>
      'Terenkripsi ujung ke ujung. Server tidak dapat melihat isi Anda.';

  @override
  String get viewSharePreview => 'Pratinjau';

  @override
  String get viewShareWhole => 'Seluruh obrolan';

  @override
  String get viewShareScopeReply => 'Balasan ini';

  @override
  String get viewShareScopePicked => 'Terpilih';

  @override
  String get viewShareThinking => 'Proses berpikir';

  @override
  String get viewShareIncludeTools => 'Panggilan alat';

  @override
  String get viewShareChatFile => 'File obrolan';

  @override
  String get viewShareWebPage => 'Halaman web';

  @override
  String get viewShareLink => 'Tautan';

  @override
  String get viewShareAsImage => 'Gambar';

  @override
  String get viewShareAsFile => 'File';

  @override
  String get viewShareAsText => 'Teks';

  @override
  String get viewShareRedacted => 'Rahasia disembunyikan';

  @override
  String get viewShareAdjust => 'Ubah';

  @override
  String viewShareTooLarge(int value) {
    return 'Lebih dari $value MB. Pilih lebih sedikit pesan.';
  }

  @override
  String get viewShareCreateLink => 'Buat tautan';

  @override
  String get viewShareStop => 'Hentikan berbagi';

  @override
  String get viewShareStopTitle => 'Hentikan berbagi?';

  @override
  String get viewShareStopped => 'Berbagi dihentikan';

  @override
  String get viewQrCode => 'Kode QR';

  @override
  String viewShareTurn(int value) {
    return 'Putaran $value';
  }

  @override
  String get viewReplayContinue => 'Lanjutkan obrolan';

  @override
  String viewReplayTurns(int first, int second) {
    return 'Putaran $first–$second';
  }

  @override
  String viewReplaySeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dtk',
      one: '1 dtk',
    );
    return '$_temp0';
  }

  @override
  String viewReplayMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
      one: '1 mnt',
    );
    return '$_temp0';
  }

  @override
  String get viewReplayFull => 'Obrolan lengkap';

  @override
  String get viewReplayPause => 'Jeda';

  @override
  String get viewReplayRestart => 'Putar ulang';

  @override
  String get viewReplayPlay => 'Putar';

  @override
  String viewReplaySpeed(int value) {
    return 'Kecepatan $value×';
  }

  @override
  String get viewTemplatePaper => 'Kertas';

  @override
  String get viewTemplateGlass => 'Kaca';

  @override
  String get viewTemplateCard => 'Kartu';

  @override
  String get viewShareProjectQr => 'Kode QR proyek';

  @override
  String get viewShareBrandLine => 'DSH di ponsel · Pindai untuk mengunduh';

  @override
  String get viewShareBrandLineNoQr => 'DSH di ponsel';

  @override
  String viewShareSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count langkah',
      one: '1 langkah',
    );
    return '$_temp0';
  }

  @override
  String get viewShareWebSearch => 'Penelusuran web';

  @override
  String get viewShareOpenPage => 'Buka halaman web';

  @override
  String get viewShareRunCommand => 'Jalankan perintah';

  @override
  String get viewShareReadFile => 'Lihat file';

  @override
  String get viewShareEditFile => 'Ubah file';

  @override
  String get viewShareSubagent => 'Subagen';

  @override
  String get viewShareSkill => 'Pakai keterampilan';

  @override
  String get viewSharePresentFiles => 'Tampilkan file';

  @override
  String get viewShareWorkflow => 'Alur kerja';

  @override
  String get viewSharePlugin => 'Panggil plugin';

  @override
  String get viewShareStars => 'Bintang';

  @override
  String viewSharePluginTitle(String value) {
    return 'Plugin DSH “$value”';
  }

  @override
  String viewShareInstallCommand(String value) {
    return 'Pasang: dsh plugin add $value';
  }

  @override
  String viewSharePhoneInstall(String value) {
    return 'Pasang di ponsel: $value';
  }

  @override
  String get viewShareImages => 'Gambar';

  @override
  String get viewSharePickMessages => 'Pilih pesan';

  @override
  String viewShareDoneCount(int count) {
    return 'Selesai ($count)';
  }

  @override
  String get viewShareImageMarker => '[Gambar]';

  @override
  String viewShareImagesMarker(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gambar',
      one: '1 gambar',
    );
    return '[$_temp0]';
  }

  @override
  String get viewShareYou => 'Anda';

  @override
  String get viewShareImageFailed => 'Gagal membuat gambar. Coba lagi.';

  @override
  String get viewShareQuestion => 'Pertanyaan';

  @override
  String get viewShareModelSteps => 'Model dan langkah';

  @override
  String get viewShareImagePreview => 'Pratinjau gambar berbagi';

  @override
  String get viewShareSaveImage => 'Simpan gambar';

  @override
  String viewScheduleHoursAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
      one: '1 h',
    );
    return 'Dalam $_temp0';
  }

  @override
  String viewScheduleHoursOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
      one: '1 h',
    );
    return '$_temp0 terlambat';
  }

  @override
  String viewScheduleMinutesAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
      one: '1 mnt',
    );
    return 'Dalam $_temp0';
  }

  @override
  String viewScheduleMinutesOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
      one: '1 mnt',
    );
    return '$_temp0 terlambat';
  }

  @override
  String viewScheduleSecondsAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dtk',
      one: '1 dtk',
    );
    return 'Dalam $_temp0';
  }

  @override
  String viewScheduleSecondsOverdue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dtk',
      one: '1 dtk',
    );
    return '$_temp0 terlambat';
  }

  @override
  String viewScheduleDate(String date, String clock) {
    return '$date $clock';
  }

  @override
  String viewScheduleYearDate(String year, String date, String clock) {
    return '$date, $year $clock';
  }

  @override
  String viewScheduleWeekdayName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'Sen',
      '2': 'Sel',
      '3': 'Rab',
      '4': 'Kam',
      '5': 'Jum',
      '6': 'Sab',
      'other': 'Min',
    });
    return '$_temp0';
  }

  @override
  String viewReplayDate(String month, int day) {
    String _temp0 = intl.Intl.selectLogic(month, {
      '1': 'Jan',
      '2': 'Feb',
      '3': 'Mar',
      '4': 'Apr',
      '5': 'Mei',
      '6': 'Jun',
      '7': 'Jul',
      '8': 'Agu',
      '9': 'Sep',
      '10': 'Okt',
      '11': 'Nov',
      '12': 'Des',
      'other': '$month',
    });
    return '$day $_temp0';
  }

  @override
  String viewReplayHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
      one: '1 h',
    );
    return '$_temp0';
  }

  @override
  String viewReplayHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours h',
      one: '1 h',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes mnt',
      one: '1 mnt',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String viewUiHundredMillion(String value) {
    return '${value}B';
  }

  @override
  String viewUiTenThousand(String value) {
    return '${value}K';
  }

  @override
  String viewUiMillion(String value) {
    return '${value}M';
  }

  @override
  String get viewListSeparator => ', ';

  @override
  String get viewAttachmentSeparator => ', ';

  @override
  String viewUiInvalidJsonOffset(String message, int offset) {
    return 'JSON tidak valid ($message, dekat karakter $offset)';
  }

  @override
  String get viewUiUnavailableChart => 'Diagram tidak dapat ditampilkan';

  @override
  String get viewUiUnavailableMetric => 'Metrik tidak dapat ditampilkan';

  @override
  String get viewUiUnavailableCompare => 'Perbandingan tidak dapat ditampilkan';

  @override
  String get viewUiUnavailableSteps => 'Langkah tidak dapat ditampilkan';

  @override
  String get viewUiUnavailableCallout => 'Catatan tidak dapat ditampilkan';

  @override
  String get viewUiUnavailableOptions => 'Opsi tidak dapat ditampilkan';

  @override
  String get viewUiUnavailableConfirm => 'Konfirmasi tidak dapat ditampilkan';

  @override
  String get viewUiUnavailableText => 'Teks tidak dapat ditampilkan';

  @override
  String get viewUiUnavailableGroup => 'Grup ini tidak dapat ditampilkan';

  @override
  String get viewUiUnavailablePart => 'Bagian ini tidak dapat ditampilkan';

  @override
  String viewScheduleSingleNextLabel(String title, String when) {
    return 'Otomatisasi: $title, berikutnya $when';
  }

  @override
  String viewScheduleCountNextLabel(int count, String when) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count otomatisasi',
      one: '1 otomatisasi',
    );
    return '$_temp0, berikutnya $when';
  }

  @override
  String get viewUiSkippedStepLabel => 'Diharapkan string; langkah dilewati';

  @override
  String viewLabeledValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String viewDescribedValue(String label, String description) {
    return '$label, $description';
  }

  @override
  String get viewSemicolonSeparator => '; ';

  @override
  String viewChartSemantics(String kind, String data) {
    return '$kind. $data';
  }

  @override
  String viewMetricSemantics(String label, String value) {
    return '$label $value';
  }

  @override
  String viewMetricCaptionSemantics(
    String label,
    String value,
    String caption,
  ) {
    return '$label $value, $caption';
  }

  @override
  String viewScheduleZone(String rule, String city, String offset) {
    return '$rule ($city · $offset)';
  }

  @override
  String viewContinueNotice(String text) {
    return '\n($text)\n';
  }

  @override
  String viewShareAltMarker(String alt) {
    return '[$alt]';
  }

  @override
  String get viewModelThinkingXhigh => 'Sangat tinggi';

  @override
  String viewUiDialectWebOnly(String kind) {
    return '$kind · Lihat di DSH Web';
  }

  @override
  String get viewUiDialectKindInteractive => 'Bagian interaktif';

  @override
  String get viewUiDialectKindChart => 'Diagram';

  @override
  String get viewUiDialectKindDiagram => 'Diagram';

  @override
  String get viewUiDialectKindImage => 'Gambar';

  @override
  String get viewUiDialectKindAudio => 'Audio';

  @override
  String get viewUiDialectKindVideo => 'Video';

  @override
  String get viewUiDialectKindScene => 'Adegan 3D';

  @override
  String get viewUiDialectKindFiles => 'Pohon file';

  @override
  String get viewUiDialectKindMap => 'Peta';

  @override
  String get viewUiDialectKindOther => 'Bagian ini';

  @override
  String get viewUiDialectInvalid => 'Blok ini tampil di DSH Web';

  @override
  String get viewUiDialectNote => 'Ditampilkan di DSH Web';

  @override
  String get viewShowSource => 'Lihat sumber';

  @override
  String get viewShowRendered => 'Lihat hasil render';

  @override
  String get viewPageClosed => 'Halaman ditutup';

  @override
  String get viewPreviewBackdrop => 'Ganti latar';

  @override
  String get viewAudioUnsupported =>
      'Tidak bisa memutar audio ini langsung di perangkat ini';

  @override
  String viewZipSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0 · $size tidak terkompresi';
  }

  @override
  String get viewZipFilter => 'Saring file';

  @override
  String get viewZipNoMatch => 'Tidak ada file yang cocok';

  @override
  String get viewZipEmpty => 'Arsip ini kosong';

  @override
  String get viewZipUnreadable => 'Tidak bisa membaca isi arsip ini';

  @override
  String get viewZipEncrypted => 'Terenkripsi';

  @override
  String get viewAudioBack => 'Mundur 15 detik';

  @override
  String get viewAudioForward => 'Maju 15 detik';

  @override
  String get viewPlaybackSpeed => 'Kecepatan pemutaran';

  @override
  String get voiceSettingsTitle => 'Suara';

  @override
  String get voiceModeAuto => 'Otomatis';

  @override
  String get voiceModeSystem => 'Sistem';

  @override
  String get voiceModeEngine => 'Model suara';

  @override
  String get voiceModeAutoHint =>
      'Memakai DeepSeek saat Anda sudah masuk atau memiliki kunci API, selain itu memakai model suara atau layanan ponsel';

  @override
  String get voiceModeSystemHint =>
      'Gunakan layanan pengenalan yang dipilih di ponsel ini';

  @override
  String get voiceModeEngineHint =>
      'Mengenali ucapan dengan model suara engine';

  @override
  String get voiceFallbackStarted => 'Beralih ke model suara. Ucapkan lagi.';

  @override
  String get voiceChooseSystem =>
      'Pilih layanan pengenalan ucapan di pengaturan sistem';

  @override
  String get voiceConfigureEngine =>
      'Unduh model suara di pengaturan suara terlebih dahulu';

  @override
  String get voiceConfigureEither =>
      'Layanan ponsel tidak tersedia. Unduh model suara di pengaturan suara.';

  @override
  String get voiceErrorNetworkTimeout =>
      'Waktu pengenalan ucapan habis. Periksa koneksi Anda.';

  @override
  String get voiceErrorNetwork =>
      'Pengenalan ucapan tidak dapat terhubung ke jaringan';

  @override
  String get voiceErrorAudio => 'Perekaman audio gagal. Periksa mikrofon.';

  @override
  String get voiceErrorServer =>
      'Layanan ucapan sistem gagal. Coba lagi nanti.';

  @override
  String get voiceErrorClient =>
      'Pengenalan sistem tidak dapat dimulai. Periksa layanan ucapan.';

  @override
  String get voiceErrorSpeechTimeout =>
      'Tidak terdeteksi ucapan. Ucapkan lagi.';

  @override
  String get voiceErrorNoMatch => 'Tidak terdengar jelas. Coba lagi.';

  @override
  String get voiceErrorBusy =>
      'Layanan ucapan sistem sedang sibuk. Coba lagi nanti.';

  @override
  String get voiceErrorPermission => 'Input suara memerlukan akses mikrofon';

  @override
  String get voiceErrorTooManyRequests =>
      'Terlalu banyak permintaan ucapan. Coba lagi nanti.';

  @override
  String get voiceErrorDisconnected => 'Layanan ucapan sistem terputus';

  @override
  String get voiceErrorLanguageUnsupported =>
      'Pengenalan sistem tidak mendukung bahasa ini';

  @override
  String get voiceErrorLanguageUnavailable =>
      'Unduh bahasa ini di layanan ucapan terlebih dahulu';

  @override
  String get voiceErrorSupportCheck =>
      'Layanan ucapan tidak dapat memeriksa dukungan pengenalan';

  @override
  String get voiceErrorDownloadEvents =>
      'Layanan ucapan tidak dapat melaporkan progres unduhan model';

  @override
  String voiceErrorUnknown(int code) {
    return 'Kesalahan layanan ucapan $code. Coba layanan pengenalan lain.';
  }

  @override
  String get voiceSettingsFailed =>
      'Gagal membaca pengaturan ucapan. Coba lagi.';

  @override
  String get voiceModeSection => 'Pengenalan';

  @override
  String get voiceModelSection => 'Model suara';

  @override
  String get voiceModelFooter =>
      'Setelah diunduh, bahasa Tionghoa, Inggris, Kanton, Jepang, dan Korea dikenali di ponsel; rekaman tetap di ponsel.';

  @override
  String get voiceModelWaiting => 'Tersedia setelah engine berjalan';

  @override
  String get voiceModelUnsupported => 'Engine ini tidak memiliki model suara';

  @override
  String get voiceModelAbsent => 'Belum diunduh';

  @override
  String get voiceModelDownloading => 'Mengunduh';

  @override
  String get voiceModelPreparing => 'Memeriksa dan memuat';

  @override
  String get voiceModelReady => 'Siap';

  @override
  String get voiceModelFailed => 'Unduhan gagal';

  @override
  String voiceModelBytes(String done, String total) {
    return '$done dari $total';
  }

  @override
  String voiceModelReadyNote(String size) {
    return 'Memakai $size; bekerja luring';
  }

  @override
  String voiceModelAbsentNote(String size) {
    return 'Sekitar $size untuk diunduh';
  }

  @override
  String get voiceModelWaitingNote => 'Unduhan dimulai setelah engine berjalan';

  @override
  String get voiceModelFailNetwork => 'Sumber unduhan tidak dapat dijangkau';

  @override
  String get voiceModelFailTimeout => 'Progres unduhan berhenti';

  @override
  String get voiceModelFailCertificate =>
      'Koneksi aman gagal; periksa tanggal ponsel';

  @override
  String get voiceModelFailServer => 'Sumber unduhan belum tersedia';

  @override
  String get voiceModelFailIntegrity => 'File tidak lolos verifikasi';

  @override
  String voiceModelFailStorage(String size) {
    return 'Penyimpanan tidak cukup; masih dibutuhkan sekitar $size';
  }

  @override
  String get voiceModelFailEngine => 'Engine tidak merespons';

  @override
  String get voiceModelFailUnknown => 'Unduhan belum selesai';

  @override
  String get voiceModelDownload => 'Unduh';

  @override
  String get voiceModelResume => 'Lanjutkan';

  @override
  String get voiceModelRedownload => 'Unduh ulang';

  @override
  String get voiceModelMeteredTitle => 'Unduh lewat data seluler?';

  @override
  String voiceModelMeteredBody(String size) {
    return 'Model suara berukuran sekitar $size dan akan memakai data seluler.';
  }

  @override
  String get voiceModelDeleteTitle => 'Hapus model suara?';

  @override
  String get voiceModelDeleteBody =>
      'Input suara akan memakai layanan ponsel. Model dapat diunduh lagi kapan saja.';

  @override
  String get voiceModelDeleteFailed =>
      'Gagal menghapus model suara. Coba lagi.';

  @override
  String get voiceModelDeleteStopping =>
      'Unduhan masih dalam penghentian. Coba hapus lagi sebentar lagi.';

  @override
  String voiceModelStartedToast(String size) {
    return 'Mengunduh model suara · sekitar $size';
  }

  @override
  String voiceModelResumedToast(String size) {
    return 'Melanjutkan unduhan model suara · sekitar $size tersisa';
  }

  @override
  String get voiceModelReadyToast => 'Input suara siap dipakai';

  @override
  String voiceModelFailedToast(String reason) {
    return 'Unduhan model suara gagal: $reason';
  }

  @override
  String voiceModelNoticeDownloading(int percent) {
    return 'Mengunduh model suara $percent%';
  }

  @override
  String get voiceModelNoticePreparing => 'Memeriksa model suara';

  @override
  String get voiceModelNoticeFailed =>
      'Unduhan model suara gagal. Buka aplikasi untuk mencoba lagi.';

  @override
  String get voiceModeDeepseek => 'DeepSeek';

  @override
  String get voiceModeDeepseekHint =>
      'Pengenal DeepSeek, dikenakan biaya ke akun yang Anda masuki atau kunci API';

  @override
  String get voiceModeCloud => 'Layanan cloud lain';

  @override
  String get voiceModeCloudHint =>
      'API transkripsi yang kompatibel dengan OpenAI, seperti Whisper atau SiliconFlow';

  @override
  String get voiceCloudSection => 'Layanan pengenalan cloud';

  @override
  String get voiceCloudFooter =>
      'Rekaman dikirim ke layanan ini. Kunci tetap di ponsel ini.';

  @override
  String get voiceCloudBaseHelper =>
      'Hingga /v1; aplikasi memanggil …/audio/transcriptions';

  @override
  String get voiceCloudModelHelper =>
      'Misalnya whisper-1 atau FunAudioLLM/SenseVoiceSmall';

  @override
  String get voiceScribeReadFailed =>
      'Tidak dapat membaca pengaturan suara. Coba lagi.';

  @override
  String get voiceScribeSavedReadFailed =>
      'Tersimpan. Muat ulang untuk melihat pengaturan terbaru.';

  @override
  String get voiceScribeSaveUnconfirmed =>
      'Tidak dapat mengonfirmasi penyimpanan. Muat ulang atau coba lagi.';

  @override
  String get voiceScribeTitle => 'Pengaturan suara';

  @override
  String get voiceScribePolishPrompt => 'Prompt perapian';

  @override
  String get voiceScribeLanguage => 'Bahasa pengenalan';

  @override
  String get voiceScribeRefresh => 'Muat ulang';

  @override
  String get voiceScribeHostChanged =>
      'Koneksi berubah. Buka kembali untuk melanjutkan.';

  @override
  String get voiceScribeUnsupported =>
      'Pengaturan suara tidak tersedia pada koneksi ini.';

  @override
  String get voiceScribePluginDefault => 'Bawaan';

  @override
  String get voiceScribeBuiltInPrompt => 'Prompt bawaan';

  @override
  String get voiceScribeProviders => 'Layanan pengenalan';

  @override
  String get voiceScribeKeySet => 'Kunci telah diatur';

  @override
  String get voiceScribeNoKey => 'Belum ada kunci';

  @override
  String get voiceScribeHotwords => 'Kata kunci';

  @override
  String voiceScribeHotwordRules(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aturan',
      one: '1 aturan',
    );
    return '$_temp0';
  }

  @override
  String get wallpaperTitle => 'Wallpaper';

  @override
  String get wallpaperDefault => 'Default';

  @override
  String get wallpaperCustom => 'Kustom';

  @override
  String get wallpaperFrame => 'Atur posisi';

  @override
  String get wallpaperBlur => 'Buram';

  @override
  String get wallpaperLighten => 'Terangkan';

  @override
  String get wallpaperDim => 'Gelapkan';

  @override
  String get wallpaperGuard => 'Jaga teks tetap terbaca';

  @override
  String get wallpaperGuardHint =>
      'Nonaktif: buram dan kecerahan mengikuti slider apa adanya, dan pada 0 gambar kembali ke aslinya';

  @override
  String get wallpaperGuardMotionHint =>
      'Saat animasi diputar, hanya warna teks yang disesuaikan; tidak ada lapisan di atas gambar';

  @override
  String get wallpaperPlay => 'Putar animasi';

  @override
  String get wallpaperPlayHint =>
      'Menampilkan bingkai pertama saat pengurangan gerak aktif';

  @override
  String get wallpaperPlayVideo => 'Putar video';

  @override
  String get wallpaperPlayVideoHint =>
      'Menampilkan bingkai pertama saat pengurangan gerak atau mode Ringan aktif';

  @override
  String get wallpaperVolume => 'Suara video';

  @override
  String get wallpaperReplaceMedia => 'Ganti gambar atau video';

  @override
  String get wallpaperReplace => 'Ganti gambar';

  @override
  String get wallpaperPreview => 'Pratinjau';

  @override
  String get wallpaperPreviewPaused => 'Pratinjau · Gerakan dijeda';

  @override
  String get wallpaperPreviewReducedMotion =>
      'Pratinjau · Bingkai pertama (gerakan dikurangi)';

  @override
  String get wallpaperPreviewLightweight =>
      'Pratinjau · Bingkai pertama (mode Ringan)';

  @override
  String get wallpaperFooter =>
      'Ditampilkan di beranda, obrolan, dan laci navigasi. Terangkan berlaku di mode terang, Gelapkan di mode gelap. PNG, JPEG, WebP, atau GIF, maksimal 15 MB.';

  @override
  String get wallpaperFooterMedia =>
      'Ditampilkan di beranda, obrolan, dan laci navigasi. Terangkan berlaku di mode terang, Gelapkan di mode gelap. Gambar (PNG, JPEG, WebP, atau GIF) maksimal 15 MB, video MP4 maksimal 30 MB; video berulang, dengan suara mati sampai kamu menyalakannya.';

  @override
  String get wallpaperChanged => 'Wallpaper diubah';

  @override
  String get wallpaperTooLarge => 'Gambar melebihi 15 MB';

  @override
  String get wallpaperOverLimit => 'File melebihi 30 MB';

  @override
  String get wallpaperUnsupported => 'Gunakan PNG, JPEG, WebP, atau GIF';

  @override
  String get wallpaperUnsupportedMedia =>
      'Gunakan PNG, JPEG, WebP, GIF, atau MP4';

  @override
  String get wallpaperUnreadable => 'Gagal membaca gambar ini';

  @override
  String get wallpaperUnavailable => 'Gagal membuka foto Anda';

  @override
  String get wallpaperBroken => 'Tidak dapat dibaca';

  @override
  String get wallpaperEditorHint => 'Tarik atau cubit';

  @override
  String get wallpaperEditorReset => 'Atur ulang';

  @override
  String get wallpaperSampleTitle => 'Akhir pekan di pantai';

  @override
  String get wallpaperSampleStatus => 'Baru saja';

  @override
  String get wallpaperSampleQuestion => 'Apakah Sabtu cocok untuk ke pantai?';

  @override
  String get wallpaperSampleAnswer =>
      'Ya. Sabtu sore cerah dengan angin sepoi-sepoi dan ombak kurang dari setengah meter, hari terbaik pekan ini.';

  @override
  String get wallpaperSampleNote =>
      'Suhu turun cepat menjelang malam, jadi bawa jaket tipis.';

  @override
  String get wallpaperSampleTool => 'Memeriksa 3 sumber cuaca';

  @override
  String get searchKwWallpaper =>
      'latar belakang,gambar latar belakang,latar belakang obrolan,latar belakang kustom,latar,buram,foto,animasi,gif,wallpaper dinamis,wallpaper video,mp4,suara wallpaper';

  @override
  String get webTitle => 'DSH Web';

  @override
  String get webSshAppOnly => 'Tautan tunnel SSH hanya terbuka di aplikasi';

  @override
  String get webRelayUnavailable =>
      'DSH Web tidak tersedia melalui DSH Remote. Buka di komputer tersebut.';

  @override
  String get webSshHost => 'Host SSH';

  @override
  String get webLocalAppOnly =>
      'Tautan ponsel ini berisi token peluncuran dan hanya terbuka di aplikasi';

  @override
  String get webEngineStatus => 'Status engine';

  @override
  String get webEngineStarting => 'Menjalankan engine';

  @override
  String get webEngineStartFailed => 'Gagal menjalankan engine';

  @override
  String get webEngineNotRunning => 'Engine tidak berjalan';

  @override
  String get webEngineProblem => 'Engine mengalami masalah';

  @override
  String get webStartingSoon => 'DSH Web akan segera siap';

  @override
  String get webStartToOpen =>
      'Jalankan engine ponsel ini untuk membuka DSH Web';

  @override
  String get webRestart => 'Mulai ulang';

  @override
  String get webStartEngine => 'Jalankan engine';

  @override
  String get webSwitchToWeb => 'Beralih ke Web';

  @override
  String get webNativeFeatures => 'Fitur native';

  @override
  String get webSwitchToNative => 'Beralih ke native';

  @override
  String get webAppSettings => 'Pengaturan aplikasi';

  @override
  String get webSwitchHost => 'Ganti host';

  @override
  String get webAttachmentTooLarge => 'Lampiran terlalu besar untuk DSH Web';

  @override
  String get webTextCopied => 'Teks disalin. Tempel di kolom input.';

  @override
  String get webAttachmentFailed => 'Gagal menambahkan lampiran ke DSH Web';

  @override
  String get webHostUnavailable => 'DSH Web tidak tersedia di host ini';

  @override
  String get webChatGone => 'Obrolan ini sudah tidak ada';

  @override
  String get webPageClosed => 'Halaman ditutup';

  @override
  String get webChatsWorkspaces => 'Obrolan dan ruang kerja';

  @override
  String get webRefresh => 'Muat ulang';

  @override
  String get webOpenInBrowser => 'Buka di browser';

  @override
  String get webBrowserUnavailable => 'Tidak dapat membuka di browser';

  @override
  String get webReopen => 'Buka kembali';

  @override
  String get webPageNotOpened => 'Gagal membuka halaman';

  @override
  String get webCheckConnection =>
      'Periksa jaringan atau status engine lalu coba lagi';

  @override
  String get webTargetSessionMissing =>
      'Obrolan ini tidak ditemukan di DSH Web. Sekarang berada di halaman beranda.';

  @override
  String get webTargetNotLoaded => 'DSH Web belum selesai dimuat';

  @override
  String get webTargetSettingsMissing =>
      'Pengaturan ini tidak ditemukan. Mungkin perlu masuk atau mengaktifkan plugin.';

  @override
  String get webTargetPluginMissing =>
      'Plugin ini tidak ditemukan. Mungkin tidak ada di profil ini.';

  @override
  String get webTargetSidebarFailed =>
      'Gagal membuka bilah samping. Buka obrolan ini di DSH Web lalu coba lagi.';

  @override
  String get webTargetCordisMissing =>
      'Panel Cordis tidak ditemukan. Plugin mungkin sudah dihapus.';

  @override
  String get webTargetNewChatFailed =>
      'Gagal memulai obrolan. Sekarang berada di halaman beranda DSH Web.';

  @override
  String get webTargetPageFailed =>
      'Gagal membuka halaman ini. Sekarang berada di halaman beranda DSH Web.';

  @override
  String webConnectHostFirst(String name) {
    return 'Hubungkan ke “$name” untuk membuka DSH Web';
  }

  @override
  String get workshopTitle => 'Workshop';

  @override
  String get workshopSubtitle =>
      'Tema, peliharaan, dan teman buatan orang lain. Pasang yang Anda suka';

  @override
  String get workshopEntrySubtitle =>
      'Temukan peliharaan dan teman buatan orang lain';

  @override
  String get workshopTabBrowse => 'Jelajahi';

  @override
  String get workshopTabMine => 'Unggahan saya';

  @override
  String get workshopKindAll => 'Semua';

  @override
  String get workshopKindPet => 'Peliharaan piksel';

  @override
  String get workshopKindCompanion => 'Teman';

  @override
  String get workshopSearchHint => 'Cari berdasarkan nama atau pembuat';

  @override
  String get workshopGet => 'Dapatkan';

  @override
  String get workshopRefresh => 'Muat ulang';

  @override
  String workshopByAuthor(String author) {
    return 'Oleh $author';
  }

  @override
  String get workshopEmptyTitle => 'Belum ada apa pun di sini';

  @override
  String get workshopEmptyMessage =>
      'Belum ada yang mengunggah. Jika Anda membuat peliharaan atau teman, milik Anda bisa jadi yang pertama.';

  @override
  String get workshopNoMatchTitle => 'Tidak ada hasil';

  @override
  String get workshopNoMatchMessage => 'Coba nama atau pembuat lain.';

  @override
  String get workshopUnavailableTitle => 'Workshop belum bisa dibuka sekarang';

  @override
  String get workshopNotOpenTitle => 'Workshop belum dibuka';

  @override
  String get workshopNotOpenMessage =>
      'Versi ini belum terhubung ke layanan Workshop.';

  @override
  String workshopShowingOlder(String when) {
    return 'Gagal memuat ulang. Menampilkan data yang diambil $when.';
  }

  @override
  String get workshopLocalUnknown =>
      'Gagal membaca apa yang terpasang di ponsel ini, jadi tanda Terpasang mungkin salah.';

  @override
  String get workshopStatVersion => 'Versi';

  @override
  String get workshopStatSize => 'Ukuran';

  @override
  String get workshopStatLicense => 'Lisensi';

  @override
  String get workshopAbout => 'Tentang';

  @override
  String get workshopNoDescription => 'Pembuat tidak menulis deskripsi.';

  @override
  String get workshopSource => 'Sumber';

  @override
  String workshopMinApp(String version) {
    return 'Memerlukan DSH Go $version atau lebih baru.';
  }

  @override
  String workshopInstalledVersion(String version) {
    return 'Terpasang $version';
  }

  @override
  String workshopUpdateTo(String version) {
    return 'Perbarui ke $version';
  }

  @override
  String get workshopInstalledWithdrawn =>
      'Versi yang Anda pasang sudah ditarik. Versi itu tetap berfungsi; perbarui jika ada versi lebih baru, atau pertimbangkan menghapusnya.';

  @override
  String get workshopPhasePreparing => 'Menyiapkan…';

  @override
  String get workshopPhaseDownloading => 'Mengunduh';

  @override
  String get workshopPhaseVerifying => 'Memverifikasi…';

  @override
  String get workshopPhaseCancelling => 'Membatalkan…';

  @override
  String workshopProgressBytes(String received, String total) {
    return '$received / $total';
  }

  @override
  String get workshopInstallDone => 'Terpasang';

  @override
  String get workshopInstallDonePet =>
      'Terpasang. Pilih di halaman Peliharaan.';

  @override
  String get workshopInstallDoneCompanion =>
      'Terpasang. Teman itu ada di Ruang Teman.';

  @override
  String get workshopInstallDoneRefreshIssue =>
      'Terpasang, tetapi daftar gagal dimuat ulang. Buka halaman ini lagi untuk melihatnya.';

  @override
  String get workshopInstallCancelled =>
      'Dibatalkan. Tidak ada yang berubah di ponsel ini.';

  @override
  String get workshopInstallBusy =>
      'Pemasangan atau penghapusan lain masih berjalan. Coba lagi setelah selesai.';

  @override
  String get workshopReplaceTitle => 'Ganti yang ada di ponsel ini?';

  @override
  String workshopReplaceMessage(String title) {
    return 'Ponsel ini sudah memiliki sesuatu dengan nama yang sama yang bukan dari entri Workshop ini. Melanjutkan akan menggantinya dengan \"$title\", dan yang lama tidak bisa dikembalikan.';
  }

  @override
  String get workshopReplaceConfirm => 'Ganti';

  @override
  String get workshopReport => 'Laporkan';

  @override
  String get workshopErrorNetwork => 'Tidak ada koneksi. Coba lagi nanti.';

  @override
  String get workshopErrorTimeout =>
      'Tidak ada respons tepat waktu. Coba lagi nanti.';

  @override
  String get workshopErrorServer =>
      'Layanan Workshop sedang bermasalah. Coba lagi nanti.';

  @override
  String get workshopErrorRateLimited =>
      'Terlalu banyak permintaan. Coba lagi nanti.';

  @override
  String get workshopErrorBadData =>
      'Workshop mengirim sesuatu yang tidak terduga, jadi tidak dipakai. Coba lagi nanti.';

  @override
  String get workshopErrorCatalogChanged =>
      'Item ini baru saja berubah. Muat ulang lalu lihat lagi.';

  @override
  String get workshopErrorNotFound =>
      'Item ini tidak ditemukan. Mungkin sudah dihapus.';

  @override
  String get workshopErrorWithdrawn =>
      'Versi ini sudah ditarik dan tidak bisa dipasang.';

  @override
  String get workshopErrorMinApp =>
      'Aplikasi ini terlalu lama. Perbarui untuk memasangnya.';

  @override
  String get workshopErrorUnsupported =>
      'Versi aplikasi ini tidak mengenali jenis item ini.';

  @override
  String get workshopErrorCompanionOff =>
      'Item teman untuk sementara dimatikan.';

  @override
  String get workshopErrorUploadOff =>
      'Workshop belum menerima unggahan sekarang.';

  @override
  String get workshopErrorNoSpace =>
      'Penyimpanan ponsel tidak cukup. Bebaskan ruang lalu coba lagi.';

  @override
  String get workshopErrorStorage =>
      'Gagal membaca atau menulis file di ponsel ini.';

  @override
  String get workshopErrorIntegrity =>
      'Hasil unduhan tidak cocok dengan data yang terdaftar, jadi dibuang. Coba lagi.';

  @override
  String get workshopErrorDowngrade =>
      'Versi di ponsel ini lebih baru dan tidak akan diganti dengan versi lebih lama.';

  @override
  String get workshopErrorRuntimeMissing =>
      'Undang satu karakter di Ruang Teman terlebih dahulu. Setelah itu teman lain bisa dipasang.';

  @override
  String get workshopErrorReadersBusy =>
      'Teman sedang dipakai. Keluar dari Ruang Teman atau tutup jendela mengambang, lalu coba lagi.';

  @override
  String get workshopErrorInstallRecord =>
      'Catatan pemasangan di ponsel ini tidak cocok, jadi tidak ada yang diubah.';

  @override
  String get workshopErrorOtherOrigin => 'Ini dipasang dari Workshop lain.';

  @override
  String get workshopErrorSignIn => 'Masuk dengan GitHub terlebih dahulu.';

  @override
  String get workshopErrorConsent =>
      'Setujui agar Workshop memeriksa proses masuk Anda terlebih dahulu.';

  @override
  String get workshopErrorAccountMismatch =>
      'Akun yang Anda pakai bukan jenis yang dipakai Workshop ini. Masuk lagi.';

  @override
  String get workshopErrorAccountDown =>
      'GitHub belum bisa mengonfirmasi identitas Anda sekarang. Coba lagi nanti.';

  @override
  String get workshopErrorPreferences =>
      'Gagal menyimpan catatan di ponsel ini, jadi langkah ini tidak dilanjutkan.';

  @override
  String get workshopErrorBusy =>
      'Langkah sebelumnya masih berjalan. Tunggu sebentar.';

  @override
  String get workshopErrorCancelled => 'Dibatalkan.';

  @override
  String get workshopErrorUnknownResult =>
      'Tidak jelas apakah tindakan itu berhasil. Muat ulang dan periksa sebelum mencoba lagi.';

  @override
  String get workshopErrorGeneric => 'Tindakan itu gagal. Coba lagi nanti.';

  @override
  String workshopErrorWithCode(String code) {
    return 'Tindakan itu gagal. Coba lagi nanti. ($code)';
  }

  @override
  String workshopErrorPackage(String code) {
    return 'Satu file dalam paket ini tidak memenuhi syarat, jadi tidak bisa diunggah ($code).';
  }

  @override
  String get workshopDisclosureTitle =>
      'Izinkan Workshop mengonfirmasi identitas GitHub Anda';

  @override
  String get workshopDisclosureLead =>
      'Untuk mengirim, mengelola kiriman, atau melaporkan sesuatu, Workshop perlu tahu siapa Anda. Untuk itu, kredensial masuk GitHub Anda dikirim ke layanan Workshop di bawah, yang bertanya ke GitHub akun mana pemiliknya.';

  @override
  String get workshopDisclosureWorker => 'Workshop yang menerima kredensial';

  @override
  String get workshopDisclosureAccount =>
      'Layanan akun yang mengonfirmasi identitas Anda';

  @override
  String get workshopDisclosureUse =>
      'Kredensial dikirim saat Anda mengirim, melihat, atau menarik kiriman, atau melaporkan sesuatu. Workshop hanya memakainya untuk mengonfirmasi identitas Anda dengan GitHub dan tidak menyimpannya.';

  @override
  String get workshopDisclosureKept =>
      'Kredensial tetap di ponsel ini, yang juga mengingat bahwa Anda menyetujui dua alamat ini. Jika salah satu berubah, Anda akan diminta lagi.';

  @override
  String get workshopDisclosureStale =>
      'Alamat baru saja berubah. Konfirmasi alamat yang tampil sekarang.';

  @override
  String get workshopDisclosureAccept => 'Setuju dan lanjutkan';

  @override
  String get workshopDisclosureDecline => 'Nanti saja';

  @override
  String get workshopDisclosureUnsaved =>
      'Persetujuan Anda berlaku untuk sekarang, tetapi gagal disimpan di ponsel ini. Anda mungkin diminta lagi.';

  @override
  String get workshopSignInTitle => 'Masuk dengan GitHub';

  @override
  String get workshopSignInLead =>
      'Workshop mengenali pembuat dari akun GitHub. Proses masuk ini hanya dapat membaca profil publik Anda (nama pengguna dan nomor akun), bukan repositori.';

  @override
  String get workshopSignInPreparing => 'Mendapatkan kode dari GitHub…';

  @override
  String get workshopSignInSteps =>
      'Masukkan kode ini di halaman verifikasi GitHub dan berikan izin, lalu kembali ke sini.';

  @override
  String get workshopSignInOpen => 'Salin dan buka GitHub';

  @override
  String get workshopSignInCopied => 'Kode disalin';

  @override
  String get workshopSignInWaiting =>
      'Menunggu Anda memberikan izin di GitHub…';

  @override
  String get workshopSignInExpired => 'Kode sudah kedaluwarsa.';

  @override
  String get workshopSignInDenied => 'Anda membatalkan izin di GitHub.';

  @override
  String get workshopSignInNetwork =>
      'GitHub tidak dapat dijangkau. Periksa koneksi lalu coba lagi.';

  @override
  String get workshopSignInUnconfigured =>
      'Workshop ini belum menyiapkan masuk dengan GitHub.';

  @override
  String get workshopSignInAgain => 'Dapatkan kode baru';

  @override
  String workshopAccountLine(String login) {
    return 'Akun GitHub $login';
  }

  @override
  String get workshopAccountSignOut => 'Keluar';

  @override
  String get workshopAccountSignedOut =>
      'Sudah keluar. Untuk mencabut izin sepenuhnya, cabut di bagian Applications di pengaturan GitHub Anda.';

  @override
  String get workshopAccountSignOutFailed => 'Gagal keluar. Coba lagi nanti.';

  @override
  String get workshopInstalledEmptyTitle => 'Belum ada apa pun dari Workshop';

  @override
  String get workshopInstalledEmptyMessage =>
      'Peliharaan dan pendamping yang didapat di Jelajahi muncul di sini.';

  @override
  String get workshopInstalledEmptyAction => 'Jelajahi';

  @override
  String get workshopInstalledLoadFailedTitle =>
      'Tidak dapat membaca yang terpasang';

  @override
  String get workshopInstalledLoadStale =>
      'Tidak dapat membaca ponsel ini lagi. Menampilkan hasil terakhir.';

  @override
  String get workshopInstalledCatalogStale =>
      'Info pembaruan dan penarikan mungkin sudah usang.';

  @override
  String get workshopInstalledCatalogUnknown =>
      'Info pembaruan dan penarikan tidak tersedia sekarang.';

  @override
  String get workshopInstalledStatusUpdate => 'Pembaruan tersedia';

  @override
  String get workshopInstalledStatusWithdrawn => 'Versi ini ditarik';

  @override
  String get workshopInstalledStatusOtherOrigin => 'Dari Workshop lain';

  @override
  String get workshopInstalledStatusNotListed =>
      'Tidak ada di Workshop saat ini';

  @override
  String get workshopInstalledStatusCompanionOff =>
      'Item pendamping dinonaktifkan untuk sementara';

  @override
  String get workshopInstalledStatusRewritten =>
      'Berbeda dari versi yang sama di Workshop';

  @override
  String get workshopInstalledStatusRemoving => 'Menghapus instalan…';

  @override
  String get workshopInstalledStatusRemoveFailed =>
      'Tidak dapat menghapus instalan';

  @override
  String get workshopInstalledStatusRemoved => 'Instalan dihapus';

  @override
  String get workshopInstalledIssueBroken => 'Paket ini rusak';

  @override
  String get workshopInstalledIssueUnreadable => 'Paket ini tidak dapat dibaca';

  @override
  String get workshopInstalledIssueRecord => 'Catatan instalasi tidak cocok';

  @override
  String get workshopInstalledIssueOther => 'Ada masalah dengan item ini';

  @override
  String get workshopInstalledNoteBroken =>
      'Paket ini rusak dan mungkin tidak berfungsi.';

  @override
  String get workshopInstalledNoteUnreadable =>
      'Tidak dapat membaca file paket ini.';

  @override
  String get workshopInstalledNoteRecord => 'Catatan instalasinya tidak cocok.';

  @override
  String get workshopInstalledNoteOther =>
      'Ada masalah dengan item ini, dan tidak ada info lebih lanjut yang dapat dibaca.';

  @override
  String get workshopInstalledNoteUntrusted =>
      'Catatan instalasinya tidak dapat dipercaya, jadi tidak dapat dihapus instalasinya dari sini.';

  @override
  String get workshopInstalledNoteOtherOrigin =>
      'Ini berasal dari Workshop lain, jadi pembaruannya tidak dapat diperiksa di sini.';

  @override
  String get workshopInstalledNoteNotListed =>
      'Workshop tidak mencantumkannya saat ini. Salinan di ponsel ini tidak terpengaruh.';

  @override
  String get workshopInstalledNoteRewritten =>
      'Versi yang sama di Workshop memiliki isi yang berbeda. Salinan di ponsel ini tidak diubah.';

  @override
  String get workshopInstalledNoteMinApp =>
      'Versi yang ada di Workshop sekarang memerlukan aplikasi yang lebih baru.';

  @override
  String get workshopInstalledNoteUnavailable =>
      'Versi yang ada di Workshop sekarang tidak dapat dipasang saat ini.';

  @override
  String get workshopInstalledNoteGone =>
      'Item ini sudah tidak ada di ponsel ini.';

  @override
  String get workshopInstalledNoteUnread =>
      'Catatan instalasi di ponsel ini tidak dapat dibaca sekarang. Ini adalah status yang terlihat tadi.';

  @override
  String workshopInstalledRemoveFailed(String reason) {
    return 'Tidak dapat menghapus instalan. $reason';
  }

  @override
  String get workshopInstalledFactKind => 'Jenis';

  @override
  String get workshopInstalledFactId => 'ID item';

  @override
  String get workshopInstalledFactOrigin => 'Dari';

  @override
  String get workshopInstalledFactLocalId => 'ID lokal';

  @override
  String workshopInstalledRemoveTitle(String title) {
    return 'Hapus instalan \"$title\"?';
  }

  @override
  String get workshopInstalledRemoveMessage =>
      'Ini menghapus salinan di ponsel ini. Untuk menggunakannya lagi, dapatkan lagi dari Workshop.';

  @override
  String get workshopInstalledRemoveNoReinstall =>
      'Workshop tidak mencantumkannya saat ini, jadi Anda mungkin tidak dapat mendapatkannya kembali.';

  @override
  String get workshopInstalledRemovedRefreshIssue =>
      'Instalan dihapus, tetapi daftar tidak dapat disegarkan. Tarik ke bawah untuk menyegarkan.';

  @override
  String get workshopInstalledRemovedLocalIssue =>
      'Instalan dihapus, tetapi beberapa tempat belum diperbarui. Buka ulang aplikasi untuk memperbaruinya.';

  @override
  String get workshopInstalledDismissFailure => 'Mengerti';

  @override
  String get workshopMinePublish => 'Kirim';

  @override
  String get workshopMinePublishHint => 'Muncul di Jelajah setelah disetujui';

  @override
  String get workshopMineSignInTitle => 'Kiriman terikat pada akun GitHub';

  @override
  String get workshopMineSignInMessage =>
      'Masuk untuk melihat apa yang sudah Anda kirim.';

  @override
  String get workshopMineConsentTitle => 'Satu langkah lagi';

  @override
  String get workshopMineConsentMessage =>
      'Workshop memeriksa identitas Anda lewat masuk GitHub. Setujui untuk melihat kiriman Anda.';

  @override
  String get workshopMineConsentAction => 'Lihat detail';

  @override
  String get workshopMineEmptyTitle => 'Belum ada kiriman';

  @override
  String get workshopMineEmptyMessage =>
      'Sudah membuat peliharaan atau pendamping? Kirim agar bisa dipakai orang lain.';

  @override
  String get workshopMineEmptyFiltered => 'Tidak ada dengan status ini';

  @override
  String get workshopMineLoadFailed => 'Gagal memuat kiriman Anda';

  @override
  String get workshopMineStale =>
      'Gagal mendapatkan data terbaru. Menampilkan yang dimuat sebelumnya.';

  @override
  String get workshopMineLoadMore => 'Muat lebih banyak';

  @override
  String get workshopMineStatusPending => 'Sedang ditinjau';

  @override
  String get workshopMineStatusApproved => 'Disetujui';

  @override
  String get workshopMineStatusRejected => 'Ditolak';

  @override
  String get workshopMineStatusWithdrawn => 'Ditarik';

  @override
  String get workshopMineStatusDraft => 'Draf';

  @override
  String get workshopMineDetailTitle => 'Kiriman';

  @override
  String get workshopMineRefreshOne => 'Segarkan yang ini';

  @override
  String get workshopMineAboutPending =>
      'Sudah dikirim dan menunggu tinjauan. Muncul di Jelajah setelah disetujui.';

  @override
  String get workshopMineAboutApproved =>
      'Disetujui. Status publik saat ini terlihat di Jelajah.';

  @override
  String get workshopMineAboutRejected => 'Tidak disetujui.';

  @override
  String get workshopMineAboutWithdrawn => 'Ditarik. Tidak dapat dibatalkan.';

  @override
  String get workshopMineAboutDraft =>
      'File belum selesai diunggah, sehingga belum ditinjau.';

  @override
  String get workshopMineReviewReason => 'Catatan peninjau';

  @override
  String get workshopMineWithdrawReason => 'Alasan penarikan';

  @override
  String get workshopMineWithdrawReasonHint =>
      'Misalnya: file salah, ingin mengubahnya dulu';

  @override
  String get workshopMineCreatedAt => 'Dikirim';

  @override
  String get workshopMineUpdatedAt => 'Terakhir diperbarui';

  @override
  String get workshopMineDetailStale =>
      'Gagal menyegarkan yang ini. Menampilkan status yang dimuat sebelumnya.';

  @override
  String get workshopMineAccountChanged => 'Akun sudah berubah';

  @override
  String get workshopMineAccountChangedMessage =>
      'Kiriman ini milik akun sebelumnya dan tidak lagi ditampilkan.';

  @override
  String get workshopMineWithdraw => 'Tarik';

  @override
  String get workshopMineWithdrawConfirmTitle => 'Tarik kiriman ini?';

  @override
  String workshopMineWithdrawConfirmMessage(String title) {
    return 'Tidak dapat dibatalkan. Jika \"$title\" sudah publik, tidak ada yang dapat mengunduh versi ini, dan nomor versi yang sama tidak dapat diterbitkan lagi.';
  }

  @override
  String get workshopMineWithdrawConfirm => 'Tarik';

  @override
  String get workshopMineWithdrawing => 'Menarik…';

  @override
  String get workshopMineWithdrawDone => 'Kiriman ditarik';

  @override
  String get workshopMineWithdrawUnknown =>
      'Tidak yakin apakah kiriman sudah ditarik. Periksa hasilnya dulu; jangan tarik lagi untuk saat ini.';

  @override
  String get workshopMineWithdrawQuery => 'Periksa hasil';

  @override
  String get workshopMineWithdrawStill =>
      'Kiriman belum ditarik. Anda dapat menariknya lagi jika tetap ingin.';

  @override
  String get workshopMineWithdrawReconciled => 'Kiriman sudah ditarik.';

  @override
  String get workshopMineReasonEmpty => 'Tulis alasan terlebih dahulu.';

  @override
  String workshopMineReasonTooLong(String max) {
    return 'Maksimal $max karakter. Terlalu panjang.';
  }

  @override
  String get workshopMineReasonBadChars =>
      'Berisi karakter yang tidak diperbolehkan. Hapus lalu coba lagi.';

  @override
  String get workshopMineReasonRejected =>
      'Alasan ini tidak diterima. Ubah lalu coba lagi.';

  @override
  String workshopReportTarget(String title, String version) {
    return '$title · $version';
  }

  @override
  String get workshopReportReason => 'Alasan';

  @override
  String get workshopReportReasonHint =>
      'Apa masalahnya, misalnya pelanggaran atau konten yang tidak pantas';

  @override
  String get workshopReportNote =>
      'Peninjau akan melihat laporan ini. Melapor tidak otomatis menurunkan item tersebut.';

  @override
  String get workshopReportSubmit => 'Kirim laporan';

  @override
  String get workshopReportSending => 'Mengirim…';

  @override
  String get workshopReportDone =>
      'Laporan diterima. Peninjau akan melihatnya.';

  @override
  String get workshopReportSignInTitle => 'Melaporkan memerlukan akun GitHub';

  @override
  String get workshopReportSignInMessage => 'Masuk untuk mengirim laporan.';

  @override
  String get workshopReportConsentMessage =>
      'Workshop memeriksa identitas Anda lewat masuk GitHub. Setujui untuk melapor.';

  @override
  String get workshopReportUnknownTitle => 'Tidak yakin laporan sampai';

  @override
  String get workshopReportUnknownMessage =>
      'Laporan terakhir bisa saja sudah atau belum diterima, dan tidak ada cara untuk memeriksanya. Mengirim lagi bisa membuat laporan ganda.';

  @override
  String workshopReportUnknownOther(String id, String version) {
    return 'Laporan itu tentang $id $version.';
  }

  @override
  String get workshopReportUnknownAgain => 'Saya mengerti, tulis lagi';

  @override
  String get workshopPublishTitle => 'Kirim';

  @override
  String get workshopPublishClosedTitle =>
      'Workshop saat ini tidak menerima kiriman';

  @override
  String get workshopPublishClosedMessage =>
      'Apa yang sudah Anda kirim tetap ada di Unggahan saya.';

  @override
  String get workshopPublishSignInTitle => 'Masuk dengan GitHub dulu';

  @override
  String get workshopPublishSignInMessage =>
      'Workshop memakai akun GitHub Anda untuk mengetahui siapa yang mengirim.';

  @override
  String get workshopPublishProfileTitle =>
      'Belum bisa membaca akun GitHub Anda';

  @override
  String get workshopPublishProfileMessage =>
      'Pengiriman perlu mengetahui akun mana yang Anda gunakan.';

  @override
  String get workshopPublishCheckFailedTitle =>
      'Gagal membaca catatan pengiriman terakhir';

  @override
  String get workshopPublishCheckLocked =>
      'Agar tidak mengirim dua kali, pengiriman baru tidak bisa dimulai sebelum catatan dibaca.';

  @override
  String get workshopPublishWaitingPrevious =>
      'Langkah sebelumnya masih berjalan.';

  @override
  String get workshopPublishChooseTitle => 'Pilih yang akan dikirim';

  @override
  String get workshopPublishCompanionCurrent => 'Pendamping Anda saat ini';

  @override
  String get workshopPublishSourcesEmptyTitle =>
      'Tidak ada yang bisa dikirim di ponsel ini';

  @override
  String get workshopPublishSourcesEmptyMessage =>
      'Kirim tema, peliharaan piksel, atau pendamping lokal, atau pilih ZIP langsung.';

  @override
  String get workshopPublishFromFile => 'Pilih file';

  @override
  String get workshopPublishFromFileHint =>
      'ZIP tema, peliharaan, atau pendamping; tidak perlu diimpor dulu';

  @override
  String get workshopPublishTitleEnHelper =>
      'Opsional; nama Tionghoa dipakai jika kosong';

  @override
  String get workshopPublishAuthorHelper =>
      'Opsional; nama pengguna GitHub Anda dipakai jika kosong';

  @override
  String get workshopPublishLicenseHelper =>
      'Opsional; Izin penulis dipakai jika tidak dipilih';

  @override
  String get workshopPublishSourcesIssue =>
      'Gagal membaca apa yang bisa dikirim dari ponsel ini.';

  @override
  String get workshopPublishThemesIssue =>
      'Gagal membaca paket tema di ponsel ini.';

  @override
  String get workshopPublishPetsIssue =>
      'Gagal membaca peliharaan piksel di ponsel ini.';

  @override
  String get workshopPublishCompanionIssue =>
      'Gagal membaca pendamping di ponsel ini.';

  @override
  String get workshopPublishNoCompanion =>
      'Belum ada pendamping di ponsel ini. Undang satu di Ruang Pendamping dulu.';

  @override
  String get workshopPublishSectionSource => 'Yang akan dikirim';

  @override
  String get workshopPublishChange => 'Ubah';

  @override
  String get workshopPublishSectionNames => 'Nama';

  @override
  String get workshopPublishTitleZh => 'Nama Tionghoa';

  @override
  String get workshopPublishTitleEn => 'Nama Inggris';

  @override
  String get workshopPublishSectionInfo => 'Detail';

  @override
  String get workshopPublishId => 'ID item';

  @override
  String get workshopPublishIdHelper =>
      'Opsional; dibuat dari nama jika kosong. Huruf kecil, angka, dan tanda hubung';

  @override
  String get workshopPublishAuthor => 'Penulis';

  @override
  String get workshopPublishLicenseAuthor => 'Izin penulis';

  @override
  String get workshopPublishSourceLink => 'Tautan sumber';

  @override
  String get workshopPublishSourceHelper =>
      'Opsional; halaman GitHub Anda dipakai jika kosong. Diawali https://';

  @override
  String get workshopPublishSectionAbout => 'Tentang (opsional)';

  @override
  String get workshopPublishTags => 'Tag';

  @override
  String get workshopPublishTagsHelper => 'Pisahkan dengan koma, maksimal 8';

  @override
  String get workshopPublishNext => 'Berikutnya';

  @override
  String get workshopPublishPreparing => 'Mengemas…';

  @override
  String get workshopPublishBadTitle => 'Masukkan nama, maksimal 120 karakter';

  @override
  String get workshopPublishBadId =>
      'Hanya huruf kecil, angka, dan tanda hubung, maksimal 40 karakter';

  @override
  String get workshopPublishBadVersion => 'Tulis versi seperti 1.0.0';

  @override
  String get workshopPublishBadAuthor =>
      'Masukkan penulis, maksimal 256 karakter';

  @override
  String get workshopPublishBadLicense => 'Pilih lisensi';

  @override
  String get workshopPublishBadSource =>
      'Masukkan tautan yang diawali https://';

  @override
  String get workshopPublishBadDescription => 'Maksimal 512 karakter';

  @override
  String get workshopPublishBadTags =>
      'Maksimal 8 tag, masing-masing 32 karakter, tanpa pengulangan';

  @override
  String get workshopPublishBadRights =>
      'Konfirmasi dulu bahwa Anda berhak membagikan ini';

  @override
  String get workshopPublishFiles => 'File dalam paket';

  @override
  String get workshopPublishEdit => 'Ubah detail';

  @override
  String get workshopPublishRights => 'Saya konfirmasi berhak membagikan ini';

  @override
  String get workshopPublishReviewNote =>
      'Workshop meninjaunya dulu. Orang lain melihatnya setelah disetujui.';

  @override
  String get workshopPublishSubmit => 'Kirim';

  @override
  String get workshopPublishPhaseWorking => 'Memproses…';

  @override
  String get workshopPublishPhaseUploading => 'Mengunggah';

  @override
  String get workshopPublishPhaseWaiting =>
      'Semua terkirim. Menunggu Workshop…';

  @override
  String get workshopPublishStay =>
      'Meninggalkan halaman ini tidak mengganggu prosesnya.';

  @override
  String get workshopPublishDoneTitle =>
      'Dikirim ke Workshop, menunggu tinjauan';

  @override
  String get workshopPublishDoneMessage => 'Pantau di Unggahan saya.';

  @override
  String get workshopPublishBackToMine => 'Kembali ke Unggahan saya';

  @override
  String get workshopPublishApprovedTitle => 'Pengiriman ini telah disetujui';

  @override
  String get workshopPublishApprovedMessage =>
      'Apakah sudah terdaftar, lihat di Jelajah.';

  @override
  String get workshopPublishRejectedTitle => 'Pengiriman ini tidak disetujui';

  @override
  String get workshopPublishWithdrawnTitle => 'Pengiriman ini telah ditarik';

  @override
  String workshopPublishReason(String reason) {
    return 'Alasan: $reason';
  }

  @override
  String get workshopPublishAgain => 'Kirim lagi';

  @override
  String get workshopPublishAgainMessage => 'Perbaiki lalu kirim lagi.';

  @override
  String get workshopPublishRecordKept =>
      'Hasil sudah dikonfirmasi, tetapi catatan di ponsel ini gagal dihapus.';

  @override
  String get workshopPublishLeftovers =>
      'File sementara yang tertinggal di ponsel ini gagal dihapus.';

  @override
  String get workshopPublishPendingTitle => 'Ada pengiriman yang belum selesai';

  @override
  String get workshopPublishPendingMessage =>
      'Pengiriman sebelumnya belum selesai. Melanjutkan mengirim konten yang sama, tanpa membuat pengiriman kedua.';

  @override
  String get workshopPublishPendingLocked =>
      'Detailnya untuk sementara terkunci: tidak bisa diubah atau ditukar dengan yang lain. Setelah masalah selesai, Anda bisa melanjutkan.';

  @override
  String get workshopPublishPendingUnsent =>
      'Yang ini belum dikirim. Setelah masalah selesai, lanjutkan atau kembali untuk mengubahnya atau memilih yang lain.';

  @override
  String get workshopPublishEditUnsent => 'Kembali dan ubah';

  @override
  String get workshopPublishUnknownTitle => 'Tidak yakin apakah sudah dikirim';

  @override
  String get workshopPublishUnknownMessage =>
      'Workshop tidak menjawab, jadi hasilnya belum diketahui. Memeriksa akan menanyakan pengiriman yang sama lagi: jika sudah sampai tidak akan diulang, jika belum selesai akan dilanjutkan.';

  @override
  String get workshopPublishContinue => 'Lanjutkan';

  @override
  String get workshopPublishCheckResult => 'Periksa hasil';

  @override
  String get workshopPublishCheckAgain => 'Periksa lagi';

  @override
  String get workshopPublishErrorInvalid => 'Beberapa detail perlu diperbaiki.';

  @override
  String get workshopPublishErrorMismatch =>
      'Paket tidak cocok dengan detail yang Anda isi. Coba lagi.';

  @override
  String get workshopPublishErrorPending =>
      'Ada pengiriman lain yang belum selesai. Selesaikan dulu.';

  @override
  String get workshopPublishErrorTooLarge =>
      'Paket lebih besar dari batas yang diterima Workshop.';

  @override
  String get workshopPublishErrorMetadata =>
      'Workshop tidak menerima detail ini. Ubah lalu coba lagi.';

  @override
  String get workshopPublishErrorNotReady => 'Belum siap. Coba sebentar lagi.';

  @override
  String get workshopPublishErrorAgain => 'Saat ini tidak bisa dikirim lagi.';

  @override
  String get workshopPublishSectionPreview => 'Pratinjau';

  @override
  String get workshopPublishPreviewSwitch => 'Tampilkan pratinjau di Workshop';

  @override
  String get workshopPublishPreviewIdle => 'Bingkai pertama animasi idle';

  @override
  String get workshopPublishSectionCover => 'Sampul (opsional)';

  @override
  String get workshopPublishCoverPick => 'Pilih sampul';

  @override
  String get workshopPublishCoverHelper =>
      'Mendukung JPEG, PNG, WebP, dan lain-lain, diubah ukurannya sebelum diunggah. Tanpa sampul, huruf pertama nama yang ditampilkan.';

  @override
  String get workshopPublishCoverGenerating =>
      'Menghasilkan sampul. Anda juga bisa memilih sendiri.';

  @override
  String get workshopPublishCoverChosen => 'Sampul pengiriman';

  @override
  String get workshopPublishCoverReplace => 'Ganti';

  @override
  String get workshopPublishCoverRemove => 'Hapus';

  @override
  String get workshopPublishCoverBadSize =>
      'Gambar ini kosong atau lebih besar dari 32 MB. Coba yang lain.';

  @override
  String get workshopPublishCoverBadPng =>
      'Gambar ini rusak atau formatnya tidak didukung. Coba yang lain.';

  @override
  String get workshopPublishCoverBadDimensions =>
      'Gambar ini terlalu banyak piksel. Perkecil lalu pilih lagi.';

  @override
  String get workshopPublishCoverUnreadable =>
      'Gagal membaca gambar ini. Coba yang lain.';

  @override
  String get workshopPublishReviewPreviewIdle => 'Bingkai idle pertama';

  @override
  String get workshopPublishReviewPreviewNone => 'Tanpa pratinjau';

  @override
  String get workshopPublishErrorPreviewPet =>
      'Bingkai peliharaan ini lebih dari 512 px, sehingga tidak bisa memiliki pratinjau. Nonaktifkan pratinjau untuk mengirim seperti biasa.';

  @override
  String get workshopPublishErrorPreviewConflict =>
      'Paket pendamping sudah memiliki preview.png, jadi sampul tidak bisa ditambahkan. Hapus sampul untuk mengirim seperti biasa.';

  @override
  String get workshopPublishErrorPreviewMissing =>
      'Pratinjau yang akan dipakai tidak ditemukan. Pilih lagi, atau kirim tanpa pratinjau.';

  @override
  String get workshopPublishErrorPreviewUnsupported =>
      'Workshop ini saat ini tidak menerima pratinjau. Kirim tanpa pratinjau seperti biasa.';

  @override
  String get workshopPublishLetGo => 'Lepaskan catatan ini';

  @override
  String get workshopPublishLetGoTitle => 'Lepaskan catatan di ponsel ini?';

  @override
  String workshopPublishLetGoAccount(String worker) {
    return 'Hanya catatan belum selesai di ponsel ini untuk akun GitHub ini di Workshop $worker yang dihapus.';
  }

  @override
  String workshopPublishLetGoAll(String worker) {
    return 'Catatan pengiriman di ponsel ini tidak bisa dibaca secara keseluruhan. Melepaskan menghapus catatan pengiriman belum selesai dari semua akun di ponsel ini, bukan hanya yang untuk akun GitHub ini di Workshop $worker.';
  }

  @override
  String get workshopPublishLetGoFacts =>
      'Workshop tidak diberi tahu untuk membatalkan: jika sudah menerima pengiriman ini, kiriman itu tetap ada dan muncul di Unggahan saya. Jika belum, Anda harus mengirim lagi; dan jika ternyata sudah sampai, akan ada dua kiriman.';

  @override
  String get workshopPublishLetGoFactsKnown =>
      'Workshop tidak diberi tahu untuk membatalkan: hasilnya tetap apa adanya, dan pengiriman ini masih ada di Unggahan saya.';

  @override
  String get workshopPublishLetGoConfirm => 'Lepaskan';

  @override
  String get workshopPublishLetGoDone =>
      'Catatan di ponsel ini telah dilepaskan';

  @override
  String get workshopPublishLetGoStale =>
      'Catatan baru saja berubah. Ketuk lagi untuk mengonfirmasi ulang.';

  @override
  String get workshopPublishLetGoUnsupported =>
      'Versi ini tidak bisa melepaskan catatan di sini.';

  @override
  String get workspaceRecoveryTitle => 'Pemulihan indeks ruang kerja';

  @override
  String get workspaceRecoveryEnable => 'Gunakan indeks ruang kerja pemulihan';

  @override
  String get workspaceRecoveryDisable => 'Gunakan kembali indeks asli';

  @override
  String get workspaceRecoveryHint =>
      'Hanya di ponsel ini: gunakan indeks terpisah untuk mengakses percakapan yang dapat dibaca saat indeks ruang kerja asli gagal.';

  @override
  String get workspaceRecoveryActive =>
      'Indeks pemulihan terpisah dipilih. Indeks asli dan indeks pemulihan keduanya tetap disimpan.';

  @override
  String get workspaceRecoveryWorking => 'Memproses…';

  @override
  String get workspaceRecoveryEnableBody =>
      'Engine lokal akan berhenti, beralih ke indeks pemulihan terpisah, lalu mulai lagi. Indeks ruang kerja asli tidak diubah. File percakapan, plugin, dan kredensial tidak dihapus.\n\nPada penggunaan pertama, indeks baru dibuat dari percakapan yang dapat dibaca dan foldernya masih ada. Nama ruang kerja, urutan, nilai bawaan, status arsip, dan pin lama tidak diwariskan otomatis. Ruang kerja kosong dan percakapan yang foldernya hilang mungkin tidak muncul. Pengelompokan lokal dan preferensi pin yang lama tetap disimpan.\n\nIndeks pemulihan tetap disimpan dan dipakai lagi saat diaktifkan berikutnya. Ini melewati kegagalan indeks asli, bukan memperbaikinya.';

  @override
  String get workspaceRecoveryDisableBody =>
      'Engine lokal akan berhenti, kembali ke indeks ruang kerja asli, lalu mulai lagi. Kegagalan lama mungkin muncul kembali.\n\nFile percakapan yang dibuat saat pemulihan dan indeks pemulihan keduanya tetap disimpan. Keanggotaan dan urutan ruang kerja tidak disinkronkan antara kedua indeks. Beberapa percakapan yang dibuat saat pemulihan mungkin tidak muncul dengan indeks asli. Aktifkan kembali indeks pemulihan untuk terus menggunakannya.';

  @override
  String get workspaceRecoveryEnableStart => 'Aktifkan dan mulai ulang';

  @override
  String get workspaceRecoveryDisableStart =>
      'Gunakan indeks asli dan mulai ulang';

  @override
  String get workspaceRecoveryUnavailable =>
      'Versi ini tidak mendukung pemulihan indeks ruang kerja. Periksa status engine lokal dan perbarui aplikasi.';

  @override
  String get workspaceRecoveryRestartIncomplete =>
      'Mode indeks sudah diubah, tetapi belum terkonfirmasi bahwa engine berhenti atau mulai ulang. Tunggu hingga berhenti sebelum memulainya lagi.';

  @override
  String get workspaceRecoverySaveFailed =>
      'Mode indeks gagal disimpan. Tidak ada permintaan mulai ulang. Periksa status dan log engine lokal.';

  @override
  String get workspaceRecoveryFailed =>
      'Operasi tidak selesai. Periksa status dan log engine lokal. Halaman ini menunjukkan apakah mode indeks berubah.';
}
