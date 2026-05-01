import 'personne.dart';
import 'livre.dart';
import 'travailleur.dart';
// Classe Bibliothecaire qui hérite de Personne et implémente Travailleur
class Bibliothecaire extends Personne implements Travailleur {
  double salaire;    // Attribut spécifique au bibliothécaire
 // Constructeur de la classe Bibliothecaire
  Bibliothecaire(
    String nom,
    int age,
    this.salaire,
  ) : super(nom, age);
  // Méthode pour ajouter un livre à la bibliothèque
  void ajouterLivre(Livre livre) {
    print("$nom ajoute ${livre.titre}");
  }
  @override // Implémentation de la méthode travailler() de l'interface Travailleur
  void travailler() {
    print("$nom travaille");
  }

  @override
  void afficherInfos() {
    print(
      "Bibliothécaire : $nom | Age : $age | Salaire : $salaire",
    );
  }
}