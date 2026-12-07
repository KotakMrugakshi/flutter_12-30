import 'dart:io';

void main() {
  int distanceKm;
  int fare;
  //Distance and Fare:
  print("Enter distance: ");
  distanceKm = int.parse(stdin.readLineSync().toString());

  if (distanceKm <= 50) {
    fare = 60;
  } else if (distanceKm <= 150) {
    fare = 140;
  } else if (distanceKm <= 300) {
    fare = 260;
  } else {
    fare = 420;
  }
  //age and discount:
  int age;
  bool isStudent;
  double discount = 0;
  String concession = "No concession";

  print("Enter Your Age:");
  age = int.parse(stdin.readLineSync().toString());
  print("Are You Student: ");
  isStudent = bool.parse(stdin.readLineSync().toString());


  if (age < 5) {
    discount = 100;
    concession = "Free travel";
  } else if (age >= 60) {
    if (distanceKm > 150) {
      discount = 50;
      concession = "50% senior discount";
    } else {
      discount = 30;
      concession = "30% senior discount";
    }
  } else if (isStudent) {
    discount = 25;
    concession = "25% student discount";
  }
  double finalFare = fare * (1 - discount / 100);

  //Ticket coach:

  String coach ;
  int choice;
  int supplement =-1;
  print("1.SEATER");
  print("2.SLEEPER");
  print("3.AC");

  print("Select Coach:");
  choice = int.parse(stdin.readLineSync().toString());

  switch (choice) {
    case 1:
      coach ="SEATER";
      supplement = 0;
      break;

    case 2:
      coach = "SLEEPER";
      supplement = 90;
      break;

    case 3:
      coach = "AC";
      supplement = 150;
      break;

    default:
      coach = "Invalid Coach";
      supplement = -1;
      break;
  }

  /*if(supplement == -1){
    print("Invalid Coach");
  }else{
    double finalFare = fare-discount+supplement;
  }*/
  double coachFare = fare-discount+supplement;

  //print Task 01
  print("Distance: $distanceKm km , Fare: ₹$fare");

  //print Task 02
  print("Concession: $concession");
  print("Final Fare: ₹${finalFare.toStringAsFixed(0)}");

  //Task 03
  print("Coach: $coach");
  print("Supplement: $supplement");
  print("Coach Fare: $coachFare");
}

