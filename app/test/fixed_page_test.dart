import 'package:flutter/rendering.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mynote/fixed_page.dart';
import 'package:mynote/main.dart';
import 'package:mynote/overflow_check.dart';
import 'package:mynote/page_spec.dart';

Future<void> loadFont() async {
  final loader = FontLoader(PageSpec.fontFamily)
    ..addFont(rootBundle.load('assets/fonts/NotoSansKR.ttf'));
  await loader.load();
}

Future<List<String>> renderedLines(WidgetTester t, Size screen) async {
  t.view.physicalSize = screen;
  t.view.devicePixelRatio = 1;
  await t.pumpWidget(MaterialApp(
    home: Scaffold(
      body: Center(child: FixedPage(child: Text(sampleText, style: PageSpec.body))),
    ),
  ));
  final para = t.renderObject<RenderParagraph>(find.byType(RichText).last);
  // 렌더된 문단의 줄 수와 크기(논리 좌표)를 문자열로 기록
  final lines = para.getBoxesForSelection(
      TextSelection(baseOffset: 0, extentOffset: sampleText.length));
  return [
    '${para.size.width}x${para.size.height}',
    ...lines.map((b) => '${b.left.toStringAsFixed(2)},${b.top.toStringAsFixed(2)},'
        '${b.right.toStringAsFixed(2)},${b.bottom.toStringAsFixed(2)}')
  ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadFont);

  testWidgets('화면 크기가 달라도 페이지 내부 줄바꿈·좌표가 같다', (t) async {
    final phone = await renderedLines(t, const Size(390, 844));
    final pc = await renderedLines(t, const Size(1920, 1080));
    expect(pc, phone);
    expect(phone.length, greaterThan(3)); // 여러 줄로 나뉘었는지
  });

  testWidgets('화면에서는 페이지가 비율을 유지한 채 확대·축소된다', (t) async {
    t.view.physicalSize = const Size(390, 844);
    t.view.devicePixelRatio = 1;
    await t.pumpWidget(const MaterialApp(
        home: Scaffold(body: Center(child: FixedPage(child: SizedBox())))));
    final rb = t.renderObject<RenderBox>(find.byType(Container).first);
    final tl = rb.localToGlobal(Offset.zero);
    final br = rb.localToGlobal(Offset(rb.size.width, rb.size.height));
    final w = br.dx - tl.dx, h = br.dy - tl.dy; // 화면상(스케일 적용) 크기
    expect(w / h, closeTo(PageSpec.width / PageSpec.height, 0.01));
    expect(w, lessThanOrEqualTo(390));
    expect(w, lessThan(PageSpec.width)); // 실제로 축소됨
  });

  test('페이지 넘침 계산: 짧은 글은 들어가고 긴 글은 넘친다', () async {
    final short = measureText('안녕하세요');
    expect(short.fitsOnPage, isTrue);
    final long = measureText(('가나다라마바사 ' * 20 + '\n') * 40);
    expect(long.fitsOnPage, isFalse);
    expect(long.firstOverflowOffset, isNotNull);
  });
}
