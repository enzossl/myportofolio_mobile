import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/screens/login_screen.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';

Future<bool> ensureLoggedIn(BuildContext context) async {
  if (context.read<AuthState>().isLoggedIn) return true;
  final loggedIn = await Navigator.push<bool>(
    context,
    MaterialPageRoute(builder: (_) => const LoginScreen()),
  );
  return loggedIn ?? false;
}

/// Shared by the drawer and the home card.
Future<void> logoutWithFeedback(BuildContext context) async {
  final auth = context.read<AuthState>();
  if (!auth.isLoggedIn) {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Kamu belum login.')));
    return;
  }
  String message = 'Berhasil logout.';
  try {
    await auth.logout();
  } catch (_) {
    message = 'Sesi lokal dihapus. Pencabutan token di server gagal; periksa koneksi.';
  }
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
