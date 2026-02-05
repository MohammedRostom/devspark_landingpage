import 'package:bloc/bloc.dart';
import 'package:devspark_landingpage/core/json_services/jsonReader.dart';
import 'package:devspark_landingpage/features/landingpageFeature/model/datasourse/data_dataSourse_abs.dart';
import 'package:devspark_landingpage/features/landingpageFeature/model/datasourse/data_dataSourse_impl.dart';
import 'package:devspark_landingpage/features/landingpageFeature/model/models/homeMOdel.dart';
import 'package:meta/meta.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:html' as html;
part 'cubit_state.dart';

class CubitCubit extends Cubit<CubitState> {
  CubitCubit() : super(CubitInitial());
  final DataDatasourseAbs dataDatasourseAps = DataDatasourseImpl(
    jsonReader: JsonReader(),
  );
  Future<void> getData() async {
    try {
      emit(HomeLoading());
      final HomeDataModel dataModel = await dataDatasourseAps.fetchData();
      emit(HomeLoaded(homeData: dataModel));
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }

  Future<void> openLink({required urlPath}) async {
    final Uri url = Uri.parse(urlPath);
    html.window.open(urlPath, '_blank');
    // if (!await launchUrl(
    //   url,
    //   mode: LaunchMode.externalApplication, // موبايل
    //   webOnlyWindowName: '_blank', // ويب (تاب جديدة)
    // ))
    emit(HomeLoading());
    {
      throw 'Could not launch $url';
    }
  }
}
