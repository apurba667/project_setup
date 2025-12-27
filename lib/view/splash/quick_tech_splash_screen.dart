
import '../../const/const.dart';


class QuickTechSplashScreen extends StatefulWidget {

  const QuickTechSplashScreen({super.key,});

  @override
  State<QuickTechSplashScreen> createState() => _QuickTechSplashScreenState();
}

class _QuickTechSplashScreenState extends State<QuickTechSplashScreen> {
  final authController = locator.get<QuickTechAuthController>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 3));
      authController.apiCall();
      authController.navigateToNextScreen();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: QuickTechAppColors.mainColor,
      body: Center(
        child: SizedBox(
            width: width * 0.5, height: Get.height*0.4, child: SvgPicture.asset(
          'assets/images/bonsai-garden-gardening-svgrepo-com.svg',
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        )),
      ),
    );
  }
}