import 'package:crude_in_list/more_screen/add_new_details.dart';
import 'package:flutter/material.dart';
import '../model_class/model_class.dart';
import 'update_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<ModelClass> itemlist = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: RichText(
          text: TextSpan(
            style:TextStyle(
              fontSize:30,
              fontWeight: FontWeight.bold,
            ),
            children: [
              TextSpan(text: 'E', style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold)),
              TextSpan(text: "d", style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold)),
              TextSpan(text: "u", style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold)),
              TextSpan(text: 'G', style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold)),
              TextSpan(text: 'a', style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold)),
              TextSpan(text: 'o', style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold)),
              TextSpan(text: 'n', style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
      body: itemlist.isEmpty
          ? Center(child: Text("     List is also Empty🤨\n you can add multiple list🥰"))
          : ListView.separated(
        itemCount: itemlist.length,
        separatorBuilder: (index,context) => Divider(),
        itemBuilder:(context, index) {
          return Container(
            padding:EdgeInsets.all(20),
            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.black, width:2),
            ),
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Name:- ${itemlist[index].name}",style:TextStyle(fontSize:16),),
                Text("Qualification:- ${itemlist[index].qualification}",style:TextStyle(fontSize:16),),
                Text("Passed Year:- ${itemlist[index].passedyear}",style:TextStyle(fontSize:16),),
                Text("Email:- ${itemlist[index].email}",style:TextStyle(fontSize:16),),
                Text("Phone:- ${itemlist[index].phone}",style:TextStyle(fontSize:16),),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(onPressed: () async{
                      var result=  await  Navigator.push(context, MaterialPageRoute(builder: (context) => AddEditPage(index: itemlist[index]),));
                      setState(() {
                        itemlist[index] = result;
                      });
                    }, icon:Icon(Icons.edit,color: Colors.red,)),
                    IconButton(icon: Icon(Icons.delete, color: Colors.black),
                      onPressed: () {
                        setState(() {
                          itemlist.removeAt(index);
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
          },
      ),
      floatingActionButton: FloatingActionButton(
       onPressed: () async{
        var result= await Navigator.push(context, MaterialPageRoute(builder: (context) => AddNewDetails(),));
        itemlist.add(result);
          setState(() {
          });
          },child: Icon(Icons.add,color: Colors.orange,size:30,),
        backgroundColor:Colors.black,
      ),
    );
  }
}
