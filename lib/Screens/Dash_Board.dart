import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:jumboservice_new/Colour_configs.dart';
import 'package:jumboservice_new/Screens/Reset_password_screen.dart';
import 'package:jumboservice_new/Screens/Login_page.dart';
import 'package:jumboservice_new/Screens/Ticket2.dart';
import 'package:lottie/lottie.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../App_Constatnts.dart';
import '../TooltipMenuShape.dart';
import 'Tickets.dart';

class Dash_Board extends StatefulWidget {
  Dash_Board({
    Key? key,
    this.Emp_Id,
    this.Emp_Name,
    this.Emp_Designation,
  }) : super(key: key);

  var Emp_Id;
  var Emp_Name;
  var Emp_Designation;

  @override
  State<Dash_Board> createState() => _Dash_BoardState();
}



class _Dash_BoardState extends State<Dash_Board> {
  List<_SalesData> data = [
    _SalesData('Jan', 35),
    _SalesData('Feb', 28),
    _SalesData('Mar', 34),
    _SalesData('Apr', 32),
    _SalesData('May', 40)
  ];

  bool loading = false;


  @override
  void initState() {
    super.initState();
    // loading = false;
    // permissionreq();
    _handleLocationPermission();
    setState(() {});
  }

  Future<void> clear_sharedpreference() async {
    var shared_preference = await SharedPreferences.getInstance();
    shared_preference.clear();
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (builder)=>
        Login_Page()),(route)=>false);
  }

  int backpressed_index = 0;
  Future<bool> onBackPressed () {
    print("onBackPressed func inside");
    backpressed_index = backpressed_index+1;
    print ("Back Pressed");
    if (backpressed_index==1) {
      Fluttertoast.showToast(msg: "Press Again to exit.!!",);
    } else {
      print("double time pressed exit app");
      exit(0);
    }

    Future.delayed(
      const Duration(milliseconds: 300),
          () => backpressed_index = 0,
    );

    return Future.value(false);

  }


  Future<void> permissionreq() async {

    // await Permission.location.serviceStatus.isEnabled;
    print("nvjsbvjsdb : permissionreq");
    if (await Permission.location.serviceStatus.isEnabled) {
      print("vnjvbv");
    } else {
      var locationperm = await Permission.location.status;

      if (locationperm.isGranted) {
        print("Permission Granted");
      } else if (locationperm.isDenied) {
        AwesomeDialog(
            context: context,
            title: "Info",
            desc: "Location permissions are permanently denied, we cannot request permissions.",
            dialogType: DialogType.error,
            dismissOnTouchOutside: false,
            btnOkText: "Okay",
            btnOkColor: Colors.green,
            btnOkOnPress: (){
              exit(0);
              // Navigator.of(context);
              setState(() {});
            }
        ).show();
      }
    }
  }


  Future<bool> _handleLocationPermission() async {

    try {
      bool serviceEnabled;
      LocationPermission permission;
      bool newserviceEnabled;
      permission = await Geolocator.checkPermission();
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (permission == LocationPermission.denied) {
        print("jdvbjvjb");
        // exit(0);
      } else if (permission == LocationPermission.deniedForever) {
        print("sdsbdfb");
        permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          // exit(0);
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
      print("Exception on _handleLocationPermission : "+ex.toString());
      exit(0);
      // return false;
    }

  }


  Future<bool> _handleLocationPermission_new() async {
    print("hdhfbhvhdv");
    try {
      bool serviceEnabled;
      LocationPermission permission;
      bool newserviceEnabled;

      permission = await Geolocator.checkPermission();
      serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (permission == LocationPermission.denied) {
        print("jdvbjvjb");
        // exit(0);
      } else if (permission == LocationPermission.deniedForever) {
        print("sdsbdfb");
        permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          // exit(0);
        }
      }


      if (!serviceEnabled) {
        permission = await Geolocator.checkPermission();
        serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (permission == LocationPermission.denied) {
          print("jdvbjvjb");
          // exit(0);
        } else if (permission == LocationPermission.deniedForever) {
          print("sdsbdfb");
        } else {
          print("nvjbvj : "+permission.toString());
        }
      }







      // if (!serviceEnabled) {
      //
      //   permission = await Geolocator.checkPermission();
      //   print("vkdnkdnkj : "+LocationPermission.denied.toString());
      //   if (permission == LocationPermission.denied) {
      //     permission = await Geolocator.requestPermission();
      //     if (permission == LocationPermission.denied) {
      //       ScaffoldMessenger.of(context).showSnackBar(
      //           const SnackBar(content: Text('Location permissions are denied')));
      //       return false;
      //     }
      //   }
      //   if (permission == LocationPermission.deniedForever) {
      //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      //         content: Text('Location permissions are permanently denied, we cannot request permissions.')));
      //     return false;
      //   }
      //   return true;
      // }
      return true;
    } catch (ex) {
      exit(0);
      // return false;
    }

  }


  /*void _sendSMS(String message, List<String> recipents) async {
    String _result = await sendSMS(message: message, recipients: recipents)
        .catchError((onError) {
      print(onError);
    });
    print(_result);
  }*/

  String message = "This is a test message!";
  List<String> recipents = ["8098738288", "8438337765"];



  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Stack(
      children: [
        Scaffold(
            backgroundColor: Colour_configs.white_clr,
            body: WillPopScope(
              onWillPop: ()=>onBackPressed(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: width,
                    height: height / 18,
                    child: CustomPaint(
                      painter: MyPainter(),
                      // size: Size(width, height)
                    ),
                  ),

                  // SizedBox(
                  //   height: height / 28,
                  // ),

                  Container(
                    width: width,
                    // height: height / 5,
                    height: height / 4.30,
                    // color: Colors.teal,
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          margin: EdgeInsets.only(left: width/10),
                          child: PopupMenuButton(
                              offset: const Offset(0, 40),
                              shape: const TooltipMenuShape(),
                              child: Container(
                                // padding: Dimens.edgeInsets8,
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  // color: Colors.green,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  Icons.menu,
                                  size: 25,
                                  color: Colors.white,
                                ),
                              ),
                              onSelected: (value) {
                                if (value == 1) {
                                  print("selectes == 1");
                                  Navigator.push(context, MaterialPageRoute(builder: (builder)=>
                                  Reset_password_screen()));
                                } else if (value == 2) {
                                  print("selectes == 2");
                                  AwesomeDialog(
                                    context: context,
                                    alignment: Alignment.center,
                                    animType: AnimType.bottomSlide,
                                    desc: "Are You Sure want to Logout.!!",
                                    title: "Info",
                                    dialogType: DialogType.info,
                                    btnOkColor: Colors.green,
                                    btnOkText: "Yes",
                                    btnOkOnPress: (){clear_sharedpreference();},
                                    btnCancelColor: Colors.red,
                                    btnCancelText: "No",
                                    btnCancelOnPress: (){Navigator.pop(context);},
                                  ).show();
                                  // clear_sharedpreference();
                                  // final shrd_prfrnce = await SharedPreferences.getInstance();
                                  // shrd_prfrnce.clear();
                                  // shrd_prfrnce.setString("Username", Emp_ID);
                                  // shrd_prfrnce.setString("User_name_str", Emp_Name);
                                  // shrd_prfrnce.setString("User_Designation", Emp_Designation);
                                }
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.lock_reset,
                                        size: height/25,
                                        color: Colors.black,
                                      ),
                                      SizedBox(width: width/35,),
                                      Text(
                                        "Reset Password",
                                        // style: Styles.boldBlack14,
                                        style: TextStyle(
                                          fontSize: height/50,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                  value: 1,
                                ),
                                PopupMenuItem(
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.logout_sharp,
                                        size: height/25,
                                        color: Colors.black,
                                      ),
                                      // Dimens.boxWidth10,
                                      SizedBox(width: width/35,),
                                      Text(
                                        "Logout",
                                        // style: Styles.boldBlack14,
                                        style: TextStyle(
                                          fontSize: height/50,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                  value: 2,
                                )
                              ]),
                        ),

                        // GestureDetector(
                        //   onTap: () {
                        //     print("clickedd");
                        //     _sendSMS(message, recipents);
                        //   },
                        //   child: Container(
                        //     child: Icon(Icons.add,
                        //     color: Colors.white,
                        //     size: 50),
                        //   ),
                        // ),

                        SizedBox(height: height/40,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Column(
                            //   crossAxisAlignment: CrossAxisAlignment.start,
                            //   children: [
                            //     Center(
                            //       child: Expanded(
                            //         child: Container(
                            //           // margin: EdgeInsets.only(top: height / 50),
                            //           width: width / 4,
                            //           height: height / 5,
                            //           // color: Colors.teal,
                            //           child: Lottie.asset(
                            //             "assets/account_anim.json"
                            //           ),
                            //         ),
                            //       ),
                            //     ),
                            //     // Container(
                            //     //   width: width / 2,
                            //     //   height: height / 20,
                            //     //   color: Colors.red,
                            //     // ),
                            //   ],
                            // ),

                            Expanded(
                              flex: 1,
                              child: Container(
                                // color: Colors.green,
                                child: Column(
                                  children: [
                                    Container(
                                        child: Center(
                                      child: Lottie.asset("assets/account_anim.json",
                                        width: width/4.6,
                                        height: height/8
                                        // fit: BoxFit.cover,
                                      ),
                                    )),
                                  ],
                                ),
                              ),
                            ),

                            Expanded(
                              flex: 3,
                              child: Container(
                                // color: Colors.red,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      // color: Colors.white,
                                      width: width/1.46,
                                        margin: EdgeInsets.only(left: width / 25, /*top: height / 30,*/),
                                        child: Text(
                                          // "User Name : ${widget.Emp_Name.toString().substring(0,1)}"
                                          //     "${widget.Emp_Name.toString().toLowerCase().substring(1,15)}",
                                          // "User Name : 12345678901234",
                                          // "User Name : ${widget.Emp_Name.toString().substring(0,15)}",
                                          // "User Name : ${widget.Emp_Name.toString()}",
                                          widget.Emp_Name.toString().length >=15 ?
                                          "User Name : ${widget.Emp_Name.toString().substring(0,15)}" :
                                          "User Name : ${widget.Emp_Name.toString()}",
                                          maxLines: 1,
                                          style: TextStyle(
                                              fontSize: height / 50,
                                              color: Colour_configs.white_clr,
                                              // fontWeight: FontWeight.bold
                                              fontWeight: FontWeight.w600
                                          ),
                                        )),
                                    Container(
                                        width: width/1.46,
                                        margin: EdgeInsets.only(
                                            left: width / 25, top: height / 30),
                                        child: Text(
                                          "Designation : ${widget.Emp_Designation.toString()}",
                                          style: TextStyle(
                                              fontSize: height / 50,
                                              color: Colour_configs.white_clr,
                                              fontWeight: FontWeight.bold),
                                        )),
                                    Container(
                                        width: width/1.46,
                                        margin: EdgeInsets.only(
                                            left: width / 25, top: height / 30),
                                        child: Text(
                                          "Employee No : ${widget.Emp_Id.toString()}",
                                          style: TextStyle(
                                              fontSize: height / 50,
                                              color: Colour_configs.white_clr,
                                              fontWeight: FontWeight.bold),
                                        )),
                                    // Container(
                                    //   width: width / 2,
                                    //   height: height / 20,
                                    //   color: Colors.blue,
                                    // ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  App_Constants.isTest==true ? Center(
                      child: Container(
                        // margin: EdgeInsets.only(top: height / 30),
                        child: Text("(TEST)",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colour_configs.white_clr,
                                fontSize: height / 35)),
                      )) : Container(),

                  Center(
                      child: Container(
                        margin: App_Constants.isTest==true ? EdgeInsets.all(0) :
                    EdgeInsets.only(top: height / 30),
                    child: Text("DASH BOARD",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colour_configs.white_clr,
                            fontSize: height / 35)),
                  )),
                  SizedBox(
                    height: height / 30,
                  ),
                  Container(
                    height: height / 4,
                    child:SfCartesianChart(
                      primaryXAxis: CategoryAxis(),

                      // Chart title
                      title: ChartTitle(
                        text: 'Half yearly sales analysis',
                      ),

                      // Enable legend
                      legend: Legend(isVisible: true),

                      // Enable tooltip
                      tooltipBehavior: TooltipBehavior(enable: true),

                      // ✅ Use CartesianSeries instead of ChartSeries
                      series: <CartesianSeries<_SalesData, String>>[
                        LineSeries<_SalesData, String>(
                          dataSource: data,
                          xValueMapper: (_SalesData sales, _) => sales.year,
                          yValueMapper: (_SalesData sales, _) => sales.sales,
                          name: 'Sales',
                          color: Colour_configs.jmbo_lgo_pink,
                          animationDuration: 5,
                          dataLabelSettings: DataLabelSettings(isVisible: true),
                        ),
                      ],
                    )



                    // SfCartesianChart(
                    //     primaryXAxis: CategoryAxis(),
                    //     // Chart title
                    //     title: ChartTitle(
                    //       text: 'Half yearly sales analysis',
                    //     ),
                    //     // Enable legend
                    //     legend: Legend(isVisible: true),
                    //     // Enable tooltip
                    //     tooltipBehavior: TooltipBehavior(enable: true),
                    //     series: <ChartSeries<_SalesData, String>>[
                    //       LineSeries<_SalesData, String>(
                    //           dataSource: data,
                    //           xValueMapper: (_SalesData sales, _) => sales.year,
                    //           yValueMapper: (_SalesData sales, _) => sales.sales,
                    //           name: 'Sales',
                    //           color: Colour_configs.jmbo_lgo_pink,
                    //           animationDuration: 5,
                    //           // width: width / 75,
                    //           // Enable data label
                    //           dataLabelSettings:
                    //               DataLabelSettings(isVisible: true))
                    //     ]),
                  ),
                  // Expanded(
                  //   child: Padding(
                  //     padding: const EdgeInsets.all(8.0),
                  //     //Initialize the spark charts widget
                  //     child: SfSparkLineChart.custom(
                  //       //Enable the trackball
                  //       trackball: SparkChartTrackball(
                  //           activationMode: SparkChartActivationMode.tap),
                  //       //Enable marker
                  //       marker: SparkChartMarker(
                  //           displayMode: SparkChartMarkerDisplayMode.all),
                  //       //Enable data label
                  //       labelDisplayMode: SparkChartLabelDisplayMode.all,
                  //       xValueMapper: (int index) => data[index].year,
                  //       yValueMapper: (int index) => data[index].sales,
                  //       dataCount: 5,
                  //     ),
                  //   ),
                  // ),
                  Expanded(
                    child: GridView.count(
                        mainAxisSpacing: 10,
                        crossAxisCount: 2,
                        children: <Widget>[
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (builder) => Tickets()));
                            },
                            child: Card(
                              // elevation: 10,
                              elevation: 3,
                              color: Colors.white,
                              //   #ffffff
                              // color: Color(0xffffffff),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  // Image.network(
                                  //   "https://st2.depositphotos.com/5425740/9532/v/380/depositphotos_95328970-stock-illustration-vector-group-of-students.jpg",
                                  //   height: 120,
                                  // ),
                                  Lottie.asset("assets/tickets_logo_anim.json",
                                      height: height / 8, width: width / 2.5),
                                  // Image.asset("assets/jumbo_logo.png"),
                                  SizedBox(
                                    height: height / 30,
                                  ),
                                  Text('Service Job'),
                                ],
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (builder) => const Tickets2()));
                            },
                            child: Card(
                              // elevation: 10,
                              elevation: 3,
                              color: Colors.white,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  // Image.network(
                                  //   "https://st2.depositphotos.com/5425740/9532/v/380/depositphotos_95328970-stock-illustration-vector-group-of-students.jpg",
                                  //   height: 120,
                                  // ),
                                  Lottie.asset("assets/kpi_logo.json",
                                      height: height / 8, width: width / 2.5),
                                  // Image.asset("assets/jumbo_logo.png"),
                                  SizedBox(
                                    height: height / 30,
                                  ),
                                  Text('KPI'),
                                ],
                              ),
                            ),
                          ),
                        ]),
                  )
                ],
              ),
            )),
      ],
    );
  }
}

class MyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Paint paint = Paint()..color = Colors.white;
    Paint paint = Paint()..color = Colour_configs.jmbo_lgo_pink;

    // final paint = Paint()
    //   ..shader = ui.Gradient.linear(
    //     startOffset,
    //     endOffset,
    //     [
    //       color1,
    //       color2,
    //     ],
    //   );

    // final paint = Paint()
    //   ..shader = RadialGradient(
    //     colors: [
    //       Colors.blueAccent,
    //       Colour_configs.org_clr,
    //     ],
    //   ).createShader(Rect.fromCircle(
    //     center: Offset(size.width / 2, size.height / 1.3),
    //     radius: 100,
    //   ));

    // canvas.drawArc(
    //   Rect.fromCenter(
    //     center: Offset(size.height / 2, size.width / 2),
    //     height: size.height,
    //     width: size.width,
    //   ),
    //   size.width / 1.3,
    //   size.width / 1.3,
    //   true,
    //   paint,
    // );

    var center = Offset(size.width / 2, size.height / 20);
    canvas.drawCircle(center, size.width / 1.3, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;

  @override
  bool? hitTest(Offset position) {
    // TODO: implement hitTest
    return super.hitTest(position);
  }
}

class _SalesData {
  _SalesData(this.year, this.sales);

  final String year;
  final double sales;
}
