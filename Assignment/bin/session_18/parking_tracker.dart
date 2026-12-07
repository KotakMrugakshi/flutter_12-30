class Vehicle{

  var number;
  var type;
  var entryHour;
  int parkingCharge=0;

  Vehicle(number,type,entryHour){
    this.number = number;
    this.type = type;
    this.entryHour = entryHour;
  }

  show(){
    print("Vehicle Number is $number");//GJ01XX1234
    print("Vehicle Type is $type");
    print("Vehicle Entry Hour $entryHour");
  }
}

void main(){
  Vehicle v = Vehicle("GJ01XX1234","Car",2);
  v.show();
  Vehicle v1 = Vehicle("GJ01XX1235","Car",4);
  v1.show();
  Vehicle v2 = Vehicle("GJ01XX1236","Bike",7);
  v2.show();
}