import 'package:bloc/bloc.dart';
import 'package:e_learning_app/features/home/data/repo/home_repo.dart';
import 'package:e_learning_app/features/home/persentation/logic/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo homeRepo;
  HomeCubit(this.homeRepo) : super(InitialHomeState());

  Future<void> getCourses() async {
    emit(LoadingHomeState());
    final res = await homeRepo.getCourses();
    res.fold(
      (error) {
        emit(ErrorHomeState(errorMsg: error));
      },
      (courses) {
        emit(SuccessHomeState(courses: courses));
      },
    );
  }
}
