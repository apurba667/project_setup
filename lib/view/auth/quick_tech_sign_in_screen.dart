
import '../../const/const.dart';



class QuickTechSignInScreen extends StatelessWidget {
   QuickTechSignInScreen({super.key});
  final controller = locator.get<QuickTechAuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: QuickTechCustomAppbar(title: 'Sign in',),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  8.verticalSpace,

                  30.verticalSpace,
                  SvgPicture.asset(
                    'assets/images/check.svg',
                    height: 44.h,
                  ),
                  20.verticalSpace,
                  Text(
                    'Enter your Mobile Phone Number',
                    style: QuickTechAppTextStyle.headline2().copyWith(fontWeight: FontWeight.normal),
                  ),
                  5.verticalSpace,
                  Text(
                    'Use your mobile phone to Sign in with your existing account',
                    style: QuickTechAppTextStyle.bodyText3().copyWith(
                      fontSize: 22
                    ),
                  ),
                  10.verticalSpace,
                   QuickTechCustomTextField(
                    title: 'Phone Number *',
                    hintText: '01xxxxxxxxxx',
                    keyboardType: TextInputType.number,
                    controller: controller.phoneController,
                  ),
                  10.verticalSpace,
                   Obx(()=>QuickTechCustomTextField(
                     title: 'Password *',
                     hintText: '******',
                     isPass:controller.isShowPassword.value?false: true,
                     suffixIcon: GestureDetector(
                         onTap: (){
                           controller.isShowPassword.value = !controller.isShowPassword.value;
                         },
                         child:  Icon(controller.isShowPassword.value? Icons.visibility_off: Icons.visibility,color: QuickTechAppColors.grey,)),
                     controller: controller.passwordController,
                   ),),
                  20.verticalSpace,

                ],
              ),
            ),
            const Spacer(),
            QuickTechCustomButton(onTab: () {
              controller.login();
            }, color: QuickTechAppColors.mainColor,)
          ],
        ),
      ),
    );
  }
}
