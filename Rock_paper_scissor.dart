import 'dart:io';
import 'dart:math';

void main() {
  print('===ROck paper scissors Game ===');
  print('r = Rock, p = paper, s = Scissors');
  print('q = Quit Game');

  Random random = Random();

  while (true) {
    stdout.write('\nWrite my choice (r / p / s / q):');
    String? userInput = stdin.readLineSync();

    if (userInput == null) {
      print('if no input, try again once');
      continue;
    }

    String userChoice = userInput.trim().toLowerCase();

    //quit condition

    if (userChoice == 'q') {
      print('Game over! thanks for playing ');
      break;
    }
    //valid input check

    if (userChoice != 'r' && userChoice != 'p' && userChoice != 's') {
      print("wrong input! type r,p,s, or q ");
      continue;
    }
    //computer choice
    List<String> options = ['r', 'p', 's'];
    String computerChoice = options[random.nextInt(3)];

    //show user choice
    if (userChoice == 'r') {
      print('\nYour choice: Rock');
    } else if (userChoice == 'p') {
      print('\nYour choice: Paper');
    } else if (userChoice == 's') {
      print('\nYour choice: Scissor');
    }

    //Result logic
    if (userChoice == computerChoice) {
      print('Result: Draw! both have same choice');
    } else if ((userChoice == 'r' && computerChoice == 's') ||
        (userChoice == 'p' && computerChoice == 'r') ||
        (userChoice == 's' && computerChoice == 'p')) {
      print('Result: You won');
    } else {
      print('Result: computer won the game');
    }
  }
}
