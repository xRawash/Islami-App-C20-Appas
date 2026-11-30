import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

extension ContextExtension on BuildContext {
  double get getWidth => ScreenUtilPlus().screenWidth;

  double get getHeight => ScreenUtilPlus().screenHeight;
}
