import 'dart:io';

void main() async{
  final sourceFile = File('hello.txt');
  final destinationFile = File('hello_copy.txt');

  try{

    if (await sourceFile.exists()){
      await sourceFile.copy(destinationFile.path);
      print('File copied successfully to ${destinationFile.path}');
    }else{
      print('Error: Source file "hello.txt" does notexist.');
    }
  } catch (e){
    print('An error occurred while copying the file: $e');
  }
}