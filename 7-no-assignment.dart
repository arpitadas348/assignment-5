import 'dart:io';

void main() async {
  // Define CSV file name
  final file = File('students.csv');

  // Step 1: Write student data to CSV file
  final students = [
    {'name': 'Alice', 'age': 20, 'address': 'New York'},
    {'name': 'Bob', 'age': 22, 'address': 'Los Angeles'},
    {'name': 'Charlie', 'age': 21, 'address': 'Chicago'},
  ];

  // Create CSV header and data rows
  final buffer = StringBuffer();
  buffer.writeln('Name,Age,Address'); // Header row
  for (var student in students) {
    buffer.writeln('${student['name']},${student['age']},${student['address']}');
  }

  // Write to file
  await file.writeAsString(buffer.toString());
  print('✅ Student data written to ${file.path}\n');

  // Step 2: Read the data back from the file
  print('📖 Reading data from ${file.path}:\n');
  final contents = await file.readAsLines();

  // Display each line
  for (var line in contents) {
    print(line);
  }

  // Optional: Parse the CSV data (skip the header)
  print('\n🧾 Parsed student data:');
  for (int i = 1; i < contents.length; i++) {
    var parts = contents[i].split(',');
    print('Name: ${parts[0]}, Age: ${parts[1]}, Address: ${parts[2]}');
  }
}