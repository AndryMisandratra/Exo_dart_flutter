abstract class Personne // Classe abstraite Personne qui sert de base pour les différentes catégories de personnes
{
  String _nom;
  int _age;

  Personne(this._nom, this._age);

  String get nom => _nom;
  int get age => _age;

  set nom(String value) {
    _nom = value;
  }

  set age(int value) {
    if (value > 0) {
      _age = value;
    }
  }

  void afficherInfos();

  void sePresenter() {
    print("Bonjour, je m'appelle $_nom");
  }
}