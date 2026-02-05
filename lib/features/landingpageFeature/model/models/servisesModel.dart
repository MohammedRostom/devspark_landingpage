class ServiceModel {
  final int id;
  final String iconPath;
  final String title;
  final String subTitle;

  ServiceModel({
    required this.id,
    required this.iconPath,
    required this.title,
    required this.subTitle,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'],
      iconPath: json['iconPath'],
      title: json['title'],
      subTitle: json['subTitle'],
    );
  }
}
