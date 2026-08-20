import 'package:flutter/material.dart';

final _formKey = GlobalKey<FormState>();
final TextEditingController _emailController = TextEditingController();
final TextEditingController _usernameController = TextEditingController();
final TextEditingController _passwordController = TextEditingController();

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool isPasswordVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage('assets/images/A.png'),
                  radius: 50,
                ),
                const SizedBox(height: 10),
                _buildHeader(),
                const SizedBox(height: 40),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildUserNameField(),
                      SizedBox(height: 20,),
                      _buildEmailField(),
                      const SizedBox(height: 20),
                      _buildPasswordFiled(),
                      const SizedBox(height: 20),
                      _buildLoginButton(context),
                      const SizedBox(height: 20),
                      _buildSigninLink(context),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /* ==========================
===== TAMPILAN HEADER =======
=============================*/
  Widget _buildHeader() {
    return const Column(
      children: [
        Text(
          'Welcome!',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Register to continue',
          style: TextStyle(fontSize: 18, color: Colors.blue),
        ),
      ],
    );
  }

    /* ==========================
======= USER INPUT =========
=============================*/
  Widget _buildUserNameField() {
    return TextFormField(
      controller: _usernameController,
      decoration: InputDecoration(
        labelText: 'Nama Pengguna',
        prefixIcon: Icon(Icons.email, color: Colors.blueAccent),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Nama pengguna tidak boleh kosong';
        }
        if (value.length < 4) {
          return 'Nama pengguna minimal 4 karakter';
        }
        return null;
      },
    );
  }

  /* ==========================
======= EMAIL INPUT =========
=============================*/
  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      decoration: InputDecoration(
        labelText: 'Email',
        prefixIcon: Icon(Icons.email, color: Colors.blueAccent),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Email tidak boleh kosong';
        }
        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
          return 'Format email tidak valid';
        }
        return null;
      },
    );
  }

  /* ==========================
======= PASSWORD INPUT ======
=============================*/
  Widget _buildPasswordFiled() {
    return TextFormField(
      controller: _passwordController,
      decoration: InputDecoration(
        labelText: 'Password',
        prefixIcon: Icon(Icons.lock, color: Colors.blueAccent),
        suffixIcon: IconButton(
          icon: Icon(
            // Mengganti ikon berdasarkan kondisi state
            isPasswordVisible ? Icons.visibility_off : Icons.visibility,
          ),
          onPressed: () {
            // Memperbarui state saat ikon ditekan
            setState(() {
              isPasswordVisible = !isPasswordVisible;
            });
          },
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      obscureText: isPasswordVisible,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Password tidak boleh kosong';
        }
        if (value.length < 6) {
          return 'Password minimal 6 karakter';
        }
        return null;
      },
    );
  }

  /* ==========================
======= LOGIN BUTTON ========
=============================*/
  Widget _buildLoginButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          Navigator.pushReplacementNamed(context, 'AccountPage');
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        padding: EdgeInsets.symmetric(horizontal: 80, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: Text('Login', style: TextStyle(color: Colors.white, fontSize: 18)),
    );
  }

  /* ==========================
======= SIGN IN BUTTON ======
=============================*/
  Widget _buildSigninLink(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.pushNamed(context, 'LoginPage');
      },
      child: Text(
        'Already have an account? Sign In',
        style: TextStyle(color: Colors.blue),
      ),
    );
  }
}
