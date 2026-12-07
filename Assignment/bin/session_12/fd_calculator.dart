import 'dart:convert';
import 'dart:io';

void main() {
  double principle = 50000;
  double amount = principle;
  double rate;
  int year = 0;
  List tenures = [1, 2, 3, 5];
  int month = 0;
  double emi = 5500;
  double balance =60000;
  double totalInterest = 0;
  double monthelyRate = 12 / 12 / 100;
  double interset =0;

  print("Enter Your Amount:");
  amount = double.parse(stdin.readLineSync().toString());
  print("Enter Rate:");
  rate = double.parse(stdin.readLineSync().toString());
  print(
    "---------------------------Task 01-------------------------------------",
  );
  for (int year = 1; year <= 5; year++) {
    amount = amount + amount * rate / 100;
    print("Year $year: ${amount.toStringAsFixed(2)}");
  }
  print(
    "---------------------------Task 02-------------------------------------",
  );
  while (amount < 100000) {
    amount = amount + amount * rate / 100;
    year++;
  }
  print("Double in $year year");

  print("---------------------------Task 03-------------------------------------");
  for (int tenure in tenures) {
    amount = principle;

    for (year = 1; year <= tenure; year++) {
      amount = amount + amount * rate / 100;
    }
    print("$tenure years: ₹${amount.toStringAsFixed(2)}");
  }

  print("---------------------------Task 04-------------------------------------");

  while (balance > 0.005) {
    month++;

    interset = balance * monthelyRate;

    double payment = emi;

    if (balance + interset < emi) {
      payment = balance + interset;
    }
    // Calculate principal and remaining balance:
    double principlePaid = payment-interset;
    //update balance:
    balance = balance - principlePaid;
    totalInterest = totalInterest + interset;

    // Avoid displaying a tiny floating-point remainder:
    if (balance < 0.005) {
      balance = 0;
    }
    // Print the monthly schedule:
    print("Month $month: "
        "interest ₹${interset.toStringAsFixed(2)},"
        "principal ₹${principle.toStringAsFixed(2)},"
        "balance ₹${balance.toStringAsFixed(2)}");
  }
  print("Total interest: ₹${totalInterest.toStringAsFixed(2)}");
}