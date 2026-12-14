import 'package:flutter/material.dart';
import 'page_spec.dart';

/// 페이지 넘침 정책 검증용: 텍스트가 한 페이지에 들어가는지, 어디서 잘리는지 계산한다.
class PageFit {
  PageFit(this.lineCount, this.fitsOnPage, this.firstOverflowOffset);
  final int lineCount;
  final bool fitsOnPage;

  /// 페이지에 들어가지 않는 첫 글자 위치 (모두 들어가면 null).
  final int? firstOverflowOffset;
}

PageFit measureText(String text, {TextStyle style = PageSpec.body}) {
  final tp = TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
  )..layout(maxWidth: PageSpec.contentWidth);
  final lines = tp.computeLineMetrics();
  final fits = tp.height <= PageSpec.contentHeight;
  int? offset;
  if (!fits) {
    offset = tp
        .getPositionForOffset(Offset(0, PageSpec.contentHeight))
        .offset;
  }
  return PageFit(lines.length, fits, offset);
}

/// 줄 단위 분할: 각 줄의 텍스트를 반환 (기기 간 줄바꿈 비교용).
List<String> lineBreaks(String text, {TextStyle style = PageSpec.body}) {
  final tp = TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
  )..layout(maxWidth: PageSpec.contentWidth);
  final out = <String>[];
  var start = 0;
  for (final m in tp.computeLineMetrics()) {
    final end = tp
        .getPositionForOffset(Offset(m.width, m.baseline - m.ascent + m.height / 2))
        .offset;
    out.add(text.substring(start, end.clamp(start, text.length)));
    start = end;
  }
  return out;
}
