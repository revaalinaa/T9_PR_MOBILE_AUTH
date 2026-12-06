import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool _isRegister = false;
  bool _isLoading = false;
  bool _showPassword = false;
  bool _showConfirmPassword = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Validasi email
  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email tidak boleh kosong!';
    }

    final email = value.trim();

    final emailRegex = RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    );

    if (!emailRegex.hasMatch(email)) {
      return 'Format email tidak valid!';
    }

    return null;
  }

  // Validasi password
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password tidak boleh kosong!';
    }

    if (value.length < 6) {
      return 'Password minimal 6 karakter!';
    }

    return null;
  }

  // Validasi konfirmasi password
  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Konfirmasi password tidak boleh kosong!';
    }

    if (value != _passwordController.text) {
      return 'Konfirmasi password tidak sama!';
    }

    return null;
  }

  // Mengubah kode error Firebase menjadi pesan yang mudah dipahami
  String _getErrorMessage(FirebaseAuthException e) {
    debugPrint('Firebase Error Code: ${e.code}');
    debugPrint('Firebase Error Message: ${e.message}');

    switch (e.code) {
      case 'invalid-email':
        return 'Format email tidak valid!';

      case 'user-not-found':
        return 'Email belum terdaftar!';

      case 'wrong-password':
        return 'Password yang kamu masukkan salah!';

      case 'invalid-credential':
        return 'Email atau password salah!';

      case 'email-already-in-use':
        return 'Email sudah terdaftar!';

      case 'weak-password':
        return 'Password terlalu lemah!';

      case 'operation-not-allowed':
        return 'Login Email/Password belum diaktifkan di Firebase!';

      case 'network-request-failed':
        return 'Koneksi internet bermasalah!';

      case 'too-many-requests':
        return 'Terlalu banyak percobaan. Coba lagi nanti!';

      case 'user-disabled':
        return 'Akun ini telah dinonaktifkan!';

      case 'channel-error':
        return 'Email dan password harus diisi!';

      case 'invalid-api-key':
        return 'API Key Firebase tidak valid!';

      case 'app-not-authorized':
        return 'Aplikasi belum diizinkan di Firebase!';

      case 'invalid-app-credential':
        return 'Konfigurasi aplikasi Firebase tidak valid!';

      case 'internal-error':
        return 'Terjadi kesalahan internal Firebase!';

      default:
        return 'Terjadi kesalahan: ${e.code}';
    }
  }

  // Menampilkan pesan kesalahan
  void _showMessage(
    String message, {
    bool isSuccess = false,
  }) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isSuccess
              ? Colors.green.shade700
              : Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  // Proses Login dan Register
  Future<void> _submit() async {
    // Validasi seluruh input
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      if (_isRegister) {
        // Proses Register
        await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );

        _showMessage(
          'Registrasi berhasil!',
          isSuccess: true,
        );
      } else {
        // Proses Login
        await _auth.signInWithEmailAndPassword(
          email: email,
          password: password,
        );

        _showMessage(
          'Login berhasil!',
          isSuccess: true,
        );
      }

      // AuthWrapper pada main.dart akan otomatis
      // membuka HomePage setelah autentikasi berhasil.
    } on FirebaseAuthException catch (e) {
      _showMessage(_getErrorMessage(e));
    } catch (e, stackTrace) {
      // Menampilkan error sebenarnya di terminal VS Code
      debugPrint('Error Login/Register: $e');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'Terjadi kesalahan: $e',
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // Berpindah antara Login dan Register
  void _switchMode() {
    setState(() {
      _isRegister = !_isRegister;

      _formKey.currentState?.reset();

      _emailController.clear();
      _passwordController.clear();
      _confirmPasswordController.clear();

      _showPassword = false;
      _showConfirmPassword = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        title: Text(_isRegister ? 'Register' : 'Login'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Card(
            elevation: 4,
            color: const Color(0xFFF8F0FA),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            child: Padding(
              padding: const EdgeInsets.all(24),

              child: Form(
                key: _formKey,

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icon pengguna
                    const Icon(
                      Icons.account_circle,
                      size: 90,
                      color: Colors.deepPurple,
                    ),

                    const SizedBox(height: 16),

                    // Judul halaman
                    Text(
                      _isRegister
                          ? 'Buat Akun Baru'
                          : 'Selamat Datang',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Input Email
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: _validateEmail,

                      decoration: InputDecoration(
                        labelText: 'Email',
                        prefixIcon: const Icon(Icons.email),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Input Password
                    TextFormField(
                      controller: _passwordController,
                      obscureText: !_showPassword,
                      textInputAction: TextInputAction.next,
                      validator: _validatePassword,

                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock),

                        suffixIcon: IconButton(
                          icon: Icon(
                            _showPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _showPassword = !_showPassword;
                            });
                          },
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    // Konfirmasi password hanya saat Register
                    if (_isRegister) ...[
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: _confirmPasswordController,
                        obscureText: !_showConfirmPassword,
                        validator: _validateConfirmPassword,

                        decoration: InputDecoration(
                          labelText: 'Konfirmasi Password',
                          prefixIcon: const Icon(Icons.lock_outline),

                          suffixIcon: IconButton(
                            icon: Icon(
                              _showConfirmPassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _showConfirmPassword =
                                    !_showConfirmPassword;
                              });
                            },
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),

                    // Tombol Login atau Register
                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _submit,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: _isLoading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                _isRegister ? 'Register' : 'Login',
                                style: const TextStyle(
                                  fontSize: 16,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Berpindah Login dan Register
                    TextButton(
                      onPressed: _isLoading ? null : _switchMode,

                      child: Text(
                        _isRegister
                            ? 'Sudah punya akun? Login'
                            : 'Belum punya akun? Register',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}