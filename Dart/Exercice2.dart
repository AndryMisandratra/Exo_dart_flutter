import 'dart:io';

String transform(String text) {
  List<String> digits = [];

  for (int i = 0; i < text.length; i++) {
    String c = text[i];

    if (RegExp(r'[0-9]').hasMatch(c)) {
      digits.add(c);
    }
  }

  digits = digits.reversed.toList();

  int digitIndex = 0;
  String result = "";

  for (int i = 0; i < text.length; i++) {
    String c = text[i];

    if (RegExp(r'[A-Z]').hasMatch(c)) {
      result += c.toLowerCase();
    }
    else if (RegExp(r'[a-z]').hasMatch(c)) {
      result += c.toUpperCase();
    }
    else if (RegExp(r'[0-9]').hasMatch(c)) {
      result += digits[digitIndex++];
    }
    else {
      result += c;
    }
  }

  return result;
}

void main() {
  print("Entrez une chaîne :");
  String text = stdin.readLineSync()!;

  print("Résultat : ${transform(text)}");
}