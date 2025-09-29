import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Data registrasi langsung di sini
class RegistrationData {
  final String name;
  final String email;
  final String password;
  final String gender;
  final String city;
  final DateTime birthdate;
  final bool agree;

  RegistrationData({
    required this.name,
    required this.email,
    required this.password,
    required this.gender,
    required this.city,
    required this.birthdate,
    required this.agree,
  });
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _birthCtrl = TextEditingController();

  bool _obscure = true;
  bool _agree = false;
  String? _gender;
  String? _city;
  DateTime? _birthdate;

  final List<String> _cities = [
    'Jakarta',
    'Bandung',
    'Surabaya',
    'Yogyakarta',
    'Cirebon',
  ];

  // fungsi pick date
  Future<void> _pickDate() async {
    final now = DateTime.now();
    final first = DateTime(now.year - 100);
    final last = DateTime(now.year + 1);

    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 20),
      firstDate: first,
      lastDate: last,
    );

    if (picked != null) {
      setState(() {
        _birthdate = picked;
        _birthCtrl.text =
        "${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}";
      });
    }
  }

  void _submit() {
    if (!_agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please agree to the terms first")),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      final data = RegistrationData(
        name: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text.trim(),
        gender: _gender ?? '',
        city: _city ?? '',
        birthdate: _birthdate ?? DateTime.now(),
        agree: _agree,
      );

      Navigator.pushNamed(context, '/home', arguments: data);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = GoogleFonts.hammersmithOne(fontSize: 16);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF9C27B0), Color(0xFF673AB7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Text(
                    "REGISTRATION\nFORM",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.hammersmithOne(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Name
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Your Name =", style: textStyle.copyWith(color: Colors.white)),
                  ),
                  TextFormField(
                    controller: _nameCtrl,
                    style: GoogleFonts.hammersmithOne(), // <-- text input
                    decoration: InputDecoration(
                      hintText: "Insert Name Here",
                      hintStyle: GoogleFonts.hammersmithOne(color: Colors.black54), // <-- hint
                      filled: true,
                      fillColor: const Color(0xFFE1BEE7),
                    ),
                    validator: (v) => v == null || v.isEmpty ? "Enter your name" : null,
                  ),
                  const SizedBox(height: 15),

                  // Email
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Your Email =", style: textStyle.copyWith(color: Colors.white)),
                  ),
                  TextFormField(
                    controller: _emailCtrl,
                    style: GoogleFonts.hammersmithOne(),
                    decoration: InputDecoration(
                      hintText: "Insert Email Here",
                      hintStyle: GoogleFonts.hammersmithOne(color: Colors.black54),
                      filled: true,
                      fillColor: const Color(0xFFE1BEE7),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => v == null || v.isEmpty ? "Enter your email" : null,
                  ),
                  const SizedBox(height: 15),

                  // Password
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Your Password =", style: textStyle.copyWith(color: Colors.white)),
                  ),
                  TextFormField(
                    controller: _passwordCtrl,
                    obscureText: _obscure,
                    style: GoogleFonts.hammersmithOne(),
                    decoration: InputDecoration(
                      hintText: "Insert Password Here",
                      hintStyle: GoogleFonts.hammersmithOne(color: Colors.black54),
                      filled: true,
                      fillColor: const Color(0xFFE1BEE7),
                      suffixIcon: IconButton(
                        icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                    validator: (v) => v == null || v.isEmpty ? "Enter your password" : null,
                  ),
                  const SizedBox(height: 15),

                  // Gender
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Your Gender =", style: textStyle.copyWith(color: Colors.white)),
                  ),
                  DropdownButtonFormField<String>(
                    value: _gender,
                    items: ["Male", "Female"]
                        .map((g) => DropdownMenuItem(
                      value: g,
                      child: Text(g, style: GoogleFonts.hammersmithOne()),
                    ))
                        .toList(),
                    onChanged: (v) => setState(() => _gender = v),
                    decoration: InputDecoration(
                      hintText: "Choose Your Gender Here",
                      hintStyle: GoogleFonts.hammersmithOne(color: Colors.black54),
                      filled: true,
                      fillColor: const Color(0xFFE1BEE7),
                    ),
                    validator: (v) => v == null ? "Choose gender" : null,
                  ),
                  const SizedBox(height: 15),

                  // Birthday
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Your Birthday =", style: textStyle.copyWith(color: Colors.white)),
                  ),
                  TextFormField(
                    controller: _birthCtrl,
                    readOnly: true,
                    style: GoogleFonts.hammersmithOne(),
                    onTap: _pickDate,
                    decoration: InputDecoration(
                      hintText: "Choose your Birthdate Here",
                      hintStyle: GoogleFonts.hammersmithOne(color: Colors.black54),
                      filled: true,
                      fillColor: const Color(0xFFE1BEE7),
                      suffixIcon: const Icon(Icons.date_range),
                    ),
                    validator: (v) => v == null || v.isEmpty ? "Pick your birthday" : null,
                  ),
                  const SizedBox(height: 15),

                  // City
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Your City =", style: textStyle.copyWith(color: Colors.white)),
                  ),
                  DropdownButtonFormField<String>(
                    value: _city,
                    items: _cities
                        .map((c) => DropdownMenuItem(
                      value: c,
                      child: Text(c, style: GoogleFonts.hammersmithOne()),
                    ))
                        .toList(),
                    onChanged: (v) => setState(() => _city = v),
                    decoration: InputDecoration(
                      hintText: "Choose Your City Here",
                      hintStyle: GoogleFonts.hammersmithOne(color: Colors.black54),
                      filled: true,
                      fillColor: const Color(0xFFE1BEE7),
                    ),
                    validator: (v) => v == null ? "Choose city" : null,
                  ),
                  const SizedBox(height: 15),

                  // Checkbox
                  CheckboxListTile(
                    value: _agree,
                    onChanged: (v) => setState(() => _agree = v ?? false),
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(
                      "You agreed to the Terms & Conditions that is stated here.",
                      style: textStyle.copyWith(fontSize: 14, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7B1FA2),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: _submit,
                      child: Text(
                        "REGISTER NOW !",
                        style: textStyle.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
