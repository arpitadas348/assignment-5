import 'dart:io';

void main () async{
  final directory = Directory.current.path;
  print('Creating files in: $directory\n');

  for (int i = 1; i <= 100; i++){
    final fileName = 'file$i.txt';
    final file = File('$directory/$fileName');

    await file.writeAsString('This is file number $i\n');

    print('Created: $fileName');
  }

  print('\n Successfully created 100 files!');
}