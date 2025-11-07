import 'dart:io';

void main() {
  // List of Map to store student User Input
  List<Map<String, dynamic>> students = [];

  stdout.write("Enter number of students: ");
  int n = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < n; i++) {
    print("\nEnter info for Student ${i + 1}:");

    // Take User  Input Name
    stdout.write("Name: ");
    String name = stdin.readLineSync()!;

    // Check Unique Id
    stdout.write("ID: ");
    String id = stdin.readLineSync()!;
    if (students.any((s) => s['id'] == id)) {
      print("This ID already exists! Please enter a different ID.");
      i--;
      continue;
    }

    // take Score
    stdout.write("Score: ");
    double score = double.parse(stdin.readLineSync()!);

    // Count grading using switch-case
    String grade;
    switch (score ~/ 10) {
      case 10:
      case 9:
        grade = 'A+';
        break;
      case 8:
        grade = 'A';
        break;
      case 7:
        grade = 'B';
        break;
      case 6:
        grade = 'C';
        break;
      case 5:
        grade = 'D';
        break;
      default:
        grade = 'F';
    }

    // Using cascade operator Create Map and add to list
    var student = <String, dynamic>{}
      ..['name'] = name
      ..['id'] = id
      ..['score'] = score
      ..['grade'] = grade;

    students.add(student);
  }

  // Sorted students score descending
  students.sort((a, b) => b['score'].compareTo(a['score']));

  // Display results
  print("\n========== Sorted Student List ==========");
  print("Name\t\tID\t\tScore\tGrade");
  print("-----------------------------------------");

  for (var s in students) {
    print("${s['name']}\t\t${s['id']}\t\t${s['score']}\t${s['grade']}");
  }

  print("\nTotal Students: ${students.length}");
  print("Highest Score : ${students.first['score']} by ${students.first['name']}");
  print("Lowest Score  : ${students.last['score']} by ${students.last['name']}");

  print("\n--- End of Student Information ---");
}


