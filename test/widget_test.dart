import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_pasar_tradisional/providers/auth_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('akun demo dapat masuk dan sesi dipulihkan', () async {
    final auth = AuthProvider();
    await auth.loadSession();

    expect(
      await auth.signIn(username: 'pengunjung', password: 'Pass123!'),
      isTrue,
    );
    expect(auth.fullName, 'Pengunjung Pasar');
    expect(auth.email, 'pengunjung@pasar.id');

    final restoredAuth = AuthProvider();
    await restoredAuth.loadSession();
    expect(restoredAuth.isSignedIn, isTrue);
    expect(restoredAuth.username, 'pengunjung');
  });

  test('akun baru disimpan dan dapat masuk kembali', () async {
    final auth = AuthProvider();
    await auth.loadSession();

    expect(
      await auth.signUp(
        fullName: 'Pengguna Baru',
        username: 'pengguna',
        email: 'pengguna@pasar.id',
        password: 'Sandi123',
      ),
      isTrue,
    );
    expect(
      await auth.signIn(username: 'pengguna', password: 'Sandi123'),
      isTrue,
    );
    expect(auth.fullName, 'Pengguna Baru');
  });
}
