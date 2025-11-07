import 'dart:io';
void main() {
  String? choice;
  
  List<Map<String, dynamic>> studentList = [];

  do {
    
    print('1.Add student');
    print('2.Student List');
    print('3.Exit');

    choice = stdin.readLineSync();

    if (choice == '1') {
      String? studentId;

     
      while (true) {
        print('Please enter your student ID: ');
        studentId = stdin.readLineSync();

        if (studentId == null || studentId.isEmpty) {
          print('ID is empty.');
          continue;
        }

        var isNotUnique = studentList.any((student) => student['Student Id'] == studentId);

        if (isNotUnique) {
          print('Your ID is already exists. Please try another ID.');
        } else {
          break;
        }
      }

      print('Enter Student Name:');
      String? studentName = stdin.readLineSync();

      int? studentScore;
      
      while (true) {
        print('Enter student score:');
        var scoreInput = stdin.readLineSync();
        studentScore = int.tryParse(scoreInput ?? '');

        if (studentScore == null) {
          print('Please enter a number.');
        } else if (studentScore < 0 || studentScore > 100) {
          print('Score must be between 0 to 100.');
        } else {
          break;
        }
      }
      String studentGrade;
      if (studentScore >= 90) {
        studentGrade = 'A+';
      } else if (studentScore >= 80) {
        studentGrade = 'A';
      } else if (studentScore >= 70) {
        studentGrade = 'A-';
      } else if (studentScore >= 60) {
        studentGrade = 'B';
      } else if (studentScore >= 50) {
        studentGrade = 'C';
      } else if (studentScore >= 40) {
        studentGrade = 'D';
      } else {
        studentGrade = 'F';
      }

      
      Map<String, dynamic> user = {
        'Student Id': studentId,
        'Student Name': studentName,
        'Student Score': studentScore,
        'Student Grade': studentGrade,
      };

      studentList.add(user);
      print('Student Add Successfully');

    } else if (choice == '2') {
      if (studentList.isEmpty) {
        print('Student List is Empty.');
      } else {
        studentList.sort((a, b) => b['Student Score'].compareTo(a['Student Score']));
        
        print('Here Student List Sorted by descending order');
        for (var student in studentList) {
          print(student);
        }


        if (studentList.isEmpty) {
          print('No entry student in this List.');
        }  else {
          int listStudent = studentList.length;
          print('Total listed student = $listStudent');
        
        }
      
        num? highestScore = studentList.first['Student Score'];
        num? lowestScore = studentList.last['Student Score'];

          print('Highest Score: $highestScore');
          print('Lowest Score: $lowestScore');

      
      }
    } else if (choice != '3') {
      print('Please choose 1, 2, 3.');
    }

  } while (choice != '3');

  print('Exit program.');
}