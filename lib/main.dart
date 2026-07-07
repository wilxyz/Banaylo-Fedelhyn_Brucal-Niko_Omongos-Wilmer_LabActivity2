import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

// ---------- Custom color palette ----------
const Color kDarkRed = Color(0xFFC50000);
const Color kRed = Color(0xFFE70000);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Office Registration Form',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: kDarkRed,
        scaffoldBackgroundColor: const Color(0xFFFDF3F3),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFFFDF3F3),
          foregroundColor: Colors.white,
          elevation: 2,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: kDarkRed,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: kRed, width: 1.5),
          ),
          labelStyle: GoogleFonts.poppins(color: Colors.black54),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      home: const RegistrationHomePage(),
    );
  }
}

class RegistrationHomePage extends StatefulWidget {
  const RegistrationHomePage({super.key});

  @override
  State<RegistrationHomePage> createState() => _RegistrationHomePageState();
}

class _RegistrationHomePageState extends State<RegistrationHomePage> {
  // ---------- Part III: Form + GlobalKey<FormState> ----------
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _officeNameController = TextEditingController();
  final TextEditingController _officeNumberController =
      TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _transactionController =
      TextEditingController();

  // ---------- Part IV: Gesture state ----------
  double _imageSize = 120;
  bool _isColored = false;
  Color _borderColor = kDarkRed;

  // ---------- Transactions history ----------
  final List<Map<String, String>> _transactions = [];

  void _toggleImageSize() {
    setState(() {
      _imageSize = _imageSize == 120 ? 160 : 120;
    });
  }

  void _toggleImageColor() {
    setState(() {
      _isColored = !_isColored;
      _borderColor = _isColored ? kRed : kDarkRed;
    });
  }

  void _showStudentInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.badge, color: kDarkRed),
            const SizedBox(width: 8),
            Text('Student Information', style: GoogleFonts.poppins()),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _InfoRow(label: 'Name', value: 'Fedelhyn Banaylo'),
            _InfoRow(label: 'Course', value: 'BS Information Technology - Business Analytics'),
            _InfoRow(label: 'Student ID', value: '23-07538'),
            _InfoRow(label: 'Year Level', value: '3rd Year - MIDTERM'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close', style: GoogleFonts.poppins(color: kDarkRed)),
          ),
        ],
      ),
    );
  }

  // ---------- Part III: Submit action ----------
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newTransaction = {
        'officeName': _officeNameController.text,
        'officeNumber': _officeNumberController.text,
        'location': _locationController.text,
        'transaction': _transactionController.text,
      };

      setState(() {
        _transactions.insert(0, newTransaction); // newest on top
      });

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green),
              const SizedBox(width: 8),
            Expanded(
                child: Text(
                  'Submitted Successfully',
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ],  
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _InfoRow(
                  label: 'Office Name', value: _officeNameController.text),
              _InfoRow(
                  label: 'Office Number', value: _officeNumberController.text),
              _InfoRow(label: 'Location', value: _locationController.text),
              _InfoRow(
                  label: 'Transaction', value: _transactionController.text),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK', style: GoogleFonts.poppins(color: kDarkRed)),
            ),
          ],
        ),
      );

      // Alternative confirmation using SnackBar instead of AlertDialog:
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     backgroundColor: kDarkRed,
      //     content: Text('Form submitted successfully!',
      //         style: GoogleFonts.poppins(color: Colors.white)),
      //   ),
      // );
    }
  }

  void _clearForm() {
    _formKey.currentState!.reset();
    _officeNameController.clear();
    _officeNumberController.clear();
    _locationController.clear();
    _transactionController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: kDarkRed,
        content: Text('Form cleared', style: GoogleFonts.poppins(color: Colors.white)),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  String? _requiredValidator(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName must not be empty';
    }
    return null;
  }

  @override
  void dispose() {
    _officeNameController.dispose();
    _officeNumberController.dispose();
    _locationController.dispose();
    _transactionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ---------- Part II: AppBar ----------
      appBar: AppBar(
        title: const Text('Office Registration Form'),
        centerTitle: true,
        leading: const Icon(Icons.apartment, color: kDarkRed),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ---------- Header Section (student image + info) ----------
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // ---------- Part IV: gesture-enabled student image ----------
                  GestureDetector(
                    onDoubleTap: _toggleImageColor,
                    onLongPress: _showStudentInfo,
                    child: InkWell(
                      onTap: _toggleImageSize,
                      borderRadius: BorderRadius.circular(100),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: _imageSize,
                        height: _imageSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: _borderColor, width: 4),
                        ),
                        child: ClipOval(
                          child: ColorFiltered(
                            colorFilter: _isColored
                                ? ColorFilter.mode(
                                    kRed.withOpacity(0.45),
                                    BlendMode.color,
                                  )
                                : const ColorFilter.mode(
                                    Colors.transparent, BlendMode.multiply),
                            child: Image.asset(
                              'assets/images/student.png',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                color: kDarkRed.withOpacity(0.08),
                                child: const Icon(Icons.person,
                                    size: 60, color: kDarkRed),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Student Registration',
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: kDarkRed,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tap, double-tap, or long-press the photo.',
                          style: GoogleFonts.poppins(
                              fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ---------- Transactions Section ----------
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.receipt_long, color: kDarkRed),
                      const SizedBox(width: 8),
                      Text(
                        'Transactions',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: kDarkRed,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: kRed.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${_transactions.length}',
                          style: GoogleFonts.poppins(
                            color: kDarkRed,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (_transactions.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        'No transactions yet. Submit the form below to add one.',
                        style: GoogleFonts.poppins(
                            color: Colors.black45, fontSize: 13),
                      ),
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _transactions.length,
                      separatorBuilder: (context, index) =>
                          const Divider(height: 20),
                      itemBuilder: (context, index) {
                        final t = _transactions[index];
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.arrow_right, color: kRed),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    t['transaction'] ?? '',
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${t['officeName']} • Office #${t['officeNumber']} • ${t['location']}',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ---------- Office Information Form Section ----------
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Office Information',
                      style: GoogleFonts.poppins(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _officeNameController,
                      decoration: const InputDecoration(
                        labelText: 'Office Name',
                        prefixIcon: Icon(Icons.apartment, color: kDarkRed),
                      ),
                      validator: (value) =>
                          _requiredValidator(value, 'Office Name'),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _officeNumberController,
                      decoration: const InputDecoration(
                        labelText: 'Office Number',
                        prefixIcon: Icon(Icons.numbers, color: kDarkRed),
                      ),
                      validator: (value) =>
                          _requiredValidator(value, 'Office Number'),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _locationController,
                      decoration: const InputDecoration(
                        labelText: 'Office Location',
                        prefixIcon: Icon(Icons.location_on, color: kDarkRed),
                      ),
                      validator: (value) =>
                          _requiredValidator(value, 'Location'),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _transactionController,
                      decoration: const InputDecoration(
                        labelText: 'Transaction',
                        prefixIcon: Icon(Icons.assignment, color: kDarkRed),
                      ),
                      validator: (value) =>
                          _requiredValidator(value, 'Transaction'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ---------- Action Buttons ----------
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _submitForm,
                    icon: const Icon(Icons.check),
                    label:
                        Text('Submit', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kDarkRed,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _clearForm,
                    icon: const Icon(Icons.refresh),
                    label:
                        Text('Clear', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: kDarkRed,
                      side: const BorderSide(color: kRed, width: 1.4),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.poppins(color: Colors.black87, fontSize: 14),
          children: [
            TextSpan(
                text: '$label: ',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: value.isEmpty ? '-' : value),
          ],
        ),
      ),
    );
  }
}