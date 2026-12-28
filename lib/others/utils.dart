import 'dart:math';

import 'package:flutter/material.dart';
import 'package:mathfinity/others/constants.dart';
import 'package:mathfinity/others/states.dart';
import 'package:prefs/prefs.dart';

class Utils {
  static int getRandomNumber(int min, int max) {
    return min + Random().nextInt(max - min + 1);
  }

  static List<int> generateNumberArray(int start, int end,
      {bool shuffle = false}) {
    List<int> numbers = [];
    for (int i = start; i <= end; i++) {
      numbers.add(i);
    }

    if (shuffle) {
      numbers = Utils.shuffleArray<int>(numbers);
    }

    return numbers;
  }

  static List<T> shuffleArray<T>(List<T> array) {
    List<T> shuffledArray =
        List.from(array); // Make a copy of the original array
    shuffledArray.shuffle();
    return shuffledArray;
  }

  static getSavedSettings() async {
    await Prefs.init();
    int minNumber = Prefs.getInt(Constants.MIN_NUMBER_SP);
    int maxNumber = Prefs.getInt(Constants.MAX_NUMBER_SP);
    int maxTimer = Prefs.getInt(Constants.MAX_TIMER_SP);
    int gridRows = Prefs.getInt(Constants.NUM_OF_ROWS_SP);
    int gridColumns = Prefs.getInt(Constants.NUM_OF_COLS_SP);

    if (minNumber != 0) {
      states.state.setMinNumber(minNumber);
    }

    if (maxNumber != 0) {
      states.state.setMaxNumber(maxNumber);
    }

    if (maxTimer != 0) {
      states.state.setMaxTimer(maxTimer);
    }

    if (gridRows != 0) {
      states.state.setGridRows(gridRows);
    }

    if (gridColumns != 0) {
      states.state.setGridColumns(gridColumns);
    }

    // Load theme settings
    int themeModeIndex = Prefs.getInt(Constants.THEME_MODE_SP);
    int seedColorValue = Prefs.getInt(Constants.SEED_COLOR_SP);

    if (themeModeIndex != 0) {
      states.state.setThemeMode(ThemeMode.values[themeModeIndex]);
    }

    states.state.setMuted(Prefs.getBool(Constants.MUTED_SP));

    if (seedColorValue != 0) {
      states.state.setSeedColor(Color(seedColorValue));
    }

    states.state.setResults(
      getInitNumberList(
        states.state.gridColumns * states.state.gridRows,
      ),
    );
  }

  static saveSettings() {
    Prefs.setInt(Constants.MIN_NUMBER_SP, states.state.minNumber);
    Prefs.setInt(Constants.MAX_NUMBER_SP, states.state.maxNumber);
    Prefs.setInt(Constants.MAX_TIMER_SP, states.state.maxTimer);
    Prefs.setInt(Constants.NUM_OF_ROWS_SP, states.state.gridRows);
    Prefs.setInt(Constants.NUM_OF_COLS_SP, states.state.gridColumns);
    Prefs.setInt(Constants.THEME_MODE_SP, states.state.themeMode.index);
    Prefs.setInt(Constants.SEED_COLOR_SP, states.state.seedColor.toARGB32());
    Prefs.setBool(Constants.MUTED_SP, states.state.isMuted);
  }

  // Returns [count] different positive numbers in random order: [answer] and
  // wrong ones around it. The numbers form a few rows with the same spacing
  // between them (mostly 10, so last digits repeat), and [answer] can be any
  // one of them. So neither its size nor its last digit gives it away.
  static List<int> generateNumbersCloseTo(int answer, {int count = 4}) {
    final random = Random();
    final perRow = sqrt(count).ceil();

    // How many numbers are smaller than the answer. Real answers are never
    // below 1, so a small answer has room for only a few smaller ones.
    final rank = random.nextInt(max(1, min(count, answer)));

    while (true) {
      final step =
          random.nextBool() ? 10 : getRandomNumber(min(perRow, 10), 10);
      final offsets = (generateNumberArray(1, step - 1, shuffle: true)
              .take(perRow - 1)
              .toList()
            ..add(0))
        ..sort();
      int valueAt(int i) => step * (i ~/ perRow) + offsets[i % perRow];

      final smallest = answer - valueAt(rank);
      if (smallest < 1 && rank > 0) continue; // does not fit, try again

      return shuffleArray(List.generate(count, (i) => smallest + valueAt(i)));
    }
  }

  static List<int> getInitNumberList(int count) {
    if (count <= 0) return [];

    // Static array with the desired sequence
    List<int> baseNumbers = [
      12,
      34,
      56,
      78,
      90,
      13,
      24,
      57,
      68,
      79,
      91,
      23,
      45,
      67,
      89,
      10
    ];

    // Get the first `count` numbers, cycling through if necessary
    List<int> result = List.generate(
        count, (index) => baseNumbers[index % baseNumbers.length]);

    return result;
  }
}
