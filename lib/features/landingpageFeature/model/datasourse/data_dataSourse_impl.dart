import 'package:devspark_landingpage/core/json_services/jsonReader.dart';
import 'package:devspark_landingpage/features/landingpageFeature/model/datasourse/data_dataSourse_abs.dart';
import 'package:devspark_landingpage/features/landingpageFeature/model/models/homeMOdel.dart';

class DataDatasourseImpl implements DataDatasourseAbs {
  @override
  final JsonReader jsonReader;
  DataDatasourseImpl({required this.jsonReader});
  Future<HomeDataModel> fetchData() async {
    final Map<String, dynamic> data = await jsonReader.loadJsonData();
    HomeDataModel dataE = HomeDataModel.fromJson(data);
    return dataE;
  }
}
