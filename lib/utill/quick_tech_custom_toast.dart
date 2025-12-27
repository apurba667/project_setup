
import '../const/const.dart';

class ToastUtils {
  static void showErrorToast(String message) {
    _showToast(
      message: message,
      backgroundColor: Colors.red,
      icon: '❌',
    );
  }

  static void showWarningToast(String message) {
    _showToast(
      message: message,
      backgroundColor: Colors.orange,
      icon: '⚠️',
    );
  }

  static void showSuccessToast(String message) {
    _showToast(
      message: message,
      backgroundColor: Colors.green,
      icon: '✓',
    );
  }

  static void _showToast({
    required String message,
    required Color backgroundColor,
    required String icon,
  }) {
    Fluttertoast.showToast(
      msg: "$icon $message",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 3,
      backgroundColor: backgroundColor,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }
}