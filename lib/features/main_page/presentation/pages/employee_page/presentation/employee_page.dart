import 'package:flutter/material.dart';
import 'package:auto_route/annotations.dart';

@RoutePage()
class EmployeePage extends StatefulWidget {
  const EmployeePage({super.key});

  @override
  State<EmployeePage> createState() => _EmployeePageState();
}

class _EmployeePageState extends State<EmployeePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
