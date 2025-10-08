import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class SecPage extends StatelessWidget {
  static const String RouteName = "/second";
  const SecPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SecondScreen(),
    );
  }
}


class SecondScreen extends StatefulWidget {

  SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {

  bool IsElapsed = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 5) , (){
      setState(() {
        print("List is showing ");
        IsElapsed = true;
      });
    });

  }


  @override
  Widget build(BuildContext context) {
    print("Loading Appears ");
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if(IsElapsed == false) ...[
                Text("Getting Data with a moment" , style: TextStyle(fontSize: 50.0),),
                const CircularProgressIndicator(),
              ]
              else if(IsElapsed == true) ...[
                Expanded(
                  child: ListView.builder(
                    itemCount: 20,
                    itemBuilder: (BuildContext context , index) {
                      if(index == 18){
                        print("Scroll the list until there item with title including item 18 S");
                      }
                      return Column(
                        children: <Widget>[
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.0),
                              color: Colors.amber,
                            ),
                            child: ListTile(
                              leading: Text("Item ${index}"),
                              onTap: () {
                                if(index == 18){
                                  print("Item 18 clicked");
                                }else if(index == 17){
                                  print("tem 17 clicked ");
                                }
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context){
                                    print("Dialog Appears ");
                                    print("Dialog Title is item number ${index}");
                                    return AlertDialog(
                                      title: Align(alignment: Alignment.center, child: Text("Item ${index}"),),
                                      content: Text("You have Clicked Item ${index}" , textAlign: TextAlign.center,),
                                      actionsAlignment: MainAxisAlignment.spaceEvenly,
                                      actions: [
                                        SizedBox(
                                          width: 100.0,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.grey[370],
                                            ),
                                            child: const Text("cancle" , style: TextStyle(color: Colors.black , fontWeight: FontWeight.bold),),
                                            onPressed: () {
                                              print("Cancle Button clicked ");
                                              Navigator.pop(context);
                                            },
                                          ),
                                        ),
                                        SizedBox(
                                          width: 100.0,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.amber,
                                            ),
                                            child: const Text("Exit" , style: TextStyle(color: Colors.black),),
                                            onPressed: () {
                                              print("Exit Button Clicked");
                                              SystemNavigator.pop();
                                            },
                                          ),
                                        )
                                      ],
                                    );
                                  }
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 20.0,),
                        ],
                      );
                    },
                  ),
                )
              ]
            ],
          ),
        ),
      ),
    );
  }
}

