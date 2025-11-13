// Exercice 5 — Exception personnalisée (NombreNegatifException)
import 'dart:io';

// 1. Définition de l'exception personnalisée
class NombreNegatifException implements Exception {
  @override
  String toString() => 'Erreur : le nombre ne peut pas être négatif.';
}

void main() {
  try {
    stdout.write('Entrez un nombre : ');
    String? saisie = stdin.readLineSync();
    double nombre = double.parse(saisie!);

    if (nombre < 0) {
      throw NombreNegatifException();
    }

    double carre = nombre * nombre;
    print('Le carré de $nombre est $carre');
  } on NombreNegatifException catch (e) {
    print(e);
  } on FormatException catch (e) {
    print('Erreur : format invalide (${e.message})');
  } finally {
    print('Fin du programme.');
  }
}
