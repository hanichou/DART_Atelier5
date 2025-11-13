
// Exercice 3 — Lever une exception
import 'dart:io';

// Fonction qui vérifie la longueur du mot de passe
void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw Exception('Le mot de passe doit contenir au moins 6 caractères.');
  } else {
    print('Mot de passe accepté.');
  }
}

void main() {
  try {
    stdout.write('Entrez un mot de passe : ');
    String? motDePasse = stdin.readLineSync();

    verifierMotdepasse(motDePasse!);
  } catch (e) {
    print('Erreur : $e');
  }
}
