import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatefulWidget {

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  String inputValue = "";
  String calculateValue ="";

  String operator ="";


  @override
  Widget build(BuildContext context) {

    double screenWidthSize = MediaQuery.of(context).size.width /5;
    double screenHeightSize = MediaQuery.of(context).size.width /5;

    return MaterialApp(
      title: 'Calculator App',

      home: Scaffold(
        backgroundColor: Colors.black,

        body: Column(
          children: [

            Container(
              alignment: Alignment.bottomRight,
              child: Text(inputValue , style: TextStyle(color: Colors.white, fontSize: 100),),
            ),

            Column(
              children: [
                Row(
                  children: [
                    calButton(screenHeightSize,screenWidthSize,"C", Colors.white54),
                    calButton(screenHeightSize,screenWidthSize,"+/-",Colors.white54),
                    calButton(screenHeightSize,screenWidthSize,"%",Colors.white54),
                    calButton(screenHeightSize,screenWidthSize,"/",Colors.orange),
                  ],
                ),
                Row(
                  children: [

                    calButton(screenHeightSize,screenWidthSize,"7", Colors.white10),
                    calButton(screenHeightSize,screenWidthSize,"8",Colors.white10),
                    calButton(screenHeightSize,screenWidthSize,"9",Colors.white10),
                    calButton(screenHeightSize,screenWidthSize,"X",Colors.orange),

                  ],
                ),
                Row(
                  children: [
                    calButton(screenHeightSize,screenWidthSize,"4", Colors.white10),
                    calButton(screenHeightSize,screenWidthSize,"5",Colors.white10),
                    calButton(screenHeightSize,screenWidthSize,"6",Colors.white10),
                    calButton(screenHeightSize,screenWidthSize,"-",Colors.orange),

                  ],
                ),
                Row(
                  children: [
                    calButton(screenHeightSize,screenWidthSize,"1", Colors.white10),
                    calButton(screenHeightSize,screenWidthSize,"2",Colors.white10),
                    calButton(screenHeightSize,screenWidthSize,"3",Colors.white10),
                    calButton(screenHeightSize,screenWidthSize,"+",Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    calButton(screenHeightSize,screenWidthSize + 120 ,"0", Colors.white10),
                    calButton(screenHeightSize,screenWidthSize,".",Colors.white10),
                    calButton(screenHeightSize,screenWidthSize,"=",Colors.orange),
                  ],
                )
              ],

            )

          ],
        ),
      ),
    );
  }

  // Create Button Widget and pass content and color
  Widget calButton(double screenHeightSize,double screenWidthSize, String content , Color color){
    return InkWell(
      // Use InWell Widget for convert stateless widget into state full
      onTap: (){

        // Write Clear Button Logic
        if(content == "C"){
          setState(() {
            inputValue = "";
            calculateValue ="";
            operator="";
          });
        }
        // Write Login For + - * % logics
        else if(content == "+" || content == "-" || content == "/" ||  content == "X" || content == "%" ){
          setState(() {
            calculateValue = inputValue;
            inputValue ="";
            operator = content;
          });
        }
        else if(content == "="){
          setState(() {

            double calc =double.parse(calculateValue);
            double input = double.parse(inputValue);

            double result;


            if( operator == "+"){
              inputValue = (calc + input).toString();

            }else if(operator == '-'){
              inputValue = (calc - input).toString();

            }else if(operator == "/"){
              inputValue =  (calc / input).toString();

            }else if(operator == "X"){
              inputValue =  (calc * input).toString();

            }else if(operator == "%"){
              inputValue = (calc % input).toString();

            }else{
              result = input;
            }

          });

        }
        else{
          setState(() {
            // Set inputValue = content value
            inputValue += content;
          });
        }
      },

      child: Container(
        decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(100)
        ),
        margin: EdgeInsets.all(10),
        height: screenHeightSize,
        width: screenWidthSize,
        alignment: Alignment.center,

        child: Text(content, style: TextStyle(color: Colors.white, fontSize: 30),),
      ),
    );

}
}


