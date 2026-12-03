import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/core/util/user_local_storage.dart';

import 'package:red_donor_info_flutter/features/auth/data/models/login_response_model.dart';

class UserCubit extends Cubit<Userdatum?> {
  UserCubit() : super(null);

  void loadUser() async {
    final user = await UserLocalStorage.loadUser();
    emit(user);
  }

  void setUser(Userdatum user) async {
    await UserLocalStorage.saveUser(user);
    emit(user);
  }

  void logout() async {
    await UserLocalStorage.clearUser();
    emit(null);
  }

}
