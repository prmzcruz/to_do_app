
import 'package:flutter/material.dart';

class Home extends StatefulWidget{
  const Home({super.key});

  State<Home> createState()=> _Home();
}

class _Home extends State<Home>{

  List <int> number = [1,2,3,4,5];
  TextEditingController _titlecontroller = TextEditingController();
  TextEditingController _contentcontroller = TextEditingController();
  List<Map<String,dynamic>> list = [];

  @override
  void initState(){
    super.initState();
  }

   Widget _addTask(BuildContext context){
    return AlertDialog(
      title: Text('add task'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titlecontroller,
            decoration: InputDecoration(
              hintText: 'title'
            ),
          ),
          TextField(
            controller: _contentcontroller,
            decoration: InputDecoration(
                hintText: 'title'
            ),
          ),
          ElevatedButton(onPressed: (){
            setState(() {
              list.add(
                  {
                    "title": _titlecontroller.text,
                    'content': _contentcontroller.text,
                  }
              );
            });
            Navigator.pop(context);
          }, child: Text('add'))
        ],
      )
    );


  }


  @override
  Widget build (BuildContext context){
    return Scaffold(
      body: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          itemCount: list.length,
          itemBuilder: (context, index){
        return Card(
          child: Column(children:[
            Text(list[index]['title']),
            Text(list[index]['content'])
          ] ),
        );
      }),
      floatingActionButton: FloatingActionButton(onPressed: (){
        showDialog(context: context, builder: (context){
          return _addTask(context);
        }
        );
      },
      child: Icon(Icons.add),),
    );
  }
}