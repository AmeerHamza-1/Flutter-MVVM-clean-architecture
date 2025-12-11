import 'package:proj_using_mvvm/data/network/baseApiService.dart';
import 'package:proj_using_mvvm/data/network/networkApiService.dart';
import 'package:proj_using_mvvm/model/movies_model.dart';
import 'package:proj_using_mvvm/res/components/app_url.dart';

class MoviesRepository {
   BaseApiService _apiServices = Networkapiservice();
Future<MoviesModel> fetchMovies() async {
    try {
      dynamic response =
          await _apiServices.getGetApiResponse(AppUrl.moviesEndPoint);
      return response=MoviesModel.fromJson(response);
    } catch (e) {
      throw e;
    }
  }
}