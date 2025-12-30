import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

@RoutePage()
class TypeAddPage extends StatefulWidget {
  const TypeAddPage({super.key});

  @override
  State<TypeAddPage> createState() => _TypeAddPageState();
}

class _TypeAddPageState extends State<TypeAddPage> {
  final _priceController = TextEditingController();

  String? _selectedType;

  final List<String> _types = ['Elektronika', 'Oziq-ovqat', 'Kiyim-kechak'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('TUR NOMINI KIRITING'),
              const SizedBox(height: 16),
              TextField(
                controller: _priceController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  hintText: "Tur nomini kiriting",
                  hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 18,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              SizedBox(height: 50),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFEB6A65),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    // TODO: submit logic
                  },
                  child: const Text(
                    'TASDIQLASH',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
