import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          floatingActionButton: FloatingActionButton(
      onPressed:(){Navigator.pop(context); },
      child: Icon(Icons.home),
      
      ),
        body: SizedBox(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            
          
            child: Stack(
                children: [
                  SizedBox(
                    child: Container(
                      width: double.infinity,
                      child: Column(
                        children: [
                          SizedBox(height:60,),
                          Text("Login", 
                          style: TextStyle(fontSize: 40, fontFamily:"myfont", fontWeight: FontWeight.bold, ),),
                          SizedBox(height: 22,),
                          SvgPicture.asset("assets/icons/login.svg", width: 300,),
                          SizedBox(height: 30,),
                              Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 9),
              decoration: BoxDecoration(
                color: Colors.purple[100],
                borderRadius: BorderRadius.circular(66),
              ),
              width: 266,
              child: TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Email:",
                  hintStyle: TextStyle(fontSize: 19),
                  prefixIcon: Icon(Icons.person, color: Colors.purple[800]),
                  suffixIcon: Icon(Icons.visibility),
                ),
              ),
            ),

            Container(
              margin: EdgeInsets.symmetric(vertical: 27),
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 9),
              decoration: BoxDecoration(
                color: Colors.purple[100],
                borderRadius: BorderRadius.circular(66),
              ),
              width: 266,
              child: TextField(
                obscureText: true,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Password:",
                  hintStyle: TextStyle(fontSize: 17),
                  prefixIcon: Icon(Icons.lock, color: Colors.purple[800]),
                  suffixIcon: Icon(Icons.visibility),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.purple),
                padding: MaterialStateProperty.all(
                  EdgeInsets.symmetric(horizontal: 105, vertical: 15),
                ),
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(66),
                  ),
                ),
              ),
              child: Text(
                "Log in",
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
            ),
            SizedBox(height: 25,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account ? ",
                 style: TextStyle(color: Colors.purple),),
                GestureDetector(
                  onTap: () {   Navigator.pushNamed(context, "/signup");        
                  },
                  child: Text(" Sign up", style: TextStyle(color: Colors.purple,  fontWeight: FontWeight.bold),)),

              ],
            ),
          
                          
                        
                        ]        
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    child:Image.asset("assets/images/main_top.png", width: 111,),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Image.asset("assets/images/login_bottom.png", width: 111,),
                  ),
                  
            
                ],
                
            
            ),
          ),
        ),
      ),
    );
    
  
  }
}