import 'package:flutter/material.dart';

class OnePage extends StatelessWidget {
  static const String RouteName = "/main";
  const OnePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MainPage(),
    );
  }
}


class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(
                width: double.infinity,
                child: TextField(
                  controller: _username,
                  cursorColor: Colors.black,
                  decoration: InputDecoration(
                    hintText: "Username",
                    filled: true,
                    fillColor: Colors.grey[220],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20.0,),
              TextField(
                controller: _password,
                cursorColor: Colors.black,
                decoration: InputDecoration(
                    hintText: "Password",
                    filled: true,
                    fillColor: Colors.grey[220],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide.none,
                    )
                ),
              ),
              const SizedBox(height: 50.0,),
              SizedBox(
                width: double.infinity,
                height: 65.0,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text("Login" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 20.0),),
                  onPressed: (){
                    print("Login Click");
                    if(_username.value.text == "" || _password.value.text == ""){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: const Text("Please Fill all Field"),backgroundColor: Colors.redAccent, duration: Duration(seconds: 1),),
                      );
                    }
                    if(_username.value.text == "user1" && _password.value.text == "1112"){
                      print("Inputs are adding");
                      Navigator.pushNamed(context, "/second");
                    }else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: const Text("Data Incorrect") , backgroundColor: Colors.redAccent,)
                      );
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
