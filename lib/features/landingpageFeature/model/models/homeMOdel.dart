import 'package:devspark_landingpage/features/landingpageFeature/model/models/servisesModel.dart';
import 'package:devspark_landingpage/features/landingpageFeature/model/models/teamWorkModel.dart';
import 'package:devspark_landingpage/features/landingpageFeature/model/models/trackModel.dart';
import 'package:devspark_landingpage/features/landingpageFeature/model/models/whoAreModel.dart';

class HomeDataModel {
  final List<TrackModel> trackModelSection;
  final List<WhoAreModel> whoAreModelSection;
  final List<ServiceModel> servisesModelSection;
  final List<TeamWorkModel> teamWorkModelSection;

  HomeDataModel({
    required this.trackModelSection,
    required this.whoAreModelSection,
    required this.servisesModelSection,
    required this.teamWorkModelSection,
  });

  factory HomeDataModel.fromJson(Map<String, dynamic> json) {
    return HomeDataModel(
      trackModelSection: (json['trackModelSection'] as List)
          .map((e) => TrackModel.fromJson(e))
          .toList(),
      whoAreModelSection: (json['whoAreModelSection'] as List)
          .map((e) => WhoAreModel.fromJson(e))
          .toList(),
      servisesModelSection: (json['servisesModelSection'] as List)
          .map((e) => ServiceModel.fromJson(e))
          .toList(),
      teamWorkModelSection: (json['teamWorkModelSection'] as List)
          .map((e) => TeamWorkModel.fromJson(e))
          .toList(),
    );
  }
}
