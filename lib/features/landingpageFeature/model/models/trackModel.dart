// File json Fpr model And Read From File Json
class TrackModel {
  final int id;
  final String iconPath;
  final String name;

  TrackModel({required this.id, required this.iconPath, required this.name});

  factory TrackModel.fromJson(Map<String, dynamic> json) {
    return TrackModel(
      id: json['id'],
      iconPath: json['iconPath'],
      name: json['name'],
    );
  }
}
