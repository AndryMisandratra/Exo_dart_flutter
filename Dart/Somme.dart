import 'dart:io';

void main() {
  List<int> tableau = saisirTableau();
  int somme = saisirSomme();

  List<List<int>> resultat = trouverPaires(tableau, somme);

  afficherResultat(resultat);
}

// Fonction de saisie du tableau
List<int> saisirTableau() {
  print("Combien de nombres voulez-vous entrer ?");
  int n = int.parse(stdin.readLineSync()!);

  List<int> tableau = [];

  for (int i = 0; i < n; i++) {
    print("Entrez le nombre ${i + 1} :");
    int valeur = int.parse(stdin.readLineSync()!);
    tableau.add(valeur);
  }

  return tableau;
}

// Fonction de saisie de la somme
int saisirSomme() {
  print("Entrez la somme recherchée :");
  return int.parse(stdin.readLineSync()!);
}

// Fonction principale de l'algorithme O(n)
List<List<int>> trouverPaires(List<int> liste, int sum) {
  Set<int> vus = {};
  List<List<int>> paires = [];

  for (int nombre in liste) {
    int complement = sum - nombre;

    if (vus.contains(complement)) {
      paires.add([complement, nombre]);
    }

    vus.add(nombre);
  }

  return paires;
}

// Fonction d'affichage
void afficherResultat(List<List<int>> resultat) {
  if (resultat.isEmpty) {
    print("Aucune paire trouvée.");
  } else {
    print("Paires trouvées :");
    for (var paire in resultat) {
      print(paire);
    }
  }
}