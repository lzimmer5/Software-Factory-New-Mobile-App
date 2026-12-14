/// Pure Dart tip calculation logic. No Flutter imports.

/// Tip percentage choices offered to the user.
const List<double> tipOptions = [10, 15, 20];

/// Parses a bill amount. Returns 0.0 for empty, non-numeric, NaN, infinite
/// or negative input.
double parseAmount(String text) {
  final trimmed = text.trim();
  if (trimmed.isEmpty) {
    return 0.0;
  }
  final value = double.tryParse(trimmed);
  if (value == null || value.isNaN || value.isInfinite || value < 0) {
    return 0.0;
  }
  return value;
}

/// Parses a number of people. Returns 0 for empty, non-integer or negative
/// input.
int parsePeople(String text) {
  final trimmed = text.trim();
  if (trimmed.isEmpty) {
    return 0;
  }
  final value = int.tryParse(trimmed);
  if (value == null || value < 0) {
    return 0;
  }
  return value;
}

/// Holds the result of a tip calculation.
class TipResult {
  final double tip;
  final double total;
  final double perPerson;

  const TipResult({
    required this.tip,
    required this.total,
    required this.perPerson,
  });
}

/// Calculates the tip, total and per-person amount from raw input text.
/// If the bill or the number of people is invalid (0), all results are 0.
TipResult calculateTip({
  required String billText,
  required String peopleText,
  required double tipPercent,
}) {
  final bill = parseAmount(billText);
  final people = parsePeople(peopleText);

  if (bill == 0 || people == 0) {
    return const TipResult(tip: 0, total: 0, perPerson: 0);
  }

  final tip = bill * tipPercent / 100;
  final total = bill + tip;
  final perPerson = total / people;

  return TipResult(tip: tip, total: total, perPerson: perPerson);
}

/// Formats a value with exactly 2 decimals, e.g. 3 -> '3.00'.
String formatMoney(double value) {
  return value.toStringAsFixed(2);
}
