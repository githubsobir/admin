import 'package:admin/features/main_page/presentation/pages/products_page/presentation/meal_add_page/presentation/meal_add_page.dart';
import 'package:admin/features/main_page/presentation/pages/products_page/presentation/type_add/presentation/type_add_page.dart';
import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

@RoutePage()
class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Tab> myTabs = <Tab>[
    Tab(text: "Taom +", icon: const Icon(Icons.dinner_dining_rounded)),
    const Tab(text: 'Tur +', icon: Icon(Icons.merge_type)),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: myTabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,

      appBar: AppBar(
        title: const Text('Advanced TabBarView'),
        bottom: TabBar(
          padding: EdgeInsets.all(2),
          controller: _tabController,
          tabs: myTabs,
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(30),

            color: Colors.white70,
          ),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [MealAddPage(), TypeAddPage()],
      ),
    );
  }
}
