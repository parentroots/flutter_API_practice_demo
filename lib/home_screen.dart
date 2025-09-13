import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  List<dynamic>dataList=[];


  Future<void> fetchData()async{
  Uri uri=Uri.parse("http://192.168.0.102/apps/product_data_view.php");
  final response=await http.get(uri);
  if(response.statusCode==200){
    final data=response.body;
    final jsonData=jsonDecode(data);
    dataList=jsonData;



  }

  setState(() {
  });

  }


  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("On pressed");

          },
          child: Icon(Icons.add),
        ),


      body: ListView.builder(

        itemCount: dataList.length,
          itemBuilder: (context,index){
        return Card(
          child: ListTile(

             title: Text(dataList[index]['name']),
             subtitle: Text(dataList[index]['category']),
            leading: Text(dataList[index]['id'],style: TextStyle(
              fontSize: 22
            ),),

          
          ),
        );
      }),





    );
  }

}
