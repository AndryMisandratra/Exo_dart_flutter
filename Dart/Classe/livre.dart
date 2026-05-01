class Livre {
  String _titre;
  String _auteur;
  bool _disponible = true;

  Livre(this._titre, this._auteur);

  String get titre => _titre;
  String get auteur => _auteur;
  bool get disponible => _disponible;

  void emprunter() {
    if (_disponible) {
      _disponible = false;
      print("Livre emprunté : $_titre");
    } else {
      print("Livre indisponible");
    }
  }

  void retourner() {
    _disponible = true;
  }

  void afficherLivre() {
    print("Titre : $_titre");
    print("Auteur : $_auteur");
    print("Disponible : $_disponible");
  }

  static void categorie() {
    print("Bibliothèque");
  }
}