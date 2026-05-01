import 'livre.dart';
import 'adherent.dart';
import 'bibliothecaire.dart';
import 'femme_de_menage.dart';
import 'personne.dart';

void main() {
//  Création de livres
  Livre livre1 = Livre(
    "Le Petit Prince",
    "Antoine de Saint-Exupéry",
  );
// Un autre livre pour tester l'ajout par le bibliothécaire
  Livre livre2 = Livre(
    "Harry Potter",
    "J.K Rowling",
  );
// Création de personnes
  Adherent a1 = Adherent("Jean", 22);
  Bibliothecaire b1 = Bibliothecaire("Marie", 35, 2500000);
  FemmeDeMenage f1 = FemmeDeMenage("Claire", 40, "Salle A");

  a1.sePresenter();
  a1.emprunterLivre(livre1);

  b1.ajouterLivre(livre2);
  b1.travailler();

  f1.travailler();

  print("\n=== Polymorphisme ===");
// Liste de personnes pour démontrer le polymorphisme
  List personnes = [a1, b1, f1];

  for (var p in personnes) {
    p.afficherInfos();
  }
}