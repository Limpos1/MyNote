import 'package:flutter/material.dart';
import 'page_spec.dart';

/// 고정 논리 크기의 페이지를 화면 크기에 맞춰 통째로 확대·축소한다.
/// 내부 레이아웃은 화면 크기와 무관하므로 줄바꿈과 좌표가 기기마다 같다.
class FixedPage extends StatelessWidget {
  const FixedPage({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.contain,
      child: Container(
        width: PageSpec.width,
        height: PageSpec.height,
        padding: PageSpec.margin,
        decoration: const BoxDecoration(color: Colors.white, boxShadow: [
          BoxShadow(blurRadius: 8, color: Color(0x33000000)),
        ]),
        child: child,
      ),
    );
  }
}
