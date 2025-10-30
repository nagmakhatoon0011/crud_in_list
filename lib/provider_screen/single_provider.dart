import 'package:crude_in_list/model_class/model_class.dart';
import 'package:flutter/material.dart';

class SingleProvider with ChangeNotifier{
  var formket = GlobalKey<FormState>();
  var name = TextEditingController();
  var qualification = TextEditingController();
  var passedyear = TextEditingController();
  var email = TextEditingController();
  var phone = TextEditingController();


 void savedata(BuildContext context){
    if(formket.currentState!.validate()){
      var newdetails =ModelClass(name: name.text,qualification: qualification.text, passedyear: passedyear.text, email: email.text, phone: phone.text);
      Navigator.pop(context,newdetails);
    }
  }

  void clearcontroller(){
    name.clear();
    qualification.clear();
    passedyear.clear();
    email.clear();
    phone.clear();
  }
//this is update code
  var formkey = GlobalKey<FormState>();
  var namecotroller= TextEditingController();
  var qualificationcotroller = TextEditingController();
  var passedyearcontroller = TextEditingController();
  var emailcontroller = TextEditingController();
  var phonecontroller = TextEditingController();

  updatedata(BuildContext context){
    var result = ModelClass(name:namecotroller.text, qualification:qualificationcotroller.text, passedyear:passedyearcontroller.text, email:emailcontroller.text, phone:phonecontroller.text);
    Navigator.pop(context,result);
    clearcotroller();
  }
  void clearcotroller(){
    namecotroller.clear();
    qualificationcotroller.clear();
    passedyearcontroller.clear();
    emailcontroller.clear();
    phonecontroller.clear();
  }
}


