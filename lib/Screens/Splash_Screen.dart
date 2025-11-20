import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:jumboservice_new/Colour_configs.dart';
import 'package:jumboservice_new/Screens/Login_page.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../App_Constatnts.dart';
import 'Dash_Board.dart';

class Splash_Screen extends StatefulWidget {
  const Splash_Screen({Key? key}) : super(key: key);

  @override
  State<Splash_Screen> createState() => _Splash_ScreenState();
}

class _Splash_ScreenState extends State<Splash_Screen> {

  int loginstatus = 0;
  var Emp_Designation = "";
  var Emp_ID = "";
  var Emp_Name = "";
  bool loading = false;


  @override
  void initState() {
    super.initState();
    // Check_appversion().then((value) => sharedpref_func());
    // sharedpref_func();
    Check_appversion();

  }

  void sharedpref_func() async {
    print("Splash Screen sharedpref_func ");
    final shrd_prfrnce = await SharedPreferences.getInstance();
    loginstatus = shrd_prfrnce.getInt("LoginStatus") ?? 0;
    Emp_Designation = shrd_prfrnce.getString("User_Designation") ?? "Empty";
    Emp_ID = shrd_prfrnce.getString("Username") ?? "Empty";
    Emp_Name = shrd_prfrnce.getString("User_name_str") ?? "Empty";
    print("Shared prefer data Emp_Designation : "+Emp_Designation.toString());
    print("Shared prefer data Emp_ID : "+Emp_ID.toString());
    print("Shared prefer data Emp_Name : "+Emp_Name.toString());

    if (loginstatus>0) {
      print("splash IF Condition");
      Timer.periodic(const Duration(seconds: 3), (timer) {
        // Navigator.pushReplacement(
        //     context, MaterialPageRoute(builder: (builder) => Login_Page()));

        Navigator.pushAndRemoveUntil(
            context, MaterialPageRoute(builder: (builder) => Dash_Board(
          Emp_Designation: Emp_Designation,
          Emp_Id: Emp_ID,Emp_Name: Emp_Name,
        )),(route)=>false);
      });
    } else {
      print("splash Else Condition");
      Timer.periodic(const Duration(seconds: 3), (timer) {
        // Navigator.pushReplacement(
        //     context, MaterialPageRoute(builder: (builder) => Login_Page()));
        Navigator.pushAndRemoveUntil(
            context, MaterialPageRoute(builder: (builder) => Login_Page()),(route)=>false);
      });
    }
  }

  Future Check_appversion() async {
    setState(() {
      loading = true;
      print('Check_appversion API Inside');
    });

    var body = {
      "FORMID": 14,
      "DocNo": 0,
      "EmpID": "",
      "EmpName": "0",
      "JobNo": "0",
      "Status": "0",
      "Remarks": "0",
      "Extra1": "0",
      "Extra2": "0",
    };

    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'Maintain_Status'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'Maintain_Status'));
    print("Check_appversion send Body Data : "+body.toString());
    if (responce.statusCode == 200) {
      print("Check_job_status API "+responce.body.toString());
      final decode = jsonDecode(responce.body);
      // if (decode[0].toString() == '[]') {
      if (jsonDecode(responce.body)[0]["STATUSCODE"]!="200") {
        //SecClassRoomPeoble.clear();

        AwesomeDialog(
          context: context,
          dialogType: DialogType.info,
          animType: AnimType.bottomSlide,
          title: 'Info',
          dismissOnTouchOutside: false,
          desc: "Please Update to the App then try Again.!!",
          // btnCancelOnPress: () {},
          btnOkOnPress: () {
            Navigator.pop(context);
            exit(0);
          },
        ).show();

        /*AwesomeDialog(context: context,
        animType: AnimType.bottomSlide,
        autoDismiss: false,
        dismissOnTouchOutside: false,
        dialogType: DialogType.info,
        desc: "Please Update to the App then try Again.!!",
        title: "Warning.!!",
        btnOk: GestureDetector(
          onTap: () {
            Navigator.pop(context);
            exit(0);
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.all(Radius.circular(25))
            ),
            child: Center(
              child: Text("Okay",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              )),
            ),
          ),
        )).show();*/

        // Fluttertoast.showToast(msg: "No Data Found.!!",
        // backgroundColor: Colors.red);
        setState(() {
          loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        loading = false;
        if (jsonDecode(responce.body)[0]["AppVersion"]==App_Constants.version_code) {
          sharedpref_func();
        } else {
          /*AwesomeDialog(context: context,
              animType: AnimType.bottomSlide,
              autoDismiss: false,
              desc: "Please Update to the App then try Again.!!",
              title: "Warning.!!",
              dismissOnTouchOutside: false,
              dialogType: DialogType.info,
              btnOk: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  exit(0);
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.all(Radius.circular(25))
                  ),
                  child: Center(
                    child: Text("Okay",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        )),
                  ),
                ),
              )).show();*/
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.bottomSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: "Please Update to the App then try Again.!!",
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              Navigator.pop(context);
              exit(0);
            },
          ).show();
        }

        setState(() {});
      }
    } else {
      print('No Data');
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.bottomSlide,
        title: 'Error',
        dismissOnTouchOutside: false,
        desc: "Something went wrong Please Check Connectivity.!!",
        // btnCancelOnPress: () {},
        btnOkOnPress: () {
          // Navigator.pop(context);
          // exit(0);
          Check_appversion();
        },
      ).show();
    }
  }


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colour_configs.white_clr,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Container(
                margin: EdgeInsets.only(top: height / 3),
                child: Center(
                  child: Image.asset(
                    'assets/jumbo_logo.png',
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.only(top: height / 30),
                child: Lottie.asset('assets/linear_loding_anim.json',
                    repeat: true,
                    reverse: true,
                    animate: true,
                    width: width / 1.5),
                // child: Image.asset('assets/lottie_load.json'),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
