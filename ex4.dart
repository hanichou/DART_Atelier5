// Exercice 4 — Exception personnalisée (MotdepasseCourtException)
import 'dart:io';

// 1. Définir la classe d'exception personnalisée
class MotdepasseCourtException implements Exception {
  @override
  String toString() => 'Erreur : le mot de passe est trop court (minimum 6 caractères).';
}

// 2. Fonction qui lève cette exception si la longueur est insuffisante
void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw MotdepasseCourtException();
  } else {
    print('Mot de passe accepté.');
  }
}

void main() {
  try {
    stdout.write('Entrez un mot de passe : ');
    String? motDePasse = stdin.readLineSync();

    verifierMotdepasse(motDePasse!);
  } on MotdepasseCourtException catch (e) {
    print(e); // Affiche le message de l’exception personnalisée
  } finally {
    print('Vérification terminée.');
  }
}
