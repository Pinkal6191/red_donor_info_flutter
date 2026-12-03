import 'package:fluttertoast/fluttertoast.dart';

class Utils{
  static DateTime? _lastToastTime;

  static void showToast(String msg) {

    if (msg.isEmpty || msg == 'null') {
      return;
    }

    if (_lastToastTime == null ||
        DateTime.now().difference(_lastToastTime!) > const Duration(seconds: 1, milliseconds: 300)) {
      _lastToastTime = DateTime.now();
      Fluttertoast.showToast(msg: msg, toastLength: Toast.LENGTH_LONG);
    }
  }
  static String stripHtmlTags(String htmlText) {
    final regex = RegExp(r'<[^>]*>', multiLine: true, caseSensitive: true);
    return htmlText.replaceAll(regex, '').trim();
  }
}
