import 'package:flutter/widgets.dart';

class Responsive {
  final BuildContext context;
  late final Size _size;
  late final double width;
  late final double height;

  Responsive(this.context) {
    _size = MediaQuery.of(context).size;
    width = _size.width;
    height = _size.height;
  }

  double wp(double percent) => width * percent / 100;

  double hp(double percent) => height * percent / 100;
}
