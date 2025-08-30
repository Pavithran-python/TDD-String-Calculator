import 'package:calculator/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  late StringCalculator calc;
  setUp(() => calc = StringCalculator());

  /*group('Failure-case (RED) examples', () {
    test('RED: missing newline after custom header', () {
      expect(() => calc.add('//;12'), throwsA(isA<FormatException>()));
    });
    test('RED: empty custom header', () {
      expect(() => calc.add('//\n1'), throwsA(isA<FormatException>()));
    });
    test('RED: unterminated bracket header', () {
      expect(() => calc.add('//[**\n1**2'), throwsA(isA<FormatException>()));
    });
    test('RED: empty bracket "[]" is invalid', () {
      expect(() => calc.add('//[]\n1'), throwsA(isA<FormatException>()));
    });
    test('RED: non-numeric token should throw', () {
      expect(() => calc.add('1,a,3'), throwsA(isA<FormatException>()));
    });
    test('RED: non-numeric with custom delimiter', () {
      expect(() => calc.add('//[--]\n1--b--3'), throwsA(isA<FormatException>()));
    });
    test('RED: whitespace-only input is invalid', () {
      expect(() => calc.add('   '), throwsA(isA<FormatException>()));
    });
    test('RED: trailing delimiter not allowed (choose policy)', () {
      expect(() => calc.add('1,2,'), throwsA(isA<FormatException>()));
    });
  });*/


  group('Basics', () {
    test('empty string -> 0', () => expect(calc.add(''), 0));
    test('single number "7" -> 7', () => expect(calc.add('7'), 7));
    test('single number "0" -> 0', () => expect(calc.add('0'), 0));
    test('two numbers "1,2" -> 3', () => expect(calc.add('1,2'), 3));
    test('many numbers "1,2,3,4,5" -> 15', () => expect(calc.add('1,2,3,4,5'), 15));
    test('many numbers "10,20,30,40" -> 100', () => expect(calc.add('10,20,30,40'), 100));
    test('zeros in between "0,1,0,2" -> 3', () => expect(calc.add('0,1,0,2'), 3));
    test('trims spaces " 3 , 4 " -> 7', () => expect(calc.add(' 3 , 4 '), 7));
    test('mixed small positives "2,5,8" -> 15', () => expect(calc.add('2,5,8'), 15));
    test('upper bound within basics "999,1" -> 1000', () => expect(calc.add('999,1'), 1000));
  });

  // NEWLINES
  group('Newlines', () {
    test(r'"1\n2,3" -> 6', () => expect(calc.add('1\n2,3'), 6));
    test(r'"1,2\n3,4" -> 10', () => expect(calc.add('1,2\n3,4'), 10));
    test(r'"10\n20\n30" -> 60', () => expect(calc.add('10\n20\n30'), 60));
    test(r'"5\n0,0" -> 5', () => expect(calc.add('5\n0,0'), 5));
    test(r'"7\n8" -> 15', () => expect(calc.add('7\n8'), 15));
    test(r'"1\n2\n3,4,5" -> 15', () => expect(calc.add('1\n2\n3,4,5'), 15));
    test(r'"100\n200,300" -> 600', () => expect(calc.add('100\n200,300'), 600));
    test(r'"1,2\n3\n4,5" -> 15', () => expect(calc.add('1,2\n3\n4,5'), 15));
    test(r'"0\n0,0\n0" -> 0', () => expect(calc.add('0\n0,0\n0'), 0));
    test(r'"999\n1" -> 1000', () => expect(calc.add('999\n1'), 1000));
  });

  // CUSTOM DELIMITERS
  group('Custom delimiters', () {
    test(r'single char: "//;\n1;2" -> 3', () => expect(calc.add('//;\n1;2'), 3));
    test(r'single char + newline: "//;\n1;2\n3" -> 6', () => expect(calc.add('//;\n1;2\n3'), 6));
    test(r'any-length: "//[***]\n1***2***3" -> 6', () => expect(calc.add('//[***]\n1***2***3'), 6));
    test(r'multiple: "//[*][%]\n1*2%3" -> 6', () => expect(calc.add('//[*][%]\n1*2%3'), 6));
    test(r'multiple long: "//[***][%%]\n1***2%%3" -> 6', () => expect(calc.add('//[***][%%]\n1***2%%3'), 6));
    test(r'mix default + custom: "//[;][|]\n1;2|3,4" -> 10', () => expect(calc.add('//[;][|]\n1;2|3,4'), 10));
    test(r'overlapping long: "//[**][***]\n1**2***3" -> 6', () => expect(calc.add('//[**][***]\n1**2***3'), 6));
    test(r'regex meta single: "//^\n2^3^4" -> 9', () => expect(calc.add('//^\n2^3^4'), 9));
    test(r'regex meta long: "//[.]\n1.2.3" -> 6', () => expect(calc.add('//[.]\n1.2.3'), 6));
    test(r'multi long + newline: "//[--][+++]\n1--2+++3\n4" -> 10', () => expect(calc.add('//[--][+++]\n1--2+++3\n4'), 10));
  });

  // NEGATIVES
  group('Negatives', () {
    test('single negative "-1" throws', () {
      expect(() => calc.add('-1'), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('-1'))));
    });
    test(r'"1,-2,3" throws includes -2', () {
      expect(() => calc.add('1,-2,3'), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('-2'))));
    });
    test(r'"1,-2,-3" lists both', () {
      expect(() => calc.add('1,-2,-3'), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('-2, -3'))));
    });
    test(r'custom delim with negative: "//;\n-1;2" lists -1', () {
      expect(() => calc.add('//;\n-1;2'), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('-1'))));
    });
    test(r'long custom with negatives: "//[***]\n-1***-2***3" lists both', () {
      expect(() => calc.add('//[***]\n-1***-2***3'), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('-1, -2'))));
    });
    test(r'newline combo "0,-5\n6" lists -5', () {
      expect(() => calc.add('0,-5\n6'), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('-5'))));
    });
    test(r'multiple customs: "//[.][%]\n1.-2%3" lists -2', () {
      expect(() => calc.add('//[.][%]\n1.-2%3'), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('-2'))));
    });
    test(r'large negative "-1001" still throws', () {
      expect(() => calc.add('-1001'), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('-1001'))));
    });
    test(r'"-1\n-2,-3" lists all three', () {
      expect(() => calc.add('-1\n-2,-3'), throwsA(isA<FormatException>().having((e) => e.message, 'message', allOf(contains('-1'), contains('-2'), contains('-3')))));
    });
    test(r'spaces with negative " -4 , 5 " lists -4', () {
      expect(() => calc.add(' -4 , 5 '), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('-4'))));
    });
  });

  // IGNORE
  group('Ignore >1000', () {
    test(r'"2,1001" -> 2', () => expect(calc.add('2,1001'), 2));
    test(r'"1000,1" -> 1001', () => expect(calc.add('1000,1'), 1001));
    test(r'"1001,1002" -> 0', () => expect(calc.add('1001,1002'), 0));
    test(r'custom: "//;\n1001;2" -> 2', () => expect(calc.add('//;\n1001;2'), 2));
    test(r'long custom: "//[***]\n1000***1001***3" -> 1003', () => expect(calc.add('//[***]\n1000***1001***3'), 1003));
    test(r'"999,1001,2" -> 1001', () => expect(calc.add('999,1001,2'), 1001));
    test(r'long multi: "//[--]\n1--1002--1000" -> 1001', () => expect(calc.add('//[--]\n1--1002--1000'), 1001));
    test(r'"0,10000" -> 0', () => expect(calc.add('0,10000'), 0));
    test(r'"500\n600,1001" -> 1100', () => expect(calc.add('500\n600,1001'), 1100));
    test(r'mixed customs + newline: "//[;][|]\n1001;1|2\n1002" -> 3', () => expect(calc.add('//[;][|]\n1001;1|2\n1002'), 3));
  });
}
