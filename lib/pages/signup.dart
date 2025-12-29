import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


class Signup extends StatelessWidget {
  const Signup({super.key});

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
                          SizedBox(height:30,),
                          Text("Sign up", 
                          style: TextStyle(fontSize: 40, fontFamily:"myfont", fontWeight: FontWeight.bold, ),),
                          SizedBox(height: 7,),
                          SvgPicture.asset("assets/icons/signup.svg", width: 250,),
                          SizedBox(height: 23,),
                              Container(
              padding: EdgeInsets.symmetric(vertical: 2, horizontal: 4),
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
              padding: EdgeInsets.symmetric(vertical: 2, horizontal: 4),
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
                  EdgeInsets.symmetric(horizontal: 100, vertical: 10),
                ),
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(66),
                  ),
                ),
              ),
              child: Text(
                "Sign up",
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
            ),
            SizedBox(height: 25,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an account ? ",
                 style: TextStyle(color: Colors.purple),),
                GestureDetector(
                  onTap:(){Navigator.pushNamed(context, "/login");} ,
                  child: Text(" Log in", style: TextStyle(color: Colors.purple,  fontWeight: FontWeight.bold),)),

              ],
            ),
            SizedBox(height: 20,),
            SizedBox(
              width: 295,
              child: Row(
                children: [
                  Expanded(
                    child: Divider( thickness: 0.6, color:Colors.purple[900], 
                    ),
                  ),
                  Text("OR", style:TextStyle(color:Colors.purple[900],),),
                    Expanded(
                    child: Divider( thickness: 0.6, color:Colors.purple[900], 
                    ),
                  ),
              
                ],
              
              ),
            ),
            SizedBox(height: 20,),
              Container(
              margin: EdgeInsets.only(bottom: 44),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  GestureDetector(
                    onTap: (){},
                    child: Container(
                     
                      padding: EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.purpleAccent , width: 1 )
                      ),
                      child: SvgPicture.asset(
                        "assets/icons/facebook.svg",
                        color: Colors.purple,
                        height: 44,
                      ),
                    ),
                  ),
                  SizedBox(width: 22,),
                  GestureDetector(
                    onTap: (){},
                    child: Container(
                      padding: EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.purpleAccent  , width: 1 )
                      ),
                      child: SvgPicture.asset(
                        "assets/icons/google-plus.svg",
                        color: Colors.purple,
                        height: 44,
                      ),
                    ),
                  ),
                  SizedBox(width: 22,),

                  GestureDetector(
                    onTap: (){},
                    child: Container(
                      padding: EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.purpleAccent  , width: 1 )
                      ),
                      child: SvgPicture.asset(
                        "assets/icons/twitter.svg",
                        color: Colors.purple,
                        height: 44,
                      ),
                    ),
                  ),
                
                
                ],
              ),
            ),
          
                          
                        
                        ],        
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