import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

@RoutePage()
class WorkPage extends StatefulWidget {
  const WorkPage({super.key});

  @override
  State<WorkPage> createState() => _WorkPageState();
}

class _WorkPageState extends State<WorkPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.green,


    );
  }
}
