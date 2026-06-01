import 'dart:io';

void main() {
  // Input employee details
  stdout.write("Enter Employee ID: ");
  String empID = stdin.readLineSync() ?? "";

  stdout.write("Enter Employee Name: ");
  String empName = stdin.readLineSync() ?? "";

  stdout.write("Enter Hours Worked: ");
  double hours = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;

  stdout.write("Enter Rate per Hour: ");
  double rate = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;

  // Calculate total salary
  double total = hours * rate;

  // Calculate tax based on the provided brackets
  double tax = calculateKhmerTax(total);

  // Calculate net total
  double netTotal = total - tax;

  // Output the result
  print("\n--- Employee Salary Details ---");
  print("EmpID: $empID");
  print("EmpName: $empName");
  print("Hours: $hours");
  print("Rate/hour: $rate");
  print("Total: ${total.toStringAsFixed(2)} KHR");
  print("Tax: ${tax.toStringAsFixed(2)} KHR");
  print("Net Total: ${netTotal.toStringAsFixed(2)} KHR");
}

// Function to calculate tax based on salary brackets
double calculateKhmerTax(double salary) {
  if (salary <= 1500000) {
    return 0;
  } else if (salary <= 2000000) {
    return (salary * 0.05) - 75000;
  } else if (salary <= 8500000) {
    return (salary * 0.10) - 175000;
  } else if (salary <= 12500000) {
    return (salary * 0.15) - 825000;
  } else {
    return (salary * 0.20) - 1225000;
  }
}
