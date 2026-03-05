import 'package:e_learning_app/features/home/persentation/screens/homescreen.dart';
import 'package:e_learning_app/features/layout/logic/layout_state.dart';
import 'package:e_learning_app/features/mycourses/screens/mycoursesscreen.dart';
import 'package:e_learning_app/features/profile/screens/profilescreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LayoutCubit extends Cubit<LayoutBottomNavBarState> {
  LayoutCubit() : super(InitialBottomNavBarIndex());

  int currentIndex = 0;

  List<Widget> screens = [Homescreen(), Mycoursesscreen(), Profilescreen()];

  void changeBottomNavBarIndex(int index) {
    currentIndex = index;
    emit(ChangeBottomNavBarState());
  }
}
