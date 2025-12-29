import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';


class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
                          Text("Welcome", 
                          style: TextStyle(fontSize: 40, fontFamily:"myfont", fontWeight: FontWeight.bold, ),),
                          SizedBox(height: 22,),
                          SvgPicture.asset("assets/icons/chat.svg", width: 300,),
                          SizedBox(height: 30,),
                            ElevatedButton(
                                  onPressed: () {
                                    Navigator.pushNamed(context, "/login");
                                  },
                                  style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all(Colors.purple),
                                    padding: MaterialStateProperty.
                                    all(EdgeInsets.symmetric(horizontal:90, vertical:15 )),
                                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                                    ),
                                  ),
                                  child: Text(
                                    "Log in",
                                    style: TextStyle(color: Colors.white, fontSize: 19),
                                  ),
                                ),
                                SizedBox(height: 20,),
                      
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pushNamed(context,"/signup");
                                  },
                                  child: Text(
                                    "Sign up",
                                    style: TextStyle(color: Colors.grey[800], fontSize: 19),
                                  ),
                                  style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all(Colors.purple[200]),
                                    padding: MaterialStateProperty.
                                    all(EdgeInsets.symmetric(horizontal: 85, vertical: 15)),
                                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                                    ),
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
                    child: Image.asset("assets/images/main_bottom.png", width: 111,),
                  ),
                  
            
                ],
                
            
            ),
          ),
        ),
      ),
    );
  }
}