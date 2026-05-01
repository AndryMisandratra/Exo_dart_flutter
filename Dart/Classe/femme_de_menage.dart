import 'personne.dart';
import 'travailleur.dart';

class FemmeDeMenage extends Personne implements Travailleur {
  String zone;
  // Constructeur de la classe FemmeDeMenage
  FemmeDeMenage(
    String nom,
    int age,
    this.zone,
  ) : super(nom, age); // Appel du constructeur de la classe parente Personne

  @override // Implémentation de la méthode travailler() de l'interface Travailleur
  void travailler() {
    print("$nom nettoie $zone");
  }

  @override
  void afficherInfos() {
    print(
      "Femme de ménage : $nom | Zone : $zone",
    );
  }
}