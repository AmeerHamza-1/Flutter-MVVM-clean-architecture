import 'package:flutter/material.dart';
import 'package:proj_using_mvvm/model/user_model.dart';
import 'package:proj_using_mvvm/utils/routes/routes_name.dart';
import 'package:proj_using_mvvm/viewmodel/user_view_model.dart';

class SplashServices {
  Future<UserModel> getUserData() {
    return UserViewModel().getUser();
  }

  void checkAuthentication(BuildContext context) {
    getUserData().then((value) async {
      if (value.token == 'null' || value.token == '') {
        await Future.delayed(const Duration(seconds: 3));
        Navigator.pushNamed(context, RoutesName.login);
      } else {
        await Future.delayed(const Duration(seconds: 3));
        Navigator.pushNamed(context, RoutesName.home);
      }
    });
  }
}
