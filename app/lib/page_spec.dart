import 'package:flutter/material.dart';

/// 기기와 무관한 고정 논리 페이지 규격 (A4 비율, 논리 단위 pt).
/// 줄바꿈은 항상 이 크기 기준으로 계산하고, 화면에는 통째로 확대·축소한다.
class PageSpec {
  static const double width = 595;
  static const double height = 842;
  static const EdgeInsets margin = EdgeInsets.fromLTRB(48, 56, 48, 56);
  static const String fontFamily = 'NotoSansKR';
  static const TextStyle body = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 1.6,
    color: Colors.black87,
  );
  static double get contentWidth => width - margin.horizontal;
  static double get contentHeight => height - margin.vertical;
}
