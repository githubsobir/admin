import 'package:admin/features/main_page/presentation/pages/billing_page/presentation/billing_page.dart';
import 'package:admin/features/main_page/presentation/pages/employee_page/presentation/employee_page.dart';
import 'package:admin/features/main_page/presentation/pages/products_page/presentation/product_page.dart';
import 'package:admin/features/main_page/presentation/pages/work_page/presentation/work_page.dart';
import 'package:admin/features/main_page/presentation/state/page_index_cubit.dart';
import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // Static final - performance uchun
  static final List<Widget> _pages = [
    const WorkPage(),
    const ProductPage(),
    const EmployeePage(),
    const BillingPage(),
  ];

  // Bottom navigation items - to'g'ri iconlar va labellar bilan
  static final List<BottomNavigationBarItem> _navigationItems = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.work_outline),
      activeIcon: Icon(Icons.work),
      label: 'Work',
      tooltip: 'Work Management',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.inventory_2_outlined),
      activeIcon: Icon(Icons.inventory_2),
      label: 'Products',
      tooltip: 'Product Catalog',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.people_outline),
      activeIcon: Icon(Icons.people),
      label: 'Employees',
      tooltip: 'Employee Management',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.receipt_long_outlined),
      activeIcon: Icon(Icons.receipt_long),
      label: 'Billing',
      tooltip: 'Billing & Invoices',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocSelector<PageIndexCubit, PageIndexState, int>(
        selector: (state) => state.index,
        builder: (context, index) {
          // Index validation
          if (index < 0 || index >= _pages.length) {
            return const Center(
              child: Text('Invalid page index'),
            );
          }
          return _pages[index];
        },
      ),
      bottomNavigationBar: BlocBuilder<PageIndexCubit, PageIndexState>(
        buildWhen: (previous, current) => previous.index != current.index,
        builder: (context, state) {
          return BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: Theme.of(context).primaryColor,
            unselectedItemColor: Colors.grey,
            currentIndex: state.index,
            onTap: (index) => context.read<PageIndexCubit>().changeIndex(index),
            items: _navigationItems,
            elevation: 8,
            selectedFontSize: 12,
            unselectedFontSize: 11,
          );
        },
      ),
    );
  }
}