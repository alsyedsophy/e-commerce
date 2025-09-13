import 'package:e_commerce/core/styling/app_colors.dart';
import 'package:e_commerce/features/account/account_screen.dart';
import 'package:e_commerce/features/cart/cart_screen.dart';
import 'package:e_commerce/features/cart/cubit/cart_cubit.dart';
import 'package:e_commerce/features/home_screen/cubits/category%20cubit/categories_cubit.dart';
import 'package:e_commerce/features/home_screen/cubits/products%20cubit/product_cubit.dart';
import 'package:e_commerce/features/home_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  List<Widget> screens = [
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CategoriesCubit()),
        BlocProvider(create: (context) => ProductCubit()),
      ],
      child: HomeScreen(),
    ),
    CartScreen(),
    AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: screens[currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          unselectedItemColor: Colors.grey,
          elevation: 1,
          selectedItemColor: AppColors.primaryColor,
          currentIndex: currentIndex,
          onTap: (value) {
            setState(() {
              currentIndex = value;
              if (value == 1) {
                context.read<CartCubit>().getCart();
              }
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 30.sp),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart, size: 30.sp),
              label: "Cart",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_3_outlined, size: 30.sp),
              label: "Account",
            ),
          ],
        ),
      ),
    );
  }
}
