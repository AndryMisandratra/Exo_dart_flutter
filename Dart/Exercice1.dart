import 'dart:io';

int frequent(List<int> list) {
  Map<int, int> frequency = {};

  for (int number in list) {
    frequency[number] = (frequency[number] ?? 0) + 1;
  }

  int mostFrequent = list[0];
  int maxCount = frequency[mostFrequent]!;

  frequency.forEach((number, count) {
    if (count > maxCount) {
      maxCount = count;
      mostFrequent = number;
    }
  });

  return mostFrequent;
}

void main() {
  print("Entrez des nombres séparés par espace :");

  String input = stdin.readLineSync()!;
  List<int> numbers =
      input.split(' ').map((e) => int.parse(e)).toList();

  print("Nombre le plus fréquent : ${frequent(numbers)}");
}