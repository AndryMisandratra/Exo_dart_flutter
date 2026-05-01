import 'dart:io';

void main (){
  print("Entrez une chaîne :");
  String? text = stdin.readLineSync()!;
  int nbr = nbrV(text);
  print("Le nombre de voyelle dans le texte est : $nbr");
}

int nbrV(String text){
  List<String> voyelle = ['a','e','y','u','i','o'];
  int nbr = 0;
  for (int i = 0; i < text.length; i++){
    String c = text[i];
    for (String lettre in voyelle){
      if (c == lettre || c == lettre.toUpperCase()) {
        nbr++ ;
      }
    }
  }
  return nbr ;
}