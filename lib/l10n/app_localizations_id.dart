// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get onboarding_title => 'Selamat Datang di E-Approval Mobile';

  @override
  String get welcome_to_kb => 'Selamat datang di';

  @override
  String get error_nip => 'NIP tidak boleh kosong';

  @override
  String get error_pass => 'Kata sandi tidak boleh kosong';

  @override
  String get forgot_text => 'Lupa Kata sandi';

  @override
  String get forgot_desc =>
      'Pesan ini akan dikirimkan melalui email untuk verifikasi lupa kata sandi dalam bentuk tautan. dimohon untuk cek email anda sekarang';

  @override
  String get email => 'Input E-Mail';

  @override
  String get verif_email => 'Kirim Email verifikasi';

  @override
  String get sign_in => 'Masuk';

  @override
  String get nip_text => 'NIP/ID Karyawan';

  @override
  String get enter_pass => 'Masukkan Kata sandi';

  @override
  String get greeting_text => 'Selamat Sore';

  @override
  String get approval_text => 'Permintaan approval';

  @override
  String get log_out => 'Keluar';

  @override
  String get description_approval =>
      'Marcokolo telah mengajukan cuti dan membutuhkan persetujuan, klik untuk detail lebih lanjut';

  @override
  String get approve_text => 'Setujui';

  @override
  String get reject => 'Tolak';
}
