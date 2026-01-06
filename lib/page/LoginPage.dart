import 'package:ecogrow/widget/CostumInputField.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body:  Stack(
        children: [
          Positioned.fill(child: Image.asset("Image/BackgroundLogin.jpg",fit: BoxFit.cover,))
          ,Align(
                    alignment: Alignment.bottomCenter,

            child: Container(
                  width: double.infinity, // 🔥 INI KUNCINYA

          height: MediaQuery.of(context).size.height * 0.7,

              decoration: BoxDecoration(
                borderRadius:  BorderRadius.only(topLeft:  Radius.circular(16) , topRight: Radius.circular(16)),              
                              color : Colors.white,
                
                ),
              child: Column( 
              
    crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 39),
                    child:                  Center(child: Text("Selamat Datang",style: GoogleFonts.inter(fontSize: 29,fontWeight: FontWeight.bold)),),
 
                  ),
                  Container(margin: EdgeInsets.only(top: 62,left: 16,right: 16),child: Column(
                      
                      crossAxisAlignment: CrossAxisAlignment.start,
                    
                    children: [
                      Text("Email",style: GoogleFonts.inter(fontSize: 16,fontWeight: FontWeight.bold)) ,
                      Costuminputfield(hint: "Masukan Email",  obscureText: false, keyboardType: TextInputType.text
                  )
                    ],
                  ) ,
                  
                  
                  ),
                  Container(margin: EdgeInsets.only(top: 16,left: 16,right: 16),child: Column(
                      
                      crossAxisAlignment: CrossAxisAlignment.start,
                    
                    children: [
                      Text("Password",style: GoogleFonts.inter(fontSize: 16,fontWeight: FontWeight.bold)) ,
                      Costuminputfield(hint: "Masukan Password",  obscureText: true, keyboardType: TextInputType.visiblePassword
                  )
                    ],
                  ) ,
                  
                  
                  )
                      
              ],),
            ),
          )        
        
        ],
      ),
    );
  }
}