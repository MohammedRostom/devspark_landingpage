class WhoAreModel {
  final int id;
  final String iconPath;
  final String title;
  final String subTitle;

  WhoAreModel({
    required this.id,
    required this.iconPath,
    required this.title,
    required this.subTitle,
  });

  factory WhoAreModel.fromJson(Map<String, dynamic> json) {
    return WhoAreModel(
      id: json['id'],
      iconPath: json['iconPath'],
      title: json['title'],
      subTitle: json['subTitle'],
    );
  }
}
