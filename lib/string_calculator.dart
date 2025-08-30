
class StringCalculator {
  static const List<String> defaultDelimiters = [',', '\n'];
  static const int maxValue = 1000;
  int add(String input) {
    if (input.trim().isEmpty) return 0;
    final parsed = parseHeader(input); 
    final delimiterRegex = buildDelimiterRegex([...defaultDelimiters, ...parsed.delimiters]);
    final tokens = parsed.body.split(delimiterRegex).where((s) => s.isNotEmpty);
    final numbers = <int>[];
    for (final t in tokens) {
      final n = int.parse(t.trim()); 
      if (n <= maxValue) numbers.add(n);
    }
    final negatives = numbers.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw FormatException('Negatives not allowed: ${negatives.join(', ')}');
    }
    return numbers.fold(0, (a, b) => a + b);
  }

  Parsed parseHeader(String input) {
    if (!input.startsWith('//')) {
      return Parsed(const [], input);
    }
    final nl = input.indexOf('\n');
    if (nl == -1) {
      throw FormatException('Invalid custom delimiter header.');
    }
    final header = input.substring(2, nl);     
    final body = input.substring(nl + 1);
    final delimiter = <String>[];
    if (header.startsWith('[') && header.endsWith(']')) {
      final m = RegExp(r'\[([^\]]+)\]');
      for (final match in m.allMatches(header)) {
        delimiter.add(match.group(1)!);
      }
      if (delimiter.isEmpty) {
        throw FormatException('Invalid delimiter declaration.');
      }
    } else {
      if (header.isEmpty) throw FormatException('Empty delimiter.');
      delimiter.add(header);
    }
    return Parsed(delimiter, body);
  }

  RegExp buildDelimiterRegex(List<String> delimiters) {
    delimiters.sort((a, b) => b.length.compareTo(a.length));
    return RegExp(delimiters.map(RegExp.escape).join('|'));
  }

}

class Parsed {
  final List<String> delimiters;
  final String body;
  Parsed(this.delimiters, this.body);
}
