import 'dart:io';

void main() {
  String correctUsername = "admin";
  String correctPassword = "password123";

  print("=== LOGIN SYSTEM ===");

  stdout.write("Enter Username: ");
  String? usernameInput = stdin.readLineSync();

  stdout.write("Enter Password: ");
  String? passwordInput = stdin.readLineSync();

  print("------------------------");

  if (usernameInput == correctUsername && passwordInput == correctPassword) {
    print("Login Successful! Welcome.");
  } else {
    print("Login Failed! Incorrect username or password.");
  }
}
