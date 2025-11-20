import 'dart:convert';
import 'dart:io';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_imei/flutter_device_imei.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:jumboservice_new/Colour_configs.dart';
import 'package:jumboservice_new/Screens/Dash_Board.dart';
import 'package:jumboservice_new/Screens/Forget_password_screen.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import '../App_Constatnts.dart';

class Login_Page extends StatefulWidget {
  const Login_Page({Key? key}) : super(key: key);

  @override
  State<Login_Page> createState() => _Login_PageState();
}

class _Login_PageState extends State<Login_Page> {
  // var clr_white = Colors.white;
  // var clr_black = Colors.black;
  TextEditingController usrnamectrlr = TextEditingController();
  bool vsblty_usrname = false;
  TextEditingController pswrdctrlr = TextEditingController();
  bool pswrd_visiblecntlr = true;
  bool loading = false;
  String Emp_ID = "";
  String Emp_Name = "";
  String Emp_Designation = "";
  String  imeiNum = "";
  int validation_value = 0;

  String prvs_IMEI_Num = "";

  String IMEI_check_User = "";
  
  // List<Imei_validation_model> imei_data_list = [];

  Imei_data_list imei_data_list = Imei_data_list(details: []);

  bool is_absorer_login_btn = false;

  String uuid = "";


  @override
  void initState() {
    super.initState();
    // handleLocationPermission().then((value)=> getImei_number());
    // getImei_number();
    handleLocationPermission().then((value)=> request_all_permission().then((value) => getImei_number()));
  }

  void usrNameclr_vsbl(value) {
    if (value.toString().isNotEmpty) {
      setState(() {
        vsblty_usrname = true;
      });
      print("Isnotempty");
    } else if (value.toString().isEmpty) {
      setState(() {
        vsblty_usrname = false;
      });
      print("isEmpty");
    }
  }

  void usrName_clr_icon_cntrl() {
    setState(() {
      // usrnamectrlr.text = "";
      usrnamectrlr.clear();
      vsblty_usrname = false;
    });
  }

  void Password_obscr_ctlr() {
    setState(() {
      pswrd_visiblecntlr = !pswrd_visiblecntlr;
    });
  }

