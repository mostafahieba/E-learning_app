import 'package:e_learning_app/features/course_details/data/details_repo.dart';
import 'package:e_learning_app/features/course_details/persentation/logic/details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailsCubit extends Cubit<EnrollState> {
  DetailsCubit(this.detailsRepo) : super(EnrollInitialState());
  final DetailsRepo detailsRepo;

  Future<void> enrollCourse(courseId, userId) async {
    emit(EnrollLoadingState());

    final res = await detailsRepo.enrollCourse(courseId, userId);

    res.fold(
      (error) {
        emit(EnrollFailureState(error));
      },
      (success) {
        emit(EnrollSuccessState());
      },
    );
  }
}
