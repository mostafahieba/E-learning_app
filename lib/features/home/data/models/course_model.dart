class CourseModel {
  final String id;
  final String title;
  final String desc;
  final int price;
  final String image;

  CourseModel({
    required this.id,
    required this.title,
    required this.desc,
    required this.image,
    required this.price,
  });

  factory CourseModel.fromjson(Map<String, dynamic> data) {
    return CourseModel(
      id: data['id'] ,
      title: data['title'],
      desc: data['desc'],
      price: data['price'],
      image: data['image'],
    );
  }
}