  Future Login_api() async {
    setState(() {
      loading = true;
      print('Login_api API Runing');
    });

    try {
      var body = {
        "Username": usrnamectrlr.text.toString(),
        "Password": pswrdctrlr.text.toString(),
      };
      print("login api body : "+body.toString());
      print(Uri.parse(App_Constants.IPAddress + 'Login_Api'));
      var Header = {"Content-Type": "application/json"};
      var responce = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress+'Login_Api'),
          body: json.encode(body),
          headers: Header);
      if (responce.statusCode == 200) {
        print(responce.body);
        final decode = jsonDecode(responce.body);
        // if (decode[0].toString() == '[]') {
        if (jsonDecode(responce.body)[0]["status"]=="0") {
          //SecClassRoomPeoble.clear();
          Fluttertoast.showToast(
            msg: "Invalid Credential .!!",
            toastLength: Toast.LENGTH_SHORT,
          );
          loading = false;
          setState(() {
          });
          print('NoResponse');
        } else {
          print('Yes Response');
          print("Login_Api Response : " + decode.toString());

          print("else if condition");
          Emp_ID = jsonDecode(responce.body)[0]["ExtEmpNo"].toString();
          Emp_Name = jsonDecode(responce.body)[0]["UserName"].toString();
          Emp_Designation = jsonDecode(responce.body)[0]["Desg"].toString();

          print("check Emp_ID : "+Emp_ID.toString());
          print("check Emp_Name : "+Emp_Name.toString());
          print("check Emp_Designation : "+Emp_Designation.toString());

          if (Emp_ID.isEmpty || Emp_ID=="null") {
            loading = false;
            Fluttertoast.showToast(
              msg: "Invalid Credential.!!",
              toastLength: Toast.LENGTH_SHORT,
            );
            setState(() {});
          } else {
            final shrd_prfrnce = await SharedPreferences.getInstance();
            shrd_prfrnce.setString("User_name_str", Emp_Name);
            shrd_prfrnce.setString("User_Designation", Emp_Designation);
            shrd_prfrnce.setString("Username", Emp_ID);
            shrd_prfrnce.setInt("LoginStatus", 1);
            shrd_prfrnce.setString("Device_ID", imeiNum);

            // shrd_prfrnce.setString("Username", "EM0807");

            Navigator.push(context, MaterialPageRoute(builder: (builder)
            => Dash_Board(
              Emp_Designation: Emp_Designation,
              Emp_Id: Emp_ID,Emp_Name: Emp_Name,
            )));

          }

         /*if (jsonDecode(responce.body)[0]["U_ServiceMobIMEI"].toString()=="" ||
              jsonDecode(responce.body)[0]["U_ServiceMobIMEI"].toString().toLowerCase()=="null") {
            print("U_ServiceMobIMEI : "+jsonDecode(responce.body)[0]["U_ServiceMobIMEI"].toString());
            print("if condition");
            if (validation_value>0) {
              Fluttertoast.showToast(msg: "IMEI Number Not Found.!!",
              backgroundColor: Colors.red);
              validation_value=0;
              loading=false;
              setState(() {});
            } else {
              print("ggdfgdfgdf");
              Update_imei();
            }
          } else if (jsonDecode(responce.body)[0]["U_ServiceMobIMEI"].toString()==imeiNum){
            print("else if condition");
            Emp_ID = jsonDecode(responce.body)[0]["ExtEmpNo"].toString();
            Emp_Name = jsonDecode(responce.body)[0]["UserName"].toString();
            Emp_Designation = jsonDecode(responce.body)[0]["Desg"].toString();

            print("check Emp_ID : "+Emp_ID.toString());
            print("check Emp_Name : "+Emp_Name.toString());
            print("check Emp_Designation : "+Emp_Designation.toString());

            if (Emp_ID.isEmpty || Emp_ID=="null") {
              loading = false;
              Fluttertoast.showToast(
                msg: "Invalid Credential.!!",
                toastLength: Toast.LENGTH_SHORT,
              );
              setState(() {});
            } else {
              final shrd_prfrnce = await SharedPreferences.getInstance();
              shrd_prfrnce.setString("User_name_str", Emp_Name);
              shrd_prfrnce.setString("User_Designation", Emp_Designation);
              shrd_prfrnce.setString("Username", Emp_ID);
              shrd_prfrnce.setInt("LoginStatus", 1);
              // shrd_prfrnce.setString("Username", "EM0807");
              Navigator.push(context, MaterialPageRoute(builder: (builder)
            => Dash_Board(
              Emp_Designation: Emp_Designation,
              Emp_Id: Emp_ID,Emp_Name: Emp_Name,
            )));
            }
          } else {
            loading = false;
            Fluttertoast.showToast(msg: "Already Logged in.!!",backgroundColor: Colors.red);
          }*/

          setState(() {});
        }
      } else {
        print('No Data');
        loading=false;
        AwesomeDialog(
            context: context,
            title: "Error",
            desc: "Something Went Wrong Please try again Later.!!",
            dialogType: DialogType.error,
            dismissOnTouchOutside: false,
            btnOkText: "Okay",
            btnOkColor: Colors.green,
            btnOkOnPress: (){
              loading = false;
              setState(() {});
            }
        ).show();
        setState(() {});
      }
    } catch (e) {
      print("Exception Throw on : "+e.toString());
      AwesomeDialog(
        context: context,
        title: "Error",
        desc: "Something Went Wrong Please try again Later.!!",
        dialogType: DialogType.error,
        dismissOnTouchOutside: false,
        btnOkText: "Okay",
        btnOkColor: Colors.green,
        btnOkOnPress: (){
          Navigator.pushAndRemoveUntil(context,
              MaterialPageRoute(builder: (builder)=>Login_Page()),(route)=>false);
          loading = false;
          setState(() {});
        }
      ).show();
    }


  }

  Future Update_imei() async {
    setState(() {
      loading = true;
      print('Update_imei API Runing');
    });

    try {
      validation_value = 1;
      var body = {
        "FORMID": 22,
        "EmpId": usrnamectrlr.text.toString().trim(),
        "EmpName": usrnamectrlr.text.toString().trim(),
        "Status": 0,
        "Remarks": imeiNum.toString(),
      };
      print("Update_imei api body : "+body.toString());
      print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
      var Header = {"Content-Type": "application/json"};
      var responce = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress+'getSpinnerData'),
          body: json.encode(body),
          headers: Header);
      if (responce.statusCode == 200) {
        print("Update_imei"+responce.body.toString());
        final decode = jsonDecode(responce.body);
        // if (decode[0].toString() == '[]') {
        if (jsonDecode(responce.body)[0]["STATUSID"]=="0") {
          //SecClassRoomPeoble.clear();
          Fluttertoast.showToast(
            msg: "IMEI Not Updated.!!",
            backgroundColor: Colors.red,
            toastLength: Toast.LENGTH_SHORT,
          );
          loading = false;
          setState(() {
          });
          print('NoResponse');
        } else {
          print('Yes Response');
          print("Login_Api Response : " + decode.toString());

          if (jsonDecode(responce.body)[0]["STATUSID"].toString()=="1") {
            print("U_ServiceMobIMEI : "+jsonDecode(responce.body)[0]["U_ServiceMobIMEI"].toString());
            Login_api();
            /*print("if condition");
            Emp_ID = jsonDecode(responce.body)[0]["ExtEmpNo"].toString();
            Emp_Name = jsonDecode(responce.body)[0]["UserName"].toString();
            Emp_Designation = jsonDecode(responce.body)[0]["Desg"].toString();

            print("check Emp_ID : "+Emp_ID.toString());
            print("check Emp_Name : "+Emp_Name.toString());
            print("check Emp_Designation : "+Emp_Designation.toString());

              final shrd_prfrnce = await SharedPreferences.getInstance();
              shrd_prfrnce.setString("User_name_str", Emp_Name);
              shrd_prfrnce.setString("User_Designation", Emp_Designation);
              shrd_prfrnce.setString("Username", Emp_ID);
              shrd_prfrnce.setInt("LoginStatus", 1);
              // shrd_prfrnce.setString("Username", "EM0807");
              Navigator.push(context, MaterialPageRoute(builder: (builder)
              => Dash_Board(
                Emp_Designation: Emp_Designation,
                Emp_Id: Emp_ID,Emp_Name: Emp_Name,
              )));*/
          } else {
            Fluttertoast.showToast(
              msg: "IMEI Not Updated.!!",
              backgroundColor: Colors.red,
              toastLength: Toast.LENGTH_SHORT,
            );
          }

          setState(() {});
        }
      } else {
        print('No Data');
        loading=false;
        AwesomeDialog(
            context: context,
            title: "Error",
            desc: "Something Went Wrong Please try again Later.!!",
            dialogType: DialogType.error,
            dismissOnTouchOutside: false,
            btnOkText: "Okay",
            btnOkColor: Colors.green,
            btnOkOnPress: (){
              loading = false;
              setState(() {});
            }
        ).show();
        setState(() {});
      }
    } catch (e) {
      print("Exception Throw on : "+e.toString());
      AwesomeDialog(
          context: context,
          title: "Error",
          desc: "Something Went Wrong Please try again Later.!!",
          dialogType: DialogType.error,
          dismissOnTouchOutside: false,
          btnOkText: "Okay",
          btnOkColor: Colors.green,
          btnOkOnPress: (){
            Navigator.pushAndRemoveUntil(context,
                MaterialPageRoute(builder: (builder)=>Login_Page()),(route)=>false);
            loading = false;
            setState(() {});
          }
      ).show();
    }


  }

  Future CheckUser_IMEI() async {
    setState(() {
      loading = true;
      print('CheckUser_IMEI API Runing');
    });

    try {
      var body = {
        "FORMID": 23,
        "EmpId": usrnamectrlr.text.toString().trim(),
        "EmpName": usrnamectrlr.text.toString().trim(),
        "Status": 0,
        "Remarks": imeiNum.toString(),
      };
      print("CheckUser_IMEI api body : "+body.toString());
      print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
      var Header = {"Content-Type": "application/json"};
      var responce = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress+'getSpinnerData'),
          body: json.encode(body),
          headers: Header);
      if (responce.statusCode == 200) {
        print("CheckUser_IMEI : "+responce.body.toString());
        final decode = jsonDecode(responce.body);
         if (jsonDecode(responce.body)[0]["status"].toString()=="0") {
           Update_imei();
         }else
        if (jsonDecode(responce.body)[0]["U_ServiceMobIMEI"].toString()==""
            && jsonDecode(responce.body)[0]["ExtEmpNo"].toString()==usrnamectrlr.text.toString()||
            jsonDecode(responce.body)[0]["U_ServiceMobIMEI"].toString().toLowerCase()=="null"
                && jsonDecode(responce.body)[0]["ExtEmpNo"].toString().toLowerCase()==usrnamectrlr.text.toString()) {
          /*Fluttertoast.showToast(
            msg: "IMEI Not Updated.!!",
            backgroundColor: Colors.red,
            toastLength: Toast.LENGTH_SHORT,
          );*/
          Update_imei();
          prvs_IMEI_Num = "";
          loading = false;
          setState(() {});
          print('NoResponse');
        } else {
          print('Yes Response');
          print("CheckUser_IMEI Response : " + decode.toString());
          prvs_IMEI_Num = jsonDecode(responce.body)[0]["U_ServiceMobIMEI"].toString();
          IMEI_check_User = jsonDecode(responce.body)[0]["ExtEmpNo"].toString();

          imei_data_list = Imei_data_list.fromJson(jsonDecode(responce.body));
          print("imei_data_list Size : "+imei_data_list.details.length.toString());

          /*bool validate = false;

          for (int mk=0;mk<imei_data_list.details.length;mk++) {
            if (usrnamectrlr.text.toString() == imei_data_list.details[mk].extEmpNo.toString()) {
              Login_api();
              validate = true;
            }
          }
          if (validate==false) {
            Fluttertoast.showToast(
                msg: "This Employee ID, Already Logged in Another Device.!!",
                backgroundColor: Colour_configs.red_clr);
          }*/


          // imeiNum
          print("imei number in backend usrnamectrlr : "+usrnamectrlr.text.toString());
          print("imei number in backend IMEI_check_User : "+IMEI_check_User);
          print("imei number in backend : "+prvs_IMEI_Num);
          print("get imei : "+imeiNum);
          // if (imeiNum.toString()==prvs_IMEI_Num.toString()) {
          if (IMEI_check_User.toString()==usrnamectrlr.text.toString() && imeiNum.toString()==prvs_IMEI_Num.toString()) {
            print("imei number if condition");
            Login_api();
          } else {
            Fluttertoast.showToast(
                msg: "This Employee ID, Already Logged in Another Device.!!",
            backgroundColor: Colour_configs.red_clr);
          }
          loading = false;
          setState(() {});
        }
      } else {
        print('No Data');
        loading=false;
        AwesomeDialog(
            context: context,
            title: "Error",
            desc: "Something Went Wrong Please try again Later.!!",
            dialogType: DialogType.error,
            dismissOnTouchOutside: false,
            btnOkText: "Okay",
            btnOkColor: Colors.green,
            btnOkOnPress: (){
              loading = false;
              setState(() {});
            }
        ).show();
        setState(() {});
      }
    } catch (e) {
      print("Exception Throw on : "+e.toString());
      AwesomeDialog(
          context: context,
          title: "Error",
          desc: "Something Went Wrong Please try again Later.!!",
          dialogType: DialogType.error,
          dismissOnTouchOutside: false,
          btnOkText: "Okay",
          btnOkColor: Colors.green,
          btnOkOnPress: (){
            Navigator.pushAndRemoveUntil(context,
                MaterialPageRoute(builder: (builder)=>Login_Page()),(route)=>false);
            loading = false;
            setState(() {});
          }
      ).show();
    }


  }

  Future<void> getImei_number() async {
    loading=true;
    setState(() {});
    // imeiNum =(await UniqueIdentifier.serial)!;

    imeiNum = (await FlutterDeviceImei.instance.getIMEI())!;
     print("imei Number : "+imeiNum);
    loading=false;
    setState(() {});
    print("vkdsvnjvb : "+ imeiNum.toString());

  }

  Future<bool> handleLocationPermission() async {

    try {
      bool serviceEnabled;
      LocationPermission permission;
      bool newserviceEnabled;

      permission = await Geolocator.checkPermission();
      serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (permission == LocationPermission.denied) {
        print("jdvbjvjb");
        exit(0);
      } else if (permission == LocationPermission.deniedForever) {
        print("sdsbdfb");
        permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          exit(0);
        }
      }

      if (!serviceEnabled) {

        permission = await Geolocator.checkPermission();
        print("vkdnkdnkj : "+LocationPermission.denied.toString());
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
          if (permission == LocationPermission.denied) {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Location permissions are denied')));
            return false;
          }
        }
        if (permission == LocationPermission.deniedForever) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text('Location permissions are permanently denied, we cannot request permissions.')));
          return false;
        }
        return true;

        newserviceEnabled = await Geolocator.isLocationServiceEnabled();

        if (newserviceEnabled) {
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (builder)=> Dash_Board()), (route) => false);
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text('Location services are disabled. Please enable the services')));
        }

        return false;
      }
      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Location permissions are denied')));
          return false;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Location permissions are permanently denied, we cannot request permissions.')));
        return false;
      }
      return true;
    } catch (ex) {
      exit(0);
      // return false;
    }

  }

  Future<bool> request_all_permission() async {
    bool ispermission_granted = true;
    Map<Permission, PermissionStatus> statuses = await [
      Permission.manageExternalStorage,
      Permission.camera,
      Permission.storage
      //add more permission to request here.
    ].request();

    // if(statuses[Permission.location]!.isDenied){ //check each permission status after.
    // print("Location permission is denied.");
    // }

    // await Permission.camera.request();

    if(statuses[Permission.camera]!.isDenied){ //check each permission status after.
      print("Camera permission is denied.");
      statuses = await[Permission.camera].request();
      setState(() {});
    } else if (statuses[Permission.camera]!.isPermanentlyDenied) {
      AwesomeDialog(context: context,
        width: 200,
        title: "Warning.!!",
        desc: "if use this app, must need a Camera access Permission.!!!",
        btnOkColor: Colors.green,
        animType: AnimType.bottomSlide,
        btnOkOnPress: () async {
          var status;
          status = await Permission.camera.request();
          status = await Permission.camera.status;
          if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
            exit(0);
          }},
      ).show();
    }

    if(statuses[Permission.manageExternalStorage]!.isDenied){ //check each permission status after.
      print("Camera permission is denied.");
      ispermission_granted = false;
      statuses = await[Permission.camera].request();
      setState(() {});
    } else if (statuses[Permission.manageExternalStorage]!.isPermanentlyDenied) {
      AwesomeDialog(
        context: context,
        width: 200,
        title: "Warning.!!",
        desc: "if use this app, must need a Storage access Permission.!!!",
        btnOkColor: Colors.green,
        animType: AnimType.bottomSlide,
        btnOkOnPress: () async {
          var status;
          status = await Permission.manageExternalStorage.request();
          status = await Permission.manageExternalStorage.status;
          if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
            exit(0);
          }},
      ).show();
    }

    if(statuses[Permission.storage]!.isDenied){ //check each permission status after.
      print("Camera permission is denied.");
      ispermission_granted = false;
      setState(() {});
    } else if (statuses[Permission.storage]!.isPermanentlyDenied) {
      AwesomeDialog(
        context: context,
        width: 200,
        title: "Warning.!!",
        desc: "if use this app, must need a Storage access Permission.!!!",
        btnOkColor: Colors.green,
        animType: AnimType.bottomSlide,
        btnOkOnPress: () async {
          var status;
          status = await Permission.storage.request();
          status = await Permission.storage.status;
          if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
            exit(0);
          }},
      ).show();
    }

    if (statuses[Permission.photos]!.isPermanentlyDenied) {
      print("Camera permission is denied.");
      statuses = await[Permission.photos].request();
      setState(() {});
    } else if (statuses[Permission.photos]!.isPermanentlyDenied) {
      AwesomeDialog(
        context: context,
        width: 200,
        title: "Warning.!!",
        desc: "if use this app, must need a photos access Permission.!!!",
        btnOkColor: Colors.green,
        animType: AnimType.bottomSlide,
        btnOkOnPress: () async {
          var status;
          status = await Permission.photos.request();
          status = await Permission.photos.status;
          if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
            exit(0);
          }},
      ).show();
    }
    return ispermission_granted;
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      // backgroundColor: Colors.pinkAccent[700],
      // appBar: AppBar(
      //   centerTitle: true,
      //   title: Text("Login"),
      // ),
      body: SafeArea(
        child: loading==true ?
        Container(
            margin: EdgeInsets.only(top: height / 30),
            child: Center(
              child: Lottie.asset('assets/linear_loding_anim.json',
                  repeat: true,
                  reverse: true,
                  animate: true,
                  width: width / 1.5),
            )
          // child: Image.asset('assets/lottie_load.json'),
        )
            : SingleChildScrollView(
          child: Column(
            children: [

              Container(
                height: height / 3,
                decoration: BoxDecoration(
                    // color: Colors.deepOrange,
                    gradient: const LinearGradient(
                        colors: [
                          Colour_configs.jmbo_lgo_pink,
                          Colour_configs.jmbo_lgo_pink
                        ],
                        begin: FractionalOffset(0, 0),
                        end: FractionalOffset(0, 1),
                        stops: [0.0, 1.0],
                        tileMode: TileMode.clamp),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(height / 8),
                    )),
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.all(0),
                      child: Center(
                        child: Image.asset(
                          "assets/jumbo_logo.png",
                          height: height / 10,
                          width: width / 5,
                        ),
                      ),
                    ),
                    Container(
                      width: width / 1,
                      height: height / 10,
                      margin: const EdgeInsets.all(0),
                      child: Row(
                        // mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          SizedBox(width: width / 20, height: height / 10),
                          const Text(
                            'Be',
                            style: TextStyle(
                                fontSize: 43.0,
                                color: Colour_configs.white_clr),
                          ),
                          SizedBox(width: width / 40, height: 0),
                          DefaultTextStyle(
                            style: TextStyle(
                                fontSize: height / 20,
                                fontWeight: FontWeight.bold,
                                // fontFamily: 'Horizon',
                                color: Colour_configs.white_clr),
                            child: AnimatedTextKit(
                              repeatForever: true,
                              animatedTexts: [
                                RotateAnimatedText('UNITED'),
                                RotateAnimatedText('OPTIMISTIC'),
                                RotateAnimatedText('DIFFERENT'),
                              ],
                              // onTap: () {
                              //   print("Tap Event");
                              // },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: height / 30),
                      child: Center(
                          child: Text(
                        "Login",
                        style: TextStyle(
                          color: Colour_configs.white_clr,
                          fontSize: height / 25,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: height / 10,
              ),

              Container(
                margin: EdgeInsets.only(left: width/13),
                child: Text(
                  "Device Id : "+imeiNum.toString(),
                  style: TextStyle(
                      color: Colour_configs.jmbo_lgo_pink,
                      fontWeight: FontWeight.w600,
                    fontSize: 16
                  ),
                ),
              ),

              SizedBox(
                height: height / 60,
              ),

              Container(
                height: height / 13,
                margin: EdgeInsets.only(right: width / 20, left: width / 20),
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
                        borderRadius: BorderRadius.circular(width / 15),
                      ),
                      suffixIcon: GestureDetector(
                          onTap: () {
                            usrName_clr_icon_cntrl();
                          },
                          child: Visibility(
                              visible: vsblty_usrname,
                              child: const Icon(
                                Icons.cancel,
                                color: Colour_configs.jmbo_lgo_pink,
                              ))),
                      border: const OutlineInputBorder(
                        borderSide:
                            BorderSide(color: Colour_configs.jmbo_lgo_pink),
                        borderRadius: BorderRadius.all(
                          Radius.circular(25),
                        ),
                        // borderSide: BorderSide(color: Colors.orange)
                      ),
                      // enabledBorder: OutlineInputBorder(
                      //     borderSide: BorderSide(color: Colors.teal))
                    ),
                    onChanged: (value) {
                      usrNameclr_vsbl(value);
                    }),
                // decoration: ThemeHelper().inputBoxDecorationShaddow(),
                // decoration: BoxDecoration(
                //     borderRadius: BorderRadius.all(Radius.circular(25)),
                //     border: Border.all(color: Colors.teal))
              ),
              SizedBox(
                height: height / 20,
              ),
              Container(
                height: height / 13,
                margin: EdgeInsets.only(right: width / 20, left: width / 20),
                child: TextField(
                    controller: pswrdctrlr,
                    obscureText: pswrd_visiblecntlr,
                    cursorColor: Colour_configs.jmbo_lgo_pink,
                    // decoration: ThemeHelper().textInputDecoration(
                    //     'Password', 'Enter your password'),
                    decoration: InputDecoration(
                        labelText: "Password",
                        labelStyle: const TextStyle(
                            color: Colour_configs.jmbo_lgo_pink),
                        hintText: "Enter Your Password",
                        focusColor: Colour_configs.jmbo_lgo_pink,
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                              color: Colour_configs.jmbo_lgo_pink, width: 2.0),
                          borderRadius: BorderRadius.circular(width / 15),
                        ),
                        suffixIcon: GestureDetector(
                            onTap: () {
                              Password_obscr_ctlr();
                            },
                            // child: Icon(pswrd_visiblecntlr
                            //     ? Icons.visibility_off_sharp
                            //     : Icons.visibility)
                            child: pswrd_visiblecntlr
                                ? const Icon(
                                    Icons.visibility_off_sharp,
                                    color: Colour_configs.jmbo_lgo_pink,
                                  )
                                : const Icon(Icons.visibility,
                                    color: Colour_configs.jmbo_lgo_pink)),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                                Radius.circular(width / 15))))),
                // decoration: ThemeHelper().inputBoxDecorationShaddow(),
              ),
              SizedBox(
                height: width / 20,
              ),
              Container(
                height: height / 20,
                width: width,
                margin: EdgeInsets.only(right: width / 20),
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (builder)=>Forget_password_screen()));
                  },
                  child: Text(
                    "Forget Password..?",
                    style: TextStyle(fontSize: height / 58),
                  ),
                ),
              ),
              SizedBox(
                height: height / 20,
              ),
              InkWell(
                onTap: () async {
                  if (usrnamectrlr.text.isEmpty) {
                    Fluttertoast.showToast(
                      msg: "Username should not left Empty.!!",
                      toastLength: Toast.LENGTH_SHORT,
                    );
                  } else if (pswrdctrlr.text.isEmpty) {
                    Fluttertoast.showToast(
                      msg: "Password should not left Empty.!!",
                      toastLength: Toast.LENGTH_SHORT,
                    );
                  } else {
                    CheckUser_IMEI();
                  }
                },
                child: Container(
                  height: height / 18,
                  width: width / 1.5,
                  margin: EdgeInsets.only(left: width / 20, right: width / 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(width / 25)),
                    // color: Colors.deepOrange,
                    gradient: const LinearGradient(
                        colors: [
                          Colour_configs.jmbo_lgo_pink,
                          Colour_configs.jmbo_lgo_pink,
                        ],
                        begin: FractionalOffset(0, 0),
                        end: FractionalOffset(0, 1),
                        stops: [0.0, 1.0],
                        tileMode: TileMode.clamp),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Login",
                        style: TextStyle(
                            color: Colour_configs.white_clr,
                            fontWeight: FontWeight.bold,
                            fontSize: height / 45),
                      )
                    ],
                  ),
                ),
              ),

              // Version
              SizedBox(height: height/35,),
              Text(
                ""+App_Constants.version_code,
                style: TextStyle(
                  color: Colour_configs.jmbo_lgo_pink,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}



class Imei_data_list {
  final List<Imei_validation_model> details;

  Imei_data_list({
    required this.details,
  });

  factory Imei_data_list.fromJson(List<dynamic> parsedJson) {
    List<Imei_validation_model> details = [];
    details = parsedJson.map((i) => Imei_validation_model.fromJson(i)).toList();

    return Imei_data_list(details: details);
  }
}

class Imei_validation_model {
  String? uServiceMobIMEI;
  String? extEmpNo;

  Imei_validation_model({this.uServiceMobIMEI, this.extEmpNo});

  Imei_validation_model.fromJson(Map<String, dynamic> json) {
    uServiceMobIMEI = json['U_ServiceMobIMEI'];
    extEmpNo = json['ExtEmpNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['U_ServiceMobIMEI'] = this.uServiceMobIMEI;
    data['ExtEmpNo'] = this.extEmpNo;
    return data;
  }
}