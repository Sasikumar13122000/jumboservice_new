import 'dart:convert';
import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';

import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:jumboservice_new/Colour_configs.dart';
import 'package:jumboservice_new/Screens/Dash_Board.dart';
import 'package:jumboservice_new/Screens/Ticket_Details_page.dart';
import 'package:jumboservice_new/TempSave.dart';
import 'package:lottie/lottie.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../App_Constatnts.dart';
import '../Model/Search_JobList_model.dart';
import '../Model/TicketModel.dart';


class Tickets extends StatefulWidget {
  Tickets({Key? key}) : super(key: key);


  @override
  State<Tickets> createState() => _TicketsState();
}

class _TicketsState extends State<Tickets> {
  TextEditingController location_cntrlr = TextEditingController();
  TicketList TicketDetails_list = TicketList(details: []);
  // Ticket_DmyList TicketDetails_list_dummy = Ticket_DmyList(details: []);
  List<String> dmy_date_list = [];
  bool loading = true;

  var JobNum = "";
  var LGNum = "";
  var JobDate = "";
  var JobType = "";

  var item_cde = "";
  var item_desc = "";
  var item_model = "";
  var category = "";
  var group = "";
  var Compliant = "";

  var item_brand = "";

  String User_name_shrd_prfnc = "";
  String User_name_str_shrd_prfnc = "";
  String Designation_shrd_prfnc = "";


  Position? _currentPosition;
  String _currentAddress = "";
  String Current_latitude = "";
  String Current_longitude = "";

  TextEditingController search_cntrlr = TextEditingController();

  List<TicketList>  filter_add_list = [];

  List<Search_jobList_model> searchjoblistlist = [];

  int location_count = 0;



  @override
  void initState() {
    super.initState();
    // sharedpreference_func();
    // _handleLocationPermission();

    sharedpreference_func().then((value) => /*_handleLocationPermission().then((value) =>*/
        _getCurrentPosition());
    // getListDetails();
    location_cntrlr.text =
        "nameeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee";
  }

  Future<void> sharedpreference_func() async {
    final shrd_prfrnce = await SharedPreferences.getInstance();
    // User_name_shrd_prfnc = shrd_prfrnce.getString('User_name_str')!;
    User_name_shrd_prfnc = shrd_prfrnce.getString('Username')!;
    User_name_str_shrd_prfnc = shrd_prfrnce.getString('User_name_str')!;
    Designation_shrd_prfnc = shrd_prfrnce.getString('User_Designation')!;
    print("check Username initsate : " + User_name_shrd_prfnc);
    getListDetails();
  }

