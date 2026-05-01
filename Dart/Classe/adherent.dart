import 'personne.dart';
import 'livre.dart';
// Classe Adherent qui hérite de Personne et gère les livres empruntés
class Adherent extends Personne {
  List<Livre> livresEmpruntes = [];

  Adherent(String nom, int age) : super(nom, age);
  // Méthode pour emprunter un livre
  void emprunterLivre(Livre livre) {
    if (livre.disponible) {
      livre.emprunter();
      livresEmpruntes.add(livre);
    }
  }

  @override
  void afficherInfos() {
    print("Adhérent : $nom | Age : $age");
  }
}