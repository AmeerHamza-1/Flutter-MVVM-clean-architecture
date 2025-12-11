import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:proj_using_mvvm/model/user_model.dart';
import 'package:proj_using_mvvm/repository/auth_repository.dart';
import 'package:proj_using_mvvm/utils/routes/routes_name.dart';
import 'package:proj_using_mvvm/utils/utils.dart';
import 'package:proj_using_mvvm/viewmodel/user_view_model.dart';
import 'package:provider/provider.dart';

class AuthViewModel with ChangeNotifier {
  final _myrepo = AuthRepository();
  bool _Loading = false;
  bool _signUpLoading = false;

  bool get Loading => _Loading;
  bool get signUpLoading => _signUpLoading;

  setLoading(bool value) {
    _Loading = value;
    notifyListeners();
  }

  setsignUpLoading(bool value) {
    _signUpLoading = value;
    notifyListeners();
  }

  Future<void> loginApi(dynamic data, BuildContext context) async {
    setLoading(true);
    _myrepo.loginApi(data).then((value) {
      setLoading(false);
      final userPrefrence = Provider.of<UserViewModel>(context, listen: false);
      userPrefrence.saveUser(UserModel(token: value['token'].toString()));
      Utils.flushBarErrorMessage("Login Succesfuly", context);
      Navigator.pushNamed(context, RoutesName.home);
      if (kDebugMode) {
        print(value.toString());
      }
    }).onError((error, StackTrace) {
      setLoading(false);
      Utils.flushBarErrorMessage(error.toString(), context);
      if (kDebugMode) {
        print(error.toString());
      }
    });
  }

  Future<void> signUpApi(dynamic data, BuildContext context) async {
    setsignUpLoading(true);
    _myrepo.signupApi(data).then((value) {
      setsignUpLoading(false);
      Utils.flushBarErrorMessage("Sign Up Succesfuly", context);
      Navigator.pushNamed(context, RoutesName.home);
      if (kDebugMode) {
        print(value.toString());
      }
    }).onError((error, StackTrace) {
      setsignUpLoading;
      Utils.flushBarErrorMessage(error.toString(), context);
      if (kDebugMode) {
        print(error.toString());
      }
    });
  }
}
