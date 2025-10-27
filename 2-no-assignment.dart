import 'dart:io';

void main() async {
  print('Program started ✅'); // test line

  var file = File('friends.txt');

  if (!(await file.exists())) {
    await file.writeAsString('Arpita\n');
    print('File created and your name added.');
  }

  stdout.write("Enter your friend's name: ");
  String? friendName = stdin.readLineSync();

  if (friendName != null && friendName.isNotEmpty) {
    await file.writeAsString('$friendName\n', mode: FileMode.append);
    print('Friend\'s name added successfully!');
  } else {
    print('No name entered.');
  }

  print('\nCurrent file content:');
  print(await file.readAsString());
}