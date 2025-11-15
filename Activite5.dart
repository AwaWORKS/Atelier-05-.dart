import 'dart:io';

class MotpasseCourtException implements Exception {
  final String message;
  MotpasseCourtException(this.message);
  @override
  String toString() => 'motdepasseCourtException:$message ';
}

void verifiermotdepasse(String mp) {
  if (mp.length < 6) {
    throw MotpasseCourtException(
      'le mot de passe doit contenit au 6 caractere .',
    );
  }
  print('mot de passe valide ');
}

void main() {
  print('entrez votre mot de passe ');
  String? mp = stdin.readLineSync();
  try {
    verifiermotdepasse(mp!);
  } on MotpasseCourtException catch (e) {
    print(e);
  } finally {
    print('fin de la verification');
  }
}
