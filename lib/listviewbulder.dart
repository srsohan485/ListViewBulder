import 'package:flutter/material.dart';
class Listviewbulder extends StatefulWidget {
  const Listviewbulder({super.key});

  @override
  State<Listviewbulder> createState() => _ListviewbulderState();
}

class _ListviewbulderState extends State<Listviewbulder> {
  List _items=["Bangladash","Pakistan","Nepal","Butan","Aprika","Japan","Indosesiya","Ujbekistan","Apganistan","India","USA","NatherLand","Baharain","Nipoliyan","America",""];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ListView Separeted Demo"),
        centerTitle: true,
      ),
      body: ListView.separated(
          itemBuilder: (context,index){
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.purple
                ),
                child: ListTile(
                  title: Text(_items[index],style: TextStyle(fontSize: 22,color: Colors.white),),
                  subtitle: Text("We Want To Go There",style: TextStyle(fontSize: 18,color: Colors.white),),
                  leading: CircleAvatar(child: Icon(Icons.image,color: Colors.white,),
                    backgroundColor: Colors.black,
                  ),

                  trailing: CircleAvatar(child: Icon(Icons.call,color: Colors.white,),
                    backgroundColor: Colors.black,
                  ),
                ),
              ),
            );
          },
          separatorBuilder: (context,index){
            return SizedBox(height: 10);

          },
          itemCount: _items.length
      ),
    );
  }
}