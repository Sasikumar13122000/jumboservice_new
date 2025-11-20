import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:jumboservice_new/Screens/Login_page.dart';
import 'package:lottie/lottie.dart';
import '../App_Constatnts.dart';
import '../Colour_configs.dart';

class Reset_password_screen extends StatefulWidget {
  const Reset_password_screen({Key? key}) : super(key: key);

  @override
  State<Reset_password_screen> createState() => _Reset_password_screenState();
}

class _Reset_password_screenState extends State<Reset_password_screen> {


  TextEditingController usrnamectrlr = TextEditingController();
  TextEditingController current_password_cntrlr = TextEditingController();
  TextEditingController new_password_cntrlr = TextEditingController();
  bool current_pswrd_visiblecntlr = true;
  bool new_pswrd_visiblecntlr = true;
  bool loading = false;


  void Password_obscr_ctlr() {
    setState(() {
      current_pswrd_visiblecntlr = !current_pswrd_visiblecntlr;
    });
  }

  void new_Password_obscr_ctlr() {
    setState(() {
      new_pswrd_visiblecntlr = !new_pswrd_visiblecntlr;
    });
  }


  Future Reset_password_Api() async {
    try {
      setState(() {
        loading = true;
        print('Reset_password_Api API Runing');
      });

      var body = {
        "UserName": usrnamectrlr.text.toString(),
        "Password": current_password_cntrlr.text.toString(),
        "NewPassword": new_password_cntrlr.text.toString(),
      };
      var Header = {"Content-Type": "application/json"};
      var responce = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress + 'reset_Password'),
          body: json.encode(body),
          headers: Header);
      print(Uri.parse(App_Constants.IPAddress + 'reset_Password'));
      if (responce.statusCode == 200) {
        print("reset response : "+ responce.body);
        final decode = jsonDecode(responce.body);
        print("Check Result for status on reset : "+jsonDecode(responce.body)[0]["result"][0]["STATUS"].toString());
        print("Check Result for status on reset : "+jsonDecode(responce.body)[0]["result"][0]["STATUSID"].toString());
        // if (decode[0].toString() == '[]') {
        if (jsonDecode(responce.body)[0]["result"][0]["STATUSID"].toString()!="0") {
          //SecClassRoomPeoble.clear();
          Fluttertoast.showToast(
            msg: "Invalid Credential.!!",
            toastLength: Toast.LENGTH_SHORT,
          );
          loading = false;
          setState(() {
          });
          print('NoResponse');
        } else {
          print('Yes Response');
          if (jsonDecode(responce.body)[0]["result"][0]["STATUSID"].toString()=="0") {
            print("inside of toadsrdmkj");
            Fluttertoast.showToast(
                msg: "Password Changed"+jsonDecode(responce.body)[0]["result"][0]["STATUS"].toString(),
                toastLength: Toast.LENGTH_SHORT,
                backgroundColor: Colors.green,
                textColor: Colors.white
            );
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (builder)=> Login_Page()), (route) => false);
          }

