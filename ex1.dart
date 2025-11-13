// Exercice 1 — Try-Catch : division par zéro
void main() {
  try {
    // Division entière par zéro -> lève une exception
    final res = 12 ~/ 0;
    print(res);
  } catch (e) {
    print('Division impossible');
  }
}