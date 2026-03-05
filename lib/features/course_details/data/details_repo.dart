import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DetailsRepo {
  final supa = Supabase.instance.client;
  Future<Either<String, void>> enrollCourse(courseId, userId) async {
    try{
      final response =await supa.from('Enrollments').select().eq('course_id',courseId).maybeSingle();

      if (response != null){
        return left('Already Enrolled');
      }



      final res = supa.from('Enrollments').insert({
        'course_id': courseId,
        'user_id': userId,
      });
      return right(null);
    } catch (e) {
      return left(e.toString());
    }
  }
}