          loading = false;
          setState(() {
          });
        }
      } else {
        print('No Data');
      }
    } catch (e) {
      print("Exception Throw On Reset_password_Api : "+e.toString());
      Fluttertoast.showToast(
          msg: 'Something went wrong.!!',
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
    
  }


  @override
  void initState() {
    super.initState();
    print("Inside initstate on Reset password screen");
  }

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Placeholder(
      child: Scaffold(
        appBar: AppBar(
          title: App_Constants.isTest==false ? const Text("Reset Password") : const Text("Reset Password (TEST)"),
          centerTitle: true,
          backgroundColor: Colour_configs.jmbo_lgo_pink,
          // flexibleSpace: Container(
          //   decoration: const BoxDecoration(
          //       gradient: LinearGradient(colors: [
          //     Colour_configs.org_clr,
          //     Colour_configs.dark_blue_clr
          //   ])),
          // )
        ),
        body: loading
            ? Container(
            margin: EdgeInsets.only(top: height / 30),
            child: Center(
              child: Lottie.asset('assets/linear_loding_anim.json',
                  repeat: true,
                  reverse: true,
                  animate: true,
                  width: width / 1.5),
            )
          // child: Image.asset('assets/lottie_load.json'),
        ) : SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: height/40,),
              Container(
                height: height / 13,
                margin: EdgeInsets.only(right: width / 40, left: width / 40),
                child: TextField(
                    controller: usrnamectrlr,
                    cursorColor: Colour_configs.jmbo_lgo_pink,
                    decoration: InputDecoration(
                      labelText: "UserName",
                      labelStyle:
                      const TextStyle(color: Colour_configs.jmbo_lgo_pink),
                      hintText: "Enter Your Username",
                      focusColor: Colour_configs.jmbo_lgo_pink,
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                            color: Colour_configs.jmbo_lgo_pink, width: 2.0),
                        borderRadius: BorderRadius.circular(width / 40),
                      ),
                      suffixIcon: GestureDetector(
                          onTap: () {
                            // usrName_clr_icon_cntrl();
                          },
                          child: Visibility(
                              // visible: vsblty_usrname,
                              visible: false,
                              child: const Icon(
                                Icons.cancel,
                                color: Colour_configs.jmbo_lgo_pink,
                              ))),
                      border: OutlineInputBorder(
                        borderSide:
                        BorderSide(color: Colour_configs.jmbo_lgo_pink),
                        borderRadius: BorderRadius.all(
                          Radius.circular(width / 40),
                        ),
                        // borderSide: BorderSide(color: Colors.orange)
                      ),
                      // enabledBorder: OutlineInputBorder(
                      //     borderSide: BorderSide(color: Colors.teal))
                    ),
                    onChanged: (value) {
                      // usrNameclr_vsbl(value);
                    }),
                // decoration: ThemeHelper().inputBoxDecorationShaddow(),
                // decoration: BoxDecoration(
                //     borderRadius: BorderRadius.all(Radius.circular(25)),
                //     border: Border.all(color: Colors.teal))
              ),
              SizedBox(height: height/40,),
              Container(
                height: height / 13,
                margin: EdgeInsets.only(right: width / 40, left: width / 40),
                child: TextField(
                    controller: current_password_cntrlr,
                    obscureText: current_pswrd_visiblecntlr,
                    cursorColor: Colour_configs.jmbo_lgo_pink,
                    // decoration: ThemeHelper().textInputDecoration(
                    //     'Password', 'Enter your password'),
                    decoration: InputDecoration(
                        labelText: "Current Password",
                        labelStyle: const TextStyle(
                            color: Colour_configs.jmbo_lgo_pink),
                        hintText: "Enter Your Current Password",
                        focusColor: Colour_configs.jmbo_lgo_pink,
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                              color: Colour_configs.jmbo_lgo_pink, width: 2.0),
                          borderRadius: BorderRadius.circular(width / 40),
                        ),
                        suffixIcon: GestureDetector(
                            onTap: () {
                              Password_obscr_ctlr();
                            },
                            // child: Icon(pswrd_visiblecntlr
                            //     ? Icons.visibility_off_sharp
                            //     : Icons.visibility)
                            child: current_pswrd_visiblecntlr
                                ? const Icon(
                              Icons.visibility_off_sharp,
                              color: Colour_configs.jmbo_lgo_pink,
                            )
                                : const Icon(Icons.visibility,
                                color: Colour_configs.jmbo_lgo_pink)),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                                Radius.circular(width / 35))))),
                // decoration: ThemeHelper().inputBoxDecorationShaddow(),
              ),
              SizedBox(height: height/40,),
              Container(
                height: height / 13,
                margin: EdgeInsets.only(right: width / 40, left: width / 40),
                child: TextField(
                    controller: new_password_cntrlr,
                    obscureText: new_pswrd_visiblecntlr,
                    cursorColor: Colour_configs.jmbo_lgo_pink,
                    // decoration: ThemeHelper().textInputDecoration(
                    //     'Password', 'Enter your password'),
                    decoration: InputDecoration(
                        labelText: "New Password",
                        labelStyle: const TextStyle(
                            color: Colour_configs.jmbo_lgo_pink),
                        hintText: "Enter Your new Password",
                        focusColor: Colour_configs.jmbo_lgo_pink,
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                              color: Colour_configs.jmbo_lgo_pink, width: 2.0),
                          borderRadius: BorderRadius.circular(width / 40),
                        ),
                        suffixIcon: GestureDetector(
                            onTap: () {
                              new_Password_obscr_ctlr();
                            },
                            // child: Icon(pswrd_visiblecntlr
                            //     ? Icons.visibility_off_sharp
                            //     : Icons.visibility)
                            child: new_pswrd_visiblecntlr
                                ? const Icon(
                              Icons.visibility_off_sharp,
                              color: Colour_configs.jmbo_lgo_pink,
                            )
                                : const Icon(Icons.visibility,
                                color: Colour_configs.jmbo_lgo_pink)),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                                Radius.circular(width / 35))))),
                // decoration: ThemeHelper().inputBoxDecorationShaddow(),
              ),
              SizedBox(height: height/40,),
              GestureDetector(
                onTap: () {
                  Reset_password_Api();
                },
                child: Container(
                  height: height / 18,
                  width: width / 2.5,
                  decoration: BoxDecoration(
                      color: Colour_configs.jmbo_lgo_pink,
                      borderRadius:
                      BorderRadius.all(Radius.circular(width / 30))),
                  child: Container(
                    margin: const EdgeInsets.all(2.5),
                    decoration: BoxDecoration(
                      // color: Colour_configs.white_clr,
                        borderRadius:
                        BorderRadius.all(Radius.circular(width / 30)),
                        border: Border.all(
                            color: Colour_configs.white_clr, width: 2)),
                    child: const Center(
                      child: Text(
                        "Submit",
                        style: TextStyle(
                          color: Colour_configs.white_clr,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
