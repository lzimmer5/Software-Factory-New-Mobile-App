import 'package:flutter_test/flutter_test.dart';
import 'package:factory_app/tip_calculator.dart';

void main() {
  test('bill 100, 4 people, 15% gives tip 15.00, total 115.00, per person 28.75', () {
    final result = calculateTip(
      billText: '100',
      peopleText: '4',
      tipPercent: 15,
    );
    expect(result.tip, closeTo(15.0, 0.001));
    expect(result.total, closeTo(115.0, 0.001));
    expect(result.perPerson, closeTo(28.75, 0.001));
  });

  test('empty input gives 0.00 for all results', () {
    final result = calculateTip(
      billText: '',
      peopleText: '',
      tipPercent: 15,
    );
    expect(formatMoney(result.tip), '0.00');
    expect(formatMoney(result.total), '0.00');
    expect(formatMoney(result.perPerson), '0.00');
  });

  test('non-numeric input gives 0.00 for all results', () {
    final result = calculateTip(
      billText: 'abc',
      peopleText: 'xyz',
      tipPercent: 20,
    );
    expect(formatMoney(result.tip), '0.00');
    expect(formatMoney(result.total), '0.00');
    expect(formatMoney(result.perPerson), '0.00');
  });

  test('negative and zero bill or people give 0.00 for all results', () {
    final negativeBill = calculateTip(
      billText: '-50',
      peopleText: '2',
      tipPercent: 10,
    );
    expect(formatMoney(negativeBill.tip), '0.00');
    expect(formatMoney(negativeBill.total), '0.00');
    expect(formatMoney(negativeBill.perPerson), '0.00');

    final zeroPeople = calculateTip(
      billText: '50',
      peopleText: '0',
      tipPercent: 10,
    );
    expect(formatMoney(zeroPeople.tip), '0.00');
    expect(formatMoney(zeroPeople.total), '0.00');
    expect(formatMoney(zeroPeople.perPerson), '0.00');

    final negativePeople = calculateTip(
      billText: '50',
      peopleText: '-3',
      tipPercent: 10,
    );
    expect(formatMoney(negativePeople.perPerson), '0.00');
  });

  test('formatMoney formats with exactly 2 decimals', () {
    expect(formatMoney(3), '3.00');
  });
}
