class TeamWorkModel {
  final int id;
  final String iconPath;
  final String title;
  final String subTitle;

  TeamWorkModel({
    required this.id,
    required this.iconPath,
    required this.title,
    required this.subTitle,
  });

  factory TeamWorkModel.fromJson(Map<String, dynamic> json) {
    return TeamWorkModel(
      id: json['id'],
      iconPath: json['iconPath'],
      title: json['title'],
      subTitle: json['subTitle'],
    );
  }
}
