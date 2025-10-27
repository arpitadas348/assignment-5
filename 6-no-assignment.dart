import 'dart:io';

void main() async {
  final file = File('hello_copy.txt');

  try{
    if (await file.exists()){
      await file.delete();
      print('File "hello_copy.txt" deleted successfully/');
    }else{
      print('File "hello_copy.txt" does not exist.');
    }
  } catch (e){
    print('An error occurred while deleting the file: $e');
  }
}