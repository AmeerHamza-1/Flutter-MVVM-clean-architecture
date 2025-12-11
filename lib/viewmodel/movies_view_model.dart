import 'package:flutter/material.dart';
import 'package:proj_using_mvvm/data/response/api_response.dart';
import 'package:proj_using_mvvm/model/movies_model.dart';
import 'package:proj_using_mvvm/repository/movies_repository.dart';

class MoviesViewModel with ChangeNotifier {
  final _myrepo = MoviesRepository();
  ApiResponse<MoviesModel> movies = ApiResponse.loading();
  setMovies(ApiResponse<MoviesModel> response) {
    movies = response;
    notifyListeners();
  }

  Future<void> fetchMoviesApi() async {
    setMovies(ApiResponse.loading());
    _myrepo.fetchMovies().then((value) {
      setMovies(ApiResponse.completed(value));
    }).onError((error, StackTrace) {
      setMovies(ApiResponse.error(error.toString()));
    });
  }
}
