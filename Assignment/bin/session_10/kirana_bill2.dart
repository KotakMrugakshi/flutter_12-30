import 'dart:io';

void main() {
  String shopeName = "Radhakrishna Store";

  int items;
  List<String> itemName=[];
  List<int> qty = [];
  List<double> rate = [];
  List<double> amount=[];
  List<double> itemGst=[];
  bool isMember,isBusiness;
  bool freeDelivery= false;
  bool needsGstInvoice= false;
  bool isWalkin=false;


  print("Enter How many Items:");
  items = int.parse(stdin.readLineSync().toString());

  for (int i =0; i < items; i++) {
    print("Enter Item Name:");
    itemName.add(stdin.readLineSync().toString());
    print("Enter Qty:");
    qty.add(int.parse(stdin.readLineSync().toString()));
    print("Enter Item Rate:");
    rate.add(double.parse(stdin.readLineSync().toString()));
    print("Enter Item Gst:");
    itemGst.add(double.parse(stdin.readLineSync().toString()));
  }

  print("\n============================$shopeName====================\n");
  double totalGst=0;
  double subTotal =0;
  for (int i =0; i < items; i++) {
    print("Item Name: ${itemName[i]}");
    print("Item Qty: ${qty[i]}");
    print("Item Rate: ${rate[i]}");
    print("Item Gst: ${itemGst[i]}");
    amount.add(qty[i] * rate[i]);
    print("Each Item Total: ${amount[i]}");
    double gst=0;
    List lGst=[];
    gst =amount[i] * itemGst[i] / 100;
      lGst.add(gst);
      print("Item rate with Gst: $gst");
      totalGst += gst;
      double price=0;
      price= amount[i];
      subTotal+=price;


      print("-----------------------------------------------------------------------------------");
  }
  print("Total Gst: $totalGst");
  print("Sub Total: $subTotal");
  double grandTotal =0;
  grandTotal = totalGst+subTotal;
  print("Final Total: $grandTotal");
  print("Are You Member:");
  isMember = bool.parse(stdin.readLineSync().toString());
  print("Are You Business:");
  isBusiness = bool.parse(stdin.readLineSync().toString());

  print("isMember: $isMember");
  print("isBusiness: $isBusiness");
  if(grandTotal>500 && isMember){
    freeDelivery = true;
    print("Member Customer: $freeDelivery ");
  }else{
    print("Member Customer: $freeDelivery ");
  }
    if(grandTotal>1000 || isBusiness){
      needsGstInvoice= true;
      print("Business Customer: $isBusiness");
      print("Business Customer NeedGstInvoice: $needsGstInvoice");
    }
    if(isMember == false){
      isWalkin = true;
      print("No Member Customer: $isWalkin");
  }
}