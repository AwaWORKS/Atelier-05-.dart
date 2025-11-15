import 'dart:io';

class NombreNegatifException implements Exception {
  final String message;
  NombreNegatifException(this.message);

  @override
  String toString() => 'NombreNegatifException: $message';
}

void main() {
  print('entrez un nombre');
  String? nb = stdin.readLineSync();

  try {
    int nombre = int.parse(nb!);
    if (nombre < 0) {
      throw NombreNegatifException('le nombre ne peut pas etre negatif .');
    }
    print('le carre de $nombre est $nombre  * 2}');
  } on FormatException {
    print('Erreur :vous devez entrer un nombre valide .');
  } on NombreNegatifException catch (e) {
    print(e);
  } finally {
    print('fin du programme.');
  }
}
