import 'dart:io';

void afficherGrille(int largeurGrille, int hauteurGrille, List<int> grille) {
  stdout.writeln("      a   b   c   d   e   f   g   h");
  stdout.writeln("    --------------------------------");
  var numcol += 1;
  for (var i = 0; i < grille.length; i++) {
    stdout.write("| X ");
    if (i % largeurGrille == largeurGrille - 1) {
      stdout.writeln("|\n    -------------------------------\n");
    }
  }
}

void main(List<String> arguments) {
  var execution = true;
  String? choixUtilisateur;
  int largeurGrille = 8;
  int hauteurGrille = 8;
  int tailleGrille = largeurGrille * hauteurGrille;

  var grille = List<int>.generate(tailleGrille, (i) => 0);

  while (execution) {
    stdout.write('\x1B[2J\x1B[0;0H');
    print("-=-=-=-=-=-=-=-=-=-=");
    print("-     DEMINEUR     -");
    print("-=-=-=-=-=-=-=-=-=-=");
    // TODO afficher le dernier coup joue ou un  message d'erreur ou le message 
    if (choixUtilisateur != null) {
      print("dernier coup: ${(choixUtilisateur)}");
    }
    afficherGrille(largeurGrille, hauteurGrille, grille);
    // TODO informer l'utilisateur qu'il peut jouer
    stdout.write("Saisissez vootre coup(cl) ou q pour quitter:");
    choixUtilisateur = stdin.readLineSync();
    choixUtilisateur = choixUtilisateur?.toLowerCase();
    execution =choixUtilisateur != "q";
  }
}