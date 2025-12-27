


import '../const/const.dart';

class LoaderUtils {
  Widget showLoading() {
    return SizedBox(
      height: 100.h,
      width: 200.w,
      child:  Center(
        child: SpinKitChasingDots(color: QuickTechAppColors.mainColor),
      ),
    );
  }

  showGetLoading() {
    Get.isDialogOpen ?? true
        ? const Offstage()
        : Get.dialog(
         Center(
          child: SpinKitChasingDots(color: QuickTechAppColors.mainColor),
        ),
        barrierDismissible: false);
  }

  hideGetLoading() {
    if (Get.isDialogOpen ?? false) Get.back();
  }
}
