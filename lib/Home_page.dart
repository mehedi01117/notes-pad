import 'package:flutter/material.dart';
import 'package:notes/HomeApp_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, String>> notes = [];
  final   TextEditingController _controller = TextEditingController();
  void addNote(){
    if (_controller.text.isNotEmpty){
      setState(() {
      notes.add({
        'text':_controller.text,
      });
    });
    _controller.clear();
    }
    
  }
  void deleteNote(int index){
    setState(() {
      notes.removeAt(index);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: ListView(
      
      children: [
        
        HomeappBar(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            height: 900,
            padding: EdgeInsets.only(top: 15),
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 226, 226, 246),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(35),
                topRight: Radius.circular(35),
              )
            ),
            child: Column(
              children: [
                Container(
                  
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30)
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 5),
                        height: 50,
                        width: 300,
                        child: TextField(
                          controller:  _controller,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Write your notes"
                          ),
                        ),
                        
                      )
                    ],
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(onPressed: addNote,
                style: ElevatedButton.styleFrom(
                  backgroundColor:Colors.green
                ),
                 child: Padding(
                  
                   padding: EdgeInsets.symmetric(horizontal: 22,vertical: 01),
                   child: Text("Add",
                   style: TextStyle(
                    color: Colors.white
                   ),
                   ),
                 )),
                 SizedBox(height: 10),
                 Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10
                      ),
                      itemCount: notes.length,
                    itemBuilder: (context, index){
                      
                      return  Stack(
                          children: [
                            Transform.rotate(
                              angle: 0.09,
                              child: Container(
                                height: 400,
                                width: 200,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black,
                                      blurRadius: 8,
                                      offset: Offset(4, 4)
                                    )
                                  ]
                                ),
                                
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 30),
                                  child: Center(
                                    child: Text(notes[index]['text']!,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black
                                    ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            
                               Positioned(
                               left: 0,
                               right: 0,
                               top: 4,
                                child: 
                               IconButton(onPressed:()=> deleteNote(index),
                                icon:Icon(Icons.delete,
                                color: Colors.red,
                                ) )
                              ),
                            
                          ],
                      
                      );
                    })
                  )
              ],
            ),
          ),
        )
      ],
     ),
    );
  }
}