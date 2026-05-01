import 'dart:io';

void main () {
  print("Nombre : ");
  String? saisie = stdin.readLineSync()!;
  int n = int.parse(saisie);

  print("Voici les $n premiers therme de la suite de Fibonacci :");
  Fibonacci(n);
}

void Fibonacci(int n){
  int prems = 0;
  int second = 1;
  int temp ;
  for (int i = 0 ; i < n; i++ ){
    if (i == 0){
      print(prems);
    }else if (i == 1){
      print(second);
    }else{
      print(prems+second);
      temp = prems;
      prems  = second;
      second = temp + prems;
    }
  }
}