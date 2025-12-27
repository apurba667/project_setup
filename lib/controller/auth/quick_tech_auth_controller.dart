


import 'package:project_setup/view/auth/quick_tech_sign_in_screen.dart';

import '../../const/const.dart';

class QuickTechAuthController extends GetxController{

  final box = GetStorage();
  RxBool isShowPassword  = RxBool(false);
  RxInt selectedIndex = RxInt(0);
  navigateToNextScreen() async {

    var token = box.read(StorageKeys.userId);
    debugPrint('getting token :: $token');

    Future.delayed(const Duration(seconds: 1), () async {
      if (token == null || token.isEmpty) {
        Get.to(()=>QuickTechSignInScreen());
      } else {
        Get.to(()=>QuickTechHomeScreen());
      }
    });

  }
  apiCall()async{
    var userData = GetStorage().read(StorageKeys.userId);

    Future.value([

    ]);
    if (userData != null) {

    }
  }


  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  var loginResponseData = QuickTechLoginResponse().obs;

  Future<void> login()async{
    if(phoneController.text.trim().isEmpty){
      ToastUtils.showWarningToast('Please Enter Your Phone Number');
      return;
    }
    else if(passwordController.text.trim().isEmpty){
      ToastUtils.showWarningToast('PLease Enter Your Password');
      return;
    }

    var body = {
      "phone": phoneController.text,
      "password": passwordController.text
    };
    LoaderUtils().showGetLoading();
    var responseBody = await CoreService().postWithoutAuth(url: userLoginUrl,body: body);
    LoaderUtils().hideGetLoading();
    if(responseBody !=null){
      loginResponseData.value = QuickTechLoginResponse.fromJson(responseBody);
      GetStorage().write(StorageKeys.accessToken, loginResponseData.value.token);
      ToastUtils.showSuccessToast(loginResponseData.value.message??'');
      selectedIndex.value = 0;
      Get.offAll(()=>QuickTechSplashScreen());
    }
    else{
      return;
    }
  }
}