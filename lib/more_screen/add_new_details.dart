import 'package:crude_in_list/provider_screen/single_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddNewDetails extends StatefulWidget {
  const AddNewDetails({super.key});

  @override
  State<AddNewDetails> createState() => _AddNewDetailsState();
}

class _AddNewDetailsState extends State<AddNewDetails> {
  @override
  Widget build(BuildContext context) {
    var myprovider = Provider.of<SingleProvider>(context,listen: false);
    return SafeArea(
        child: Scaffold(
         appBar: AppBar(title:Text("Add New Details",style:TextStyle(color: Colors.black,fontWeight:FontWeight.bold),),backgroundColor: Colors.orange,),
          body: Column(
            children: [
              Form(
                key:myprovider.formket,
                  child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10,right: 10,top: 20),
                    child: TextFormField(controller:myprovider.name,decoration: InputDecoration(labelText: "name",border:OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),validator: (value) {
                      if(value==null || value.isEmpty){
                        return "please enter name";
                      }
                      return null;
                    },
                    ),
                  ),
                  Padding(
                    padding:EdgeInsets.only(left: 10,right: 10,top: 10),
                    child: TextFormField(controller:myprovider.qualification,decoration: InputDecoration(labelText: "qualification",border:OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),validator: (value) {
                      if(value==null || value.isEmpty){
                        return "please enter qualification";
                      }
                      return null;
                    },
                    ),
                  ),

                  Padding(
                    padding:EdgeInsets.only(left: 10,right: 10,top: 10),
                    child: TextFormField(controller:myprovider.passedyear,decoration: InputDecoration(labelText: "passedYears",border:OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),validator: (value) {
                      if(value==null || value.isEmpty){
                        return "please enter passedyears";
                      }
                      return null;
                    },
                    ),
                  ),

                  Padding(
                    padding:EdgeInsets.only(left: 10,right: 10,top: 10),
                    child: TextFormField(controller:myprovider.email,decoration: InputDecoration(labelText: "email",border:OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),validator: (value) {
                      if(value==null || value.isEmpty){
                        return "please enter email";
                      }else if(!value.contains('@gmail.com')){
                        return 'valid! email';
                      }
                      return null;
                    },
                    ),
                  ),

                  Padding(
                    padding:EdgeInsets.only(left: 10,right: 10,top: 10),
                    child: TextFormField(controller:myprovider.phone,decoration: InputDecoration(labelText: "phone",border:OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),validator: (value) {
                      if(value==null || value.isEmpty){
                        return "please enter phone";
                       }
                        else if(!value.contains('91-')){
                        return "phone is valid!";
                      }
                      return null;
                    },
                    ),
                  ),

                  Padding(
                    padding:EdgeInsets.only(left: 10,right: 10,top: 20),
                    child:ElevatedButton(
                      onPressed:() {
                        myprovider.savedata(context);
                        myprovider.clearcontroller();
                        // ScaffoldMessenger(child:SnackBar(content:Text("sata save successfully",style: TextStyle(color: Colors.orange),),backgroundColor: Colors.black,));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(color: Colors.black, width:2),
                        ),
                        minimumSize: Size(double.infinity, 50),
                      ),
                      child: Text("Save Data",style:TextStyle(color: Colors.black,fontWeight: FontWeight.bold),

                      ),
                    ),
                  ),


                ],
              ))

            ],
          ),
        ));
  }
}
