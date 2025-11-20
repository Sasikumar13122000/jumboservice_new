import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:http/http.dart' as http;
import 'package:jumboservice_new/Colour_configs.dart';
import 'package:jumboservice_new/Model/TicketModel.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';

import '../App_Constatnts.dart';
import 'Ticket_Details_page.dart';

class Tickets2 extends StatefulWidget {
  const Tickets2({Key? key}) : super(key: key);

  @override
  State<Tickets2> createState() => _Tickets2State();
}

class _Tickets2State extends State<Tickets2> {
  TextEditingController location_cntrlr = TextEditingController();
  TicketList TicketDetails_list_date = TicketList(details: []);
  TicketList TicketDetails_list_Chid = TicketList(details: []);
  // late Ticket_dmy_list_mdl TicketDetails_list_dummy;
  List<String> dmy_date_list = [];
  List<MyDateAndJob> secMyDateAndJob = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    location_cntrlr.text =
        "name";
    getDate();
    // getListDetails123();
  }

  Future getDate() async {
    setState(() {
      loading = true;
      print('getHeaderSalesData API Runing');
    });

    var body = {
      "FORMID": 1,
      "EmpId": "EM2514",
      "EmpName": "0",
      "Status": 0,
      "Remarks": "0"
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getListDetails'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getListDetails'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      if (decode[0].toString() == '[]') {
        //SecClassRoomPeoble.clear();
        setState(() {
          // loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        setState(() {
          TicketDetails_list_date =
              TicketList.fromJson(jsonDecode(responce.body));

          for (int i = 0; i < TicketDetails_list_date.details.length; i++) {
            secMyDateAndJob.add(
                MyDateAndJob(TicketDetails_list_date.details[i].docDate, ''));
          }

          setState(() {
            loading = false;
            print("new data ");
            getDetalies();
          });
        });
      }
    } else {
      print('No Data');
    }
  }

  Future getDetalies() async {
    setState(() {
      loading = true;
      print('getHeaderSalesData API Runing');
    });

    var body = {
      "FORMID": 2,
      "EmpId": "EM2514",
      "EmpName": "0",
      "Status": 0,
      "Remarks": "0"
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getListDetails'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getListDetails'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      if (decode[0].toString() == '[]') {
        //SecClassRoomPeoble.clear();
        setState(() {
          // loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        setState(() {
          TicketDetails_list_Chid =
              TicketList.fromJson(jsonDecode(responce.body));
          setState(() {
            loading = false;
            print("new data ");
          });
        });
      }
    } else {
      print('No Data');
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tickets"),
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

      //      BODY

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
              )
          : IgnorePointer(
              ignoring: loading,
              child: SingleChildScrollView(
                child: SafeArea(
                  // child: Text("nnnnns"),
                  child: Column(
                    children: [
                      Container(
                        height: height,
                        width: width,
                        margin: const EdgeInsets.all(0),
                        child: AnimationLimiter(
                          child: ListView.builder(
                            shrinkWrap: true,
                            // scrollDirection: Axis.vertical,
                            padding: EdgeInsets.all(width / 20),
                            physics: const BouncingScrollPhysics(
                                parent: AlwaysScrollableScrollPhysics()),
                            // physics: AlwaysScrollableScrollPhysics(),
                            itemCount: TicketDetails_list_date.details.length,
                            itemBuilder: (BuildContext context, int index) {
                              return AnimationConfiguration.staggeredList(
                                  position: index,
                                  delay: const Duration(milliseconds: 100),
                                  child: SlideAnimation(
                                      duration:
                                          const Duration(milliseconds: 2500),
                                      curve: Curves.fastLinearToSlowEaseIn,
                                      horizontalOffset: -500,
                                      verticalOffset: -850,
                                      child: Column(
                                        children: [
                                          Container(
                                            height: height / 20,
                                            width: width,
                                            decoration: BoxDecoration(
                                                color: Colour_configs
                                                    .light_grey_clr,
                                                borderRadius: BorderRadius.only(
                                                    topLeft: Radius.circular(
                                                        width / 20),
                                                    topRight: Radius.circular(
                                                        width / 20))),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Container(
                                                  margin: EdgeInsets.only(
                                                      left: width / 30),
                                                  child: Text(
                                                    TicketDetails_list_date
                                                        .details[index].docDate
                                                        .toString(),
                                                    style: const TextStyle(
                                                        color: Colour_configs
                                                            .white_clr,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                                Container(
                                                    margin: EdgeInsets.only(
                                                        right: width / 30),
                                                    child: const Icon(
                                                      Icons.location_on,
                                                      color: Colour_configs
                                                          .jmbo_lgo_pink,
                                                    ))
                                              ],
                                            ),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(
                                                bottom: width / 20),
                                            height: height / 3,
                                            decoration: BoxDecoration(
                                              color: Colour_configs.white_clr,
                                              // borderRadius: const BorderRadius.all(
                                              //     Radius.circular(20)),
                                              borderRadius: BorderRadius.only(
                                                  bottomRight: Radius.circular(
                                                      width / 20),
                                                  bottomLeft: Radius.circular(
                                                      width / 20)),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.1),
                                                  blurRadius: 40,
                                                  spreadRadius: 10,
                                                ),
                                              ],
                                            ),
                                            child: ListView.builder(
                                              itemCount: TicketDetails_list_date
                                                  .details.length,
                                              itemBuilder: (context1, index1) {
                                                return InkWell(
                                                  onTap: () {
                                                    Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (builder) =>
                                                                Ticket_Details_page()));
                                                  },
                                                  child: Container(
                                                    height: height / 7.0,
                                                    margin:
                                                        const EdgeInsets.all(0),
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Expanded(
                                                          flex: 1,
                                                          child: Stack(
                                                            children: [
                                                              // Container(
                                                              //   width: width,
                                                              //   height: height / 4,
                                                              //   child:
                                                              Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .start,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Container(
                                                                    height:
                                                                        height /
                                                                            7,
                                                                    margin: EdgeInsets.only(
                                                                        left: width /
                                                                            30),
                                                                    child:
                                                                        //     VerticalDivider(
                                                                        //   thickness: width /
                                                                        //       150, // thickness of the line
                                                                        //   indent: width /
                                                                        //       6000, // empty space to the leading edge of divider.
                                                                        //   endIndent: width /
                                                                        //       6000, // empty space to the trailing edge of the divider.
                                                                        //   color: Colors
                                                                        //       .black, // The color to use when painting the line.
                                                                        //   // height:
                                                                        //   //     20, // The divider's height extent.
                                                                        // ),
                                                                        VerticalDivider(
                                                                      thickness:
                                                                          width /
                                                                              150, // thickness of the line
                                                                      indent:
                                                                          0, // empty space to the leading edge of divider.
                                                                      endIndent:
                                                                          0, // empty space to the trailing edge of the divider.
                                                                      color: Colors
                                                                          .black, // The color to use when painting the line.
                                                                      // height:
                                                                      //     20, // The divider's height extent.
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              // ),
                                                              Container(
                                                                margin: EdgeInsets.only(
                                                                    left:
                                                                        width /
                                                                            24,
                                                                    top:
                                                                        height /
                                                                            40),
                                                                child:
                                                                    const CircleAvatar(
                                                                  backgroundColor:
                                                                      Colour_configs
                                                                          .jmbo_lgo_pink,
                                                                  radius: 5,
                                                                  // child: Text(
                                                                  //   'GeeksForGeeks',
                                                                  //   style: TextStyle(
                                                                  //       fontSize: 25,
                                                                  //       color: Colors.white),
                                                                  // ), //Text
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 3,
                                                          child: Container(
                                                            margin:
                                                                const EdgeInsets
                                                                    .all(0),
                                                            width: width,
                                                            height: height / 4,
                                                            child: Column(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                SizedBox(
                                                                  height:
                                                                      height /
                                                                          60,
                                                                ),
                                                                Row(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    const Text(
                                                                        "66"),
                                                                    SizedBox(
                                                                      width:
                                                                          width /
                                                                              35,
                                                                    ),
                                                                    Container(
                                                                      width:
                                                                          width /
                                                                              6,
                                                                      height:
                                                                          20,
                                                                      decoration: BoxDecoration(
                                                                          color: Colour_configs
                                                                              .jmbo_lgo_pink,
                                                                          borderRadius:
                                                                              BorderRadius.all(Radius.circular(width / 25))),
                                                                      child: Center(
                                                                          child: Text(
                                                                        TicketDetails_list_date
                                                                            .details[index1]
                                                                            .jobStatus
                                                                            .toString(),
                                                                        maxLines:
                                                                            1,
                                                                        overflow:
                                                                            TextOverflow.ellipsis,
                                                                        style: const TextStyle(
                                                                            color:
                                                                                Colors.white),
                                                                      )),
                                                                    ),
                                                                    SizedBox(
                                                                      width:
                                                                          width /
                                                                              35,
                                                                    ),
                                                                    Visibility(
                                                                      visible:
                                                                          false,
                                                                      child:
                                                                          Container(
                                                                        width:
                                                                            45,
                                                                        height:
                                                                            20,
                                                                        decoration: BoxDecoration(
                                                                            color:
                                                                                Colour_configs.jmbo_lgo_pink,
                                                                            borderRadius: BorderRadius.all(Radius.circular(width / 25))),
                                                                        child: const Center(
                                                                            child: Text(
                                                                          "open",
                                                                          style:
                                                                              TextStyle(color: Colour_configs.white_clr),
                                                                        )),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                SizedBox(
                                                                  height:
                                                                      width /
                                                                          43,
                                                                ),
                                                                Text(
                                                                  // "qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqwwwwwwwwwwwwwwwwwwww",
                                                                  TicketDetails_list_date
                                                                      .details[
                                                                          index]
                                                                      .currentTechnicianName
                                                                      .toString(),
                                                                  maxLines: 2,
                                                                  style:
                                                                      const TextStyle(),
                                                                ),
                                                                SizedBox(
                                                                  height:
                                                                      width /
                                                                          43,
                                                                ),
                                                                Row(
                                                                  children: [
                                                                    Icon(
                                                                      Icons
                                                                          .location_on_outlined,
                                                                      color: Colour_configs
                                                                          .jmbo_lgo_pink,
                                                                      size:
                                                                          height /
                                                                              50,
                                                                    ),
                                                                    SizedBox(
                                                                      width:
                                                                          width /
                                                                              35,
                                                                    ),
                                                                    Container(
                                                                      width:
                                                                          width /
                                                                              2.3,
                                                                      margin:
                                                                          const EdgeInsets.all(
                                                                              0),
                                                                      child:
                                                                          Text(
                                                                        // "S.F. No. 652/4A Site No. 31 Sir C.V. Raman Industrial Estate Pollachi Road Near Rathinam College, Post, Eachanari, Tamil Nadu 641021",
                                                                        TicketDetails_list_date
                                                                            .details[index1]
                                                                            .zone
                                                                            .toString(),
                                                                        overflow:
                                                                            TextOverflow.ellipsis,
                                                                        softWrap:
                                                                            false,
                                                                        style:
                                                                            const TextStyle(),
                                                                      ),
                                                                    ),
                                                                    // TextField(
                                                                    //   maxLines: 1,
                                                                    //   maxLength: 20,
                                                                    //   controller: location_cntrlr,
                                                                    //   enabled: false,
                                                                    //
                                                                    //   autofocus: false,
                                                                    //   style: TextStyle(
                                                                    //       color: Colour_configs
                                                                    //           .dark_blue_clr),
                                                                    // )
                                                                  ],
                                                                ),
                                                                SizedBox(
                                                                  height:
                                                                      height /
                                                                          150,
                                                                ),
                                                                Divider(
                                                                  height:
                                                                      width /
                                                                          40,
                                                                  thickness:
                                                                      width /
                                                                          300,
                                                                  indent: 5,
                                                                  endIndent: 5,
                                                                  color: Colour_configs
                                                                      .dark_blue_clr,
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                            child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceEvenly,
                                                          children: [
                                                            GestureDetector(
                                                              // _callNumber("1231231231");
                                                              onTap: () {
                                                                _callNumber(TicketDetails_list_date
                                                                    .details[
                                                                        index]
                                                                    .mobileNO1
                                                                    .toString());
                                                                // FlutterPhoneDirectCaller
                                                                //     .callNumber(
                                                                //         "20202020202020202");
                                                              },
                                                              // onTap: () {
                                                              //   // _callNumber();
                                                              //   FlutterPhoneDirectCaller
                                                              //       .callNumber(
                                                              //           "20202020202020202");
                                                              // },
                                                              child: Container(
                                                                margin:
                                                                    const EdgeInsets
                                                                        .only(),
                                                                child: Icon(
                                                                  Icons.call,
                                                                  color: Colour_configs
                                                                      .green_clr,
                                                                  size: width /
                                                                      13,
                                                                ),
                                                              ),
                                                            ),
                                                            Container(
                                                              margin:
                                                                  const EdgeInsets
                                                                      .only(),
                                                              child: Icon(
                                                                Icons
                                                                    .location_on_outlined,
                                                                color: Colour_configs
                                                                    .jmbo_lgo_pink,
                                                                size:
                                                                    width / 13,
                                                              ),
                                                            ),
                                                            // SizedBox(
                                                            //   height: height / 85,
                                                            // ),
                                                            // Divider(
                                                            //   // height: width / 40,
                                                            //   thickness: width / 300,
                                                            //   indent: 5,
                                                            //   endIndent: 5,
                                                            //   color: Colour_configs
                                                            //       .dark_blue_clr,
                                                            // )
                                                          ],
                                                        )),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      )));
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  /*_callNumber(var number) async {
    // const number = '08592119XXXX'; //set the number here
    // bool? res = await FlutterPhoneDirectCaller.callNumber(number);
    await FlutterPhoneDirectCaller.callNumber(number);
    // res;
  }*/

  // Function to launch the dialer with the specified phone number
  void _callNumber(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    // Check if the device can launch the dialer and launch it
    if (await canLaunch(launchUri.toString())) {
      await launch(launchUri.toString());
    } else {
      throw 'Could not launch $phoneNumber';
    }
  }



    }

class MyDateAndJob {
  String? date;
  String? jonnumber;
  MyDateAndJob(this.date, this.jonnumber);
}
