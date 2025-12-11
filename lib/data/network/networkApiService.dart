import 'dart:convert';
import 'dart:io';

import 'package:proj_using_mvvm/data/app_exception.dart';
import 'package:proj_using_mvvm/data/network/baseApiService.dart';
import 'package:http/http.dart' as http;

class Networkapiservice extends BaseApiService {
  @override
  Future getGetApiResponse(String url) async {
    dynamic respnseJson;
    try {
      final response =
          await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
      respnseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException("No internet connection");
    }
    return respnseJson;
  }

  @override
  Future getPostApiResponse(String url, dynamic data, String apikey) async {
    dynamic respnseJson;
    try {
      final response = await http
          .post(Uri.parse(url),
          body: data,
          headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
            'x-api-key': apikey ?? "",
          },
          )
          .timeout(const Duration(seconds: 10));
      respnseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException("No internet connection");
    }
    return respnseJson;
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw BadRequestException(response.body.toString());
      case 404:
        throw UnauthorizedException(response.body.toString());
      default:
        throw FetchDataException(
            "Error occured while communicating with server" +
                " with status code " +
                response.body.toString());
    }
  }
}
