// Checks the wrong-answer list for the grid: the right count, all different.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mathfinity/others/utils.dart';

void main() {
  test('answer list has the requested number of different numbers', () {
    final list = Utils.generateNumbersCloseTo(276, count: 16);
    expect(list.length, 16);
    expect(list.toSet().length, 16);
  });

  // Plays many questions of each kind the game asks (numbers 2 to 99, answers
  // up to 500, divisions up to 20) on every grid size from 2x2 to 4x4.
  test('the right answer cannot be found by its place on the board', () {
    final answers = <String, List<int>>{'+': [], '-': [], 'X': [], '/': []};
    for (int a = 2; a <= 99; a++) {
      for (int b = 2; b < a; b++) {
        answers['+']!.add(a + b);
        answers['-']!.add(a - b);
        if (a * b <= 500) answers['X']!.add(a * b);
        if (a % b == 0 && a ~/ b <= 20) answers['/']!.add(a ~/ b);
      }
    }

    const perKind = 4000;
    for (final count in [4, 6, 8, 9, 12, 16]) {
      final all = List.filled(count, 0); // size position -> times seen
      final roomy = List.filled(count, 0); // same, where every position fits
      int sameDigit = 0;
      answers.forEach((op, list) {
        for (int i = 0; i < perKind; i++) {
          final answer = list[Utils.getRandomNumber(0, list.length - 1)];
          final board = Utils.generateNumbersCloseTo(answer, count: count);
          final why = '$op answer $answer board $board';
          expect(board.length, count, reason: why);
          expect(board.toSet().length, count, reason: why);
          expect(board.where((n) => n == answer).length, 1, reason: why);
          expect(board.every((n) => n > 0), isTrue, reason: why);
          final position = board.where((n) => n < answer).length;
          all[position]++;
          if (answer >= count) roomy[position]++;
          if (board.any((n) => n != answer && n % 10 == answer % 10)) sameDigit++;
        }
      });

      String percent(List<int> l) {
        final total = l.reduce((a, b) => a + b);
        return l.map((n) => (100 * n / total).toStringAsFixed(1)).join(' ');
      }

      // ignore: avoid_print
      print('$count answers, smallest to largest, %: all ${percent(all)}'
          ' | answer >= $count: ${percent(roomy)}'
          ' | same last digit on ${100 * sameDigit ~/ (4 * perKind)}% of boards');

      // With room on both sides every position is equally likely.
      final fair = roomy.reduce((a, b) => a + b) / count;
      for (final n in roomy) {
        expect(n, inInclusiveRange(fair * 0.75, fair * 1.25));
      }
      // Small answers (14 / 7 = 2) can only be near the small end, because
      // zero and minus numbers are never right. No position may win often.
      for (final n in all) {
        expect(n / (4 * perKind), inInclusiveRange(0.5 / count, 2.5 / count));
      }
    }
  });

  // The app's text uses the bundled Varela Round font: it must be listed in
  // pubspec.yaml and the file must exist, or every screen silently falls back.
  test('the Varela Round font is bundled', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec, contains('family: VarelaRound'));
    expect(File('assets/fonts/VarelaRound-Regular.ttf').existsSync(), isTrue);
  });
}
