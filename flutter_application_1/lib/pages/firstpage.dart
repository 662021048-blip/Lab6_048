import 'package:flutter/material.dart';
import 'secondpage.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  final _nameController = TextEditingController();
  final _lastnameController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();

  String? gender;

  @override
  void dispose() {
    _nameController.dispose();
    _lastnameController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = Colors.teal;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Health Form"),
        backgroundColor: themeColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildTextField(_nameController, 'ชื่อ'),
            const SizedBox(height: 12),
            _buildTextField(_lastnameController, 'นามสกุล'),
            const SizedBox(height: 12),

            /// เพศ
            DropdownButtonFormField<String>(
              value: gender,
              decoration: const InputDecoration(
                labelText: 'เพศ',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'male', child: Text('ชาย')),
                DropdownMenuItem(value: 'female', child: Text('หญิง')),
              ],
              onChanged: (value) => setState(() => gender = value),
            ),
            const SizedBox(height: 12),

            _buildTextField(
              _weightController,
              'น้ำหนัก (กก.)',
              isNumber: true,
            ),
            const SizedBox(height: 12),

            _buildTextField(
              _heightController,
              'ส่วนสูง (ซม.)',
              isNumber: true,
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('คำนวณสุขภาพ'),
                onPressed: () {
                  if (_nameController.text.isEmpty ||
                      _lastnameController.text.isEmpty ||
                      gender == null ||
                      _weightController.text.isEmpty ||
                      _heightController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('กรุณากรอกข้อมูลให้ครบ')),
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SecondPage(
                        name: _nameController.text,
                        lastname: _lastnameController.text,
                        gender: gender!,
                        weight: double.parse(_weightController.text),
                        height: double.parse(_heightController.text),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    bool isNumber = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
