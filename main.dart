import 'dart:io';

void main() {
  const double gradeThreshold = 60.0;
  const double assignmentWeight = 0.2;
  const double midtermWeight = 0.3;
  const double finalExamWeight = 0.5;

//DITO GUMAMIT AKO NG TRY CATCH 
  try {
    print("Enter your Name:");
    String? userInput = stdin.readLineSync()!;

    print("Enter your Assignment Score: ");
    double aScore = double.parse(stdin.readLineSync()!);

    print("Enter your Midterm Score: ");
    double mScore = double.parse(stdin.readLineSync()!);

    print("Enter your Final Exam Score: ");
    double fScore = double.parse(stdin.readLineSync()!);
    
    
    //DITO NAG POPROCESS YUNG COMPUTATIONS
    double num1 = aScore * assignmentWeight;
    double num2 = mScore * midtermWeight;
    double num3 = fScore * finalExamWeight;

    double allScore = num1 + num2 + num3;
    print("Name: " + userInput);
    print("Assignment: ${aScore.toStringAsFixed(1)}");
    print("Midterm: ${mScore.toStringAsFixed(1)}");
    print("Finals: ${fScore.toStringAsFixed(1)}");
    print("GWA: ${allScore.toStringAsFixed(1)}");

    if (allScore > gradeThreshold) {
      print("Passed");
    } else {
      print("Failed");
    }
    // DITO SA SECTION NATO IS SIYA YUNG MAG HAHANDLE SA MGA ERROR LIKE KAPAG MALI YUNG IINPUT MO 
  } catch (e) {
    print("Invalid input");
  }
}
