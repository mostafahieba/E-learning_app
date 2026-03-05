import 'package:dartz/dartz.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeRepo {
  List<CourseModel> courses = [];
  Future<Either<String, List<CourseModel>>> getCourses() async {
    try {
      final response = await Supabase.instance.client.from('courses').select();
      courses = [];
      for (var course in response) {
        courses.add(CourseModel.fromjson(course));
      }
      return right(courses);
    } on Exception catch (e) {
      return left(e.toString());
    }
  }

}
