
import 'package:flutter/material.dart';

class Class1 extends StatelessWidget {
  const Class1({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController PhoneController = TextEditingController();
    TextEditingController PasswordControler = TextEditingController();
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: PhoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "INTER YOUR PHONE NUMBER ",
                  hintStyle: TextStyle(
                    fontSize: 20,
                    color: Colors.orange
                  ),
                  labelText: 'phone number',
                  labelStyle: TextStyle(
                    fontSize: 20
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50)
                  ),
                  prefixIcon: Icon(Icons.phone),
                  suffixIcon: Icon(Icons.check),
                ),
              ),
              SizedBox(height: 20,),
              TextField(
                controller: PasswordControler,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "INTER YOUR Password :",
                  hintStyle: TextStyle(
                    fontSize: 20,
                    color: Colors.orange
                  ),
                  labelText: 'enter name :',
                  labelStyle: TextStyle(
                    fontSize: 20
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50)
                  ),
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: Icon(Icons.remove_red_eye),
                ),
              ),
              SizedBox(height: 30,),
              SizedBox(
                width: 200,
                height: 40,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                    onPressed: (){
                    if(PasswordControler.text.isEmpty)
                      {
                        ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(content:Text('Do not empty the name field')));
                      }
                    else if(PasswordControler.text.length != 8)
                      {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content:Text('please enter more than 8 charecter ')));
                      }
                    else if(PasswordControler.text.length!=11)
                      {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('please enter right number !'),));
                      }
                    else{PhoneController.clear();}
                    },
                    child: Text("LOG IN ")),
              )

            ],

          ),
      ),


    );
  }
}
