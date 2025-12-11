import 'package:proj_using_mvvm/data/network/baseApiService.dart';
import 'package:proj_using_mvvm/data/network/networkApiService.dart';
import 'package:proj_using_mvvm/res/components/app_url.dart';

class AuthRepository {
  BaseApiService _apiServices = Networkapiservice();

  Future<dynamic> loginApi(dynamic data) async {
    try {
      dynamic response =
          await _apiServices.getPostApiResponse(AppUrl.loginurl, data,AppUrl.apiKey);
      return response;
    } catch (e) {
      throw e;
    }
  }

  Future<dynamic> signupApi(dynamic data) async {
    try {
      dynamic response =
          await _apiServices.getPostApiResponse(AppUrl.registerurl, data,AppUrl.apiKey);
      return response;
    } catch (e) {
      throw e;
    }
  }
}
