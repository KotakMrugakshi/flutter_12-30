//Bill With GST & Discount
import 'dart:io';

void main(){
  String shopeName= "Radhakrishna Store";

  String name = "Aata";
  double rate = 100;
  int qty =2;
  double gst = 5;

  String name1 = "Rice";
  double rate1 = 50;
  int qty1 =3;
  double gst1 = 12;

  String name2 = "Sugar";
  double rate2 = 80;
  int qty2=1;
  double gst2 = 18;


  // Each Items Total:
  double amount = rate*qty;
  double amount1 = rate1*qty1;
  double amount2 = rate2*qty2;

  //Each Items GST:
  double igst = amount*gst/100;//10
  double igst1 = amount1*gst1/100;//18
  double igst2 = amount2*gst2/100;//14.4

  //Totals:
  double subtotal = amount+amount1+amount2;
  double totalGst = igst+igst1+igst2;
  double grandTotal = subtotal+totalGst;

  //Task 03
  //double grandTotal = 620;
  bool isMember,isBusiness= false;
  print("Are You Member:");
  isMember = bool.parse(stdin.readLineSync().toString());
  if(grandTotal>500){
  if(isMember) {
    bool freeDelivery = grandTotal > 500 && isMember;
    bool needsGstInvoice = grandTotal > 1000 || isBusiness;
    bool isWalkin = !isMember;

    print("Free Delivery: $freeDelivery");
    print("Need GST invoice: $needsGstInvoice");
    print("Is Walk In: $isWalkin");
  }
  }else {
    if (isMember) {
      bool freeDelivery = grandTotal > 500;
      bool needsGstInvoice = grandTotal > 1000 || isBusiness;
      bool isWalkin = !isMember;
    }
  }
  //Task 04;



  //print:
  //Task 01:
  print(shopeName.toUpperCase());
  print('-' *30);
  print('Item: $name  x Rate: $rate= ₹${rate*qty}');
  print('Item: $name1 x Rate: $rate1= ₹${rate1*qty1}');
  print('Item: $name2 x Rate: $rate2= ₹${rate2*qty2}');

  //Task 02
  print('Subtotal: ₹${subtotal.toStringAsFixed(2)}');
  print('Total Gst: ₹${totalGst.toStringAsFixed(2)}');
  print('Grand Total: ₹${grandTotal.toStringAsFixed(2)}');

  //Task 03
  /*print("Free Delivery: $freeDelivery");
  print("Need GST invoice: $needsGstInvoice");
  print("Is Walk In: $isWalkin");*/

}