import 'package:flutter/material.dart';
import 'fixed_page.dart';
import 'overflow_check.dart';
import 'page_spec.dart';

const sampleText =
    '실제 종이 노트처럼 책장을 구성하고 고정된 페이지를 넘기며 기록하는 개인용 노트 애플리케이션. '
    'PC와 스마트폰에서 동일한 노트를 열람·편집하고 마지막 열람 위치까지 이어서 사용할 수 있다. '
    'The quick brown fox jumps over the lazy dog 1234567890. '
    '줄바꿈과 객체 좌표는 기기 화면 크기와 무관하게 유지되어야 한다.';

void main() => runApp(const SpikeApp());

class SpikeApp extends StatelessWidget {
  const SpikeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'MyNote 기술 검증',
        theme: ThemeData(fontFamily: PageSpec.fontFamily),
        home: const SpikePage(),
      );
}

class SpikePage extends StatelessWidget {
  const SpikePage({super.key});
  @override
  Widget build(BuildContext context) {
    final fit = measureText(sampleText * 3);
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
          title: Text('고정 페이지 검증 · ${fit.lineCount}줄 · '
              '${fit.fitsOnPage ? "한 페이지에 들어감" : "넘침"}')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Center(
          child: FixedPage(child: Text(sampleText * 3, style: PageSpec.body)),
        ),
      ),
    );
  }
}
