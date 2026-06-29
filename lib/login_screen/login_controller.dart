import 'package:form_details/dashboard/local_storage.dart';
import 'package:form_details/model/user_model.dart';
import 'package:form_details/utils/app_routs.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final selectedRole = 'Teacher'.obs;
  final LocalStorage localStorage = LocalStorage();

  Future<void> login({required String email, required String password}) async {
    final trimmedEmail = email.trim();
    final trimmedPassword = password.trim();

    if (trimmedEmail.isEmpty || trimmedPassword.isEmpty) {
      Get.snackbar('Missing details', 'Please enter email and password.');
      return;
    }

    final user = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: trimmedEmail,
      password: trimmedPassword,
      role: selectedRole.value,
    );

    localStorage.saveUser(user);

    if (selectedRole.value == 'Teacher') {
      Get.offNamed(AppRouts.teacherDashboard);
    } else {
      Get.offNamed(AppRouts.studentDashboard);
    }
  }
}