  Future getListDetails() async {

    try {
      setState(() {
        loading = true;
        print('getListDetails API Runing');
      });

      var body = {
        "FORMID": 2,
        "EmpID": User_name_shrd_prfnc,
        "EmpName": "0",
        "Status": 0,
        "Remarks": "0"
      };
      var Header = {"Content-Type": "application/json"};
      var response = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress + 'getListDetails'),
          body: json.encode(body),
          headers: Header);//.timeout(Duration(minutes: 3));
      print("getListDetails API body : "+body.toString());
      print(Uri.parse(App_Constants.IPAddress + 'getListDetails'));
      print("get job list Status Code : "+response.statusCode.toString());
      if (response.statusCode == 200) {
        print("getListDetails API Response Result : "+response.body);
        // print("check result : "+jsonDecode(response.body)[0]["result"].toString());
        // final decode = jsonDecode(response.body);

        // if (decode[0].toString() == '[]') {
        // if (jsonDecode(response.body)[0]["result"].toString() == 'No Data') {
        // if (jsonDecode(response.body)[0]["status"].toString() == '0') {
        // if (int.parse(jsonDecode(response.body)["status"].toString()) == 0) {
        if (jsonDecode(response.body)[0]["result"].toString() == 'No Data') {
          //SecClassRoomPeoble.clear();
          print("lnvbvksbv");
          loading = false;
          AwesomeDialog(
              context: context,
              title: "Info",
              desc: "No Data found.!!",
              dialogType: DialogType.error,
              dismissOnTouchOutside: false,
              btnOkText: "Okay",
              btnOkColor: Colors.green,
              btnOkOnPress: (){
                loading = false;
                // Navigator.of(context);
                setState(() {});
              }
          ).show();
          setState(() {});
          print('No Data');
        } else {
          print('Yes Response');

          TicketDetails_list = TicketList.fromJson(jsonDecode(response.body));

          for (int mk=0;mk<TicketDetails_list.details.length;mk++) {
            searchjoblistlist.add(Search_jobList_model(
                TicketDetails_list.details[mk].docDate.toString(),
                TicketDetails_list.details[mk].docEntry,
                TicketDetails_list.details[mk].jOBNO.toString(),
                TicketDetails_list.details[mk].lGNO.toString(),
                TicketDetails_list.details[mk].status.toString(),
                TicketDetails_list.details[mk].jobStatus.toString(),
                TicketDetails_list.details[mk].jobType.toString(),
                TicketDetails_list.details[mk].complaint.toString(),
                TicketDetails_list.details[mk].currentTechnicianCode.toString(),
                TicketDetails_list.details[mk].currentTechnicianName.toString(),
                TicketDetails_list.details[mk].technicianRemarks.toString(),
                TicketDetails_list.details[mk].customerCode.toString(),
                TicketDetails_list.details[mk].customerName.toString(),
                TicketDetails_list.details[mk].mobileNO1.toString(),
                TicketDetails_list.details[mk].zone.toString(),
                TicketDetails_list.details[mk].zone.toString(),
                TicketDetails_list.details[mk].model.toString(),
                TicketDetails_list.details[mk].serialNo.toString(),
                TicketDetails_list.details[mk].latitude.toString(),
                TicketDetails_list.details[mk].longitude.toString(),
                TicketDetails_list.details[mk].itemCode.toString(),
                TicketDetails_list.details[mk].brand.toString(),
                TicketDetails_list.details[mk].family.toString(),
                TicketDetails_list.details[mk].category.toString(),
                TicketDetails_list.details[mk].group.toString(),
                TicketDetails_list.details[mk].subGroup.toString(),
                TicketDetails_list.details[mk].type.toString(),
                TicketDetails_list.details[mk].location.toString(),
                TicketDetails_list.details[mk].address.toString(),
                TicketDetails_list.details[mk].address2.toString(),
                TicketDetails_list.details[mk].mobileNO2.toString(),
                TicketDetails_list.details[mk].mobileNO3.toString(),
                TicketDetails_list.details[mk].current_status_name.toString(),
                TicketDetails_list.details[mk].estimation_value.toString(),
                TicketDetails_list.details[mk].message_send.toString()
            ));
          }

          loading = false;
          setState(() {
            // print("get Response : " + decode.toString());

            /*for (int i = 0; i < TicketDetails_list.details.length; i++) {
              print(
                  "datasss : ${TicketDetails_list.details[i].currentTechnicianName}");
              // dmy_date_list
              dmy_date_list.add(TicketDetails_list.details[i].docDate.toString());
            }*/
          });

          // TicketDetails_list_dummy.details.clear();
          /*setState(() {
            // for (int mk = 0; mk < TicketDetails_list.details.length; mk++) {
            //   if (dmy_date_list[mk] == TicketDetails_list.details[mk].docDate) {}
            // }
          });*/
        }
      } else {
        print('No Data');
      }
    } catch (e) {
      e.toString();
      loading=false;
      print("Eception vnsdv : "+e.toString());
      AwesomeDialog(
          context: context,
          title: "Error",
          desc: "Something went wrong.!!",
          dialogType: DialogType.error,
          dismissOnTouchOutside: false,
          btnOkText: "Okay",
          btnOkColor: Colors.green,
          btnOkOnPress: (){
            loading = false;
            setState(() {});
          }
      ).show();
    }

  }


  Future Ticket_status(int indexNum) async {
    setState(() {
      loading = true;
      print('Ticket_status API Runing');
    });

    var body = {
      "FORMID": 5,
      "DocNo": 0,
      "EmpID": User_name_shrd_prfnc,
      "EmpName": "0",
      "JobNo": TicketDetails_list.details[indexNum].jOBNO.toString(),
      "Status": "0",
      "Remarks": "0",
      "Extra1": "0",
      "Extra2": "0"
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'Maintain_Status'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'Maintain_Status'));
    print("Ticket_status Send Data : "+body.toString());
    if (responce.statusCode == 200) {
      print("Ticket_status Response : "+responce.body);
      print("dzddvd : "+jsonDecode(responce.body)[0]["status"].toString());
      final decode = jsonDecode(responce.body);
      if (jsonDecode(responce.body)[0]["status"].toString()=="0") {
        print("checklvnSVnkSDnvk;jsvkjn");
        // Fluttertoast.showToast(msg: "No Data Found.!!");
        Navigator.push(context, MaterialPageRoute(builder: (builder)=>
            Ticket_Details_page(
                JobNum: TicketDetails_list
                    .details[indexNum].jOBNO
                    .toString(),
                LGNum: TicketDetails_list
                    .details[indexNum].lGNO
                    .toString(),
                JobDate:
                TicketDetails_list
                    .details[indexNum]
                    .docDate
                    .toString(),
                JobType:
                TicketDetails_list
                    .details[indexNum]
                    .jobType
                    .toString(),
                item_cde:
                TicketDetails_list
                    .details[indexNum]
                    .itemCode
                    .toString(),
                item_desc:
                TicketDetails_list
                    .details[indexNum]
                    .customerName
                    .toString(),
                item_model:
                TicketDetails_list
                    .details[indexNum]
                    .model
                    .toString(),
                category:
                TicketDetails_list
                    .details[indexNum]
                    .category
                    .toString(),
                SubCategory:
                TicketDetails_list
                    .details[indexNum]
                    .category
                    .toString(),
                group: TicketDetails_list
                    .details[indexNum].group
                    .toString(),
                SubGroup:
                TicketDetails_list
                    .details[indexNum]
                    .subGroup
                    .toString(),
                Compliant:
                TicketDetails_list
                    .details[indexNum]
                    .complaint
                    .toString(),
                item_brand:
                TicketDetails_list
                    .details[indexNum]
                    .brand
                    .toString(),
                Customer_Name:
                TicketDetails_list
                    .details[indexNum]
                    .customerName
                    .toString(),
                Customer_Mbl_No:
                TicketDetails_list
                    .details[indexNum]
                    .mobileNO1
                    .toString(),
                Technician_Remarks:
                TicketDetails_list
                    .details[indexNum]
                    .technicianRemarks
                    .toString(),
                DocEntry:
                TicketDetails_list
                    .details[indexNum]
                    .docEntry
                    .toString(),
                Item_Type:
                TicketDetails_list
                    .details[indexNum]
                    .type
                    .toString(),
                Family: TicketDetails_list
                    .details[indexNum].family
                    .toString(),
                Mobile_num_2: TicketDetails_list
                    .details[indexNum].mobileNO2
                    .toString(),
                Mobile_num_3: TicketDetails_list
                    .details[indexNum].mobileNO3
                    .toString(),
                Address: TicketDetails_list
                    .details[indexNum].address
                    .toString(),
                AreaCode: TicketDetails_list
                    .details[indexNum].zone
                    .toString(),
                Current_latitude: Current_latitude,
                Current_longitude: Current_longitude,)));
        setState(() {
          // loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');

        print('Ticket_status Check jobnum = '+jsonDecode(responce.body)[0]["JOBNO"].toString());
        print('Ticket_status Check status = '+jsonDecode(responce.body)[0]["STATUS"].toString());

        var opened_jobnum = jsonDecode(responce.body)[0]["JOBNO"];
        var opened_jobStatus = jsonDecode(responce.body)[0]["STATUS"];
        // if (jsonDecode(responce.body)[0]["STATUS"]=="Checkout") {
        if (jsonDecode(responce.body)[0]["STATUS"].toString().toLowerCase()=="checkout") {
          Navigator.push(context, MaterialPageRoute(builder: (builder)=>
              Ticket_Details_page(
                JobNum: TicketDetails_list
                  .details[indexNum].jOBNO
                  .toString(),
                LGNum: TicketDetails_list
                    .details[indexNum].lGNO
                    .toString(),
                JobDate:
                TicketDetails_list
                    .details[indexNum]
                    .docDate
                    .toString(),
                JobType:
                TicketDetails_list
                    .details[indexNum]
                    .jobType
                    .toString(),
                item_cde:
                TicketDetails_list
                    .details[indexNum]
                    .itemCode
                    .toString(),
                item_desc:
                TicketDetails_list
                    .details[indexNum]
                    .customerName
                    .toString(),
                item_model:
                TicketDetails_list
                    .details[indexNum]
                    .model
                    .toString(),
                category:
                TicketDetails_list
                    .details[indexNum]
                    .category
                    .toString(),
                SubCategory:
                TicketDetails_list
                    .details[indexNum]
                    .category
                    .toString(),
                group: TicketDetails_list
                    .details[indexNum].group
                    .toString(),
                SubGroup:
                TicketDetails_list
                    .details[indexNum]
                    .subGroup
                    .toString(),
                Compliant:
                TicketDetails_list
                    .details[indexNum]
                    .complaint
                    .toString(),
                item_brand:
                TicketDetails_list
                    .details[indexNum]
                    .brand
                    .toString(),
                Customer_Name:
                TicketDetails_list
                    .details[indexNum]
                    .customerName
                    .toString(),
                Customer_Mbl_No:
                TicketDetails_list
                    .details[indexNum]
                    .mobileNO1
                    .toString(),
                Technician_Remarks:
                TicketDetails_list
                    .details[indexNum]
                    .technicianRemarks
                    .toString(),
                DocEntry:
                TicketDetails_list
                    .details[indexNum]
                    .docEntry
                    .toString(),
                Item_Type:
                TicketDetails_list
                    .details[indexNum]
                    .type
                    .toString(),
                Family: TicketDetails_list
                    .details[indexNum].family
                    .toString(),
                Mobile_num_2: TicketDetails_list
                    .details[indexNum].mobileNO2
                    .toString(),
                Mobile_num_3: TicketDetails_list
                    .details[indexNum].mobileNO3
                    .toString(),
                Address: TicketDetails_list
                    .details[indexNum].address
                    .toString(),
                AreaCode: TicketDetails_list
                    .details[indexNum].zone
                    .toString(),
                Current_latitude: Current_latitude,
                Current_longitude: Current_longitude)));
        }
        else if (opened_jobnum.toString() == TicketDetails_list.details[indexNum].jOBNO.toString() &&
            // opened_jobStatus!="Checkout") {
            opened_jobStatus.toString().toLowerCase()!="checkout") {
          Navigator.push(context, MaterialPageRoute(builder: (builder)=>
          Ticket_Details_page(
            JobNum: TicketDetails_list
                .details[indexNum].jOBNO
                .toString(),
            LGNum: TicketDetails_list
                .details[indexNum].lGNO
                .toString(),
            JobDate:
            TicketDetails_list
                .details[indexNum]
                .docDate
                .toString(),
            JobType:
            TicketDetails_list
                .details[indexNum]
                .jobType
                .toString(),
            item_cde:
            TicketDetails_list
                .details[indexNum]
                .itemCode
                .toString(),
            item_desc:
            TicketDetails_list
                .details[indexNum]
                .customerName
                .toString(),
            item_model:
            TicketDetails_list
                .details[indexNum]
                .model
                .toString(),
            category:
            TicketDetails_list
                .details[indexNum]
                .category
                .toString(),
            SubCategory:
            TicketDetails_list
                .details[indexNum]
                .category
                .toString(),
            group: TicketDetails_list
                .details[indexNum].group
                .toString(),
            SubGroup:
            TicketDetails_list
                .details[indexNum]
                .subGroup
                .toString(),
            Compliant:
            TicketDetails_list
                .details[indexNum]
                .complaint
                .toString(),
            item_brand:
            TicketDetails_list
                .details[indexNum]
                .brand
                .toString(),
            Customer_Name:
            TicketDetails_list
                .details[indexNum]
                .customerName
                .toString(),
            Customer_Mbl_No:
            TicketDetails_list
                .details[indexNum]
                .mobileNO1
                .toString(),
            Technician_Remarks:
            TicketDetails_list
                .details[indexNum]
                .technicianRemarks
                .toString(),
            DocEntry:
            TicketDetails_list
                .details[indexNum]
                .docEntry
                .toString(),
            Item_Type:
            TicketDetails_list
                .details[indexNum]
                .type
                .toString(),
            Family: TicketDetails_list
                .details[indexNum].family
                .toString(),
            Mobile_num_2: TicketDetails_list
                .details[indexNum].mobileNO2
                .toString(),
            Mobile_num_3: TicketDetails_list
                .details[indexNum].mobileNO3
                .toString(),
            Address: TicketDetails_list
                .details[indexNum].address
                .toString(),
            AreaCode: TicketDetails_list
                .details[indexNum].zone
                .toString(),
            Current_latitude: Current_latitude,
            Current_longitude: Current_longitude)));
        } else {
          AwesomeDialog(
            context: context,
          animType: AnimType.bottomSlide,
          desc: "Already Job Service Pending.!!",
          title: "Info",
          btnOkColor: Colors.green,
          dialogType: DialogType.info,
          btnOkText: "Okay",
          btnOkOnPress: () {
              for (int mk=0;mk<TicketDetails_list.details.length;mk++) {
                print("Check Datacchgv Job Number: "+opened_jobnum.toString());
                print("Check lifhshb Job Number: "+TicketDetails_list.details[mk].jOBNO.toString().toString());
                if (TicketDetails_list.details[mk].jOBNO.toString()==opened_jobnum.toString()) {
                  print("inside navigatorrrrrrr");
                  Navigator.push(context, MaterialPageRoute(builder: (builder)=>
                  Ticket_Details_page(
                    JobNum: TicketDetails_list
                        .details[mk].jOBNO
                        .toString(),
                    LGNum: TicketDetails_list
                        .details[mk].lGNO
                        .toString(),
                    JobDate:
                    TicketDetails_list
                        .details[mk]
                        .docDate
                        .toString(),
                    JobType:
                    TicketDetails_list
                        .details[mk]
                        .jobType
                        .toString(),
                    item_cde:
                    TicketDetails_list
                        .details[mk]
                        .itemCode
                        .toString(),
                    item_desc:
                    TicketDetails_list
                        .details[mk]
                        .customerName
                        .toString(),
                    item_model:
                    TicketDetails_list
                        .details[mk]
                        .model
                        .toString(),
                    category:
                    TicketDetails_list
                        .details[mk]
                        .category
                        .toString(),
                    SubCategory:
                    TicketDetails_list
                        .details[mk]
                        .category
                        .toString(),
                    group: TicketDetails_list
                        .details[mk].group
                        .toString(),
                    SubGroup:
                    TicketDetails_list
                        .details[mk]
                        .subGroup
                        .toString(),
                    Compliant:
                    TicketDetails_list
                        .details[mk]
                        .complaint
                        .toString(),
                    item_brand:
                    TicketDetails_list
                        .details[mk]
                        .brand
                        .toString(),
                    Customer_Name:
                    TicketDetails_list
                        .details[mk]
                        .customerName
                        .toString(),
                    Customer_Mbl_No:
                    TicketDetails_list
                        .details[mk]
                        .mobileNO1
                        .toString(),
                    Technician_Remarks:
                    TicketDetails_list
                        .details[mk]
                        .technicianRemarks
                        .toString(),
                    DocEntry:
                    TicketDetails_list
                        .details[mk]
                        .docEntry
                        .toString(),
                    Item_Type:
                    TicketDetails_list
                        .details[mk]
                        .type
                        .toString(),
                    Family: TicketDetails_list
                        .details[mk].family
                        .toString(),
                    Mobile_num_2: TicketDetails_list
                        .details[mk].mobileNO2
                        .toString(),
                    Mobile_num_3: TicketDetails_list
                        .details[mk].mobileNO3
                        .toString(),
                    Address: TicketDetails_list
                        .details[mk].address
                        .toString(),
                    AreaCode: TicketDetails_list
                        .details[mk].zone
                        .toString(),
                    Current_latitude: Current_latitude,
                    Current_longitude: Current_longitude)));
                }
              }
          }).show();
        }
        setState(() {
          print("Ticket_status Response : " + decode.toString());
        });

        // TicketDetails_list_dummy.details.clear();
        setState(() {
          // for (int mk = 0; mk < TicketDetails_list.details.length; mk++) {
          //   if (dmy_date_list[mk] == TicketDetails_list.details[mk].docDate) {}
          // }
          loading = false;
        });
      }
    } else {
      print('No Data');
    }
  }

  // void _launchMapsUrl(double lat, double lon) async {
  void _launchMapsUrl(String lat, String lon) async {
    print("check lat : "+lat.toString());
    print("check lon : "+lon.toString());
    // final url = 'https://www.google.com/maps/search/?api=1&query=$lat,$lon';
    // String url = 'https://www.google.com/maps/search/?api=1&query=11.0168,76.9558';
    String url = 'https://www.google.com/maps/search/?api=1&query=$lat,$lon';
    final Uri _url = Uri.parse(url);
    // if (await canLaunch(url) ||await canLaunchUrl(_url)) {
    if (await canLaunchUrl(_url)) {
      // await launch(url);
      await launchUrl(_url);
    } else {
      throw 'Could not launch $url';
    }
  }

  // Location Permission Old Code
  Future<bool> _handleLocationPermission_old() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Location services are disabled. Please enable the services')));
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
  }

  Future<bool> request_location_permission() async {

    LocationPermission? permission;
    permission = await Geolocator.requestPermission();

    // if (permission == LocationPermission.denied) {
    //   permission = await Geolocator.requestPermission();
    //   if (permission == LocationPermission.denied) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //         const SnackBar(content: Text('Location permissions are denied')));
    //
    //     AwesomeDialog(
    //         context: context,
    //         title: "Info",
    //         desc: "Location permissions are permanently denied, we cannot request permissions.",
    //         dialogType: DialogType.error,
    //         dismissOnTouchOutside: false,
    //         btnOkText: "Okay",
    //         btnOkColor: Colors.green,
    //         btnOkOnPress: (){
    //           request_location_permission();
    //           // exit(0);
    //           // Navigator.of(context);
    //           setState(() {});
    //         }
    //     ).show();
    //
    //     return false;
    //   }
    // }
    // if (permission == LocationPermission.deniedForever) {
    //   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //       content: Text('Location permissions are permanently denied, we cannot request permissions.')));
    //
    //   AwesomeDialog(
    //       context: context,
    //       title: "Info",
    //       desc: "Location permissions are permanently denied, we cannot request permissions.",
    //       dialogType: DialogType.error,
    //       dismissOnTouchOutside: false,
    //       btnOkText: "Okay",
    //       btnOkColor: Colors.green,
    //       btnOkOnPress: (){
    //         request_location_permission();
    //         // exit(0);
    //         // Navigator.of(context);
    //         setState(() {});
    //       }
    //   ).show();
    //
    //   return false;
    // }

    // _handleLocationPermission();
    return true;

  }

  // Location Permission
  Future<bool> _handleLocationPermission_nn() async {
    bool serviceEnabled;
    LocationPermission permission;
    bool newserviceEnabled;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {

      // permission = await Geolocator.checkPermission();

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

      return false;

    } else {
      Fluttertoast.showToast(msg: "Permission Granted...",
      backgroundColor: Colors.green);
    }
    // permission = await Geolocator.checkPermission();
   /* if (permission == LocationPermission.denied) {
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
    }*/
    return false;
  }


  Future<void> permissionreq() async {

    // await Permission.location.serviceStatus.isEnabled;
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







  Future<void> _getCurrentPosition_old() async {
    final hasPermission = await _handleLocationPermission();

    if (!hasPermission) return;
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position position) {
      setState(() => _currentPosition = position);
      // _getAddressFromLatLng(_currentPosition!);
      print("Check current lat : "+_currentPosition!.latitude.toString());
      print("Check current long : "+_currentPosition!.longitude.toString());
      Current_latitude = _currentPosition!.latitude.toString();
      Current_longitude = _currentPosition!.longitude.toString();
    }).catchError((e) {
      // exit(0);
      debugPrint(e);
    });
  }

  Future<void> _getCurrentPosition() async {
    final hasPermission = await _handleLocationPermission();

    if (!hasPermission) return;
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position position) {
      setState(() => _currentPosition = position);
      // _getAddressFromLatLng(_currentPosition!);
      print("Check current lat : "+_currentPosition!.latitude.toString());
      print("Check current long : "+_currentPosition!.longitude.toString());
      Current_latitude = _currentPosition!.latitude.toString();
      Current_longitude = _currentPosition!.longitude.toString();
    }).catchError((e) {
      // exit(0);
      AwesomeDialog(
          context: context,
          title: "Info",
          desc: "Please Enable Location and try again.!!",
          dialogType: DialogType.error,
          dismissOnTouchOutside: false,
          btnOkText: "Okay",
          btnOkColor: Colors.green,
          btnOkOnPress: () async {
            if (location_count==0) {
              LocationPermission permission;
              permission = await Geolocator.requestPermission();

              bool serviceEnabled;

              serviceEnabled = await Geolocator.isLocationServiceEnabled();

              if (!serviceEnabled) {
                exit(0);
              }

              // exit(0);
              // Navigator.of(context);
              setState(() {});
            }
          }
      ).show();
      debugPrint(e);
    });


  }



  Future<void> _getAddressFromLatLng(Position position) async {
    await placemarkFromCoordinates(
        _currentPosition!.latitude, _currentPosition!.longitude)
        .then((List<Placemark> placemarks) {
      Placemark place = placemarks[0];
      setState(() {
        _currentAddress =
        '${place.street}, ${place.subLocality}, ${place.subAdministrativeArea}, ${place.postalCode}';
      });
    }).catchError((e) {
      debugPrint(e);
    });
  }


  /*void filterSearchResults(String query) {

    for (var element in TicketDetails_list.details) {
      var some = element.jOBNO!.toLowerCase().contains(query.toString().toLowerCase());
      // var some = element.itemNameTamil!.toLowerCase().contains(searchQuery.toString().toLowerCase());
      if (some == true) {
        filter_add_list.add(element);
      }
    }


    setState(() {
      filter_add_list = TicketDetails_list.details.
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }*/



  // _launchMaps(double lat, double lon) async {
  //   String googleUrl =
  //       'comgooglemaps://?center=${lat},${lon}';
  //   String appleUrl =
  //       'https://www.google.com/maps/search/?api=1&query=$lat,$lon';
  //
  //   // await launchUrlString("https://www.google.com/maps/dir/?api=1&origin=${"position.latitude"},${"position.longitude"}&destination=${"vendorPosition.latitude"},${"vendorPosition.longitude"}");
  //
  //
  //   if (await canLaunch("comgooglemaps://")) {
  //     print('launching com googleUrl');
  //     await launch(googleUrl);
  //   } else if (await canLaunch(appleUrl)) {
  //     print('launching apple url');
  //     await launch(appleUrl);
  //   } else {
  //     throw 'Could not launch url';
  //   }
  // }



  Future<bool> onBackPress() {
    print("On Back Function Inside");
    Navigator.pushAndRemoveUntil(
        context, MaterialPageRoute(builder: (builder) => Dash_Board(
      Emp_Designation: Designation_shrd_prfnc,
      Emp_Id: User_name_shrd_prfnc,
      Emp_Name: User_name_str_shrd_prfnc,
    )),(route)=>false);
    // return Future.value(false);
    // RouteManagement.goToHome();
    // getItemWidget(0);

    return Future.value(false);
  }


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: onBackPress,
      child: Scaffold(
        appBar: AppBar(
          title: App_Constants.isTest==false ?
          const Text("Service Job") : const Text("Service Job (TEST)"),
          centerTitle: true,
          backgroundColor: Colour_configs.jmbo_lgo_pink,
          leading: GestureDetector(
            onTap: () {
              onBackPress();
            },
              child: Icon(Icons.arrow_back)),

          // flexibleSpace: Container(
          //   decoration: const BoxDecoration(
          //       gradient: LinearGradient(colors: [
          //     Colour_configs.org_clr,
          //     Colour_configs.dark_blue_clr
          //   ])),
          // )
        ),
        /*appBar: AppBar(
          centerTitle: true,
          title: Text("Details"),
          leading: Icon(Icons.arrow_back),
        ),*/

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
            : SafeArea(
              child: SingleChildScrollView(
                  child: Column(
                    children: [

                      Container(
                        height: height/20,
                        width: width,
                        margin: EdgeInsets.only(left: width/40,right: width/40,top: height/65),
                        child: TextField(
                          controller: search_cntrlr,
                          cursorColor: Colour_configs.jmbo_lgo_pink,



                          onChanged: (value) {
                            searchjoblistlist.clear();

                            for (int mk=0;mk<TicketDetails_list.details.length;mk++) {

                              if ((TicketDetails_list.details[mk].jOBNO.toString()
                                  .toLowerCase().contains(value))
                                  ||(TicketDetails_list.details[mk].mobileNO1.toString()
                                  .toLowerCase().contains(value))
                                  ||(TicketDetails_list.details[mk].mobileNO2.toString()
                                  .toLowerCase().contains(value))
                                  ||(TicketDetails_list.details[mk].customerName.toString()
                                  .toLowerCase().contains(value))
                                  ||(TicketDetails_list.details[mk].status.toString()
                                  .toLowerCase().contains(value))) {

                                print("nvjsdbvsbdv");

                                searchjoblistlist.add(Search_jobList_model(
                                    TicketDetails_list.details[mk].docDate.toString(),
                                    TicketDetails_list.details[mk].docEntry,
                                    TicketDetails_list.details[mk].jOBNO,
                                    TicketDetails_list.details[mk].lGNO,
                                    TicketDetails_list.details[mk].status,
                                    TicketDetails_list.details[mk].jobStatus,
                                    TicketDetails_list.details[mk].jobType,
                                    TicketDetails_list.details[mk].complaint,
                                    TicketDetails_list.details[mk].currentTechnicianCode,
                                    TicketDetails_list.details[mk].currentTechnicianName,
                                    TicketDetails_list.details[mk].technicianRemarks,
                                    TicketDetails_list.details[mk].customerCode,
                                    TicketDetails_list.details[mk].customerName,
                                    TicketDetails_list.details[mk].mobileNO1,
                                    TicketDetails_list.details[mk].zone,
                                    TicketDetails_list.details[mk].model,
                                    TicketDetails_list.details[mk].serialNo,
                                    TicketDetails_list.details[mk].latitude,
                                    TicketDetails_list.details[mk].longitude,
                                    TicketDetails_list.details[mk].itemCode,
                                    TicketDetails_list.details[mk].brand,
                                    TicketDetails_list.details[mk].family,
                                    TicketDetails_list.details[mk].category,
                                    TicketDetails_list.details[mk].subCategory,
                                    TicketDetails_list.details[mk].group,
                                    TicketDetails_list.details[mk].subGroup,
                                    TicketDetails_list.details[mk].type,
                                    TicketDetails_list.details[mk].location,
                                    TicketDetails_list.details[mk].address,
                                    TicketDetails_list.details[mk].address2,
                                    TicketDetails_list.details[mk].mobileNO2,
                                    TicketDetails_list.details[mk].mobileNO3,
                                    TicketDetails_list.details[mk].current_status_name,
                                    TicketDetails_list.details[mk].estimation_value,
                                    TicketDetails_list.details[mk].message_send,
                                ));
                                setState(() {});
                              }

                            }

                          },




                          decoration: InputDecoration(
                            hintText: "Search a job",
                            contentPadding: EdgeInsets.only(bottom: 2.6,left: 12),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              borderSide: BorderSide(color: Colour_configs.jmbo_lgo_pink)
                            ),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(10)),
                                borderSide: BorderSide(color: Colour_configs.jmbo_lgo_pink)
                            ),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(10)),
                                borderSide: BorderSide(color: Colour_configs.jmbo_lgo_pink)
                            ),
                            disabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(10)),
                                borderSide: BorderSide(color: Colour_configs.jmbo_lgo_pink)
                            ),
                          ),
                        ),
                      ),

                      /*TicketDetails_list.details.length>0 ?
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
                            itemCount: TicketDetails_list.details.length,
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
                                      // horizontalOffset: -width,
                                      // verticalOffset: -height,
                                      child: InkWell(
                                        onTap: () {
                                          Ticket_status(index);
                                          // Navigator.push(
                                          //     context,
                                          //     MaterialPageRoute(
                                          //         builder: (builder) =>
                                          //             Ticket_Details_page(
                                          //               JobNum: TicketDetails_list
                                          //                   .details[index].jOBNO
                                          //                   .toString(),
                                          //               LGNum: TicketDetails_list
                                          //                   .details[index].lGNO
                                          //                   .toString(),
                                          //               JobDate:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .docDate
                                          //                       .toString(),
                                          //               JobType:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .jobType
                                          //                       .toString(),
                                          //               item_cde:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .itemCode
                                          //                       .toString(),
                                          //               item_desc:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .customerName
                                          //                       .toString(),
                                          //               item_model:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .model
                                          //                       .toString(),
                                          //               category:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .category
                                          //                       .toString(),
                                          //               SubCategory:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .category
                                          //                       .toString(),
                                          //               group: TicketDetails_list
                                          //                   .details[index].group
                                          //                   .toString(),
                                          //               SubGroup:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .subGroup
                                          //                       .toString(),
                                          //               Compliant:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .complaint
                                          //                       .toString(),
                                          //               item_brand:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .brand
                                          //                       .toString(),
                                          //               Customer_Name:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .customerName
                                          //                       .toString(),
                                          //               Customer_Mbl_No:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .mobileNO1
                                          //                       .toString(),
                                          //               Technician_Remarks:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .technicianRemarks
                                          //                       .toString(),
                                          //               DocEntry:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .docEntry
                                          //                       .toString(),
                                          //               Item_Type:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .type
                                          //                       .toString(),
                                          //               Family: TicketDetails_list
                                          //                   .details[index].family
                                          //                   .toString(),
                                          //               Mobile_num_2: TicketDetails_list
                                          //                   .details[index].mobileNO2
                                          //                   .toString(),
                                          //               Mobile_num_3: TicketDetails_list
                                          //                   .details[index].mobileNO3
                                          //                   .toString(),
                                          //               Address: TicketDetails_list
                                          //                   .details[index].address
                                          //                   .toString(),
                                          //               AreaCode: TicketDetails_list
                                          //                   .details[index].zone
                                          //                   .toString(),
                                          //             )));
                                        },
                                        child: Container(
                                          margin:
                                              EdgeInsets.only(bottom: width / 20),
                                          height: height / 2.4,
                                          // height: height / 2.6,
                                          decoration: BoxDecoration(
                                            color: Colour_configs.white_clr,
                                            // color: Colour_configs.jmbo_lgo_pink,
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(20)),
                                            boxShadow: [
                                              BoxShadow(
                                                color:
                                                    Colors.black.withOpacity(0.1),
                                                blurRadius: 40,
                                                spreadRadius: 10,
                                              ),
                                            ],
                                          ),

                                          // child: Row(
                                          //   children: [
                                          //     Expanded(
                                          //       child: Container(
                                          //           // width: height/4,
                                          //           child: Column(
                                          //         crossAxisAlignment:
                                          //             CrossAxisAlignment.center,
                                          //         mainAxisAlignment:
                                          //             MainAxisAlignment.center,
                                          //         children: [
                                          //           Text("data"),
                                          //           Text("data"),
                                          //         ],
                                          //       )),
                                          //     ),
                                          //     Expanded(
                                          //       child: Container(
                                          //         // width: height/4,
                                          //         child: Image.asset(
                                          //             "assets/jumbo_logo.png"),
                                          //       ),
                                          //     ),
                                          //     Expanded(
                                          //       child: Container(
                                          //         // width: height/4,
                                          //         child: Image.asset(
                                          //             "assets/jumbo_logo.png"),
                                          //       ),
                                          //     )
                                          //   ],
                                          // ),

                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              // Expanded(
                                              //   child: Container(
                                              //     width: width,
                                              //     height: height / 4,
                                              //     // margin: EdgeInsets.only(left: width / 20),
                                              //     // EdgeInsets.only(0),
                                              //     child: Column(
                                              //       crossAxisAlignment:
                                              //           CrossAxisAlignment.start,
                                              //       mainAxisAlignment:
                                              //           MainAxisAlignment.start,
                                              //       children: [
                                              //         Container(
                                              //           margin: EdgeInsets.only(
                                              //               left: width / 20),
                                              //           height: height / 8,
                                              //           child: VerticalDivider(
                                              //             thickness: width /
                                              //                 180, // thickness of the line
                                              //             indent:
                                              //                 20, // empty space to the leading edge of divider.
                                              //             endIndent:
                                              //                 20, // empty space to the trailing edge of the divider.
                                              //             color: Colors
                                              //                 .black, // The color to use when painting the line.
                                              //             // height:
                                              //             //     20, // The divider's height extent.
                                              //           ),
                                              //         ),
                                              //         Container(
                                              //           // height: height / 10,
                                              //           margin: EdgeInsets.only(
                                              //               left: width / 40),
                                              //           child: CircleAvatar(
                                              //             backgroundColor:
                                              //                 Colors.greenAccent[400],
                                              //             radius: 10,
                                              //             child: Text(
                                              //               'GeeksForGeeks',
                                              //               style: TextStyle(
                                              //                   fontSize: 25,
                                              //                   color: Colors.white),
                                              //             ), //Text
                                              //           ),
                                              //         ),
                                              //       ],
                                              //     ),
                                              //   ),
                                              // ),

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
                                                          MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          height: height / 2.5,
                                                          margin: EdgeInsets.only(
                                                            left: width / 30,
                                                          ),
                                                          child: VerticalDivider(
                                                            thickness: width /
                                                                150, // thickness of the line
                                                            indent: width /
                                                                100, // empty space to the leading edge of divider.
                                                            endIndent: width /
                                                                10000, // empty space to the trailing edge of the divider.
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
                                                          left: width / 24,
                                                          top: height / 33),
                                                      child: const CircleAvatar(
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
                                                  margin: EdgeInsets.zero,
                                                  width: width,
                                                  height: height / 2.7,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      SizedBox(
                                                        height: height / 100,
                                                      ),
                                                      Row(
                                                        children: [
                                                          Text(
                                                            "Job No",
                                                            style: TextStyle(
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Colour_configs
                                                                    .jmbo_lgo_pink),
                                                          ),
                                                          // Text(
                                                          //   TicketDetails_list
                                                          //       .details[index]
                                                          //       .docDate
                                                          //       .toString()
                                                          //       .substring(0, 10),
                                                          //   maxLines: 1,
                                                          //   style: TextStyle(
                                                          //     color: Colors
                                                          //         .grey[600],
                                                          //     fontWeight:
                                                          //         FontWeight.bold,
                                                          //   ),
                                                          // ),
                                                        ],
                                                      ),
                                                      // SizedBox(
                                                      //   height: width / 65,
                                                      // ),
                                                      Row(
                                                        children: [
                                                          Text(
                                                            TicketDetails_list
                                                                .details[index]
                                                                .jOBNO
                                                                .toString(),
                                                            style: const TextStyle(
                                                                color: Colour_configs
                                                                    .jmbo_lgo_pink),
                                                          ),
                                                          SizedBox(
                                                            width: width / 35,
                                                          ),
                                                          Container(
                                                            width: 45,
                                                            height: 20,
                                                            decoration: BoxDecoration(
                                                                color: Colour_configs
                                                                    .jmbo_lgo_pink,
                                                                borderRadius: BorderRadius
                                                                    .all(Radius
                                                                        .circular(
                                                                            width /
                                                                                25))),
                                                            child: Center(
                                                                child: Text(
                                                              // "Live",
                                                              TicketDetails_list
                                                                  .details[index]
                                                                  .status
                                                                  .toString(),
                                                              style:
                                                                  const TextStyle(
                                                                      color: Colors
                                                                          .white),
                                                            )),
                                                          ),
                                                          SizedBox(
                                                            width: width / 35,
                                                          ),
                                                          Visibility(
                                                            visible: false,
                                                            child: Container(
                                                              width: 45,
                                                              height: 20,
                                                              decoration: BoxDecoration(
                                                                  color: Colour_configs
                                                                      .jmbo_lgo_pink,
                                                                  borderRadius: BorderRadius.all(
                                                                      Radius.circular(
                                                                          width /
                                                                              25))),
                                                              child: Center(
                                                                  child: Text(
                                                                TicketDetails_list
                                                                    .details[
                                                                        index]
                                                                    .jobType
                                                                    .toString(),
                                                                style: TextStyle(
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                    color: Colors
                                                                        .white),
                                                              )),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      const Text(
                                                        "Job Date ",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Colors.black),
                                                      ),
                                                      Text(
                                                        TicketDetails_list
                                                            .details[index]
                                                            .docDate
                                                            .toString(),
                                                        maxLines: 2,
                                                        style: TextStyle(),
                                                      ),
                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      Text(
                                                        "LG No ",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Colors.black),
                                                      ),
                                                      Text(
                                                        TicketDetails_list
                                                            .details[index].lGNO
                                                            .toString(),
                                                        maxLines: 2,
                                                        style: TextStyle(),
                                                      ),
                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      Text(
                                                        "Job Type ",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Colors.black),
                                                      ),
                                                      Text(
                                                        TicketDetails_list
                                                            .details[index]
                                                            .jobType
                                                            .toString(),
                                                        maxLines: 2,
                                                        style: TextStyle(),
                                                      ),
                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      Text(
                                                        "Mobile No ",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Colors.black),
                                                      ),

                                                      Row(
                                                        children: [
                                                          TicketDetails_list
                                                              .details[index]
                                                              .mobileNO1
                                                              .toString() != "null" ? Text(
                                                            TicketDetails_list
                                                                .details[index]
                                                                .mobileNO1
                                                                .toString()+", ",
                                                            maxLines: 1,
                                                            style: const TextStyle(),
                                                          ) : Text(""),
                                                          TicketDetails_list
                                                              .details[index]
                                                              .mobileNO2
                                                              .toString() !="null" ? Text(
                                                            TicketDetails_list
                                                                .details[index]
                                                                .mobileNO2
                                                                .toString(),
                                                            maxLines: 1,
                                                            style: const TextStyle(),
                                                          ):Text(""),

                                                        ],
                                                      ),
                                                      // TicketDetails_list
                                                      //     .details[index]
                                                      //     .mobileNO1.toString()!=null ? Text(
                                                      //   TicketDetails_list
                                                      //       .details[index]
                                                      //       .mobileNO1
                                                      //       .toString(),
                                                      //   maxLines: 1,
                                                      //   style: const TextStyle(),
                                                      // ) : Text(
                                                      //   TicketDetails_list
                                                      //       .details[index]
                                                      //       .mobileNO2
                                                      //       .toString(),
                                                      //   maxLines: 1,
                                                      //   style: const TextStyle(),
                                                      // ),
                                                      TicketDetails_list
                                                          .details[index]
                                                          .mobileNO3.toString()!="null" ? Text(
                                                        TicketDetails_list
                                                            .details[index]
                                                            .mobileNO3
                                                            .toString(),
                                                        maxLines: 1,
                                                        style: const TextStyle(),
                                                      ):Container(),
                                                      // TicketDetails_list
                                                      //     .details[index]
                                                      //     .mobileNO3!=null ? Text(
                                                      //   TicketDetails_list
                                                      //       .details[index]
                                                      //       .mobileNO3
                                                      //       .toString(),
                                                      //   maxLines: 1,
                                                      //   style: const TextStyle(),
                                                      // ):Container(),
                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      const Text(
                                                        "Customer Name ",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Colors.black),
                                                      ),
                                                      Text(
                                                        TicketDetails_list
                                                            .details[index]
                                                            .customerName
                                                            .toString(),
                                                        maxLines: 2,
                                                        style: const TextStyle(),
                                                      ),
                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      Row(
                                                        children: [
                                                          Icon(
                                                            Icons
                                                                .location_on_outlined,
                                                            color: Colour_configs
                                                                .jmbo_lgo_pink,
                                                            size: height / 50,
                                                          ),
                                                          SizedBox(
                                                            width: width / 35,
                                                          ),
                                                          Container(
                                                            margin:
                                                                const EdgeInsets
                                                                    .all(0),
                                                            width: width / 2.3,
                                                            child: Text(
                                                              TicketDetails_list
                                                                  .details[index]
                                                                  .zone
                                                                  .toString(),
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              softWrap: false,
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
                                                    ],
                                                  ),
                                                ),
                                              ),

                                              Expanded(
                                                  child: Container(
                                                margin: EdgeInsets.zero,
                                                width: width,
                                                height: height / 2.5,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceAround,
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () {
                                                        _callNumber(
                                                            TicketDetails_list
                                                                .details[index]
                                                                .mobileNO1
                                                                .toString());
                                                        // FlutterPhoneDirectCaller
                                                        //     .callNumber(
                                                        //         "20202020202020202");
                                                      },
                                                      child: Container(
                                                        // margin: EdgeInsets.only(
                                                        //     top: width / 7),
                                                        child: Icon(
                                                          Icons.call,
                                                          color: Colors.green,
                                                          size: width / 11,
                                                        ),
                                                      ),
                                                    ),
                                                    GestureDetector(
                                                      onTap: () async {
                                                        // _launchMapsUrl();
                                                        _launchMapsUrl(
                                                            TicketDetails_list.details[index].latitude.toString(),
                                                            TicketDetails_list.details[index].longitude.toString(),
                                                        );
                                                        // gszsdggggg
                                                        // Navigator.push(
                                                        //     context,
                                                        //     MaterialPageRoute(
                                                        //         builder: (builder) =>
                                                        //             Map_Screen()));
                                                        // await launchUrlString("https://www.google.com/maps/dir/?api=1&origin=$
                                                        // {position.latitude},${position.longitude}&destination=${vendorPosition.latitude},${vendorPosition.longitude}");


                                                        // await launchUrlString("https://www.google.com/maps/dir/?api=1&origin=${"position.latitude"},${"position.longitude"}&destination=${"vendorPosition.latitude"},${"vendorPosition.longitude"}");


                                                        // if (await canLaunch("comgooglemaps://")) {
                                                        // print('launching com googleUrl');
                                                        // await launch(googleUrl);
                                                        // } else if (await canLaunch(appleUrl)) {
                                                        // print('launching apple url');
                                                        // await launch(appleUrl);
                                                        // } else {
                                                        // throw 'Could not launch url';
                                                        // }
                                                        // onTap: () async {
                                                          // void _launchMapsUrl(double lat, double lon) async {
                                                          //   final url = 'https://www.google.com/maps/search/?api=1&query=$lat,$lon';
                                                          // print("prepreprerpre");
                                                          // final url = 'https://www.google.com/maps/search/?api=1&query=11.0168,76.9558';
                                                          // // if (await canLaunch(url)) {
                                                          // //   await launch(url);
                                                          // // } else {
                                                          // //   throw 'Could not launch $url';
                                                          // // }
                                                          // final Uri _url = Uri.parse(url);
                                                          // if (!await launchUrl(_url)) {
                                                          //   throw Exception('Could not launch $url');
                                                          // }

                                                          // }
                                                        // },
                                                      },
                                                      child: Container(
                                                        // margin: EdgeInsets.only(
                                                        //     top: width / 7),
                                                        child: Icon(
                                                          Icons
                                                              .location_on_outlined,
                                                          color: Colour_configs
                                                              .jmbo_lgo_pink,
                                                          size: width / 11,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )),
                                            ],
                                          ),
                                        ),
                                      )));
                            },
                          ),
                        ),
                      ) : Center(
                        child: Container(
                          height: height,
                          width: width,
                          child: Center(
                            child: Text(
                              "No Data Found.!!",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colour_configs.jmbo_lgo_pink,
                                fontWeight: FontWeight.w600
                              ),
                            ),
                          ),
                        ),
                      ),*/


                      searchjoblistlist.length>0 ?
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
                            itemCount: searchjoblistlist.length,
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
                                      // horizontalOffset: -width,
                                      // verticalOffset: -height,
                                      child: InkWell(
                                        onTap: () {
                                          int val = 0;
                                          for (int mk=0;mk<TicketDetails_list.details.length;mk++) {
                                            if (TicketDetails_list.details[mk].jOBNO.toString()
                                                ==searchjoblistlist[index].jOBNO.toString()) {
                                              print("matchedddddd");
                                              TempSave().messageValidation = TicketDetails_list.details[mk].message_send;
                                              val = mk;
                                              Ticket_status(val);
                                            }
                                          }

                                          // Ticket_status(index);
                                          /*Ticket_status(searchjoblistlist[index].jOBNO.toString(),index);*/

                                          // Navigator.push(
                                          //     context,
                                          //     MaterialPageRoute(
                                          //         builder: (builder) =>
                                          //             Ticket_Details_page(
                                          //               JobNum: TicketDetails_list
                                          //                   .details[index].jOBNO
                                          //                   .toString(),
                                          //               LGNum: TicketDetails_list
                                          //                   .details[index].lGNO
                                          //                   .toString(),
                                          //               JobDate:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .docDate
                                          //                       .toString(),
                                          //               JobType:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .jobType
                                          //                       .toString(),
                                          //               item_cde:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .itemCode
                                          //                       .toString(),
                                          //               item_desc:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .customerName
                                          //                       .toString(),
                                          //               item_model:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .model
                                          //                       .toString(),
                                          //               category:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .category
                                          //                       .toString(),
                                          //               SubCategory:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .category
                                          //                       .toString(),
                                          //               group: TicketDetails_list
                                          //                   .details[index].group
                                          //                   .toString(),
                                          //               SubGroup:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .subGroup
                                          //                       .toString(),
                                          //               Compliant:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .complaint
                                          //                       .toString(),
                                          //               item_brand:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .brand
                                          //                       .toString(),
                                          //               Customer_Name:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .customerName
                                          //                       .toString(),
                                          //               Customer_Mbl_No:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .mobileNO1
                                          //                       .toString(),
                                          //               Technician_Remarks:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .technicianRemarks
                                          //                       .toString(),
                                          //               DocEntry:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .docEntry
                                          //                       .toString(),
                                          //               Item_Type:
                                          //                   TicketDetails_list
                                          //                       .details[index]
                                          //                       .type
                                          //                       .toString(),
                                          //               Family: TicketDetails_list
                                          //                   .details[index].family
                                          //                   .toString(),
                                          //               Mobile_num_2: TicketDetails_list
                                          //                   .details[index].mobileNO2
                                          //                   .toString(),
                                          //               Mobile_num_3: TicketDetails_list
                                          //                   .details[index].mobileNO3
                                          //                   .toString(),
                                          //               Address: TicketDetails_list
                                          //                   .details[index].address
                                          //                   .toString(),
                                          //               AreaCode: TicketDetails_list
                                          //                   .details[index].zone
                                          //                   .toString(),
                                          //             )));

                                        },
                                        child: Container(
                                          margin:
                                          EdgeInsets.only(bottom: width / 20),
                                          // height: height / 2.6,
                                          // height: height / 2.4,
                                          // height: height / 2.5,
                                          // height: height / 2.2,
                                          // height: height / 1.750,
                                          height: height / 1.600,
                                          decoration: BoxDecoration(
                                            color: Colour_configs.white_clr,
                                            // color: Colour_configs.jmbo_lgo_pink,
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(20)),
                                            boxShadow: [
                                              BoxShadow(
                                                color:
                                                Colors.black.withOpacity(0.1),
                                                blurRadius: 40,
                                                spreadRadius: 10,
                                              ),
                                            ],
                                          ),

                                          // child: Row(
                                          //   children: [
                                          //     Expanded(
                                          //       child: Container(
                                          //           // width: height/4,
                                          //           child: Column(
                                          //         crossAxisAlignment:
                                          //             CrossAxisAlignment.center,
                                          //         mainAxisAlignment:
                                          //             MainAxisAlignment.center,
                                          //         children: [
                                          //           Text("data"),
                                          //           Text("data"),
                                          //         ],
                                          //       )),
                                          //     ),
                                          //     Expanded(
                                          //       child: Container(
                                          //         // width: height/4,
                                          //         child: Image.asset(
                                          //             "assets/jumbo_logo.png"),
                                          //       ),
                                          //     ),
                                          //     Expanded(
                                          //       child: Container(
                                          //         // width: height/4,
                                          //         child: Image.asset(
                                          //             "assets/jumbo_logo.png"),
                                          //       ),
                                          //     )
                                          //   ],
                                          // ),

                                          child: Row(
                                            // crossAxisAlignment:
                                            // CrossAxisAlignment.center,
                                            // mainAxisAlignment:
                                            // MainAxisAlignment.center,
                                            children: [
                                              // Expanded(
                                              //   child: Container(
                                              //     width: width,
                                              //     height: height / 4,
                                              //     // margin: EdgeInsets.only(left: width / 20),
                                              //     // EdgeInsets.only(0),
                                              //     child: Column(
                                              //       crossAxisAlignment:
                                              //           CrossAxisAlignment.start,
                                              //       mainAxisAlignment:
                                              //           MainAxisAlignment.start,
                                              //       children: [
                                              //         Container(
                                              //           margin: EdgeInsets.only(
                                              //               left: width / 20),
                                              //           height: height / 8,
                                              //           child: VerticalDivider(
                                              //             thickness: width /
                                              //                 180, // thickness of the line
                                              //             indent:
                                              //                 20, // empty space to the leading edge of divider.
                                              //             endIndent:
                                              //                 20, // empty space to the trailing edge of the divider.
                                              //             color: Colors
                                              //                 .black, // The color to use when painting the line.
                                              //             // height:
                                              //             //     20, // The divider's height extent.
                                              //           ),
                                              //         ),
                                              //         Container(
                                              //           // height: height / 10,
                                              //           margin: EdgeInsets.only(
                                              //               left: width / 40),
                                              //           child: CircleAvatar(
                                              //             backgroundColor:
                                              //                 Colors.greenAccent[400],
                                              //             radius: 10,
                                              //             child: Text(
                                              //               'GeeksForGeeks',
                                              //               style: TextStyle(
                                              //                   fontSize: 25,
                                              //                   color: Colors.white),
                                              //             ), //Text
                                              //           ),
                                              //         ),
                                              //       ],
                                              //     ),
                                              //   ),
                                              // ),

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
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .start,
                                                      children: [
                                                        Container(
                                                          height: height / 1.950,
                                                          margin: EdgeInsets.only(
                                                            left: width / 30,
                                                          ),
                                                          child: VerticalDivider(
                                                            thickness: width /
                                                                150, // thickness of the line
                                                            indent: width /
                                                                100, // empty space to the leading edge of divider.
                                                            endIndent: width /
                                                                10000, // empty space to the trailing edge of the divider.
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
                                                          left: width / 24,
                                                          top: height / 33),
                                                      child: const CircleAvatar(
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
                                                flex: 4,
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  margin: EdgeInsets.zero,
                                                  width: width,
                                                  // color: Colors.amberAccent,
                                                  // height: height / 2.7,
                                                  // height: height / 2.5,
                                                  // height: height / 2.4,
                                                  // height: height / 1.8,
                                                  height: height / 1.570,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                    children: [
                                                      SizedBox(
                                                        height: height / 100,
                                                      ),
                                                      Row(
                                                        children: [
                                                          Text(
                                                            "Job No",
                                                            style: TextStyle(
                                                                fontSize: 16,
                                                                fontWeight:
                                                                FontWeight
                                                                    .bold,
                                                                color: Colour_configs
                                                                    .jmbo_lgo_pink),
                                                          ),

                                                          SizedBox(
                                                            width: 5,
                                                          ),

                                                          Container(
                                                            width: 180,
                                                            height: 20,
                                                            decoration: BoxDecoration(
                                                                color: Colour_configs
                                                                    .jmbo_lgo_pink,
                                                                borderRadius: BorderRadius
                                                                    .all(Radius
                                                                    .circular(
                                                                    width /
                                                                        25))),
                                                            child: Center(
                                                                child: Text(
                                                                  // "Live",
                                                                  searchjoblistlist[index]
                                                                      .status
                                                                      .toString(),
                                                                  textAlign: TextAlign.center,
                                                                  style:
                                                                  const TextStyle(
                                                                      color: Colors
                                                                          .white),
                                                                )),
                                                          ),



                                                        ],
                                                      ),
                                                      // SizedBox(
                                                      //   height: width / 65,
                                                      // ),
                                                      SizedBox(
                                                        height: 4,
                                                      ),
                                                      Row(
                                                        children: [
                                                          Text(
                                                            searchjoblistlist[index]
                                                                .jOBNO
                                                                .toString(),
                                                            style: const TextStyle(
                                                                color: Colour_configs
                                                                    .jmbo_lgo_pink),
                                                          ),
                                                          SizedBox(
                                                            width: width / 35,
                                                          ),

                                                          // Old Job Status
                                                          /*Container(
                                                            width: 180,
                                                            height: 20,
                                                            decoration: BoxDecoration(
                                                                color: Colour_configs
                                                                    .jmbo_lgo_pink,
                                                                borderRadius: BorderRadius
                                                                    .all(Radius
                                                                    .circular(
                                                                    width /
                                                                        25))),
                                                            child: Center(
                                                                child: Text(
                                                                  // "Live",
                                                                  searchjoblistlist[index]
                                                                      .status
                                                                      .toString(),
                                                                  textAlign: TextAlign.center,
                                                                  style:
                                                                  const TextStyle(
                                                                      color: Colors
                                                                          .white),
                                                                )),
                                                          ),*/


                                                          SizedBox(
                                                            width: width / 35,
                                                          ),
                                                          Visibility(
                                                            visible: false,
                                                            child: Container(
                                                              width: 45,
                                                              height: 20,
                                                              decoration: BoxDecoration(
                                                                  color: Colour_configs
                                                                      .jmbo_lgo_pink,
                                                                  borderRadius: BorderRadius.all(
                                                                      Radius.circular(
                                                                          width /
                                                                              25))),
                                                              child: Center(
                                                                  child: Text(
                                                                    searchjoblistlist[
                                                                    index]
                                                                        .jobType
                                                                        .toString(),
                                                                    style: TextStyle(
                                                                        overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                        color: Colors
                                                                            .white),
                                                                  )),
                                                            ),
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      const Text(
                                                        "Job Date ",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            color: Colors.black),
                                                      ),
                                                      Text(
                                                        searchjoblistlist[index]
                                                            .docDate
                                                            .toString(),
                                                        maxLines: 2,
                                                        style: TextStyle(),
                                                      ),

                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      Text(
                                                        "LG No ",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            color: Colors.black),
                                                      ),
                                                      Text(
                                                        searchjoblistlist[index].lGNO
                                                            .toString(),
                                                        maxLines: 2,
                                                        style: TextStyle(),
                                                      ),

                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      Text(
                                                        "Job Type ",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            color: Colors.black),
                                                      ),
                                                      Text(
                                                        searchjoblistlist[index]
                                                            .jobType
                                                            .toString(),
                                                        maxLines: 2,
                                                        style: TextStyle(),
                                                      ),

                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      Text(
                                                        "Current Status ",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            color: Colors.black),
                                                      ),
                                                      Text(
                                                        searchjoblistlist[index].current_status_name
                                                            .toString(),
                                                        maxLines: 2,
                                                        style: TextStyle(),
                                                      ),


                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      Text(
                                                        "Estimation Value ",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            color: Colors.black),
                                                      ),
                                                      Text(
                                                          // searchjoblistlist[index].estimation_value.toString()=="null" ?
                                                          // double.parse(searchjoblistlist[index].estimation_value.toString()).toStringAsFixed(2)
                                                          //   .toString() :
                                                        "",
                                                        maxLines: 2,
                                                        style: TextStyle(),
                                                      ),


                                                      SizedBox(
                                                        height: width / 65,
                                                      ),
                                                      Text(
                                                        "Mobile No ",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            color: Colors.black),
                                                      ),


                                                      Column(
                                                        children: [
                                                          Container(
                                                            child: Row(
                                                              children: [
                                                                searchjoblistlist[index]
                                                                    .mobileNO1
                                                                    .toString().trim() != "null" ? Text(
                                                                  searchjoblistlist[index]
                                                                      .mobileNO1
                                                                      .toString().trim()+", ",
                                                                  maxLines: 1,
                                                                  style: const TextStyle(),
                                                                ) : Text(""),
                                                                searchjoblistlist[index]
                                                                    .mobileNO2
                                                                    .toString().trim() !="null" ? Text(
                                                                  searchjoblistlist[index]
                                                                      .mobileNO2
                                                                      .toString().trim(),
                                                                  maxLines: 1,
                                                                  style: const TextStyle(),
                                                                ):Text(""),

                                                              ],
                                                            ),
                                                          ),

                                                          searchjoblistlist[index]
                                                              .mobileNO3.toString().toLowerCase()=="" ?
                                                          Container() : searchjoblistlist[index]
                                                              .mobileNO3.toString()=="null" ? Container() :
                                                            Container(
                                                              alignment: Alignment.centerLeft,
                                                              child: Text(
                                                                textAlign: TextAlign.left,
                                                                  searchjoblistlist[index]
                                                                      .mobileNO3
                                                                      .toString(),
                                                                  maxLines: 1,
                                                                  style: const TextStyle(),
                                                                ),
                                                            ),

                                                          SizedBox(height: width/65,),

                                                        ],
                                                      ),

                                                      // TicketDetails_list
                                                      //     .details[index]
                                                      //     .mobileNO1.toString()!=null ? Text(
                                                      //   TicketDetails_list
                                                      //       .details[index]
                                                      //       .mobileNO1
                                                      //       .toString(),
                                                      //   maxLines: 1,
                                                      //   style: const TextStyle(),
                                                      // ) : Text(
                                                      //   TicketDetails_list
                                                      //       .details[index]
                                                      //       .mobileNO2
                                                      //       .toString(),
                                                      //   maxLines: 1,
                                                      //   style: const TextStyle(),
                                                      // ),
                                                      /*searchjoblistlist[index]
                                                          .mobileNO3.toString()!="null" ? Container(
                                                        color: Colors.cyanAccent,
                                                            child: Text(
                                                              searchjoblistlist[index]
                                                              .mobileNO3
                                                              .toString(),
                                                                                                                    maxLines: 1,
                                                                                                                    style: const TextStyle(),
                                                                                                                  ),
                                                          )
                                                          :Container(height: 0),*/
                                                      // TicketDetails_list
                                                      //     .details[index]
                                                      //     .mobileNO3!=null ? Text(
                                                      //   TicketDetails_list
                                                      //       .details[index]
                                                      //       .mobileNO3
                                                      //       .toString(),
                                                      //   maxLines: 1,
                                                      //   style: const TextStyle(),
                                                      // ):Container(),
                                                      // SizedBox(
                                                      //   height: width / 65,
                                                      // ),
                                                      /*Container(
                                                        margin: EdgeInsets.only(top: 2),
                                                        child: const Text(
                                                          "Customer Name ",
                                                          style: TextStyle(
                                                              fontSize: 16,
                                                              fontWeight:
                                                              FontWeight.bold,
                                                              color: Colors.black),
                                                        ),
                                                      ),*/

                                                      Container(
                                                        alignment: Alignment.centerLeft,
                                                        child: Text(
                                                          "Customer Name ",
                                                          textAlign: TextAlign.left,
                                                          style: TextStyle(
                                                              fontSize: 16,
                                                              fontWeight:
                                                              FontWeight.bold,
                                                              color: Colors.black),
                                                        ),
                                                      ),

                                                      Text(
                                                        searchjoblistlist[index]
                                                            .customerName.toString(),
                                                        maxLines: 2,
                                                        style: const TextStyle(),
                                                      ),
                                                      SizedBox(
                                                        height: width / 65,
                                                      ),



                                                      Row(
                                                        children: [
                                                          Icon(
                                                            Icons
                                                                .location_on_outlined,
                                                            color: Colour_configs
                                                                .jmbo_lgo_pink,
                                                            size: height / 50,
                                                          ),
                                                          SizedBox(
                                                            width: width / 35,
                                                          ),
                                                          Container(
                                                            margin:
                                                            const EdgeInsets
                                                                .all(0),
                                                            width: width / 2.3,
                                                            child: Text(
                                                              searchjoblistlist[index]
                                                                  .zone
                                                                  .toString(),
                                                              overflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                              softWrap: false,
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


                                                    ],
                                                  ),
                                                ),
                                              ),

                                              Expanded(
                                                  child: Container(
                                                    margin: EdgeInsets.zero,
                                                    width: width,
                                                    height: height / 2.5,
                                                    // color: Colors.red,
                                                    child: Column(
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                      mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceAround,
                                                      children: [
                                                        GestureDetector(
                                                          onTap: () {
                                                            _callNumber(
                                                                searchjoblistlist[index]
                                                                    .mobileNO1
                                                                    .toString());
                                                            // FlutterPhoneDirectCaller
                                                            //     .callNumber(
                                                            //         "20202020202020202");
                                                          },
                                                          child: Container(
                                                            // margin: EdgeInsets.only(
                                                            //     top: width / 7),
                                                            child: Icon(
                                                              Icons.call,
                                                              color: Colors.green,
                                                              size: width / 11,
                                                            ),
                                                          ),
                                                        ),
                                                        GestureDetector(
                                                          onTap: () async {
                                                            // _launchMapsUrl();
                                                            _launchMapsUrl(
                                                              searchjoblistlist[index].latitude.toString(),
                                                              searchjoblistlist[index].longitude.toString(),
                                                            );
                                                            // gszsdggggg
                                                            // Navigator.push(
                                                            //     context,
                                                            //     MaterialPageRoute(
                                                            //         builder: (builder) =>
                                                            //             Map_Screen()));
                                                            // await launchUrlString("https://www.google.com/maps/dir/?api=1&origin=$
                                                            // {position.latitude},${position.longitude}&destination=${vendorPosition.latitude},${vendorPosition.longitude}");


                                                            // await launchUrlString("https://www.google.com/maps/dir/?api=1&origin=${"position.latitude"},${"position.longitude"}&destination=${"vendorPosition.latitude"},${"vendorPosition.longitude"}");


                                                            // if (await canLaunch("comgooglemaps://")) {
                                                            // print('launching com googleUrl');
                                                            // await launch(googleUrl);
                                                            // } else if (await canLaunch(appleUrl)) {
                                                            // print('launching apple url');
                                                            // await launch(appleUrl);
                                                            // } else {
                                                            // throw 'Could not launch url';
                                                            // }
                                                            // onTap: () async {
                                                            // void _launchMapsUrl(double lat, double lon) async {
                                                            //   final url = 'https://www.google.com/maps/search/?api=1&query=$lat,$lon';
                                                            // print("prepreprerpre");
                                                            // final url = 'https://www.google.com/maps/search/?api=1&query=11.0168,76.9558';
                                                            // // if (await canLaunch(url)) {
                                                            // //   await launch(url);
                                                            // // } else {
                                                            // //   throw 'Could not launch $url';
                                                            // // }
                                                            // final Uri _url = Uri.parse(url);
                                                            // if (!await launchUrl(_url)) {
                                                            //   throw Exception('Could not launch $url');
                                                            // }

                                                            // }
                                                            // },
                                                          },
                                                          child: Container(
                                                            // margin: EdgeInsets.only(
                                                            //     top: width / 7),
                                                            child: Icon(
                                                              Icons
                                                                  .location_on_outlined,
                                                              color: Colour_configs
                                                                  .jmbo_lgo_pink,
                                                              size: width / 11,
                                                              // size: 11,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  )),
                                            ],
                                          ),
                                        ),
                                      )));
                            },
                          ),
                        ),
                      ) : Center(
                        child: Container(
                          height: height,
                          width: width,
                          child: Center(
                            child: Text(
                              "No Data Found.!!",
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colour_configs.jmbo_lgo_pink,
                                  fontWeight: FontWeight.w600
                              ),
                            ),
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
    print("number : "+phoneNumber.toString());
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
      // path: Uri.encodeComponent(phoneNumber),
    );
    // final Uri launchUri = Uri.parse('tel:$phoneNumber');
    // final Uri launchUri = Uri.parse('tel:55385664');

    // Check if the device can launch the dialer and launch it
    // if (await canLaunchUrl(launchUri)) {
    try {
      await launchUrl(launchUri);
    } catch(e) {
      throw 'Error : $e';
    }
    // } else {
    //   throw 'Could not launch $phoneNumber';
    // }
  }





}
