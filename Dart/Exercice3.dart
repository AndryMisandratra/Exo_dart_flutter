import 'dart:io';

int maxDifference(List<int> list) {
  int maxDiff = 0;

  for (int i = 0; i < list.length - 1; i++) {
    int diff = (list[i + 1] - list[i]).abs();

    if (diff > maxDiff) {
      maxDiff = diff;
    }
  }

  return maxDiff;
}

void main() {
  print("Entrez des nombres séparés par espace :");

  String input = stdin.readLineSync()!;
  List<int> numbers =
      input.split(' ').map((e) => int.parse(e)).toList();

  print("Plus grande différence : ${maxDifference(numbers)}");
}