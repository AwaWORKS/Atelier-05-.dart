import "dart:io";



void main () {
  print('veuillez entrer votre age ');
  String? a= stdin.readLineSync();

  try {
    int age =int .parse(a!);
    print('votre age est $age ans ');
  }  on FormatException  {
    print ('Erreur:le format saisi nest pas valide ');
  } finally {
    print ('fin doperation');
  }
  }
