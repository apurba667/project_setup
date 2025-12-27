import '../../const/const.dart';

class QuickTechCustomAppbar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  const QuickTechCustomAppbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: GestureDetector(
        onTap: () {
          Get.back();
        },
        child: Icon(
          Icons.arrow_back_ios,
          size: 22.h,
        ),
      ),
      title: Text(
        title,
        style: QuickTechAppTextStyle.headline2(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
