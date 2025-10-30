import 'package:crude_in_list/model_class/model_class.dart';
import 'package:crude_in_list/provider_screen/single_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class AddEditPage extends StatefulWidget {
  final ModelClass index;
  const AddEditPage({Key? key,required this.index});

  @override
  State<AddEditPage> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage> {
    @override
  void didChangeDependencies() {
      var myprovider = Provider.of<SingleProvider>(context,listen:false);
      myprovider.namecotroller.text=widget.index.name;
      myprovider.qualificationcotroller.text=widget.index.qualification;
      myprovider.passedyearcontroller.text=widget.index.passedyear;
      myprovider.emailcontroller.text=widget.index.email;
      myprovider.phonecontroller.text=widget.index.phone;

      super.didChangeDependencies();
  }
  @override
  Widget build(BuildContext context) {
    var myprovider = Provider.of<SingleProvider>(context,listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text("Update Data",style:TextStyle(color: Colors.orange,fontWeight: FontWeight.bold),),
        backgroundColor: Colors.black,
      ),
      body:Padding(
        padding:EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(child:Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 10,right: 10,top: 20),
                  child: TextFormField(
                    controller:myprovider.namecotroller,
                    decoration:InputDecoration(labelText:"Enter item",border:OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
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
                  child: TextFormField(controller:myprovider.qualificationcotroller,decoration: InputDecoration(labelText: "qualification",border:OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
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
                  child: TextFormField(controller:myprovider.passedyearcontroller,decoration: InputDecoration(labelText: "passedYears",border:OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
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
                  child: TextFormField(controller:myprovider.emailcontroller,decoration: InputDecoration(labelText: "email",border:OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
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
                  child: TextFormField(controller:myprovider.phonecontroller,decoration: InputDecoration(labelText: "phone",border:OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),validator: (value) {
                    if(value==null || value.isEmpty){
                      return "please enter phone";
                    }else if(value.contains('91-')){
                      return "phone is valid!";
                    }
                    return null;
                  },
                  ),
                ),
                Padding(
                  padding:EdgeInsets.only(left: 10,right: 10,top: 20),
                  child: ElevatedButton(
                    onPressed: () {
                       myprovider.updatedata(context);
                       // ScaffoldMessenger(child: SnackBar(content: Text("Update data sucessfully",style: TextStyle(color: Colors.black),),backgroundColor: Colors.orange,));
                    }, style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(color: Colors.orange, width:2),
                    ),
                    minimumSize:Size(double.infinity, 50),
                  ),
                    child: Text("Update Button",style: TextStyle(color: Colors.orange,fontWeight: FontWeight.bold),),
                  ),
                ),

              ],
            ),
            ),


          ],
        ),
      ),
    );
  }
}
