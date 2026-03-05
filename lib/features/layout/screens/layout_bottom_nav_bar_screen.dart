import 'package:e_learning_app/core/theme/app_colors.dart';
import 'package:e_learning_app/features/layout/logic/layout_cubit.dart';
import 'package:e_learning_app/features/layout/logic/layout_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LayoutBottomNavBarScreen extends StatelessWidget {
  const LayoutBottomNavBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LayoutCubit(),
      child: BlocBuilder<LayoutCubit, LayoutBottomNavBarState>(
        builder: (context, state) {
          return Scaffold(
            body: context
                .read<LayoutCubit>()
                .screens[context.read<LayoutCubit>().currentIndex],

            bottomNavigationBar: ClipRRect(
              borderRadius:  BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              child: BottomNavigationBar(
                onTap: (index) {
                  context.read<LayoutCubit>().changeBottomNavBarIndex(index);
                },
                currentIndex: context.read<LayoutCubit>().currentIndex,
              
                items: [
                  BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.book),
                    label: 'My Courses',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person),
                    label: 'Profile',
                  ),
                ],
                selectedItemColor: Colors.white,
                unselectedItemColor: Colors.white38,
                selectedIconTheme: IconThemeData(size: 28),
                unselectedIconTheme: IconThemeData(size: 25),
                type: BottomNavigationBarType.fixed,
                selectedLabelStyle: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
                backgroundColor: AppColors.BlueColor,
              ),
            ),
          );
        },
      ),
    );
  }
}
