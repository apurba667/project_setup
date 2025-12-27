
import 'const/const.dart';

final locator = GetIt.instance;

void setUp() {

  locator.registerLazySingleton<QuickTechAuthController>(
    () => QuickTechAuthController(),
  );



}
