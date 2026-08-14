import 'dart:io';
List<Students> stude=[];


class Students{
 static int _counter=1;
  final int id;
    late String name;
  late int Laval;
  late String departmain;
  late double _gpa;

double get agp=>_gpa;
set agp(double studentgpa){
  if(studentgpa>0 &&studentgpa<100){
    _gpa=studentgpa;
  }
  else{
    print("invalite");
  }

}

  Students({required this.id,required this.name,required this.Laval,required this.departmain,required this._gpa});
  Students.Gust():this.id=0,this.name="unknown",this.departmain="unknouw",this.Laval=1,this._gpa=0;

  
 static generalid(){
  return _counter++;
 }
  void printt(){
    print("id:${this.id}|name:${this.name}| Laval:${this.Laval}|department:${this.departmain}|gpa:${this._gpa}");

    
  }
bool hasid(int studentid ){
  return this.id==studentid;
}


}




void main(){
String Apname="Student mangemnet";
print(Apname);


bool  work=true;
while(work){
printly();
String number=stdin.readLineSync() ?? "";
switch(number){
    case "1":
    addstudent();
    break;
    case "2":
    delet();
    break;
   
   case "3":
   showstudent();
   break;

   case "4":
   suarchstudent();
   break;
  
  case "5":
  studentaddgust();
  break;

    case "6":
    work=false;
    break;

   default:
   print("number chosse erroe");
   break;
}

}

}
void printly(){
    print("choose 1 to Add Student");
    print("choose 2 to Remove Student");
    print("choose 3 to show Student");
    print("choose 4 to find Student");
    print("choose 5   add student gust Student");
    print("choose 6to Stup Student");
    stdout.write("choose Number");
}
void studentaddgust(){
  stude.add(Students.Gust());
  print("student add studentaddgust succeful");
}

void addstudent(){
    stdout.write("Enter name");
    String name=stdin.readLineSync()?? "";
    stdout.write("Enter Laval");
    int Laval=int.tryParse(stdin.readLineSync()?? "")?? 1;
     stdout.write("Enter departmain");
    String departmain=stdin.readLineSync()?? "";

     stdout.write("Enter gpa");
    double gpa=double.tryParse(stdin.readLineSync()?? "")?? 0.0;

    Students student=Students(
      id:Students.generalid(),
      name:name,
      Laval:Laval,
      departmain:departmain,
      _gpa:gpa
      );
    stude.add(student);
      
    print("Add secusseful");


}


void delet(){
    stdout.write("Enter the id");
    int? id=int.tryParse(stdin.readLineSync() ??"");
    if(id==null){
        print("invalid");
        return;
    }
    stude.removeWhere((Studet)=>Studet.hasid(id));
    print("Remove Done");


}

void showstudent(){
    if(stude.isEmpty){
    print("StedentisEmpty");
    return;
    }
    for(Students  student in stude){
      student.printt();
    }
}

void suarchstudent(){
    stdout.write("Ennter id user");
    int? id=int.tryParse(stdin.readLineSync()?? "");
    if(id==null){
          print("invalid");
        return;
    }
        for(Students student in stude){
            if(student.hasid(id)){
          student.printt();
        return;
            }
    print("notfound");
    }


}