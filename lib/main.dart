import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int perCount=1;
  num totalPerPerson =0;
  num totalBill = 0;
  num totalTip= 0;
  num billAmount= 0;
  num totalTipPer=0;
  bool isCustomTip=false;

  TextEditingController billAmountController= TextEditingController();
  TextEditingController tipAmountController =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(
        child: Scaffold(
          backgroundColor: Color(0xFFF5F3F3),
          resizeToAvoidBottomInset: false,
          body: Column(
            children: [
              Expanded(
                flex: 8,
                child: SizedBox(
                  child: Center(

                    child: Image.asset("assets/image.png",
                      width: 200,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 18,
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Container(
                    padding: EdgeInsets.all(20), //  inner spacing
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 12,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        // Title
                        Text(
                          "Total p/person",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        //SizedBox(height: 4),
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Column(
                                children: [
                                  SizedBox(height: 10,),
                                  Text(
                                    "\$",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                "${totalPerPerson==0 ? "000" : totalPerPerson.toStringAsFixed(2)}",
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 15),
                        Divider(
                        ),
                        SizedBox(height: 10),
                        // Bottom Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            // Total Bill
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Total bill",
                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w500),
                                ),
                                //SizedBox(height: 5),
                                Row(
                                  children: [
                                    Column(
                                      children: [
                                        SizedBox(height: 10),
                                        Text(
                                          "\$",
                                          style: TextStyle(
                                              color: Colors.teal,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 20
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      "${totalBill==0 ? "000" : totalBill.toStringAsFixed(2)}",
                                      style: TextStyle(
                                          color: Colors.teal,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 40
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            // Total Tip
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "Total tip",
                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w500),
                                ),
                                Row(
                                  children: [
                                    Column(
                                      children: [
                                        SizedBox(height: 10),
                                        Text(
                                          "\$",
                                          style: TextStyle(
                                            color: Colors.teal,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      "${totalTipPer == 0 ? "000": totalTipPer.toStringAsFixed(2)}",
                                      style: TextStyle(
                                        color: Colors.teal,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 40
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 10,
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Row(
                    //crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      // Left Text
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Enter",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
                              ),
                            ),
                            Text("your bill",
                              style: TextStyle(
                                fontSize: 20
                              ),
                            ),
                          ],
                        ),
                      ),
                      //SizedBox(width: 20),
                      Expanded(
                        flex: 7,
                        child: TextField(
                          keyboardType: TextInputType.number,
                          controller: billAmountController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide.none
                            ), // removes underline
                            fillColor: Colors.white,
                            filled: true,
                            prefixText: "\$", prefixStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                            //hintText: "",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 12,
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Text(
                              "Chose",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 25,
                            ),
                          ),
                          Text("your tip",style: TextStyle(
                              fontSize: 20
                          ),)
                        ],
                      ),
                      SizedBox(width: 10),
                      Expanded(child: Column(
                        children: [
                          Row(
                            children: [
                              tipButton("10%", BorderRadius.circular(10), (){
                                totalTipPer=10;
                                isCustomTip=false;
                                updateResult();
                              }),
                              SizedBox(width: 10),
                              tipButton("15%", BorderRadius.circular(10), (){
                                totalTipPer=15;
                                isCustomTip=false;
                                updateResult();
                              }),
                              SizedBox(width: 10),
                              tipButton("20%", BorderRadius.circular(10), (){
                                totalTipPer= 20;
                                isCustomTip=false;
                                updateResult();
                              }),
                            ],
                          ),
                          SizedBox(height: 5,),
                          SizedBox(
                              width: double.infinity,
                              child: isCustomTip ? TextField(
                                keyboardType: TextInputType.number,
                                controller: tipAmountController,
                                onChanged: (_)=> updateResult(),
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide: BorderSide.none
                                  ), // removes underline
                                  fillColor: Colors.white,
                                  filled: true,
                                  //prefixText: "\$", prefixStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                                  hintText: "Enter tip percent",
                                ),
                              ) :TextButton(onPressed: (){
                                isCustomTip=true;
                                updateResult();
                              },
                                  style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF1AB7A6),
                                  foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 15),
                          ), child: Text("Custom tip",style: TextStyle(fontSize: 20,
                                      fontWeight: FontWeight.bold),)))
                        ],
                      ))
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 8,
                child: Padding(padding: EdgeInsets.all(25),
                  child: Row(
                   /* crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,*/
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Split",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 25,
                            ),
                          ),
                          Text("the total",style: TextStyle(
                              fontSize: 20
                          ),)
                        ],
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            tipButton(
                                "-",
                              BorderRadius.only(
                                topLeft: Radius.circular(10),
                                bottomLeft: Radius.circular(10),
                              ),() {
                              if (perCount > 1) {
                                perCount--;
                                updateResult();
                              }
                            },
                            ),
                            //SizedBox(width: 10),
                            Container(width: 80,height: 50,decoration: BoxDecoration(
                              color: Colors.white
                            ) ,child: Center(child: Text("$perCount"))),
                            //SizedBox(width: 10),
                            tipButton(
                                "+",
                              BorderRadius.only(
                                topRight: Radius.circular(10),
                                bottomRight: Radius.circular(10),
                              ),(){
                              perCount++;
                                  updateResult();
                            }
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                )
              ),
            ],
          ),
        ),
      ),
    );
  }
  void updateResult(){
    if(billAmountController != ""){
      billAmount=double.parse(billAmountController.text.toString());
      if(isCustomTip && tipAmountController.text.isNotEmpty){
        totalTipPer= double.parse(tipAmountController.text.toString());
      };
      totalTip= billAmount*(totalTipPer/100);
      totalBill= billAmount+totalTip;
      totalPerPerson= totalBill/perCount;
      setState(() {
      });
    }
    else{
      perCount=1;
    }
  }
}

Widget tipButton(String text, BorderRadius radius, VoidCallback OnTap) {
  return Expanded(
    child: SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: OnTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF1AB7A6),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: radius, //  dynamic radius
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}

