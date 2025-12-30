import 'package:flutter/material.dart';
import 'package:auto_route/annotations.dart';
import '../presentation/widget/drop_down.dart';
import '../presentation/widget/text_input.dart';


@RoutePage()
class MealAddPage extends StatefulWidget {
  const MealAddPage({super.key});

  @override
  State<MealAddPage> createState() => _MealAddPageState();
}

class _MealAddPageState extends State<MealAddPage> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  String? _selectedType;

  final List<String> _types = [
    'Elektronika',
    'Oziq-ovqat',
    'Kiyim-kechak',
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              InputField(
                hint: 'TAOM NOMINI KIRITING',
                controller: _nameController,
              ),
              const SizedBox(height: 16),

              DropdownField(
                hint: 'TAOM TURINI TANLANG',
                value: _selectedType,
                items: _types,
                onChanged: (value) {
                  setState(() => _selectedType = value);
                },
              ),
              const SizedBox(height: 16),

              InputField(
                hint: 'TAOM NARXI',
                controller: _priceController,
                keyboardType: TextInputType.number,
              ),

              const Spacer(),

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
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
