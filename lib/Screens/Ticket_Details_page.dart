import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner_plus/flutter_barcode_scanner_plus.dart';

// import 'package:flutter_image_compress/flutter_image_compress.dart';
// import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
// import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:jumboservice_new/Colour_configs.dart';
import 'package:jumboservice_new/Screens/Dash_Board.dart';
import 'package:jumboservice_new/Screens/ImageOpenFullScrn.dart';
import 'package:jumboservice_new/Screens/Tickets.dart';
import 'package:jumboservice_new/TempSave.dart';
import 'package:lite_rolling_switch/lite_rolling_switch.dart';
import 'package:lottie/lottie.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tuple/tuple.dart';
import 'package:url_launcher/url_launcher.dart';

import '../App_Constatnts.dart';
import '../Dotted_line.dart';
import '../Model/Estimation_itm_cde_spnr_mdl.dart';
import '../Model/Estimation_tble_mdl.dart';
import '../Model/PreviousImage_model.dart';
import '../Model/Product_Group_DrpDwn_Model.dart';
import '../Model/Product_Spinner_Model.dart';
import '../Model/Spinner_Data_Model.dart';
import '../Model/Visit_Update_Model.dart';
import '../Model/Visit_update_Status_Model.dart';
import 'Estimation_Screen.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
// import 'package:simple_barcode_scanner/simple_barcode_scanner.dart';

import 'package:encrypt/encrypt.dart' as encrypt;
import 'dart:typed_data';
import 'package:crypto/crypto.dart';

import 'package:image/image.dart' as img;


class Ticket_Details_page extends StatefulWidget {
  Ticket_Details_page({
    Key? key,
    this.JobNum,
    this.JobDate,
    this.LGNum,
    this.JobType,
    this.item_cde,
    this.item_desc,
    this.item_model,
    this.category,
    this.SubCategory,
    this.group,
    this.SubGroup,
    this.Compliant,
    this.item_brand,
    this.Customer_Name,
    this.Customer_Mbl_No,
    this.Technician_Remarks,
    this.DocEntry,
    this.Item_Type,
    this.Family,
    this.Mobile_num_2,
    this.Mobile_num_3,
    this.Address,
    this.AreaCode,
    this.Current_latitude,
    this.Current_longitude
  }) : super(key: key);

  var JobNum;
  var LGNum;
  var JobDate;
  var JobType;
  var item_cde;
  var item_desc;
  var item_model;
  var category;
  var SubCategory;
  var group;
  var SubGroup;
  var Compliant;
  var item_brand;
  var Customer_Name;
  var Customer_Mbl_No;
  var Technician_Remarks;
  var DocEntry;
  var Item_Type;
  var Family;
  var Mobile_num_2;
  var Mobile_num_3;
  var Address;
  var AreaCode;
  var  Current_latitude;
  var  Current_longitude;

  @override
  State<Ticket_Details_page> createState() => Ticket_Details_pageState();
}


class Ticket_Details_pageState extends State<Ticket_Details_page> {


  var Messsage_Validation = "";


  bool vsble_cntlr_default_Details = true;
  bool vsble_cntlr_detail_tab = false;
  String _chosenValue = "";
  // String _bankChoose = "";

  List<String> indentno = [
    "0001",
    "0002",
    "0003",
    "0004",
  ];

  var indnumber;

  bool start_rvst_btn = false;
  bool chck_in_out_btn = true;
  bool product_btn = true;
  bool execution_btn = true;
  bool visitupdate_btn = true;
  bool estimation_btn = true;
  bool Repair_end_btn = true;
  bool photo_btn = true;

  bool Product_cancel_BTN = true;
  bool Product_submit_BTN = true;

  bool loading = false;

  static late Spinner_Data_List Spinner_List = Spinner_Data_List(details: []);
  static late Spinner_Data_List Spinner_List_sym =
  Spinner_Data_List(details: []);

  static late Product_Spinner_List Product_Spinner_list =
  Product_Spinner_List(details: []);

  Previous_Visit_Update_List Previous_visitUpdate_list =
  Previous_Visit_Update_List(details: []);

  List<Defect_Spinner_Model> Defect_List = [];

  TextEditingController Defect_select_search_txt_cntrlr =
  TextEditingController();

  TextEditingController _controller = TextEditingController();

  TextEditingController Symptom_DrpTxt_cntrlr = TextEditingController();
  TextEditingController Defect_DrpTxt_cntrlr = TextEditingController();
  TextEditingController Repair_DrpTxt_cntrlr = TextEditingController();
  TextEditingController Repair_Type_DrpTxt_cntrlr = TextEditingController();
  TextEditingController df_pdt_tchnician_rmrk = TextEditingController();

  TextEditingController Symptom_DrpTxt_initial_value_cntrlr = TextEditingController();

  var Select_Symptom_Code = "";
  var Select_Defect_Code = "";
  var Select_Repair_Code = "";

  TextEditingController Product_mdl_DrpTxt_cntrlr = TextEditingController();
  TextEditingController Product_group_DrpTxt_cntrlr = TextEditingController();
  TextEditingController vst_updt_crnt_sts_DrpTxt_cntrlr =
  TextEditingController();

  String vst_updt_sts_Code = "";

  TextEditingController vst_updt_remarks_cntrlr = TextEditingController();

  var DefectList = ["Select Type"];
  String? Selected_Defectvalue = "Select Type";

  var SymptomList = ["Select Type"];
  String? Selected_SymptomList = "Select Type";

  var RpairCode_List = ["Select Type"];
  String? Selected_RpairCode_List = "Select Type";

  var Rpair_Type_List = ["Select Type"];
  var Selected_Rpair_Type_List;

  var ProductModel_list = ["Select Type"];
  String? Selected_Product_Model_data = "Select Type";
  String? Selected_Product_Group_data = "Select Type";

  static var PreiviousVisit_crnt_sts_drpdwn = ["Select Type"];
  var Selected_prdct_crnt_sts_data;

  List<Defect_Spinner_Model> RpairCode_detail_List = [];


  String prdt_slct_Brand = "";
  String prdt_slct_Category = "";
  String prdt_slct_Group = "";
  String prdt_slct_SUB_Category = "";
  String prdt_slct_SUB_Group = "";
  String prdt_slct_Family = "";
  String prdt_slct_ItemType = "";
  String prdt_slct_ItemCode = "";

  final DateFormat formatter = DateFormat('yyyy-MM-dd');

  // Previous_Visit_Update_List Previous_visitUpdate_list =
  // Previous_Visit_Update_List(details: []);
  bool validate = true;

  static Estimation_itm_cde_spnr_List itm_cde_Spinner_List =
  Estimation_itm_cde_spnr_List(details: []);

  TextEditingController Itm_cde_DrpTxt_cntrlr = TextEditingController();

  TextEditingController bill_rate_cntrlr = TextEditingController();

  String? Selected_ItemCode = "Select Type";

  Estimation_tble_List table_list = Estimation_tble_List(details: []);

  static Visit_update_Status_List visit_update_sts_list = Visit_update_Status_List(details: []);

  static Product_Group_DrpDwn_List product_Dtl_group_drpden_list = Product_Group_DrpDwn_List(details: []);

  Estimation_tble_mdl modeldata = Estimation_tble_mdl();

  List<tableadd_model> tableModel = [];
  // List<Defect_Spinner_Model> Defect_List = [];

  // tableadd_model table_Model = tableadd_model();

  List<double> sumvalues = [];

  String ItemCode = "";
  String ItemDesc = "";
  String ListedPrize = "";
  double Total_Amout = 0.0;

  bool RepairTye_validation = false;

  String get_str_Service_Amount = "";
  String User_name_shrd_prfnc = "";

  TextEditingController Technical_issue_cntrlr = TextEditingController();

  String screen_mobile_num_str = "";

  bool mobile_num_1_isthere = false;

  bool mobile_num_2_isthere = false;

  bool mobile_num_3_isthere = false;

  bool Symptom_DrpTxt_isenable = false;
  bool Defect_DrpTxt_isenable = false;
  bool Repair_Type_DrpTxt_isenable = false;
  bool Repair_DrpTxt_isenable = false;

  bool image_isselected = false;

  String check_in_out_str = "";
  String start_revisit_str = "";

  String User_name_str = "";

  bool Visit_update_submit_BTN = false;
  bool Visit_update_submit_BTN_absoring = true;

  bool execution_api_validation = false;

  File? imagefile;


  bool is_already_started = false;
  bool is_checkin = false;
  String item_code_str = "";
  String item_model_str = "";
  String item_category_str = "";
  String item_group_str = "";
  String item_compliant_str = "";
  String item_remarks_str = "";

  bool isalreadyexistingJob = false;

  bool isproductupdate = false;

  Previous_Image_List previous_image_list = Previous_Image_List(details: []);

  Position? _currentPosition;
  String Current_latitude = "";
  String Current_longitude = "";
  bool isrepairend = false;

  TextEditingController serial_txt_cntrlr = TextEditingController();

  bool repairendbtn_validating = false;

  bool serial_validation = false;

  bool validation_serial = false;
  bool validation_execution = false;
  bool repair_end_visit_validation = false;

  bool ifValid_Execution = false;

  String Device_ID = "";



  @override
  void initState() {

    Messsage_Validation = TempSave().messageValidation.toString();
    print ("Messsage_Validation  : "+TempSave().messageValidation.toString());
    print ("Messsage_Validation  : "+Messsage_Validation);

    print("vvbsdvbjvb : "+widget.DocEntry.toString());
    // DefectList.add("Select Type");
    super.initState();
    // get_product_model_spinnerData();
    vsble_cntlr_default_Details = true;
    vsble_cntlr_detail_tab = false;
    df_pdt_tchnician_rmrk.text = widget.Technician_Remarks.toString();
    sharedpreference_func();
    print ("Customer_Mbl_No  : "+widget.Customer_Mbl_No.toString());
    print ("Mobile_num_2  : "+widget.Mobile_num_2.toString());
    print ("Mobile_num_3  : "+widget.Mobile_num_3.toString());
    if (!widget.Customer_Mbl_No.toString().isEmpty || widget.Customer_Mbl_No!="null"){
      // screen_mobile_num_str = widget.Customer_Mbl_No.toString();
      mobile_num_1_isthere = true;
    }
    if (!widget.Mobile_num_2.toString().isEmpty || widget.Mobile_num_2.toString()!="null") {
      // screen_mobile_num_str = widget.Customer_Mbl_No.toString();
      mobile_num_2_isthere = true;
    }
    if (!widget.Mobile_num_3.toString().isEmpty || widget.Mobile_num_3.toString()!="null") {
      mobile_num_3_isthere = true;
    }
    setState(() {});
  }

  Future<void> sharedpreference_func() async {
    final shrd_prfrnce = await SharedPreferences.getInstance();
    User_name_shrd_prfnc = shrd_prfrnce.getString('Username')!;
    User_name_str = shrd_prfrnce.getString('User_name_str')!;
    Device_ID = shrd_prfrnce.getString('Device_ID')!;
    print("check Username initsate : " + User_name_shrd_prfnc);
    print("check Username_str initsate : " + User_name_str);
    print("Check Item Description in shared pre : " +
        widget.item_desc.toString());
    // Check_job_status().then((value) => get_product_model_spinnerData());

    // get_Groups_data();

    // get_product_model_spinnerData();

/*    Check_job_status().then((value) => get_Groups_data()).then((value) => Get_Execution_Data());
    Check_job_status().then((value) => get_Groups_data()).then((value) => Get_Execution_Data());*/
    check_its_newjob().then((value) => check_ifRepairEnd_valid().then((value) => Check_job_status()).then((value) =>
        get_Groups_data()).then((value) => Get_Execution_Data()));
    item_code_str = widget.item_cde.toString();
    item_model_str = widget.item_model.toString();
    item_category_str = widget.category.toString();
    item_group_str = widget.group.toString();
    item_compliant_str = widget.Compliant.toString();
    item_remarks_str = widget.Technician_Remarks.toString();
    df_pdt_tchnician_rmrk.text = widget.Technician_Remarks.toString();

    _getCurrentPosition();
  }

  Future check_its_newjob() async {
    setState(() {
      loading = true;
      print('check_its_newjob API Inside');
    });

    var body = {
      "FORMID": 10,
      "DocNo": 0,
      "EmpID": User_name_shrd_prfnc,
      "EmpName": "0",
      "JobNo": widget.JobNum.toString(),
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
    print("check_its_newjob send Body Data : "+body.toString());
    if (responce.statusCode == 200) {
      print("check_its_newjob API "+responce.body.toString());
      final decode = jsonDecode(responce.body);
      // if (decode[0].toString() == '[]') {
      if (jsonDecode(responce.body)[0]["status"].toString().trim()=="0") {
        //SecClassRoomPeoble.clear();
        // Fluttertoast.showToast(msg: "No Data Found.!!");
        setState(() {
          isalreadyexistingJob = true;
          loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        loading = false;
        isalreadyexistingJob = false;
        setState(() {});
      }
    } else {
      print('No Data');
    }
  }

  Future Check_job_status() async {
    setState(() {
      loading = true;
      print('Check_job_status API Inside');
    });

    var body = {
      "FORMID": 6,
      "DocNo": 0,
      "EmpID": User_name_shrd_prfnc,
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
    print("Check_job_status send Body Data : "+body.toString());
    if (responce.statusCode == 200) {
      print("Check_job_status API "+responce.body.toString());
      final decode = jsonDecode(responce.body);
      // if (decode[0].toString() == '[]') {
      if (jsonDecode(responce.body)[0]["status"]=="0") {
        //SecClassRoomPeoble.clear();
        Fluttertoast.showToast(msg: "No Data Found.!!");
        setState(() {
          loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        loading = false;
        // bool is_already_started = false;
        // bool is_checkin = false;
        var job_status_response = jsonDecode(responce.body)[0]["STATUS"].toString();
        var job_number_response = jsonDecode(responce.body)[0]["JOBNO"].toString();
        if (isalreadyexistingJob==true) {
          print("Check_job_status new job If");
          start_revisit_str = "Start";
          check_in_out_str = "Check In";
          start_rvst_btn = false;
          chck_in_out_btn = true;
          product_btn = true;
          execution_btn = true;
          visitupdate_btn = true;
          estimation_btn = true;
          photo_btn = true;
          isalreadyexistingJob = false;
          Repair_end_btn = true;
          /*if (repairendbtn_validating) {
            Repair_end_btn = false;
            start_rvst_btn = false;
            chck_in_out_btn = true;
            product_btn = false;
            execution_btn = false;
            visitupdate_btn = false;
            estimation_btn = false;
            photo_btn = false;

            print("Repair_end_btn = true");
          } else {
            Repair_end_btn = true;
            print("Repair_end_btn = false");
          }*/
        } else {
          // if (job_status_response=="Started") {
          if (job_status_response.toString().toLowerCase()=="started") {
            is_already_started = true;
            start_revisit_str = "Started";
            check_in_out_str = "Check In";
            start_rvst_btn = true;
            chck_in_out_btn = false;
            product_btn = true;
            execution_btn = true;
            visitupdate_btn = true;
            estimation_btn = true;
            photo_btn = true;
            // Repair_end_btn = true;

            print("job_status_response==Started");
            /*if (repairendbtn_validating) {
              Repair_end_btn = false;
              print("Repair_end_btn = true");
            } else {
              Repair_end_btn = true;
              print("Repair_end_btn = false");
            }*/
            // } else if (job_status_response=="CheckIn") {
          } else if (job_status_response.toString().toLowerCase()=="checkin") {
            is_checkin = true;
            check_in_out_str = "Check Out";
            start_revisit_str = "Started";
            start_rvst_btn = true;
            chck_in_out_btn = false;
            product_btn = false;
            execution_btn = false;
            visitupdate_btn = false;
            estimation_btn = false;
            photo_btn = false;
            Repair_end_btn = false;
            print("job_status_responsec==CheckIn");
            if (repairendbtn_validating) {
              Repair_end_btn = false;

              print("Repair_end_btn = true");
            } else {
              Repair_end_btn = true;
              start_rvst_btn = true;
              chck_in_out_btn = false;
              product_btn = true;
              execution_btn = true;
              visitupdate_btn = true;
              estimation_btn = true;
              photo_btn = true;
              print("Repair_end_btn = false");
            }
            /*if (repairendbtn_validating) {
              Repair_end_btn = false;
              print("Repair_end_btn = true");
            } else {
              Repair_end_btn = true;
              print("Repair_end_btn = false");
            }*/
            // } else if (job_status_response=="Checkout") {
          } else if (job_status_response.toString().toLowerCase()=="checkout") {
            start_revisit_str = "Revisit";
            check_in_out_str = "Check In";
            start_rvst_btn = false;
            chck_in_out_btn = true;
            product_btn = true;
            execution_btn = true;
            visitupdate_btn = true;
            estimation_btn = true;
            photo_btn = true;
            Repair_end_btn = true;
            print("job_status_responsvsdve==Checkout");
            /* if (repairendbtn_validating) {
              Repair_end_btn = false;
              print("Repair_end_btnrt = true");
            } else {
              Repair_end_btn = true;
              print("Repair_end_btnreth = false");
            }*/
          }

          /*if (repairendbtn_validating) {
            Repair_end_btn = false;
            print("Repair_end_btn = true");
          } else {
            Repair_end_btn = true;
            print("Repair_end_btn = false");
          }*/
        }
        setState(() {});
      }
    } else {
      print('No Data');
    }
  }

  Future Update_lat_lng() async {
    setState(() {
      loading = true;
      print('Change_Job_statuses API Inside');
    });

    var body = {
      "FORMID": 13,
      "DocNo": widget.DocEntry,
      "EmpID": User_name_shrd_prfnc,
      "EmpName": "",
      "JobNo": widget.JobNum.toString(),
      "Status": "",
      "Remarks": "",
      "Extra1": Current_latitude,
      "Extra2": Current_longitude,
    };

    var Header = {"Content-Type": "application/json"};
    var response = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'Maintain_Status'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'Maintain_Status'));
    print ("check Update_lat_lng body : "+body.toString());
    if (response.statusCode == 200) {
      print("check Update_lat_lng response : "+response.body);
      final decode = jsonDecode(response.body);
      // if (decode[0].toString() == '[]') {
      if (jsonDecode(response.body)[0]["STATUSID"]=="0") {
        //SecClassRoomPeoble.clear();
        Fluttertoast.showToast(msg: "Not Posted Data.!!!"
            ,backgroundColor: Colors.red,
            textColor: Colors.white);
        setState(() {
          loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        Change_Job_statuses(2);
        setState(() {});
      }
    } else {
      print('No Data');
    }
  }

  // Check RepairEnd if Valid
  Future check_ifRepairEnd_valid() async {
    setState(() {
      loading = true;
      print('check_ifRepairEnd_valid API Inside');
    });

    var body = {
      "FORMID": 20,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": widget.DocEntry,
      "Status": 0,
      "Remarks": ""
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print("check_ifRepairEnd_valid API body : "+body.toString());
    print("check_ifRepairEnd_valid API body : "+responce.body.toString());
    print("check_ifRepairEnd_valid"+Uri.parse(App_Constants.IPAddress + 'getSpinnerData').toString());
    if (responce.statusCode == 200) {
      final decode = jsonDecode(responce.body);
      String sts_name = jsonDecode(responce.body)[0]["STATUS"].toString();
      if (jsonDecode(responce.body)[0]["U_TREndDte"].toString() == '' ||
          jsonDecode(responce.body)[0]["U_TREndDte"].toString().toLowerCase() == 'null') {
        repairendbtn_validating = true;
        // Repair_end_btn = false;
        loading = false;
        setState(() {});
        print('NoResponse');
        print('repairendbtn_validating = true');
      } else {
        print('Yes Response');
        print('repairendbtn_validating = flase');
        repairendbtn_validating = false;
        // Repair_end_btn = true;
        loading = false;
        setState(() {});
      }
    } else {
      print('No Data');
    }
  }

  Future Change_Job_statuses(int formid) async {
    setState(() {
      loading = true;
      print('Change_Job_statuses API Inside');
      print('Change_Job_statuses form id : '+formid.toString());
    });

    var body = {
      "FORMID": formid,//6,
      "DocNo": widget.DocEntry,
      "EmpID": User_name_shrd_prfnc,
      "EmpName": "",
      "JobNo": widget.JobNum.toString(),
      "Status": "",
      "Remarks": "",
      "Extra1": Device_ID,
      "Extra2": widget.DocEntry.toString(),
    };

    var Header = {"Content-Type": "application/json"};
    var response = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'Maintain_Status'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'Maintain_Status'));
    print ("check Change_Job_statuses body : "+body.toString());
    if (response.statusCode == 200) {
      print("check Change_Job_statuses response : "+response.body);
      final decode = jsonDecode(response.body);
      // if (decode[0].toString() == '[]') {
      if (jsonDecode(response.body)[0]["STATUSID"]=="0") {
        //SecClassRoomPeoble.clear();
        Fluttertoast.showToast(msg: "Not Posted Data.!!!"
            ,backgroundColor: Colors.red,
            textColor: Colors.white);
        setState(() {
          loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');

        if (formid==1) {
          jsonDecode(response.body)[0]["STATUS"].toString();
          Fluttertoast.showToast(
              msg: "${jsonDecode(response.body)[0]["STATUS"].toString()}",
              textColor: Colors.white,
              backgroundColor: Colors.green,
              toastLength: Toast.LENGTH_SHORT);
        } else if (formid==2) {
          jsonDecode(response.body)[0]["STATUS"].toString();
          Fluttertoast.showToast(
              msg: "${jsonDecode(response.body)[0]["STATUS"].toString()}",
              textColor: Colors.white,
              backgroundColor: Colors.green,
              toastLength: Toast.LENGTH_SHORT);
        } else if (formid==3) {
          jsonDecode(response.body)[0]["STATUS"].toString();
          Fluttertoast.showToast(
              msg: "${jsonDecode(response.body)[0]["STATUS"].toString()}",
              textColor: Colors.white,
              backgroundColor: Colors.green,
              toastLength: Toast.LENGTH_SHORT);
          Navigator.pushAndRemoveUntil(context,
              MaterialPageRoute(builder: (builder)=>Tickets()), (route) => false);
        }

        loading = false;
        Check_job_status();
        setState(() {});
      }
    } else {
      print('No Data');
    }
  }

  Future Checkout_validation_check() async {
    setState(() {
      loading = true;
      print('Checkout_validation_check API Inside');
    });

    var body = {
      "FORMID": 9,
      "DocNo": 0,
      "EmpID": User_name_shrd_prfnc,
      "EmpName": "",
      "JobNo": widget.JobNum.toString(),
      "Status": "",
      "Remarks": "",
      "Extra1": "",
      "Extra2": "",
    };
    print ("check Checkout_validation_check body : "+body.toString());
    var Header = {"Content-Type": "application/json"};
    var response = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'Maintain_Status'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'Maintain_Status'));
    print ("check Checkout_validation_check body : "+body.toString());
    if (response.statusCode == 200) {
      print("check Checkout_validation_check response : "+response.body);
      final decode = jsonDecode(response.body);
      // if (decode[0].toString() == '[]') {
      if (jsonDecode(response.body)[0]["EXTRA1"]=="0"
          || jsonDecode(response.body)[0]["EXTRA1"].toString().toLowerCase()=="null") {
        //SecClassRoomPeoble.clear();
        Fluttertoast.showToast(msg: "Visit Update is Mandatory to CheckOut.!!"
            ,backgroundColor: Colors.red,
            textColor: Colors.white);
        setState(() {
          loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        loading = false;

        if (repair_end_visit_validation) {
          repairEnd_validation_checkifA();
          repair_end_visit_validation=false;
        } else {
          Change_Job_statuses(3);
        }

        setState(() {});
      }
    } else {
      print('No Data');
    }
  }

  Future get_previous_Image_data() async {
    setState(() {
      loading = true;
      print('get_previous_Image_data API Inside');
    });

    var body = {
      "FORMID": 12,
      "DocNo": widget.DocEntry.toString(),
      "EmpID": User_name_shrd_prfnc,
      "EmpName": "0",
      "JobNo": widget.JobNum.toString(),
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
    print("get_previous_Image_data send Body Data : "+body.toString());
    if (responce.statusCode == 200) {
      print("get_previous_Image_data API "+responce.body.toString());
      final decode = jsonDecode(responce.body);
      // if (decode[0].toString() == '[]') {
      if (jsonDecode(responce.body)[0]["Status"].toString().trim()=="0") {
        //SecClassRoomPeoble.clear();
        // Fluttertoast.showToast(msg: "No Data Found.!!");
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              elevation: 0,
              backgroundColor: Colors.transparent,
              child: Photo_Screen(context),
            );
          },
        );

        loading = false;
        setState(() {});
        print('NoResponse');
      } else {

        previous_image_list.details.clear();
        previous_image_list = Previous_Image_List.fromJson(jsonDecode(responce.body));
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              elevation: 0,
              backgroundColor: Colors.transparent,
              child: Photo_Screen(context),
            );
          },
        );
        print('Yes Response');
        loading = false;
        setState(() {});
      }
    } else {
      print('No Data');
    }
  }

  Future get_Execution_tab_SpinnerData() async {
    setState(() {
      loading = true;
      print('get_Execution_tab_SpinnerData API Inside');
    });

    var body = {
      "FORMID": 1,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": "0",
      "Status": 0,
      "Remarks": "0"
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      if (decode[0].toString() == '[]') {
        //SecClassRoomPeoble.clear();
        setState(() {
          loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        setState(() {
          Spinner_List = Spinner_Data_List.fromJson(jsonDecode(responce.body));
          for (int i = 0; i < Spinner_List.details.length; i++) {
            // print("tYPE : ${Spinner_List.details[i].tYPE.toString()}");
            // print("nAME : ${Spinner_List.details[i].nAME.toString()}");
            // print("tYPECODE : ${Spinner_List.details[i].tYPECODE.toString()}");
            if (Spinner_List.details[i].tYPECODE == "5") {
              print("Defect Code}");
              // Defect_Spinner_Model

              DefectList.add(Spinner_List.details[i].nAME.toString());
              Defect_List.add(Defect_Spinner_Model(
                tYPE: Spinner_List.details[i].tYPECODE,
                cODE: Spinner_List.details[i].cODE,
                nAME: Spinner_List.details[i].nAME,
                tYPECODE: Spinner_List.details[i].tYPECODE,
              ));
            }
            // else if (Spinner_List.details[i].tYPECODE == "3") {
            //   print("Symtom Code}");
            //   SymptomList.add(Spinner_List.details[i].nAME.toString());
            //   DefectList.add(Spinner_List.details[i].nAME.toString());
            // }
            else if (Spinner_List.details[i].tYPECODE == "6") {
              print("Repair Code}");
              RpairCode_List.add(Spinner_List.details[i].nAME.toString());

              RpairCode_detail_List.add(Defect_Spinner_Model(
                tYPE: Spinner_List.details[i].tYPECODE,
                cODE: Spinner_List.details[i].cODE,
                nAME: Spinner_List.details[i].nAME,
                tYPECODE: Spinner_List.details[i].tYPECODE,
              ));


              RpairCode_detail_List.add(Defect_Spinner_Model(
                tYPE: Spinner_List.details[i].tYPECODE,
                cODE: Spinner_List.details[i].cODE,
                nAME: Spinner_List.details[i].nAME,
                tYPECODE: Spinner_List.details[i].tYPECODE,
              ));

            } else if (Spinner_List.details[i].tYPECODE == "7") {
              print("Repair Type}");
              Rpair_Type_List.add(Spinner_List.details[i].nAME.toString());
            }
          }
        });
        setState(() {
          showDialog<void>(
            context: context,
            barrierDismissible: false,
            // user must tap button!
            builder: (BuildContext context) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                elevation: 0,
                backgroundColor: Colors.transparent,
                child: Execution_widget(context),
              );
            },
          );

          loading = false;
        });
      }
    } else {
      print('No Data');
    }
  }

  Future get_Execution_tab_SpinnerData_symptomcode() async {
    setState(() {
      loading = true;
      print('get_Execution_tab_SpinnerData_symptomcode API Inside');
    });

    var body = {
      "FORMID": 9,
      "EmpID": User_name_shrd_prfnc,
      "EmpName": "ALL", //widget.group.toString(),
      "Status": 0,
      "Remarks": item_group_str,
    };
    print("Sended Bodu : " + body.toString());
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      var response_status_cde =
      jsonDecode(responce.body)[0]["status"].toString();
      // if (decode[0].toString() == '[]') {
      if (response_status_cde == "0") {
        //SecClassRoomPeoble.clear();
        setState(() {
          loading = false;
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'No Data Found..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              get_Execution_tab_SpinnerData();
              // Navigator.pop(context);
            },
          ).show();
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        setState(() {
          Spinner_List_sym =
              Spinner_Data_List.fromJson(jsonDecode(responce.body));
          for (int i = 0; i < Spinner_List_sym.details.length; i++) {
            print("Symtom Code}" + Spinner_List_sym.details[i].nAME.toString());
            SymptomList.add(Spinner_List_sym.details[i].nAME.toString());
            //DefectList.add(Spinner_List.details[i].nAME.toString());

          }
        });
        setState(() {
          get_Execution_tab_SpinnerData();
          //  loading = false;
        });
      }
    } else {
      print('No Data');
    }
  }

  Future get_product_model_spinnerData() async {
    setState(() {
      loading = true;
      print('get_product_model_spinnerData API Inside');
    });

    var body = {
      "FORMID": 4,
      "EmpID": User_name_shrd_prfnc,
      "EmpName": Selected_Product_Group_data.toString(),//widget.group.toString(),
      "Status": 0,
      "Remarks": "0"
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      var sts_code = jsonDecode(responce.body)[0]["status"].toString();
      // if (decode[0].toString() == '[]') {
      if (sts_code == '0') {
        //SecClassRoomPeoble.clear();
        setState(() {
          loading = false;
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Not Found..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
        });
        print('get_product_model_spinnerData Data Not Founded');
      } else {
        print('Yes Response');
        // setState(() {
        Product_Spinner_list =
            Product_Spinner_List.fromJson(jsonDecode(responce.body));
        for (int i = 0; i < Product_Spinner_list.details.length; i++) {
          print("Model Name${Product_Spinner_list.details[i].modelCode}");
          ProductModel_list.add(
              Product_Spinner_list.details[i].itemName.toString());
        }
        // });
        setState(() {
          loading = false;
        });
      }
    } else {
      print('No Data');
    }
  }

  Future check_vsitiUpdate_prdctifdummy(int id) async {
    setState(() {
      loading = true;
      print('check_vsitiUpdate_prdctifdummy API Inside');
    });

    var body = {
      "FORMID": 15,
      "EmpID": User_name_shrd_prfnc.toString(),
      "EmpName": widget.JobNum.toString(),
      "Status": 0,
      "Remarks": "0"
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    print("check_vsitiUpdate_prdctifdummy body data : "+body.toString());
    if (responce.statusCode == 200) {
      print("check_vsitiUpdate_prdctifdummy Response : "+responce.body);
      final decode = jsonDecode(responce.body);
      var sts_cde = jsonDecode(responce.body)[0]["status"].toString();
      // if (decode[0].toString() == '[]') {
      // if (sts_cde == '0') {
      if (int.parse(sts_cde) == 0) {
        // if (int.parse(sts_cde) != 0) {
        //SecClassRoomPeoble.clear();
        loading = true;

        setState(() {
          print("Clicked Estimation");

          print("Check Repairtypee : "+Repair_Type_DrpTxt_cntrlr.text.toString());
          print("Check Repair_DrpTxt_cntrlr : "+Repair_DrpTxt_cntrlr.text.toString());
          print("Check widget.group : "+widget.group.toString());
          print("Check widget.JobNum : "+widget.category.toString());

          if (Repair_Type_DrpTxt_cntrlr.text.toString()==""
              || Repair_Type_DrpTxt_cntrlr.text.toString()=="null"
              || Repair_Type_DrpTxt_cntrlr.text.toString()=="0") {
            // Fluttertoast.showToast(msg: "Please fill the Execution Data then try again.!!",
            Fluttertoast.showToast(msg: "Please fill Repair Type in Execution and try.!!",
                textColor: Colour_configs.white_clr,
                // fontSize: height/55,
                backgroundColor: Colour_configs.red_clr);
          } else if (item_group_str.toString()=="" ||
              item_group_str.toString()=="null") {
            Fluttertoast.showToast(msg: "Product Group didn't left Empty.!!",
                textColor: Colour_configs.white_clr,
                // fontSize: height/55,
                backgroundColor: Colour_configs.red_clr);
          } else if (item_category_str.toString()=="" ||
              item_category_str.toString()=="null") {
            Fluttertoast.showToast(msg: "Product Category didn't left Empty.!!",
                textColor: Colour_configs.white_clr,
                // fontSize: height/55,
                backgroundColor: Colour_configs.red_clr);
          } else {



            if (id==1) {
              Checkout_validation_check();
            } else {
              estimation_checkinjob_valid();
            }

          }

        });




        // get_VisitUpdate_status();
        // setState(() {});
        print('NoResponse');
      } else {
        print('Yes Response');
        loading = false;
        Fluttertoast.showToast(
            msg: "Please Update Correct Model Number.!!",
            backgroundColor: Colour_configs.red_clr);
        setState(() {});
        /* if (id!=1) {
          estimation_checkinjob_valid();
        } else {
          setState(() {});
          Fluttertoast.showToast(
              msg: "Please Update Correct Model Number.!!",
              backgroundColor: Colour_configs.red_clr);
        }*/
      }
    } else {
      print('No Data');
    }
  }

  Future get_VisitUpdate_status() async {
    setState(() {
      loading = true;
      print('get_VisitUpdate_status API Inside');
    });

    var body = {
      "FORMID": 11,
      "EmpID": User_name_shrd_prfnc.toString(),
      "EmpName": widget.JobNum.toString(),
      "Status": 0,
      "Remarks": "0"
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    print("body data : "+body.toString());
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      var sts_cde = jsonDecode(responce.body)[0]["status"].toString();
      // if (decode[0].toString() == '[]') {
      if (sts_cde == '0') {
        //SecClassRoomPeoble.clear();
        setState(() {
          loading = false;
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Not Found..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
        });
        print('get_VisitUpdate_ListData Data Not Founded');
        print('NoResponse');
      } else {
        get_VisitUpdate_ListData();
        print('Yes Response');
        // setState(() {

        PreiviousVisit_crnt_sts_drpdwn.clear();

        visit_update_sts_list = Visit_update_Status_List.fromJson(jsonDecode(responce.body));

        // Previous_visitUpdate_list =
        //     Previous_Visit_Update_List.fromJson(jsonDecode(responce.body));
        for (int i = 0; i < visit_update_sts_list.details.length; i++) {
          PreiviousVisit_crnt_sts_drpdwn.add(
              visit_update_sts_list.details[i].nAME.toString());
          print("status code : "+visit_update_sts_list.details[i].cODE.toString());

        }
        // });
        // setState(() {
        //   // get_Spinner_data();.
        //   showDialog<void>(
        //     context: context,
        //     barrierDismissible: false,
        //     // user must tap button!
        //     builder: (BuildContext context) {
        //       return Dialog(
        //         shape: RoundedRectangleBorder(
        //           borderRadius: BorderRadius.circular(50),
        //         ),
        //         elevation: 0,
        //         backgroundColor: Colors.transparent,
        //         child: Visit_Update_widget(context),
        //       );
        //     },
        //   );
        //   loading = false;
        // });
      }
    } else {
      print('No Data');
    }
  }

  Future get_VisitUpdate_ListData() async {
    setState(() {
      loading = true;
      print('get_VisitUpdate_ListData API Inside');
    });

    var body = {
      "FORMID": 3,
      "EmpID": "0",//User_name_shrd_prfnc,
      "EmpName": /*widget.DocEntry.toString(),*/widget.JobNum.toString(),
      "Status": 0,
      "Remarks": "0"
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    print("body data : "+body.toString());
    if (responce.statusCode == 200) {
      Previous_visitUpdate_list.details.clear();
      print("get_VisitUpdate_ListData : "+responce.body.toString());
      final decode = jsonDecode(responce.body);
      var sts_cde = jsonDecode(responce.body)[0]["status"].toString();
      // if (decode[0].toString() == '[]') {
      if (sts_cde.toString().trim() == '0') {
        //SecClassRoomPeoble.clear();
        setState(() {
          // loading = false;
          // Previous_visitUpdate_list =
          //     Previous_Visit_Update_List.fromJson(jsonDecode(responce.body));
          print("Previous_visitUpdate_list size check : "+Previous_visitUpdate_list.details.length.toString());
          setState(() {
            // get_Spinner_data();.
            showDialog<void>(
              context: context,
              barrierDismissible: false,
              // user must tap button!
              builder: (BuildContext context) {
                return Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  child: Visit_Update_widget(context),
                );
              },
            );
            loading = false;
          });
          /*AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Not Found..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();*/
        });
        print('get_VisitUpdate_ListData Data Not Founded');
        print('NoResponse');
      } else {
        print('Yes Response');
        // setState(() {
        Previous_visitUpdate_list =
            Previous_Visit_Update_List.fromJson(jsonDecode(responce.body));
        print("Previous_visitUpdate_list size check 1 : "+Previous_visitUpdate_list.details.length.toString());
        // for (int i = 0; i < Previous_visitUpdate_list.details.length; i++) {
        //   print("check Date time : " +
        //       Previous_visitUpdate_list.details[i].docDate.toString());
        //   PreiviousVisit_crnt_sts_drpdwn.add(
        //       Previous_visitUpdate_list.details[i].currentStatus.toString());
        // }
        // });

        setState(() {
          // get_Spinner_data();.
          showDialog<void>(
            context: context,
            barrierDismissible: false,
            // user must tap button!
            builder: (BuildContext context) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                elevation: 0,
                backgroundColor: Colors.transparent,
                child: Visit_Update_widget(context),
              );
            },
          );
          loading = false;
        });



      }
    } else {
      print('No Data');
    }
  }

  Future CheckIfValidVisitUpdatePosting() async {
    setState(() {
      loading = true;
      print('CheckIfValidVisitUpdatePosting API Inside');
    });

    var body = {
      "FORMID": 25,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": "0",
      "Status": 0,
      "Remarks": widget.DocEntry.toString()
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print("CheckIfValidVisitUpdatePosting API body : "+body.toString());
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      if (decode[0].toString() == '[]') {
        //SecClassRoomPeoble.clear();
        // Insert_visitUpdate_Posting


        // if estimation data is there X true to Allow
        // if estimation not data is there X1 true to Allow
        setState(() {
          loading = false;
        });
        if (vst_updt_sts_Code.toString()=="X1") {
          Insert_visitUpdate_Posting();
        } else if (vst_updt_sts_Code.toString()=="X") {
          Fluttertoast.showToast(msg: "No Data in Estimation.!!!",
              backgroundColor: Colors.red);
        }

        setState(() {
          // loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');

        if (vst_updt_sts_Code.toString()=="X1") {
          Insert_visitUpdate_Posting();
        } else if (vst_updt_sts_Code.toString()=="X") {
          Fluttertoast.showToast(msg: "No Data in Estimation.!!!",
              backgroundColor: Colors.red);
        } else {
          Insert_visitUpdate_Posting();
        }

        setState(() {});
        loading = false;

      }
    } else {
      print('No Data');
    }
  }

  Future get_Groups_data() async {

    try {

      setState(() {
        loading = true;
        print('get_Groups_data API Inside');
        print('Model Code : ' + Selected_Product_Model_data!);
      });
      var body = {
        "FORMID": 10,
        "EmpId": User_name_shrd_prfnc,
        "EmpName": "",
        "Status": 0,
        "Remarks": ""
      };
      var Header = {"Content-Type": "application/json"};
      var responce = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
          body: json.encode(body),
          headers: Header);
      print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
      if (responce.statusCode == 200) {
        print(responce.body);
        final decode = jsonDecode(responce.body);
        if (decode[0].toString() == '[]') {
          //SecClassRoomPeoble.clear();
          setState(() {
            loading = false;
          });
          print('NoResponse');
        } else {
          print('Yes Response');

          product_Dtl_group_drpden_list = Product_Group_DrpDwn_List.fromJson( jsonDecode(responce.body));

          // jsonDecode(responce.body)[0]["Group"]


          setState(() {
            loading = false;
            print("brnad ressspokk : " + prdt_slct_Brand);
          });
        }
      } else {
        print('No Data');
      }

    } catch (e) {
      print("get_Groups_data API Exception Throw on : "+e.toString());
      Fluttertoast.showToast(msg: "Something went Wrong.!!!",
          textColor: Colour_configs.white_clr,
          fontSize: 16,
          backgroundColor: Colour_configs.red_clr);
    }
  }

  // estimation_checkinjob_valid
  Future estimation_checkinjob_valid() async {
    setState(() {
      loading = true;
      print('estimation_checkinjob_valid API Inside');
    });

    var body = {
      "FORMID": 16,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": widget.DocEntry,
      "Status": 0,
      "Remarks": ""
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print("estimation_checkinjob_valid API body : "+body.toString());
    print("estimation_checkinjob_valid API response : "+responce.body.toString());
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      // if (decode[0].toString() == '[]') {
      if (jsonDecode(responce.body)[0]["U_AllowEst"].toString().toLowerCase()=="y") {
        //SecClassRoomPeoble.clear();

        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (builder) =>
                    Estimation_Tab(
                      Category: item_category_str,
                      Group: item_group_str,
                      Selected_Repair_Type:
                      Repair_Type_DrpTxt_cntrlr.text.toString(),
                      jobNo: widget.JobNum.toString(),
                      DocEntry: widget.DocEntry.toString(),
                      ItemCode: item_code_str,)));
        loading=false;
        setState(() {
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        loading=false;
        Fluttertoast.showToast(msg: "This Job Not allowed in Estimation.!!",
            backgroundColor: Colour_configs.red_clr);

        /*Navigator.push(
            context,
            MaterialPageRoute(
                builder: (builder) =>
                    Estimation_Tab(
                      Category: item_category_str,
                      Group: item_group_str,
                      Selected_Repair_Type:
                      Repair_Type_DrpTxt_cntrlr.text.toString(),
                      jobNo: widget.JobNum.toString(),
                      DocEntry: widget.DocEntry.toString(),
                      ItemCode: item_code_str,)));*/
        setState(() {
          loading = false;
        });
      }
    } else {
      print('No Data');
    }
  }

  Future get_product_details_data() async {
    setState(() {
      loading = true;
      print('get_product_details_data API Inside');
      print('Model Code : ' + Selected_Product_Model_data!);
    });

    var body = {
      "FORMID": 7,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": "0",
      "Status": 0,
      "Remarks": Selected_Product_Model_data.toString()
    };
    print("get_product_details_data Sending Body : "+json.encode(body));
    var Header = {"Content-Type": "application/json"};
    var response = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header).timeout(Duration(minutes: 2));
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (response.statusCode == 200) {
      print(response.body);
      final decode = jsonDecode(response.body);
      // if (decode[0].toString() == '[]') {
      if (jsonDecode(response.body)[0]["status"].toString() == '0') {
        //SecClassRoomPeoble.clear();
        Fluttertoast.showToast(msg: "No Data Found.!!",
            backgroundColor: Colors.red.shade800);
        setState(() {
          loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        setState(() {
          loading = false;
          prdt_slct_Brand = decode[0]["Brnad"];
          prdt_slct_Category = decode[0]["Category"];
          prdt_slct_Group = decode[0]["Group"];
          prdt_slct_Family = decode[0]["Familly"];
          prdt_slct_SUB_Category = decode[0]["Sub Category"];
          prdt_slct_SUB_Group = decode[0]["Sub Group"];
          prdt_slct_ItemType = decode[0]["ItemType"];
          prdt_slct_ItemCode = decode[0]["ItemCode"];


          Product_submit_BTN = false;
          Product_cancel_BTN = false;

          setState(() {});

          print("brnad ressspokk : " + prdt_slct_Brand);
        });
      }
    } else {
      print('No Data');
    }
  }

  // Estimation Screen APIS
  Future get_service_amt(int validation) async {
    setState(() {
      loading = true;
      print('get Service Amt response API Inside');
    });

    var body;

    if (validation==0) {
      body = {
        "FORMID": 8,
        // "EmpID": widget.category.toString(),
        "EmpID": prdt_slct_Category.toString(),
        // "EmpName": widget.group.toString(),
        "EmpName": prdt_slct_Group.toString(),
        "Status": 0,
        // "Remarks": Repair_Type_DrpTxt_cntrlr.text.toString()
        "Remarks": widget.DocEntry.toString()
      };
    } else {
      body = {
        "FORMID": 8,
        "EmpID": widget.category.toString(),
        "EmpName": widget.group.toString(),
        "Status": 0,
        // "Remarks": Repair_Type_DrpTxt_cntrlr.text.toString()
        "Remarks": widget.DocEntry.toString()
      };
    }


    var Header = {"Content-Type": "application/json"};

    print("Service Amt send Body : "+body.toString());

    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {

      // vsble_cntlr_detail_tab = true;
      // vsble_cntlr_default_Details = false;

      print("get Service Amt response : "+responce.body);
      final decode = jsonDecode(responce.body);
      if (decode[0].toString() == '[]') {
        //SecClassRoomPeoble.clear();
        setState(() {
          // loading = false;
          validate = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        // get_str_Service_Amount = decode[0]["SERVICE CHARGE"].toString();
        if (decode[0]["SERVICE CHARGE"].toString() == "" ||
            decode[0]["SERVICE CHARGE"].toString().toLowerCase()=="null") {
          get_str_Service_Amount = "0";
        } else {
          get_str_Service_Amount = decode[0]["SERVICE CHARGE"].toString();
        }

        loading = false;

        if (validation==0) {
          Insert_Product_Posting();
        } else if (validation==2){
          update_serialNum_Prdctdetail().then((value) => Insert_Execution_Posting());
        } else {
          Insert_Execution_Posting();
        }

        setState(() {});
      }
    } else {
      print('No Data');
    }
  }

  Future get_Spinner_data() async {
    setState(() {
      loading = true;
      print('get_Spinner_data API Inside');
    });

    var body = {
      "FORMID": 5,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": "0",
      "Status": 0,
      "Remarks": ""
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print("get_Spinner_data API body : "+body.toString());
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      if (decode[0].toString() == '[]') {
        //SecClassRoomPeoble.clear();
        setState(() {
          // loading = false;
          validate = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        setState(() {
          itm_cde_Spinner_List =
              Estimation_itm_cde_spnr_List.fromJson(jsonDecode(responce.body));
          for (int i = 0; i < itm_cde_Spinner_List.details.length; i++) {
            // print("check Date time : " +
            //     Previous_visitUpdate_list.details[1].docDate.toString());
            // Previous_visitUpdate_list.details
            // PreiviousVisit_crnt_sts_drpdwn.add(
            //     Previous_visitUpdate_list.details[i].currentStatus.toString());
          }
        });
        setState(() {
          loading = false;
          validate = false;
        });
      }
    } else {
      print('No Data');
    }
  }

  Future get_slctd_itm_data() async {
    setState(() {
      loading = true;
      print('get_slctd_itm_data API Inside');
      print('send remarks : ' + Selected_ItemCode.toString());
    });

    var body = {
      "FORMID": 6,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": "0",
      "Status": 0,
      "Remarks": Selected_ItemCode.toString()
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      if (decode[0].toString() == '[]') {
        //SecClassRoomPeoble.clear();
        setState(() {
          loading = false;
          validate = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');

        var decode = jsonDecode(responce.body);

        ItemDesc = decode[0]["ITEM NAME"];
        ListedPrize = decode[0]["LISTED PRICE"].toString();
        print("Itemname check : ${ItemDesc.toString()}");
        print("ListedPrize check : ${ListedPrize.toString()}");
        setState(() {});

        // for (int i=0;i<=0;i++){
        //   tableModel.add(tableadd_model(ItemDesc, ListedPrize));
        // }

        // table_list = Estimation_tble_List.fromJson(jsonDecode(responce.body));
        //
        // for (int i = 0; i < table_list.details.length; i++) {
        //   // print("check Date time : " +
        //   //     Previous_visitUpdate_list.details[1].docDate.toString());
        //   // Previous_visitUpdate_list.details
        //   // PreiviousVisit_crnt_sts_drpdwn.add(
        //   //     Previous_visitUpdate_list.details[i].currentStatus.toString());
        // }

        setState(() {
          loading = false;
          validate = false;
        });
      }
    } else {
      print('No Data');
    }
  }

  // update_serialNum_Prdctdetail
  Future update_serialNum_Prdctdetail() async {
    setState(() {
      loading = true;
      print('update_serialNum_Prdctdetail API Inside');
    });

    var body = {
      "FORMID": 21,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": widget.DocEntry,
      "Status": 0,
      "Remarks": serial_txt_cntrlr.text.toString()
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print("update_serialNum_Prdctdetail API body : "+body.toString());
    print("update_serialNum_Prdctdetail API body : "+responce.body.toString());
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      final decode = jsonDecode(responce.body);
      String sts_name = jsonDecode(responce.body)[0]["STATUS"].toString();
      if (jsonDecode(responce.body)[0]["STATUSID"].toString() == '1') {
        //SecClassRoomPeoble.clear();
        AwesomeDialog(
          context: context,
          dialogType: DialogType.success,
          animType: AnimType.rightSlide,
          title: 'Process Completed',
          dismissOnTouchOutside: false,
          // desc: 'Data Posted Successfully...',
          desc: ''+sts_name,
          // btnCancelOnPress: () {},
          btnOkOnPress: () {
            // serial_txt_cntrlr.text = "";
            Navigator.pop(context);
            setState(() {});
          },
        ).show();
        loading = false;
        setState(() {});
        print('NoResponse');
      } else {
        print('Yes Response');
        Fluttertoast.showToast(msg: "Data Not Posted.!!",backgroundColor: Colour_configs.red_clr);

        loading = false;
        setState(() {});
      }
    } else {
      print('No Data');
    }
  }


  /*Future get_service_amt() async {
    setState(() {
      loading = true;
      print('get_service_dscnt_amt API Inside');
    });

    var body = {
      "FORMID": 8,
      "EmpID": widget.Category.toString(),
      "EmpName": widget.Group.toString(),
      "Status": 0,
      // "Remarks": widget.Selected_Repair_Type.toString()
      "Remarks": widget.DocEntry.toString()
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    print("get_service_dscnt_amt API BODY : "+body.toString());
    if (responce.statusCode == 200) {
      print("get_service_dscnt_amt API RESPONSE : "+responce.body);
      final decode = jsonDecode(responce.body);
      if (decode[0].toString() == '[]') {
        //SecClassRoomPeoble.clear();
        setState(() {
          // loading = false;
          validate = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        if (decode[0]["SERVICE CHARGE"].toString()=="null" ||
            decode[0]["SERVICE CHARGE"].toString()=="") {
          get_str_Service_Amount = "0.0";
        } else {
          get_str_Service_Amount = decode[0]["SERVICE CHARGE"].toString();
        }
        // get_str_Service_Amount = decode[0]["SERVICE CHARGE"].toString();
        print("Service Charge Amount : " + get_str_Service_Amount.toString());
        // get_int_Service_Amount = int.parse(get_str_Service_Amount);
        get_double_Service_Amount = double.parse(get_str_Service_Amount);
        // get_prvs_table_data();
        get_discount_amt();
        setState(() {
          loading = false;
        });
      }
    } else {
      print('No Data');
    }
  }*/

  // Insert Product
  Future Insert_Product_Posting() async {
    setState(() {
      loading = true;
      print('Insert_Product_Posting API Inside');
    });

    int number = int.parse(widget.DocEntry.toString());
    print("Check Number : " + number.toString());

    var body = {
      "DOCNO": int.parse(widget.DocEntry.toString()),
      "EmpNo": User_name_shrd_prfnc,
      "JobNO": "",
      "JobDate": "",
      "Model": Selected_Product_Model_data.toString(),
      "ItemCode": prdt_slct_ItemCode.toString(),
      "Brand": prdt_slct_Brand.toString(),
      "Family": prdt_slct_Family.toString(),
      "Category": prdt_slct_Category.toString(),
      "SubCategory": prdt_slct_SUB_Category.toString(),
      "Groups": prdt_slct_Group.toString(),
      "SubGroups": prdt_slct_SUB_Group.toString(),
      "ItemType": prdt_slct_ItemType.toString(),
      "UserIDStr": serial_txt_cntrlr.text.toString(), // Serial Number Passing
      "Name": "",
      "IMEI_No": "",
      "Extra1": Technical_issue_cntrlr.text.toString(),
      "Extra2": ""+get_str_Service_Amount,
      "FORMID": 0,
    };

    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'Post_ProductInsert'),
        body: json.encode(body),
        headers: Header);
    print("Poted Data" + body.toString());
    print(Uri.parse(App_Constants.IPAddress + 'Post_ProductInsert'));
    // print("Sended Data : " + body.toString());
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      var sts_cde = jsonDecode(responce.body)[0]["STATUSID"].toString();
      var sts_name = jsonDecode(responce.body)[0]["STATUS"].toString();
      print("Check Status sts_cde - "+sts_cde);
      print("Check Status sts_name - "+sts_name);
      // if (decode[0].toString() == '[]') {
      if (sts_cde == '0') {
        //SecClassRoomPeoble.clear();
        setState(() {
          loading = false;
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Posted Failure..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
        });
        print('NoResponse');
      } else {
        print('Yes Response');

        var decode = jsonDecode(responce.body);
        print("reponse get Successfully" + decode.toString());
        if (jsonDecode(responce.body)[0]["STATUSID"] == "1") {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.success,
            animType: AnimType.rightSlide,
            title: 'Process Completed',
            dismissOnTouchOutside: false,
            // desc: 'Data Posted Successfully...',
            desc: ''+sts_name,
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.push(
              // context, MaterialPageRoute(builder: (builder) => Tickets()));
              // Navigator.pop(context);
              item_code_str = prdt_slct_ItemCode.toString();
              item_model_str = Selected_Product_Model_data.toString();
              item_category_str = prdt_slct_Category;
              item_group_str = prdt_slct_Group;
              // item_compliant_str = widget.Compliant.toString();
              // item_remarks_str = widget.Technician_Remarks.toString();
              String remarks = "";
              remarks = Technical_issue_cntrlr.text.toString();
              // df_pdt_tchnician_rmrk.text = Technical_issue_cntrlr.text.toString();
              df_pdt_tchnician_rmrk.text = remarks.toString();
              isproductupdate = true;

              vsble_cntlr_default_Details = true;
              vsble_cntlr_detail_tab = false;
              Product_submit_BTN = false;
              Product_cancel_BTN = false;

              // visitupdate_btn = false;


              Update_SAP();
              // df_pdt_tchnician_rmrk
              setState(() {});
            },
          ).show();
        } else {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Posted Failure..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
        }
        loading = false;
        setState(() {});
      }
    } else {
      loading = false;
      print('No Data');
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Error',
        dismissOnTouchOutside: false,
        desc: 'Something went wrong.!!!',
        btnOkOnPress: () {},
      ).show();
      setState(() {});
    }
  }


  Future Check_if_executionInsertion_validation() async {
    setState(() {
      loading = true;
      print('Check_if_executionInsertion_validation API Inside');
    });

    var body = {
      "FORMID": 24,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": widget.DocEntry,
      "Status": 0,
      "Remarks": ""
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print("Check_if_executionInsertion_validation API body : "+body.toString());
    print("Check_if_executionInsertion_validation API body : "+responce.body.toString());
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      final decode = jsonDecode(responce.body);
      String sts_name = jsonDecode(responce.body)[0]["STATUS"].toString();
      // Insert_Execution_Posting
      if (jsonDecode(responce.body)[0]["Qty"].toString() == '0' ||
          jsonDecode(responce.body)[0]["Qty"].toString()=="" ||
          jsonDecode(responce.body)[0]["Qty"].toString().toLowerCase()=="null") {
        //SecClassRoomPeoble.clear();
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.rightSlide,
          title: 'Error',
          dismissOnTouchOutside: false,
          // desc: 'Data Posted Successfully...',
          desc: 'Selected Repair Code Not Allowed.!!',
          // btnCancelOnPress: () {},
          btnOkOnPress: () {
            // serial_txt_cntrlr.text = "";
            Navigator.pop(context);
            setState(() {});
          },
        ).show();
        loading = false;
        setState(() {});
        print('NoResponse');
      } else {
        print('Yes Response');
        // Fluttertoast.showToast(msg: "Data Not Posted.!!",backgroundColor: Colour_configs.red_clr);
        // Insert_Execution_Posting();
        get_service_amt(1);
        loading = false;
        setState(() {});
      }
    } else {
      print('No Data');
    }
  }

  // Insert Execution
  Future Insert_Execution_Posting() async {
    setState(() {
      loading = true;
      print('Insert_Execution_Posting API Inside');
    });

    var body = {
      "DOCNO": int.parse(widget.DocEntry.toString()),
      "EmpNo": User_name_shrd_prfnc,
      "JobNO": "0",
      "JobDate": 0,
      "SymptomCode": Select_Symptom_Code.toString(),
      "SymptomName": Symptom_DrpTxt_cntrlr.text.toString(),
      "DefectCode": Select_Defect_Code.toString(),
      "DefectName": Defect_DrpTxt_cntrlr.text.toString(),
      "RepairCode": Select_Repair_Code.toString(),
      "RepairName": Repair_DrpTxt_cntrlr.text
          .toString(), //Repair_Type_DrpTxt_cntrlr.text.toString(),
      "UserIDStr": "0",
      "Name": "0",
      "IMEI": "0",
      "Extra1": Repair_Type_DrpTxt_cntrlr.text.toString(),
      "Extra2": get_str_Service_Amount,
      "FORMID": 1
    };

    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'Post_ExecutionInsert'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'Post_ExecutionInsert'));
    print("Sended Datas : " + body.toString());
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      var sts_cde = jsonDecode(responce.body)[0]["status"].toString();
      // if (decode[0].toString() == '[]') {
      if (sts_cde == '0') {
        //SecClassRoomPeoble.clear();
        setState(() {
          loading = false;
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Posted Failure..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
        });
        print('NoResponse');
      } else {
        print('Yes Response');

        var decode = jsonDecode(responce.body);
        print("reponse get Successfully" + decode.toString());

        var status_message = jsonDecode(responce.body)[0]["STATUS"].toString();

        if (jsonDecode(responce.body)[0]["STATUSID"] == "1") {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.success,
            animType: AnimType.rightSlide,
            title: 'Process Completed',
            dismissOnTouchOutside: false,
            // desc: 'Data Posted Successfully...',
            desc: ''+status_message,
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
              Update_SAP();
              /*Select_Symptom_Code = "";
              Symptom_DrpTxt_cntrlr.text = "";
              Select_Defect_Code = "";
              Defect_DrpTxt_cntrlr.text = "";
              Select_Repair_Code = "";
              Repair_DrpTxt_cntrlr.text = "";
              Repair_Type_DrpTxt_cntrlr.text = "";*/
            },
          ).show();
        } else {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Posted Failure..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
        }
        loading = false;
        setState(() {});
      }
    } else {
      loading = false;
      print('No Data');
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Error',
        dismissOnTouchOutside: false,
        desc: 'Something went wrong.!!!',
        btnOkOnPress: () {},
      ).show();
      setState(() {});
    }
  }

  // Insert VisitUpdate
  Future Insert_visitUpdate_Posting() async {
    setState(() {
      loading = true;
      print('Insert_visitUpdate_Posting API Inside');
    });

    var jobnumber = widget.JobNum.toString();
    print("Job Number Check : "+jobnumber);

    var body = {
      "DOCNO": int.parse(widget.DocEntry.toString()),
      "EmpNo": User_name_shrd_prfnc,
      "JobNO": jobnumber,//widget.JobNum.toString(),
      "JobDate": "",
      "StatusCode": vst_updt_sts_Code.toString(),
      "StatusName": vst_updt_crnt_sts_DrpTxt_cntrlr.text.toString(),
      "Remarks": vst_updt_remarks_cntrlr.text.toString(),
      "Latitude": Current_latitude.toString(),
      "Longitude": Current_longitude.toString(),
      "TechCode": User_name_shrd_prfnc.toString(),
      "TechName": User_name_str.toString(),
      "UserIDStr": "",
      "Name": "",
      "IMEI_No": "",
      "Extra1": jobnumber.toString(),
      "Extra2": "",
      "FORMID": 0,
      "LineID": 0
    };
    print("Insert_visitUpdate_Posting API body Datas : " + body.toString());
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'Post_VisitUpdate_Insert'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'Post_VisitUpdate_Insert'));
    // print("Insert_visitUpdate_Posting API body Datas : " + body.toString());
    if (responce.statusCode == 200) {
      print("Insert_visitUpdate_Posting API Response : "+responce.body);
      final decode = jsonDecode(responce.body);
      var sts_cde = jsonDecode(responce.body)[0]["status"].toString();
      // if (decode[0].toString() == '[]') {
      if (sts_cde == '0') {
        //SecClassRoomPeoble.clear();
        setState(() {
          loading = false;
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Posted Failure..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
        });
        print('NoResponse');
      } else {
        print('Yes Response');

        var decode = jsonDecode(responce.body);
        print("reponse get Successfully" + decode.toString());

        var status_message = jsonDecode(responce.body)[0]["STATUS"].toString();

        if (jsonDecode(responce.body)[0]["STATUSID"] == "1") {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.success,
            animType: AnimType.rightSlide,
            title: 'Process Completed',
            dismissOnTouchOutside: false,
            // desc: 'Data Posted Successfully...',
            desc: ''+status_message,
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
              vst_updt_remarks_cntrlr.text = "";
              vst_updt_sts_Code = "";
              vst_updt_crnt_sts_DrpTxt_cntrlr.text = "";
              vst_updt_remarks_cntrlr.text = "";
              Visit_update_submit_BTN=false;
              Visit_update_submit_BTN_absoring=true;
              Update_SAP();
            },
          ).show();
        } else {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Posted Failure..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
        }

        loading = false;
        setState(() {});
      }
    } else {
      loading = false;
      print('No Data');
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Error',
        dismissOnTouchOutside: false,
        desc: 'Something went wrong.!!!',
        btnOkOnPress: () {},
      ).show();
      setState(() {});
    }
  }

  Future Update_SAP() async {
    setState(() {
      loading = true;
      print('Update_SAP API Inside');
    });

    var body = {
      "FORMID": 0,   //int.parse(widget.DocEntry.toString()),
      "DOCENTRY": int.parse(widget.DocEntry.toString()),
      "LineID": 0,
      "UserID": "",
      "Emp_Name": "",
      "IMEI_No": "",
      "Extra1": "",
      "Extra2": "",
      "Extra3": "",
      "Extra4":""
    };
    print("Update_SAP API body Datas : " + body.toString());
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
        Uri.parse(App_Constants.IPAddress + 'afterinser_Update_SAP'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'afterinser_Update_SAP'));
    print("Update_SAP API body Datas : " + body.toString());
    if (responce.statusCode == 200) {
      print("Update_SAP API Response : "+responce.body);
      final decode = jsonDecode(responce.body);
      var sts_cde = jsonDecode(responce.body)[0]["status"].toString();
      // if (decode[0].toString() == '[]') {
      if (sts_cde == '0') {
        //SecClassRoomPeoble.clear();
        setState(() {
          loading = false;
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Posted Failure..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
        });
        print('NoResponse');
      } else {
        print('Yes Response');

        var decode = jsonDecode(responce.body);
        print("reponse get Successfully" + decode.toString());
        var Status_message = jsonDecode(responce.body)[0]["STATUS"].toString();
        if (jsonDecode(responce.body)[0]["STATUSID"] == "1") {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.success,
            animType: AnimType.rightSlide,
            title: 'Process Completed',
            dismissOnTouchOutside: false,
            desc: ''+Status_message,
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              print("isproductupdate check bool : "+isproductupdate.toString());
              if (isproductupdate==true) {
                isproductupdate=false;
                print("isproductupdate true");
              } else if (isrepairend==true) {
                isrepairend = false;
                print("isrepairend true");
                // check_ifRepairEnd_valid Check_job_status
                check_ifRepairEnd_valid().then((value) => Check_job_status());
              } else {
                // Navigator.pop(context);
                vst_updt_remarks_cntrlr.text = "";
                vst_updt_sts_Code = "";
                vst_updt_remarks_cntrlr.text = "";
              }
            },
          ).show();
        } else {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Posted Failure..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
        }

        loading = false;
        setState(() {});
      }
    } else {
      loading = false;
      print('No Data');
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Error',
        dismissOnTouchOutside: false,
        desc: 'Something went wrong.!!!',
        btnOkOnPress: () {},
      ).show();
      setState(() {});
    }
  }


  // Get If Already Execution File are there
  Future Get_Execution_Data() async {
    setState(() {
      loading = true;
      print('Get_Execution_Data API Inside');
    });

    var body = {
      "DOCNO": int.parse(widget.DocEntry.toString()),
      "EmpNo": User_name_shrd_prfnc,
      "JobNO": "0",
      "JobDate": 0,
      "SymptomCode": Select_Symptom_Code.toString(),
      "SymptomName": Symptom_DrpTxt_cntrlr.text.toString(),
      "DefectCode": Select_Defect_Code.toString(),
      "DefectName": Defect_DrpTxt_cntrlr.text.toString(),
      "RepairCode": Select_Repair_Code.toString(),
      "RepairName": Repair_DrpTxt_cntrlr.text
          .toString(), //Repair_Type_DrpTxt_cntrlr.text.toString(),
      "UserIDStr": "0",
      "Name": "0",
      "IMEI": "0",
      "Extra1": "0",
      "Extra2": "0",
      "FORMID": 2
    };

    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'Post_ExecutionInsert'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'Post_ExecutionInsert'));
    print("Sended Datas : " + body.toString());
    print("Get_Execution_Data response : " + responce.body.toString());
    if (responce.statusCode == 200) {
      print(responce.body);
      // final decode = jsonDecode(responce.body);
      // var sts_cde = jsonDecode(responce.body)[0]["status"].toString();

      // [
      //   {
      //     "U_SymCde1": null,
      //     "U_SymCde": null,
      //     "U_DefCde1": null,
      //     "U_DefCde": null,
      //     "U_ReCde1": null,
      //     "U_ReCde": null,
      //     "U_RepTpe": null
      //   }
      // ]

      // var sts_cde = jsonDecode(responce.body)[0]["U_SymCde"].toString();
      // var sts_cde = jsonDecode(responce.body)[0]["U_DefCde"].toString();
      // var sts_cde = jsonDecode(responce.body)[0]["U_ReCde"].toString();
      // var sts_cde = jsonDecode(responce.body)[0]["U_RepTpe"].toString();
      print ("Check U_SymCde : "+jsonDecode(responce.body)[0]["U_SymCde"].toString());
      print ("Check U_DefCde : "+jsonDecode(responce.body)[0]["U_DefCde"].toString());
      print ("Check U_ReCde : "+jsonDecode(responce.body)[0]["U_ReCde"].toString());
      print ("Check U_RepTpe : "+jsonDecode(responce.body)[0]["U_RepTpe"].toString());

      if (jsonDecode(responce.body)[0]["U_SymCde"].toString()=="null" ||
          jsonDecode(responce.body)[0]["U_SymCde"].toString()==""){
        Symptom_DrpTxt_isenable = true;

      }else {
        Symptom_DrpTxt_isenable = false;
        Symptom_DrpTxt_cntrlr.text =jsonDecode(responce.body)[0]["U_SymCde"].toString();
      }

      if (jsonDecode(responce.body)[0]["U_DefCde"].toString()=="null" ||
          jsonDecode(responce.body)[0]["U_DefCde"].toString()=="") {
        Defect_DrpTxt_isenable = true;
      } else {
        Defect_DrpTxt_isenable = false;
        Defect_DrpTxt_cntrlr.text =jsonDecode(responce.body)[0]["U_DefCde"].toString();
      }

      if (jsonDecode(responce.body)[0]["U_ReCde"].toString()=="null" ||
          jsonDecode(responce.body)[0]["U_ReCde"].toString()=="") {
        Repair_DrpTxt_isenable = true;
      } else {
        Repair_DrpTxt_isenable = false;
        // Defect_DrpTxt_cntrlr.text = jsonDecode(responce.body)[0]["U_ReCde"].toString();
        Repair_DrpTxt_cntrlr.text = jsonDecode(responce.body)[0]["U_ReCde"].toString();;
      }
      if (jsonDecode(responce.body)[0]["U_RepTpe"].toString()=="null" ||
          jsonDecode(responce.body)[0]["U_RepTpe"].toString()=="" /*||
          jsonDecode(responce.body)[0]["U_RepTpe"].toString()=="0"*/) {
        Repair_Type_DrpTxt_isenable = true;
      } else {
        Repair_Type_DrpTxt_isenable = false;
        Repair_Type_DrpTxt_cntrlr.text =jsonDecode(responce.body)[0]["U_RepTpe"].toString();
      }

      if (jsonDecode(responce.body)[0]["U_SNo"].toString()=="null" ||
          jsonDecode(responce.body)[0]["U_SNo"].toString()=="") {
        serial_txt_cntrlr.text = "";
      } else {
        // Repair_Type_DrpTxt_isenable = false;
        serial_txt_cntrlr.text =jsonDecode(responce.body)[0]["U_SNo"].toString();
      }


      if (execution_api_validation==true) {
        get_Execution_tab_SpinnerData_symptomcode();
      } else {
        loading=false;
      }
      setState(() {});

    } else {
      loading = false;
      print('No Data');
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Error',
        dismissOnTouchOutside: false,
        desc: 'Something went wrong.!!!',
        btnOkOnPress: () {},
      ).show();
      setState(() {});
    }
  }


  // _getFromGallery() async {
  //   PickedFile? pickedFile = await ImagePicker().getImage(
  //     source: ImageSource.gallery,
  //     // maxWidth: 1800,
  //     // maxHeight: 1800,
  //   );
  //   if (pickedFile != null) {
  //     // File imageFile = File(pickedFile.path);
  //     imagefile = File(pickedFile.path);
  //     if (imagefile!.path.isEmpty || imagefile!.path.toString()==null) {
  //       image_isselected=true;
  //       setState(() {});
  //     }
  //   }
  // }
  //
  // _getFromCamera() async {
  //   PickedFile? pickedFile = await ImagePicker().getImage(
  //     source: ImageSource.camera,
  //     // maxWidth: 1800,
  //     // maxHeight: 1800,
  //   );
  //   if (pickedFile != null) {
  //     // File imageFile = File(pickedFile.path);
  //     imagefile = File(pickedFile.path);
  //     if (imagefile!.path.isEmpty || imagefile!.path.toString()==null) {
  //       image_isselected=true;
  //       setState(() {});
  //     }
  //   }
  // }

  Future<bool> _requestPermission () async {
    bool _requestPermission_status = false;
    if (await request_camera_permission()) {
      if (await request_photo_permission()) {
        if (await request_storage_permission()) {
          _requestPermission_status=true;
        }else {
          AwesomeDialog(context: context,
            width: 200,
            title: "Warning.!!",
            desc: "if use this app, must need a Gallery access Permission.!!!",
            btnOkColor: Colors.green,
            animType: AnimType.bottomSlide,
            btnOkOnPress: () async {
              var status = await Permission.camera.status;
              if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
                exit(0);
              }},
          ).show();
        }
      }else {
        AwesomeDialog(context: context,
          width: 200,
          title: "Warning.!!",
          desc: "if use this app, must need a Gallery access Permission.!!!",
          btnOkColor: Colors.green,
          animType: AnimType.bottomSlide,
          btnOkOnPress: () async {
            var status = await Permission.camera.status;
            if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
              exit(0);
            }},
        ).show();
      }
    } else {
      AwesomeDialog(context: context,
        width: 200,
        title: "Warning.!!",
        desc: "if use this app, must need a Gallery access Permission.!!!",
        btnOkColor: Colors.green,
        animType: AnimType.bottomSlide,
        btnOkOnPress: () async {
          var status = await Permission.camera.status;
          if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
            exit(0);
          }},
      ).show();
    }

    return _requestPermission_status;


    // var status = await Permission.camera.status;
    // if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
    //   // We didn't ask for permission yet or the permission has been denied before but not permanently.
    //   // print("Permission is denined.");
    //   AwesomeDialog(context: context,
    //   width: 200,
    //   title: "Warning.!!",
    //   desc: "if use this app, must need a Gallery access Permission.!!!",
    //   btnOkColor: Colors.green,
    //   animType: AnimType.bottomSlide,
    //   btnOkOnPress: () async {
    //     var status = await Permission.camera.status;
    //     if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
    //       exit(0);
    //   }},
    //   ).show();
    // }else if(status.isGranted) {
    //   //permission is already granted.
    //   print("Permission is already granted.");
    // }

    // var external_permission_status = await Permission.manageExternalStorage.status;
    // if (external_permission_status.isDenied || external_permission_status.isPermanentlyDenied || external_permission_status.isRestricted) {
    //   // We didn't ask for permission yet or the permission has been denied before but not permanently.
    //   // print("Permission is denined.");
    //   AwesomeDialog(context: context,
    //     width: 200,
    //     title: "Warning.!!",
    //     desc: "if use this app, must need a Gallery access Permission.!!!",
    //     btnOkColor: Colors.green,
    //     animType: AnimType.bottomSlide,
    //     btnOkOnPress: () async {
    //       var status = await Permission.camera.status;
    //       if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
    //         exit(0);
    //       }},
    //   ).show();
    // }else if(status.isGranted) {
    //   //permission is already granted.
    //   print("Permission is already granted.");
    // }

    // var photos_permission_status = await Permission.photos.status;
    // if (photos_permission_status.isDenied || photos_permission_status.isPermanentlyDenied || photos_permission_status.isRestricted) {
    //   // We didn't ask for permission yet or the permission has been denied before but not permanently.
    //   // print("Permission is denined.");
    //   AwesomeDialog(context: context,
    //     width: 200,
    //     title: "Warning.!!",
    //     desc: "if use this app, must need a Gallery access Permission.!!!",
    //     btnOkColor: Colors.green,
    //     animType: AnimType.bottomSlide,
    //     btnOkOnPress: () async {
    //       var status = await Permission.camera.status;
    //       if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
    //         exit(0);
    //       }},
    //   ).show();
    // }else if(status.isGranted) {
    //   //permission is already granted.
    //   print("Permission is already granted.");
    // }


    // }else if(status.isPermanentlyDenied){
    //   //permission is permanently denied.
    //   print("Permission is permanently denied");
    // }else if(status.isRestricted){
    //   //permission is OS restricted.
    //   print("Permission is OS restricted.");
    // }
  }

  Future<bool> request_photo_permission() async {
    bool permission_status = false;
    await Permission.photos.request();
    var photos_permission_status = await Permission.photos.status;
    if (photos_permission_status.isDenied || photos_permission_status.isPermanentlyDenied
        || photos_permission_status.isRestricted) {
      // We didn't ask for permission yet or the permission has been denied before but not permanently.
      // print("Permission is denined.");
      AwesomeDialog(context: context,
        width: 200,
        title: "Warning.!!",
        desc: "if use this app, must need a Gallery access Permission.!!!",
        btnOkColor: Colors.green,
        animType: AnimType.bottomSlide,
        btnOkOnPress: () async {
          var status = await Permission.camera.status;
          if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
            exit(0);
          }},
      ).show();
    }else if(photos_permission_status.isGranted) {
      //permission is already granted.
      permission_status = true;
      print("Permission is already granted.");
    }
    return permission_status;
  }

  Future<bool> request_camera_permission() async {
    bool permission_status = false;
    await Permission.camera.request();
    var status = await Permission.camera.status;
    if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
      // We didn't ask for permission yet or the permission has been denied before but not permanently.
      // print("Permission is denined.");
      AwesomeDialog(context: context,
        width: 200,
        title: "Warning.!!",
        desc: "if use this app, must need a Gallery access Permission.!!!",
        btnOkColor: Colors.green,
        animType: AnimType.bottomSlide,
        btnOkOnPress: () async {
          var status = await Permission.camera.status;
          if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
            exit(0);
          }},
      ).show();
    }else if(status.isGranted) {
      //permission is already granted.
      permission_status=true;
      print("Permission is already granted.");
    }
    return permission_status;
  }

  Future<bool> request_storage_permission() async {
    bool permission_status = false;
    await Permission.manageExternalStorage.request();
    var external_permission_status = await Permission.manageExternalStorage.status;
    if (external_permission_status.isDenied || external_permission_status.isPermanentlyDenied || external_permission_status.isRestricted) {
      // We didn't ask for permission yet or the permission has been denied before but not permanently.
      // print("Permission is denined.");
      AwesomeDialog(context: context,
        width: 200,
        title: "Warning.!!",
        desc: "if use this app, must need a Gallery access Permission.!!!",
        btnOkColor: Colors.green,
        animType: AnimType.bottomSlide,
        btnOkOnPress: () async {
          var status = await Permission.camera.status;
          if (status.isDenied || status.isPermanentlyDenied || status.isRestricted) {
            exit(0);
          }},
      ).show();
    }else if(external_permission_status.isGranted) {
      //permission is already granted.
      permission_status = true;
      print("Permission is already granted.");
    }
    return permission_status;
  }

  void checkPermissions() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
    ].request();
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
      ispermission_granted = false;
      setState(() {});
    }
    if(statuses[Permission.manageExternalStorage]!.isDenied){ //check each permission status after.
      print("Camera permission is denied.");
      ispermission_granted = false;
      setState(() {});
    }
    if(statuses[Permission.storage]!.isDenied){ //check each permission status after.
      print("Camera permission is denied.");
      ispermission_granted = false;
      setState(() {});
    }
    return ispermission_granted;
  }


  Future<bool> onBackPress() {
    print("On Back Function Inside");
    Navigator.pushAndRemoveUntil(
        context, MaterialPageRoute(builder: (builder) => Tickets()),(route)=>false);
    // return Future.value(false);
    // RouteManagement.goToHome();
    // getItemWidget(0);

    return Future.value(false);
  }


  // _getFromGallery() async {
  //   // PickedFile? pickedFile = await ImagePicker().getImage(
  //   XFile? pickedFile = await ImagePicker().pickImage(
  //     // source: ImageSource.gallery,
  //     source: ImageSource.gallery,
  //     maxWidth: 1800,
  //     maxHeight: 1800,
  //   );
  //   if (pickedFile != null) {
  //     imagefile = File(pickedFile.path);
  //     image_isselected = true;
  //     setState(() {});
  //     print ("check Image file : "+imagefile.toString());
  //
  //   }
  //
  // }

  // _getFromCamera() async {
  //   // PickedFile? pickedFile = await ImagePicker().getImage(
  //   XFile? pickedFile = await ImagePicker().pickImage(
  //     // source: ImageSource.gallery,
  //     source: ImageSource.camera,
  //     maxWidth: 1800,
  //     maxHeight: 1800,
  //   );
  //   if (pickedFile != null) {
  //     imagefile = File(pickedFile.path);
  //     image_isselected = true;
  //     setState(() {});
  //     print ("check Image file : "+imagefile.toString());
  //   }
  // }

  // Image Upload
  Future Photoupload() async {
    print("Inside Photoupload API");

    try {
      var url;
      // url = Uri.parse("${'http://51.141.10.178:8585'}/upload");
      // url = Uri.parse("${'http://51.141.10.178:8000'}/upload");
      url = Uri.parse("${App_Constants.IPAddress}upload");

      setState(() {
        loading = true;
      });
      // print(file.path);
      var request = http.MultipartRequest('POST', url);
      // for (int i = 0; i < files.length; i++)
      //   request.files.add(await http.MultipartFile.fromPath('files', files[i]));

      request.files.add(await http.MultipartFile.fromPath('files', imagefile!.path));

      print("files : ${request.files.length}");
      http.StreamedResponse response = await request.send();
      await response.stream.transform(utf8.decoder).listen((value) {
        print("Photoupload API Response : "+response.statusCode.toString());
        print("Photoupload API Value : "+value);
        var status_validation = 0;
        var uploadfile_url_name = "";
        if (response.statusCode == 200) {


          // li6 = FileUploadList.fromJson(jsonDecode(value));
          // print(li6.fieldname.toString());

          // for (int i = 0; i < li6.details.length; i++){
          print('Filename check : ${App_Constants.IPAddress}'+imagefile!.path.split("/").last);
          // uploadfilename='http://51.141.10.178:8585/'+li6.details[i].filename;
          uploadfile_url_name='${App_Constants.IPAddress}'+imagefile!.path.split("/").last;
          // strfilename=li6.details[i].filename.toString();
          // }
          // Visibleupload=true;
          print('uploadfilename'+uploadfile_url_name);

          // li2.data.isNotEmpty
          //     ? Navigator.push(context,
          //     MaterialPageRoute(builder: (context) => ViewProduct(data: li2)))
          //     : Navigator.pushAndRemoveUntil(
          //     context,
          //     MaterialPageRoute(builder: (context) => Dashboard()),
          //         (route) => false);
          // }
          // setState(() {
          //   loading = false;
          // });
          status_validation = 1;


          // Fluttertoast.showToast(
          //     msg: "Image upload successfully",
          //     toastLength: Toast.LENGTH_SHORT,
          //     gravity: ToastGravity.SNACKBAR,
          //     timeInSecForIosWeb: 1,
          //     backgroundColor: Colors.green,
          //     textColor: Colors.white,
          //     fontSize: 16.0);
        } else {
          Fluttertoast.showToast(
              msg: "Something went wrong.!!",
              textColor: Colour_configs.white_clr,
              fontSize: 16,
              backgroundColor: Colour_configs.red_clr);

        }
        print("resvvalue : "+value);

        if (status_validation>0) {
          print("status_validation>0 ");
          // photo_url_save(uploadfile_url_name);
          photo_url_save_New(uploadfile_url_name);
        }
        loading = false;
        setState(() {});
      });
      // setState(() {
      //   loading = false;
      // });
    } catch (e) {
      print("Exception Throw on : "+e.toString());
      Fluttertoast.showToast(msg: "Something went wrong.!!",
          textColor: Colour_configs.white_clr,
          fontSize: 16,
          backgroundColor: Colour_configs.red_clr);
    }
  }

  // Photo URL Save in Server
  Future photo_url_save(String image_url) async {

    try {
      setState(() {
        loading = true;
        print('photo_url_save API Inside');
      });

      var body = {
        "FORMID": 7,
        "DocNo": widget.DocEntry.toString(),
        "EmpID": "0",
        "EmpName": "0",
        "JobNo": widget.JobNum.toString(),
        "Status": "0",
        "Remarks": "${image_url.toString()}",
        "Extra1": "0",
        "Extra2": widget.DocEntry.toString(),
      };
      print("Check URL : "+App_Constants.IPAddress + 'Maintain_Status');
      print("photo_url_save API send body : " + body.toString());
      var Header = {"Content-Type": "application/json"};
      var response = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress + 'Maintain_Status'),
          body: json.encode(body),
          headers: Header).timeout(Duration(minutes: 1));
      print(Uri.parse(App_Constants.IPAddress + 'Maintain_Status'));
      print("photo_url_save API send body : " + body.toString());
      print("photo_url_save API Response : " + response.body.toString());
      if (response.statusCode == 200) {
        print("photo_url_save API send body : " + response.body.toString());

        if (jsonDecode(response.body)[0]["STATUSID"].toString()=="1") {
          print("photo URL Save Successfully");
          Fluttertoast.showToast(
              msg: "Image upload successfully",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.SNACKBAR,
              timeInSecForIosWeb: 1,
              backgroundColor: Colors.green,
              textColor: Colors.white,
              fontSize: 16.0);
        } else {
          Fluttertoast.showToast(
              msg: "Image Not upload Please try again later.!!!",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.SNACKBAR,
              timeInSecForIosWeb: 1,
              backgroundColor: Colors.red,
              textColor: Colors.white,
              fontSize: 16.0);
        }

        setState(() {});

      } else {
        loading = false;
        print('No Data');
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.rightSlide,
          title: 'Error',
          dismissOnTouchOutside: false,
          desc: 'Something went wrong.!!!',
          btnOkOnPress: () {},
        ).show();
        setState(() {});
      }
    } catch (e) {
      print("photo_url_save Exception Throw On : "+e.toString());
    }

  }

  // Photo URL Save in Server New
  Future photo_url_save_New(String image_url) async {

    try {
      setState(() {
        loading = true;
        print('photo_url_save_New API Inside');
      });

      var body = {
        "DocNo": widget.DocEntry.toString(),
        "JobNo": widget.JobNum.toString(),
        "LineId": "0",
        "ImageURL": "${image_url.toString()}",
        "Remarks": "0"
      };
      print("Check URL : "+App_Constants.IPAddress + 'image_url_upload');
      print("photo_url_save API send body : " + body.toString());
      var Header = {"Content-Type": "application/json"};
      var response = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress + 'image_url_upload'),
          body: json.encode(body),
          headers: Header).timeout(Duration(minutes: 1));
      print(Uri.parse(App_Constants.IPAddress + 'image_url_upload'));
      print("photo_url_save API send body : " + body.toString());
      print("photo_url_save API Response : " + response.body.toString());
      if (response.statusCode == 200) {
        print("photo_url_save API send body : " + response.body.toString());

        if (jsonDecode(response.body)[0]["STATUSID"].toString()=="1") {
          print("photo URL Save Successfully");


          Fluttertoast.showToast(
              msg: "Image upload successfully",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.SNACKBAR,
              timeInSecForIosWeb: 1,
              backgroundColor: Colors.green,
              textColor: Colors.white,
              fontSize: 16.0);
          imagefile = null;
          image_isselected = false;
          setState(() {});
        } else {
          Fluttertoast.showToast(
              msg: "Image Not upload Please try again later.!!!",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.SNACKBAR,
              timeInSecForIosWeb: 1,
              backgroundColor: Colors.red,
              textColor: Colors.white,
              fontSize: 16.0);
        }

        setState(() {});

      } else {
        loading = false;
        print('No Data');
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.rightSlide,
          title: 'Error',
          dismissOnTouchOutside: false,
          desc: 'Something went wrong.!!!',
          btnOkOnPress: () {},
        ).show();
        setState(() {});
      }
    } catch (e) {
      print("photo_url_save Exception Throw On : "+e.toString());
    }

  }


  // Repair End Validating Backend --1
  Future repairEnd_validation_checkifA() async {
    setState(() {
      loading = true;
      print('repairEnd_validation_checkifA API Inside');
    });

    var body = {
      "FORMID": 17,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": widget.DocEntry,
      "Status": 0,
      "Remarks": ""
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print("repairEnd_validation_checkifA API body : "+body.toString());
    print("repairEnd_validation_checkifA API response body : "+responce.body.toString());
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      // if (jsonDecode(responce.body)[0]["U_AllowEst"].toString() == 'Y') {
      if (jsonDecode(responce.body)[0]["U_WarrantyC"].toString() != 'A') {
        //SecClassRoomPeoble.clear();
        if (Symptom_DrpTxt_cntrlr.text == "" ||
            Symptom_DrpTxt_cntrlr.text == "null") {
          // Fluttertoast.showToast(
          //     msg: "Execution Data's Already Updated.!!");
          // Fluttertoast.showToast(
          //     msg: "Please Select all field, then try again.!!");
          Fluttertoast.showToast(
              msg: "Please Select Execution all field, then try again.!!");
        } else if (Defect_DrpTxt_cntrlr.text == "" ||
            Defect_DrpTxt_cntrlr.text == "null") {
          Fluttertoast.showToast(
              msg: "Please Select Execution all field, then try again.!!");
        } else if (Repair_DrpTxt_cntrlr.text == "" ||
            Repair_DrpTxt_cntrlr.text == "null") {
          Fluttertoast.showToast(
              msg: "Please Select Execution all field, then try again.!!");
        } else if (Repair_Type_DrpTxt_cntrlr.text == "" ||
            Repair_Type_DrpTxt_cntrlr.text == "null") {
          Fluttertoast.showToast(
              msg: "Please Select Execution all field, then try again.!!");
        } else {
          // Navigator.of(context);
          // Repair_End_Update_Data();
          // Repair_End_Bckend();
          repairEnd_validation_checkstrpl();
          // repairEnd_validation_checkifA();
        }
        loading = false;
        setState(() {});
        print('Yes Response Y');

      } else if (jsonDecode(responce.body)[0]["U_WarrantyC"].toString() == 'A') {
        print("bbjvb   "+  "U_WarrantyC");
        repairEnd_validation_INSPLWORKPENDING();
      } else {
        print('Yes Response');

        if (Symptom_DrpTxt_cntrlr.text == "" ||
            Symptom_DrpTxt_cntrlr.text == "null") {
          // Fluttertoast.showToast(
          //     msg: "Execution Data's Already Updated.!!");
          // Fluttertoast.showToast(
          //     msg: "Please Select all field, then try again.!!");
          Fluttertoast.showToast(
              msg: "Please Select Execution all field, then try again.!!");
        } else if (Defect_DrpTxt_cntrlr.text == "" ||
            Defect_DrpTxt_cntrlr.text == "null") {
          Fluttertoast.showToast(
              msg: "Please Select Execution all field, then try again.!!");
        } else if (Repair_DrpTxt_cntrlr.text == "" ||
            Repair_DrpTxt_cntrlr.text == "null") {
          Fluttertoast.showToast(
              msg: "Please Select Execution all field, then try again.!!");
        } else if (Repair_Type_DrpTxt_cntrlr.text == "" ||
            Repair_Type_DrpTxt_cntrlr.text == "null") {
          Fluttertoast.showToast(
              msg: "Please Select Execution all field, then try again.!!");
        } else {
          // Navigator.of(context);
          // Repair_End_Update_Data();

          Repair_End_Bckend();

          // repairEnd_validation_checkifA();
        }

        setState(() {
          loading = false;
        });
      }
    } else {
      print('No Data');
    }
  }


  // Repair End Validating Backend --2
  Future repairEnd_validation_INSPLWORKPENDING() async {
    setState(() {
      loading = true;
      print('repairEnd_validation_INSPLWORKPENDING API Inside');
    });

    var body = {
      "DocEntry": widget.DocEntry,
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'check_repairend_validation'),
        body: json.encode(body),
        headers: Header);
    print("repairEnd_validation_INSPLWORKPENDING API body : "+body.toString());
    print("repairEnd_validation_INSPLWORKPENDING API response body : "+responce.body.toString());
    print(Uri.parse(App_Constants.IPAddress + 'check_repairend_validation'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      // if (jsonDecode(responce.body)[0]["U_AllowEst"].toString() == 'Y') {
      if (jsonDecode(responce.body)[0]["status"].toString() == '404') {
        //SecClassRoomPeoble.clear();
        loading = false;
        repairEnd_validation_checkstrpl();
        setState(() {});
        print('No Data');

      } else {
        print('Yes Response');
        AwesomeDialog(
          context: context,
          dialogType: DialogType.info,
          animType: AnimType.rightSlide,
          title: 'Info',
          dismissOnTouchOutside: false,
          desc: 'Goods issue pending..!',
          // btnCancelOnPress: () {},
          btnOkOnPress: () {
            // Navigator.pop(context);
          },
        ).show();
        setState(() {
          loading = false;
        });
      }
    } else {
      print('No Data');
    }
  }

  // Repair End Validating Backend --3
  Future repairEnd_validation_checkstrpl() async {
    setState(() {
      loading = true;
      print('repairEnd_validation_checkstrpl API Inside');
    });

    var body = {
      "FORMID": 18,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": widget.DocEntry,
      "Status": 0,
      "Remarks": ""
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print("repairEnd_validation_checkstrpl API body : "+body.toString());
    print("repairEnd_validation_checkstrpl API response body : "+responce.body.toString());
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      print(responce.body);
      final decode = jsonDecode(responce.body);
      print("nvsjDbjh : "+jsonDecode(responce.body)[0]["U_StdRpl"].toString());
      var value = jsonDecode(responce.body)[0]["U_StdRpl"].toString();
      print("value : "+jsonDecode(responce.body)[0]["U_StdRpl"].toString());

      bool test = jsonDecode(responce.body)[0]["U_StdRpl"].toString()=="null" ? true : false;

      print("test bool value : "+test.toString());

      String bbbbb = jsonDecode(responce.body)[0]["U_StdRpl"].toString();

      // if (jsonDecode(responce.body)[0]["U_AllowEst"].toString() == 'Y') {
      // if (value=='Y') {

      if (bbbbb=='Y') {

        repairEnd_validation_check_acredte();

        loading = false;
        setState(() {});
        print('dsvsdvsvsdsddv');

      } else if (bbbbb=='null') {
        Repair_End_Bckend();

        loading = false;
        setState(() {});
        print('ss No Response');
      } else if (bbbbb=='N') {
        Repair_End_Bckend();

        loading = false;
        setState(() {});
        print('sasvvs No Response');
      } else {
        print('saa Yes Response');
        Repair_End_Bckend();
        setState(() {
          loading = false;
        });
      }
    } else {
      print('No Data');
    }
  }

  // Repair End Validating Backend --4
  Future repairEnd_validation_check_acredte() async {
    setState(() {
      loading = true;
      print('repairEnd_validation_check_acredte API Inside');
    });

    var body = {
      "FORMID": 19,
      "EmpId": User_name_shrd_prfnc,
      "EmpName": widget.DocEntry,
      "Status": 0,
      "Remarks": ""
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      // Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print("repairEnd_validation_check_acredte API body : "+body.toString());
    print("repairEnd_validation_check_acredte API response body : "+responce.body.toString());
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    if (responce.statusCode == 200) {
      print("UUUVVV Response "+responce.body);
      final decode = jsonDecode(responce.body);
      // if (jsonDecode(responce.body)[0]["U_AllowEst"].toString() == 'Y') {
      print("UUUVVV API response body : "+responce.body.toString());
      print("UUUVVV "+ jsonDecode(responce.body)[0]["U_AcReDte"].toString());
      if (jsonDecode(responce.body)[0]["U_AcReDte"].toString() == 'null' ||
          jsonDecode(responce.body)[0]["U_AcReDte"].toString() == '') {

        // pLEASE ENTER THE RETURN dATE
        AwesomeDialog(
          context: context,
          dialogType: DialogType.info,
          animType: AnimType.rightSlide,
          title: 'Info',
          dismissOnTouchOutside: false,
          desc: 'Please Enter the Stand by Return Date..!',
          // btnCancelOnPress: () {},
          btnOkOnPress: () {
            // Navigator.pop(context);
          },
        ).show();

        loading = false;
        setState(() {});
        print('No Response');

      } else {
        print('Yes Response');

        Repair_End_Bckend();

        setState(() {
          loading = false;
        });
      }
    } else {
      print('No Data');
    }
  }


  // Repair End Validating Backend
  Future Repair_End_Bckend() async {
    setState(() {
      loading = true;
      print('Repair_End_Bckend API Inside');
    });

    try {

      int number = int.parse(widget.DocEntry.toString());
      print("Check Number : " + number.toString());

      var body = {
        "FORMID": 11,
        "DocNo": widget.DocEntry,
        "EmpID": 0,
        "EmpName": User_name_shrd_prfnc.toString(),
        "JobNo": User_name_str.toString(),
        "Status": "",
        "Remarks": "",
        "Extra1": "",
        "Extra2":  ""
      };

      var Header = {"Content-Type": "application/json"};
      var response = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress + 'Maintain_Status'),
          body: json.encode(body),
          headers: Header).timeout(Duration(minutes: 1));

      print("Repair_End_Bckend Body Data" + body.toString());
      print("Repair_End_Bckend URL : "+Uri.parse(App_Constants.IPAddress + 'Maintain_Status').toString());
      // print("Sended Data : " + body.toString());
      print("Repair_End_Bckend response data : " + response.toString());
      if (response.statusCode == 200) {
        print(response.body);
        final decode = jsonDecode(response.body);
        var sts_cde = jsonDecode(response.body)[0]["CURRENTCD"].toString();
        print("Repair_End_Bckend sts_cde : "+sts_cde.toString());
        if (sts_cde=="" || sts_cde.toLowerCase()=="null") {
          sts_cde = '0';
        }

        if (int.parse(sts_cde) > 0) {
          print('Yes Response');
          isrepairend = true;
          setState(() {});
          Repair_End_Update_Data();
          String docEntry = widget.DocEntry.toString();
          String customerMobile = widget.Customer_Mbl_No.toString();
          String userName = User_name_shrd_prfnc.toString();

          Fluttertoast.showToast(msg: ""+Messsage_Validation.toString(),
              textColor: Colors.white,
              backgroundColor: Colors.grey,
              toastLength: Toast.LENGTH_SHORT);

          if(Messsage_Validation=='YES'){
            RepairEndServiceApiResponse(
              docEntry: docEntry,
              customerMobile: customerMobile,
              userName: userName,
            );
          }else {
            Repair_End_Update_Data();
          }

          var decode = jsonDecode(response.body);
          print("Repair_End_Bckend reponse get Successfully" + decode.toString());

        } else {
          loading = false;
          AwesomeDialog(
            context: context,
            dialogType: DialogType.error,
            animType: AnimType.rightSlide,
            title: 'Error',
            dismissOnTouchOutside: false,
            desc: 'Repair End not Found in Visit Update.!!!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
          setState(() {});
          print('NoResponse');

        }
      }
      else {
        loading = false;
        print('No Data');
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.rightSlide,
          title: 'Error',
          dismissOnTouchOutside: false,
          desc: 'Something went wrong.!!!',
          btnOkOnPress: () {},
        ).show();
        setState(() {});
      }

    } catch (e) {
      loading=false;
      setState(() {});
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Error',
        dismissOnTouchOutside: false,
        desc: 'Something went wrong..!',
        // btnCancelOnPress: () {},
        btnOkOnPress: () {
          // Navigator.pop(context);
        },
      ).show();
      print ("Repair_End_Bckend exception throw on : "+e.toString());
    }

  }

  Future RepairEndServiceApiResponseold() async {
    try {
      // utility.showLoader();
      print('RepairEndServiceApiResponse API Inside');
      // String basicAuth = 'Basic ' + base64Encode(utf8.encode("${url.auth_username}:${url.auth_password}"));

      // https://jumboserviceserver.gingerconsultancyservices.in/api/v1/chatbot/message

      print(Uri.parse(App_Constants.serviceApiUrl+"v1/chatbot/message"));

      final ioc = HttpClient();
      ioc.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      final http = IOClient(ioc);

      var Header = {"Content-Type": "application/json",
        // 'Authorization': basicAuth,
      };


      /// Get Current Date
      DateTime now = DateTime.now();
      DateFormat formatter = DateFormat('yyyy-MM-dd');
      String formattedDate = formatter.format(now);


      DateFormat timeFormatter = DateFormat('HH:mm:ss');
      String formattedTime = timeFormatter.format(now);

      print("formattedDate"+formattedDate.toString());
      print("formattedTime : "+formattedTime.toString());

      String UrlObjData =
      // "{\"MobileDocNo\":\"${widget.JobNum.toString()}\","
          "{\"MobileDocNo\":\"${widget.DocEntry.toString()}\","
          "\"MobileUserID\":\"${User_name_shrd_prfnc.toString()}\","
          "\"MobileDate\":\"${formattedDate.toString()}\","
          "\"MobileTime\":\"${formattedTime.toString()}\"}";

      // print("ksnvksnvkln : "+jsonEncode(UrlObjData));

      // let urlSafeEncrypted = encrypted.replace(/\+/g, '-').replace(/\//g, '_');

      // String urlSafeEncrypted = UrlObjData.replaceAll(RegExp('/\+/g'),"-");
      // urlSafeEncrypted = UrlObjData.replaceAll(RegExp('/\//g'),"_");

      print("ksnvksnvkln : "+UrlObjData);



      // var str1 = await encryptAESCryptoJS(UrlObjData,
      //     "JUMBO");

      var encryptData = await encryptAESCryptoJS(UrlObjData,"JUMBO");

      print("Before Encrypt Data : "+encryptData);

      encryptData = encryptData.replaceAll("+", "-");
      encryptData = encryptData.replaceAll("/", "_");

      print("Encrypt Data : "+encryptData);


      var Body = {
        "messaging_product": "whatsapp",
        "recipient_type": "individual",
        "to": "974"+widget.Customer_Mbl_No.toString(),//"918098738288",
        "type": "template",
        "template": {
          "name": "jumbo_service_welcome",
          "language": {
            "code": "en"
          },
          // "components": []
        }
      };


      var Body1 =  {
        "messaging_product": "whatsapp",
        "recipient_type": "individual",
        "to": "974"+widget.Customer_Mbl_No.toString(), //"918098738288",
        // "to": "971554192926",
        // "to": "918098738288",
        "type": "template",
        "template": {
          "name": "jumbo_service_dynamic_url",
          "language": {
            "code": "en"
          },
          "components": [
            {
              "type": "button",
              "sub_type": "url",
              "index": 0,
              "parameters": [
                {
                  "type": "payload",
                  // "payload": "1234"
                  // "payload": "http://51.141.10.178:2804/SurvayForm/?DocNo=${encryptData.toString()}"
                  "payload": "https://c21517app01p01.cloudiax.com:10201/SurvayForm/?DocNo=${encryptData.toString()}"
    // "payload": "http://10.10.5.12:2804/SurvayForm/?DocNo=U2FsdGVkX183rR3tj86FjmqFrR4mP/5qANBHojkrQi4aCHKGGHBNQs2giOLa+U15CF5NgIQZngQza+fHNO0MV6MLA6+ENCbND8/toxEvzuN6kwzZfeVVLykOmTXe+3muNCpRRnNWBIHtY6TNyMtPFQ=="
                }
              ]
            }
          ]
        }
      };


      print("RepairEndServiceApiResponse Send Body : "+jsonEncode(Body1));
      var response = await http.post(Uri.parse(App_Constants.serviceApiUrl+"v1/chatbot/message"),
          body: json.encode(Body1),
          headers: Header).timeout(Duration(minutes: 1));
      // print(Uri.parse("${IPAddress}get_vendor?sap-client=${client}"));
      // print("RepairEndServiceApiResponse Response : "+jsonDecode(response.body));
      //
      print("nkcbbacasc : "+response.statusCode.toString());

      if (response.statusCode == 200) {
        // print("RepairEndServiceApiResponse API Response : "+response.body);
        // final decode = jsonDecode(response.body);
        if (response.body.isNotEmpty) {
          print("response no issue");
          // supplier_list = supplier_List.fromJson(jsonDecode(response.body));
          // return supplierdetail_modelFromJson(response.body);
          // return response;

          Repair_End_Update_Data();

        } else {
          Fluttertoast.showToast(msg: "Error Api on https://jumboserviceserver.gingerconsultancyservices.in/api/v1/chatbot/message",
              backgroundColor: Colors.red.shade800);
        }
      } else {

        Repair_End_Update_Data();

        Fluttertoast.showToast(msg: ""+jsonDecode(response.body)["message"].toString(),
            backgroundColor: Colors.red.shade800);
      }
    } catch (e) {

      Repair_End_Update_Data();

      print("RepairEndServiceApiResponse Exception Throw on : "+e.toString());
      Fluttertoast.showToast(msg: ""+e.toString(),
          backgroundColor: Colors.red.shade800);

    }

  }


  Future RepairEndServiceApiResponse({required String docEntry, required String customerMobile, required String userName}) async {
    try {
      print('RepairEndServiceApiResponse API Inside');

      final ioc = HttpClient();
      ioc.badCertificateCallback = (X509Certificate cert, String host, int port) => true;
      final http = IOClient(ioc);

      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2OGMyNWEwMWFhOWVmYTAzMjUyNmMyNDciLCJ1c2VyIjp7ImlkIjoiNjhjMjVhMDFhYTllZmEwMzI1MjZjMjQ3IiwidGVuYW50SUQiOiJKdW1ibzQ2NTg5In0sImlhdCI6MTc1ODgwMTUwNX0.y7Gl8Hby-PpreMr7h77QGdOfCQ3RuYUBQBtj4v1YMks"
      };

      DateTime now = DateTime.now();
      String formattedDate = DateFormat('yyyy-MM-dd').format(now);
      String formattedTime = DateFormat('HH:mm:ss').format(now);

      final rawData = {
        "MobileDocNo": docEntry,
        "MobileUserID": userName,
        "MobileDate": formattedDate,
        "MobileTime": formattedTime
      };

      print("Raw Data: ${jsonEncode(rawData)}");

      var encryptedData = await encryptAESCryptoJS(jsonEncode(rawData), "JUMBO");

      encryptedData = encryptedData.replaceAll("+", "-").replaceAll("/", "_");
      print("Encrypted Data: $encryptedData");


      final body = {
        "messaging_product": "whatsapp",
        "recipient_type": "individual",
        "to": "974$customerMobile",
        "type": "template",
        "template": {
          "name": "jumbofeedback",
          "language": {"code": "en"},
          "components": [
            {
              "type": "button",
              "sub_type": "url",
              "index": 0,
              "parameters": [
                {"type": "text", "text": encryptedData}
              ]
            }
          ]
        }
      };

      print("Send Body: ${jsonEncode(body)}");

      final response = await http.post(
        Uri.parse(App_Constants.serviceApiUrl+"v1/chatbot/message"),
        headers: headers,
        body: jsonEncode(body),
      ).timeout(const Duration(minutes: 1));

      print("Status Code: ${response.statusCode}");

      if (response.statusCode == 200) {
        if (response.body.isNotEmpty) {
          print("Response OK: ${response.body}");
          Repair_End_Update_Data(); // Call your update method
        } else {
          Fluttertoast.showToast(
              msg: "Error: Empty response from server",
              backgroundColor: Colors.red.shade800);
        }
      } else {
        print("Error Response: ${response.body}");
        Repair_End_Update_Data();
        Fluttertoast.showToast(
            msg: jsonDecode(response.body)["message"].toString(),
            backgroundColor: Colors.red.shade800);
      }
    } catch (e) {
      print("Exception: $e");
      Repair_End_Update_Data();
      Fluttertoast.showToast(msg: e.toString(), backgroundColor: Colors.red.shade800);
    }
  }

  // Repair End Data Posting
  Future Repair_End_Update_Data() async {
    setState(() {
      loading = true;
      print('Repair_End_Update_Data API Inside');
    });

    try {

      int number = int.parse(widget.DocEntry.toString());
      print("Check Number : " + number.toString());
      print("Check DOCNUMber :   ${int.parse(widget.DocEntry.toString())}");
      print("Check Emp_ID :   ${User_name_shrd_prfnc.toString()}");
      print("Check User_name_str :   ${User_name_str.toString()}");

      var body = {
        "FORMID": 0,
        "DOCNO": 0,
        "LineID": 0,
        "UserID": User_name_shrd_prfnc.toString(),
        "Emp_Name": User_name_str.toString(),
        "IMEI_No": "",
        "Extra1": "",
        "Extra2": "",
        "Extra3":  "",
        "Extra4": widget.DocEntry.toString()
      };

      var Header = {"Content-Type": "application/json"};
      var response = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress + 'repair_end_postdata'),
          body: json.encode(body),
          headers: Header).timeout(Duration(minutes: 1));

      print("Repair_End_Update_Data Body Data" + body.toString());
      print("Repair_End_Update_Data URL : "+Uri.parse(App_Constants.IPAddress + 'repair_end_postdata').toString());
      // print("Sended Data : " + body.toString());
      print("Repair_End_Update_Data response data : " + response.toString());
      if (response.statusCode == 200) {
        print(response.body);
        final decode = jsonDecode(response.body);
        var sts_cde = jsonDecode(response.body)[0]["STATUSID"].toString();
        if (sts_cde == '0') {

          loading = false;
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Info',
            dismissOnTouchOutside: false,
            desc: 'Data Posted Failure..!',
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              // Navigator.pop(context);
            },
          ).show();
          setState(() {});
          print('NoResponse');
        } else {
          print('Yes Response');

          var decode = jsonDecode(response.body);
          print("Repair_End_Update_Data reponse get Successfully" + decode.toString());
          if (jsonDecode(response.body)[0]["STATUSID"] == "1") {
            AwesomeDialog(
              context: context,
              dialogType: DialogType.success,
              animType: AnimType.rightSlide,
              title: 'Process Completed',
              dismissOnTouchOutside: false,
              // desc: 'Data Posted Successfully...',
              desc: jsonDecode(response.body)[0]["STATUS"].toString(),
              // btnCancelOnPress: () {},
              btnOkOnPress: () {
                setState(() {
                  Navigator.pop(context);
                  Update_SAP();
                });
              },
            ).show();
          } else {
            AwesomeDialog(
              context: context,
              dialogType: DialogType.info,
              animType: AnimType.rightSlide,
              title: 'Info',
              dismissOnTouchOutside: false,
              desc: 'Data Posted Failure..!',
              // btnCancelOnPress: () {},
              btnOkOnPress: () {
                // Navigator.pop(context);
              },
            ).show();
          }
          loading = false;
          setState(() {});
        }
      }
      else {
        loading = false;
        print('No Data');
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.rightSlide,
          title: 'Error',
          dismissOnTouchOutside: false,
          desc: 'Something went wrong.!!!',
          btnOkOnPress: () {},
        ).show();
        setState(() {});
      }

    } catch (e) {
      loading=false;
      setState(() {});
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Error',
        dismissOnTouchOutside: false,
        desc: 'Something went wrong..!',
        // btnCancelOnPress: () {},
        btnOkOnPress: () {
          // Navigator.pop(context);
        },
      ).show();
      print ("exception throw on : "+e.toString());
    }

  }


  // LOCATION PERMISSION HANDLE
  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;
    bool newserviceEnabled;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {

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
  }


  // GET CURRENT LOCATION
  Future<void> _getCurrentPosition() async {
    loading=true;
    setState(() {});
    final hasPermission = await _handleLocationPermission();

    if (!hasPermission) return;
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position position) {
      setState(() => _currentPosition = position);
      // _getAddressFromLatLng(_currentPosition!);
      print("Ticket Details Page Check current lat : "+_currentPosition!.latitude.toString());
      print("Ticket Details Page Check current long : "+_currentPosition!.longitude.toString());
      Current_latitude = _currentPosition!.latitude.toString();
      Current_longitude = _currentPosition!.longitude.toString();
      loading=false;
      setState(() {});
    }).catchError((e) {
      debugPrint(e);
    });
  }


  /// SCAN BARCODE FUNCTION
  Future<void> scanQR() async {
    String barcodeScanRes;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
          '#ff6666', 'Cancel', true, ScanMode.QR);
      print("Barcode Scan Result : "+barcodeScanRes);
    } on PlatformException {
      barcodeScanRes = 'Failed to get platform version.';
    }
    if (!mounted) return;
    setState(() {
      var _scanBarcode = barcodeScanRes;

      if (barcodeScanRes=='-1') {
        serial_txt_cntrlr.text = "".toString();
      } else {
        serial_txt_cntrlr.text = "".toString();
        serial_txt_cntrlr.text = barcodeScanRes.toString();
        serial_validation = true;
        validation_serial = true;

      }
    });
  }





  /// SCAN BARCODE FUNCTION

  /*Future<void> scanQR() async {
    String barcodeScanRes="";
    // Platform messages may fail, so we use a try/catch PlatformException.
    barcodeScanRes = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SimpleBarcodeScannerPage(),
        ));
    print("vsknvkjs : "+barcodeScanRes);
    setState(() {
      if (barcodeScanRes is String) {
        print("vdksbkjbk : "+barcodeScanRes);
      }

      setState(() {
        var _scanBarcode = barcodeScanRes;

        if (barcodeScanRes=='' || barcodeScanRes.toString().toLowerCase()=="null") {
          serial_txt_cntrlr.text = "".toString();
        } else {
          serial_txt_cntrlr.text = "".toString();
          serial_txt_cntrlr.text = barcodeScanRes.toString();
          serial_validation = true;
          validation_serial = true;


          print("resuly" + barcodeScanRes);


        }
      });

    });
  }*/









  // Data Encryption

  String encryptAESCryptoJS(String plainText, String passphrase) {
    try {

      /// Encrypt Data
      print("skvdnkjsvb :: encryptAESCryptoJS");
      final salt = genRandomWithNonZero(8);
      var keyndIV = deriveKeyAndIV(passphrase, salt);
      // final key = encrypt.Key(keyndIV.item1);
      final key = encrypt.Key(keyndIV.item1);
      final iv = encrypt.IV(keyndIV.item2);

      final encrypter = encrypt.Encrypter(
          encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: "PKCS7"));



      final encrypted = encrypter.encrypt(plainText, iv: iv);

      print("snsdkvbjksdvbkjs : "+encrypted.toString());

      Uint8List encryptedBytesWithSalt = Uint8List.fromList(
          createUint8ListFromString("Salted__") + salt + encrypted.bytes);

      print("ssssssssssssss : "+encryptedBytesWithSalt.toString());

      // return base64.encode(encryptedBytesWithSalt);
      return base64.encode(encryptedBytesWithSalt);

    } catch (error) {
      throw error;
    }
  }

  String decryptAESCryptoJS(String encrypted, String passphrase) {
    try {
      Uint8List encryptedBytesWithSalt = base64.decode(encrypted);

      Uint8List encryptedBytes =
      encryptedBytesWithSalt.sublist(16, encryptedBytesWithSalt.length);
      final salt = encryptedBytesWithSalt.sublist(8, 16);
      var keyndIV = deriveKeyAndIV(passphrase, salt);
      final key = encrypt.Key(keyndIV.item1);
      final iv = encrypt.IV(keyndIV.item2);

      final encrypter = encrypt.Encrypter(
          encrypt.AES(key, mode: encrypt.AESMode.cbc, padding: "PKCS7"));
      final decrypted =
      encrypter.decrypt64(base64.encode(encryptedBytes), iv: iv);
      return decrypted;
    } catch (error) {
      throw error;
    }
  }

  Tuple2<Uint8List, Uint8List> deriveKeyAndIV(String passphrase, Uint8List salt) {
    var password = createUint8ListFromString(passphrase);
    Uint8List concatenatedHashes = Uint8List(0);
    Uint8List currentHash = Uint8List(0);
    bool enoughBytesForKey = false;
    Uint8List preHash = Uint8List(0);

    while (!enoughBytesForKey) {
      int preHashLength = currentHash.length + password.length + salt.length;
      if (currentHash.length > 0)
        preHash = Uint8List.fromList(
            currentHash + password + salt);
      else
        preHash = Uint8List.fromList(
            password + salt);

      currentHash = Uint8List.fromList(md5.convert(preHash).bytes);
      concatenatedHashes = Uint8List.fromList(concatenatedHashes + currentHash);
      if (concatenatedHashes.length >= 48) enoughBytesForKey = true;
    }

    var keyBtyes = concatenatedHashes.sublist(0, 32);
    var ivBtyes = concatenatedHashes.sublist(32, 48);
    return new Tuple2(keyBtyes, ivBtyes);
  }

  Uint8List createUint8ListFromString(String s) {
    var ret = new Uint8List(s.length);
    for (var i = 0; i < s.length; i++) {
      ret[i] = s.codeUnitAt(i);
    }
    return ret;
  }

  Uint8List genRandomWithNonZero(int seedLength) {
    final random = Random.secure();
    const int randomMax = 245;
    final Uint8List uint8list = Uint8List(seedLength);
    for (int i=0; i < seedLength; i++) {
      uint8list[i] = random.nextInt(randomMax)+1;
    }
    return uint8list;
  }











  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return WillPopScope(
      onWillPop: onBackPress,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colour_configs.jmbo_lgo_pink,
          title: App_Constants.isTest==false ? const Text("Details") :  const Text("Details (TEST)"),
          centerTitle: true,
          actions: [
            Container(
              margin: EdgeInsets.only(right: width / 25),
              child: GestureDetector(
                onTap: () {
                  _callNumber(widget.Customer_Mbl_No.toString());
                },
                child: Icon(
                  Icons.call,
                  color: Colour_configs.white_clr,
                  size: height / 25,
                ),
              ),
            ),
            // Container(
            //   margin: EdgeInsets.only(right: width / 25),
            //   child: GestureDetector(
            //     onTap: () async {
            //       // var str = await encryptAESCryptoJS("Indus", "JUMBO");
            //
            //
            //       /// Get Current Date
            //       /*DateTime now = DateTime.now();
            //       DateFormat formatter = DateFormat('yyyy-MM-dd');
            //       String formattedDate = formatter.format(now);
            //
            //
            //       DateFormat timeFormatter = DateFormat('HH:mm:ss');
            //       String formattedTime = timeFormatter.format(now);
            //
            //       print("formattedDate"+formattedDate.toString());
            //       print("formattedTime : "+formattedTime.toString());
            //
            //
            //       String UrlObjData =
            //           "{MobileDocNo:${widget.JobNum.toString()},"
            //           "MobileUserID:${User_name_shrd_prfnc.toString()},"
            //           "MobileDate:${formattedDate.toString()},"
            //           "MobileTime: ${formattedTime.toString()}}";
            //
            //       var str1 = await encryptAESCryptoJS(UrlObjData,
            //           "JUMBO");
            //
            //
            //       print("vkskvn : "+str1.toString());*/
            //       // print("aaaaaaaaaaa : "+str.toString());
            //
            //
            //       RepairEndServiceApiResponse();
            //
            //     },
            //     child: Icon(
            //       Icons.ac_unit,
            //       color: Colour_configs.white_clr,
            //       size: height / 25,
            //     ),
            //   ),
            // ),
          ],
        ),

        // Body  ...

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
                InkWell(
                  onTap: () {
                    vsble_cntlr_detail_tab = false;
                    vsble_cntlr_default_Details = true;
                    setState(() {});
                  },
                  child: Container(
                      margin: EdgeInsets.all(width / 30),
                      height: height / 5.5,
                      width: width,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(
                            Radius.circular(width / 25),
                          ),
                          border: Border.all(
                              color: Colour_configs.white_clr, width: 2),
                          color: Colour_configs.jmbo_lgo_pink),
                      child: Container(
                        margin: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(
                                Radius.circular(width / 25)),
                            border: Border.all(
                                color: Colour_configs.white_clr, width: 2)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  // SizedBox(
                                  //   height: height/20,
                                  // ),
                                  Expanded(
                                      flex: 2,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 4,
                                            child: Container(
                                                margin: EdgeInsets.only(
                                                    left: width / 35),
                                                child: Text(
                                                  "Job No",
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      overflow:
                                                      TextOverflow.ellipsis,
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                              // width: width / 5,
                                                margin: EdgeInsets.only(
                                                    left: width / 40),
                                                child: Text(
                                                  ":",
                                                  // overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                          Expanded(
                                            flex: 10,
                                            child: Container(
                                              // width: width / 5,
                                              // color: Colors.white,
                                              // height: 25,
                                                margin: EdgeInsets.only(
                                                    left: width / 40),
                                                child: Text(
                                                  widget.JobNum.toString(),
                                                  maxLines: 2,
                                                  // overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                        ],
                                      )),
                                  Expanded(
                                      flex: 2,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 5,
                                            child: Container(
                                                margin: EdgeInsets.only(
                                                    left: width / 35),
                                                child: Text(
                                                  "Job Date",
                                                  style: TextStyle(
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                              // width: width / 5,
                                                margin: EdgeInsets.only(
                                                    left: width / 40),
                                                child: Text(
                                                  ":",
                                                  // overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                          Expanded(
                                            flex: 7,
                                            child: Container(
                                              // width: width / 5,
                                                margin: EdgeInsets.only(
                                                    left: width / 40),
                                                child: Text(
                                                  widget.JobDate.toString(),
                                                  // overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                        ],
                                      ))
                                ],
                              ),
                            ),


                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                      flex: 2,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 4,
                                            child: Container(
                                                margin: EdgeInsets.only(
                                                    left: width / 35),
                                                child: Text(
                                                  "LG No",
                                                  style: TextStyle(
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                              // width: width / 5,
                                                margin: EdgeInsets.only(
                                                    left: width / 40),
                                                child: Text(
                                                  ":",
                                                  // overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                          Expanded(
                                            flex: 10,
                                            child: Container(
                                              // color: Colors.cyanAccent,
                                              // width: width / 5,
                                                margin: EdgeInsets.only(
                                                    left: width / 40),
                                                child: Text(
                                                  widget.LGNum.toString(),
                                                  // "RNU230902061007",
                                                  // overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                        ],
                                      )),
                                  Expanded(
                                      flex: 2,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 5,
                                            child: Container(
                                              // color: Colors.green,
                                                margin: EdgeInsets.only(
                                                    left: width / 35),
                                                child: Text(
                                                  "Job Type",
                                                  style: TextStyle(
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                              // color: Colors.purple,
                                              // width: width / 5,
                                                margin: EdgeInsets.only(
                                                    left: width / 40),
                                                child: Text(
                                                  ":",
                                                  // overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                          Expanded(
                                            flex: 7,
                                            child: Container(
                                              // color: Colors.black26,
                                              // width: width / 5,
                                                margin: EdgeInsets.only(
                                                    left: width / 40),
                                                child: Text(
                                                  widget.JobType.toString(),
                                                  // overflow: TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      color: Colour_configs
                                                          .white_clr,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: height / 80),
                                                )),
                                          ),
                                        ],
                                      ))
                                ],
                              ),
                            ),

                            Expanded(
                              flex: 1,
                              child: Container(
                                child: Row(
                                  children: [

                                    Expanded(
                                      flex: 3,
                                      child: Container(
                                        // color: Colors.red,
                                          margin: EdgeInsets.only(
                                              left: width / 35),
                                          child: Text(
                                            "Customer Name",
                                            style: TextStyle(
                                                color: Colour_configs
                                                    .white_clr,
                                                fontWeight: FontWeight.bold,
                                                fontSize: height / 80),
                                          )),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        // color: Colors.blue,
                                        // width: width / 5,
                                        // margin: EdgeInsets.only(
                                        //     left: width / 40),
                                          child: Center(
                                            child: Text(
                                              ":",
                                              // overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 80),
                                            ),
                                          )),
                                    ),
                                    Expanded(
                                      flex: 6,
                                      child: Container(
                                        // color: Colors.greenAccent,
                                        // width: width / 5,
                                          margin: EdgeInsets.only(
                                              left: width / 40),
                                          child: Text(
                                            widget.Customer_Name.toString(),
                                            // overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                color: Colour_configs
                                                    .white_clr,
                                                fontWeight: FontWeight.bold,
                                                fontSize: height / 80),
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            Container(
                              height: height/25,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Container(
                                      // color: Colors.red,
                                        margin: EdgeInsets.only(
                                            left: width / 35),
                                        child: Text(
                                          "Address",
                                          style: TextStyle(
                                              color: Colour_configs
                                                  .white_clr,
                                              fontWeight: FontWeight.bold,
                                              fontSize: height / 80),
                                        )),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      // color: Colors.blue,
                                      // width: width / 5,
                                      //   margin: EdgeInsets.only(
                                      //       left: width / 40),
                                        child: Center(
                                          child: Text(
                                            ":",
                                            // overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                color: Colour_configs
                                                    .white_clr,
                                                fontWeight: FontWeight.bold,
                                                fontSize: height / 80),
                                          ),
                                        )),
                                  ),
                                  Expanded(
                                    flex: 6,
                                    child: Container(
                                      // color: Colors.greenAccent,
                                      // width: width / 5,
                                      // height: height/20,
                                        margin: EdgeInsets.only(
                                            left: width / 40),
                                        child: Center(
                                          child: Text(
                                            widget.Address.toString(),
                                            // "QA_AL THUMAMA- HOUSE 03 - AL NAHRAWANI ST -house no 3 AL",
                                            // overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                color: Colour_configs
                                                    .white_clr,
                                                fontWeight: FontWeight.bold,
                                                fontSize: height / 80),
                                          ),
                                        )),
                                  ),
                                ],
                              ),
                            ),

                            Expanded(
                              flex: 1,
                              child: Container(
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Container(
                                        // color: Colors.red,
                                          margin: EdgeInsets.only(
                                              left: width / 35),
                                          child: Text(
                                            "Area Code",
                                            style: TextStyle(
                                                color: Colour_configs
                                                    .white_clr,
                                                fontWeight: FontWeight.bold,
                                                fontSize: height / 80),
                                          )),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        // color: Colors.blue,
                                        // width: width / 5,
                                        //   margin: EdgeInsets.only(
                                        //       left: width / 40),
                                          child: Center(
                                            child: Text(
                                              ":",
                                              // overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 80),
                                            ),
                                          )),
                                    ),
                                    Expanded(
                                      flex: 6,
                                      child: Container(
                                        // color: Colors.greenAccent,
                                        // width: width / 5,
                                          margin: EdgeInsets.only(
                                              left: width / 40),
                                          child: Text(
                                            widget.AreaCode.toString(),
                                            // overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                color: Colour_configs
                                                    .white_clr,
                                                fontWeight: FontWeight.bold,
                                                fontSize: height / 80),
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            Expanded(
                              flex: 1,
                              child: Container(
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Container(
                                        // color: Colors.red,
                                          margin: EdgeInsets.only(
                                              left: width / 35),
                                          child: Text(
                                            "Mobile No",
                                            style: TextStyle(
                                                color: Colour_configs
                                                    .white_clr,
                                                fontWeight: FontWeight.bold,
                                                fontSize: height / 80),
                                          )),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        // color: Colors.blue,
                                        // width: width / 5,
                                        //   margin: EdgeInsets.only(
                                        //       left: width / 40),
                                        // color: Colors.green,
                                          child: Center(
                                            child: Text(
                                              ":",
                                              // overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 80),
                                            ),
                                          )),
                                    ),
                                    Expanded(
                                      flex: 6,
                                      child: Container(
                                        // color: Colors.greenAccent,
                                        // width: width / 5,
                                          margin: EdgeInsets.only(
                                              left: width / 40),
                                          child: Row(
                                            children: [
                                              mobile_num_1_isthere==true ? Text(
                                                widget.Customer_Mbl_No.toString()+",",
                                                // overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    color: Colour_configs
                                                        .white_clr,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: height / 80),
                                              ) : Container(
                                                child: Text(""),
                                              ),
                                              // mobile Number 2
                                              mobile_num_2_isthere==true ? Text(
                                                widget.Mobile_num_2.toString()+",",
                                                // overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    color: Colour_configs
                                                        .white_clr,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: height / 80),
                                              ) : Container(
                                                child: Text(""),
                                              ),
                                              // mobile Number 3
                                              mobile_num_3_isthere==true ? Text(
                                                widget.Mobile_num_3.toString(),
                                                // overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    color: Colour_configs
                                                        .white_clr,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: height / 80),
                                              ) : Container(
                                                child: Text(""),
                                              ),
                                            ],
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            Visibility(
                              visible: false,
                              child: Expanded(
                                flex: 1,
                                child: Container(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 4,
                                        child: Container(
                                            margin: EdgeInsets.only(
                                                left: width / 35),
                                            child: Text(
                                              "Job Type",
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            width: width / 5,
                                            margin: EdgeInsets.only(
                                                left: width / 40),
                                            child: Text(
                                              ":",
                                              // overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),
                                      Expanded(
                                        flex: 7,
                                        child: Container(
                                            width: width / 5,
                                            margin: EdgeInsets.only(
                                                left: width / 40),
                                            child: Text(
                                              widget.JobType.toString(),
                                              // overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),

                                      // trrttr

                                      Expanded(
                                        flex: 4,
                                        child: Container(
                                            margin: EdgeInsets.only(
                                                left: width / 35),
                                            child: Text(
                                              "Job Date",
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            width: width / 5,
                                            margin: EdgeInsets.only(
                                                left: width / 40),
                                            child: Text(
                                              ":",
                                              // overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),
                                      Expanded(
                                        flex: 6,
                                        child: Container(
                                            width: width / 5,
                                            margin: EdgeInsets.only(
                                                left: width / 40),
                                            child: Text(
                                              widget.JobDate.toString(),
                                              // overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),

                                      // tysdgy
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Visibility(
                              visible: false,
                              child: Expanded(
                                flex: 1,
                                child: Container(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 4,
                                        child: Container(
                                            margin: EdgeInsets.only(
                                                left: width / 35),
                                            child: Text(
                                              "LG No",
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            width: width / 5,
                                            margin: EdgeInsets.only(
                                                left: width / 40),
                                            child: Text(
                                              ":",
                                              // overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),
                                      Expanded(
                                        flex: 7,
                                        child: Container(
                                          // width: width / 5,
                                            margin: EdgeInsets.only(
                                                left: width / 40),
                                            child: Text(
                                              widget.LGNum.toString(),
                                              // "123456789012",
                                              // overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),

                                      // Mobile Number

                                      Expanded(
                                        flex: 4,
                                        child: Container(
                                            margin: EdgeInsets.only(
                                                left: width / 35),
                                            child: Text(
                                              "Mob No",
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            width: width / 5,
                                            margin: EdgeInsets.only(
                                                left: width / 40),
                                            child: Text(
                                              ":",
                                              // overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),
                                      Expanded(
                                        flex: 6,
                                        child: Container(
                                            width: width / 5,
                                            margin: EdgeInsets.only(
                                                left: width / 40),
                                            child: Text(
                                              widget.Customer_Mbl_No
                                                  .toString(),
                                              // overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colour_configs
                                                      .white_clr,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: height / 70),
                                            )),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )),
                ),
                // SizedBox(
                //   height: height / 22,
                // ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      flex: 1,
                      child: AbsorbPointer(
                        absorbing: start_rvst_btn,
                        child: InkWell(
                          onTap: () {
                            print("start revisit clicked");
                            Change_Job_statuses(1);
                            setState(() {
                              // product_btn = false;
                              // start_rvst_btn = true;
                              // chck_in_out_btn = false;
                              // String value = Previous_visitUpdate_list
                              //             .details.length ==
                              //         0
                              //     ? "Start"
                              //     : "Revisit";
                              // print("check data : ${widget.JobNum.toString()}");
                              // AwesomeDialog(
                              //   context: context,
                              //   dialogType: DialogType.info,
                              //   animType: AnimType.rightSlide,
                              //   title: 'Info',
                              //   dismissOnTouchOutside: false,
                              //   desc:
                              //       'Do you want To ${value.toString()}..!',
                              //   btnCancelOnPress: () {},
                              //   btnOkOnPress: () {
                              //     Fluttertoast.showToast(
                              //         msg: "${value} Success Fully");
                              //   },
                              // ).show();
                            });
                          },
                          child: Container(
                            height: height / 20,
                            margin: EdgeInsets.all(width / 80),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                    Radius.circular(width / 50)),
                                color: start_rvst_btn
                                    ? Colour_configs.light_grey_clr
                                    : Colour_configs.jmbo_lgo_pink),
                            child: Center(
                              child: Text(start_revisit_str,
                                // Previous_visitUpdate_list.details.length ==
                                //         0
                                //     ? "Start"
                                //     : "Revisit",
                                style: TextStyle(
                                    color: Colour_configs.white_clr,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: AbsorbPointer(
                        absorbing: chck_in_out_btn,
                        child: InkWell(
                          onTap: () {
                            print("chck_in_out_btn enabled");
                            if (is_checkin ==true) {
                              // Change_Job_statuses(3);
                              Checkout_validation_check();
                              print("vSBdvbvjhbkjv");
                            } else {
                              print("NSDJvjb");
                              AwesomeDialog(
                                  context: context,
                                  dialogType: DialogType.info,
                                  animType: AnimType.rightSlide,
                                  title: 'Info',
                                  dismissOnTouchOutside: false,
                                  // desc: 'Data Posted Successfully...',
                                  desc: 'Do You want Update the Location to Customer Master..',
                                  // btnCancelOnPress: () {},
                                  btnOkText: "Yes",
                                  btnOkOnPress: () {
                                    _getCurrentPosition().then((value) => Update_lat_lng());
                                    setState(() {});
                                  },
                                  btnCancelText: "No",
                                  btnCancelColor: Colors.red,
                                  btnCancelOnPress: () {
                                    Change_Job_statuses(2);
                                  }
                              ).show();
                              // Change_Job_statuses(2);
                            }

                            setState(() {
                              // product_btn = false;
                              // execution_btn = false;
                              // visitupdate_btn = false;
                              // estimation_btn = false;
                              // Repair_end_btn = false;
                              // photo_btn = false;
                              // AwesomeDialog(
                              //   context: context,
                              //   dialogType: DialogType.info,
                              //   animType: AnimType.rightSlide,
                              //   title: 'Info',
                              //   dismissOnTouchOutside: false,
                              //   desc: 'Do you want To Check In..!',
                              //   btnCancelOnPress: () {},
                              //   btnOkOnPress: () {
                              //     Fluttertoast.showToast(
                              //         msg: "Check In Success Fully");
                              //   },
                              // ).show();
                            });
                          },
                          child: Container(
                            height: height / 20,
                            margin: EdgeInsets.all(width / 80),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                    Radius.circular(width / 50)),
                                color: chck_in_out_btn
                                    ? Colour_configs.light_grey_clr
                                    : Colour_configs.jmbo_lgo_pink),
                            child: Center(
                                child: Text(
                                  check_in_out_str.toString(),
                                  // "Check IN/Out",
                                  style: TextStyle(
                                      color: Colour_configs.white_clr,
                                      fontWeight: FontWeight.bold),
                                )),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: AbsorbPointer(
                        absorbing: product_btn,
                        child: InkWell(
                          onTap: () {
                            setState(() {

                              // Repair_Type_DrpTxt_cntrlr

                              print("Product clicked");

                              if (Repair_Type_DrpTxt_cntrlr.text.toString()=="" ||
                                  Repair_Type_DrpTxt_cntrlr.text.toString().toLowerCase()=="null") {
                                print("repair type has been null");
                                Fluttertoast.showToast(msg: "Update Repair Type, then try again.!!",
                                    backgroundColor: Colors.red);
                              } else {

                                // get_service_amt();

                                vsble_cntlr_detail_tab = true;
                                vsble_cntlr_default_Details = false;
                                setState(() {});

                                // vsble_cntlr_detail_tab = true;
                                // vsble_cntlr_default_Details = false;
                              }

                            });
                          },
                          child: Container(
                              height: height / 20,
                              margin: EdgeInsets.all(width / 80),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(width / 50)),
                                  color: product_btn
                                      ? Colour_configs.light_grey_clr
                                      : Colour_configs.jmbo_lgo_pink),
                              child: const Center(
                                  child: Text(
                                    "Product",
                                    style: TextStyle(
                                        color: Colour_configs.white_clr,
                                        fontWeight: FontWeight.bold),
                                  ))),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: AbsorbPointer(
                        absorbing: execution_btn,
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              print("Clicked Execution");
                              //   get_Execution_tab_SpinnerData();
                              // get_Execution_tab_SpinnerData_symptomcode();
                              /*execution_api_validation=true;
                                    Get_Execution_Data();*/

                              print("Check existing Symptom_DrpTxt_cntrlr : "
                                  +Symptom_DrpTxt_cntrlr.text.toString());

                              print("Check existing Defect_DrpTxt_cntrlr : "
                                  +Defect_DrpTxt_cntrlr.text.toString());

                              print("Check existing Repair_DrpTxt_cntrlr : "
                                  +Repair_DrpTxt_cntrlr.text.toString());

                              print("Check existing Repair_Type_DrpTxt_cntrlr : "
                                  +Repair_Type_DrpTxt_cntrlr.text.toString());


                              /*if (Symptom_DrpTxt_cntrlr.text.toString()=="" || Symptom_DrpTxt_cntrlr.text.toString()=="null" &&
                                        Defect_DrpTxt_cntrlr.text.toString()=="" || Defect_DrpTxt_cntrlr.text=="null" &&
                                        Repair_DrpTxt_cntrlr.text.toString()=="" || Repair_DrpTxt_cntrlr.text=="null" &&
                                        Repair_Type_DrpTxt_cntrlr.text.isEmpty || Repair_Type_DrpTxt_cntrlr.text=="null"
                                    ) {*/
                              if (Symptom_DrpTxt_cntrlr.text.isEmpty || Symptom_DrpTxt_cntrlr.text.toString().toLowerCase()=="null") {
                                print("Execution page Symptom_DrpTxt_cntrlr is null or empty");
                                // Symptom_DrpTxt_cntrlr
                                // Defect_DrpTxt_cntrlr
                                // Repair_DrpTxt_cntrlr
                                // Repair_Type_DrpTxt_cntrlr
                                execution_api_validation=true;
                                Get_Execution_Data();
                              } else if (Defect_DrpTxt_cntrlr.text.isEmpty || Defect_DrpTxt_cntrlr.text.toString().toLowerCase()=="null") {
                                print("Execution page Defect_DrpTxt_cntrlr is null or empty");
                                execution_api_validation=true;
                                Get_Execution_Data();
                              } else if (Repair_DrpTxt_cntrlr.text.isEmpty || Repair_DrpTxt_cntrlr.text.toString().toLowerCase()=="null") {
                                print("Execution page Repair_DrpTxt_cntrlr is null or empty");
                                execution_api_validation=true;
                                Get_Execution_Data();
                              } else if (Repair_Type_DrpTxt_cntrlr.text.isEmpty || Repair_Type_DrpTxt_cntrlr.text.toString().toLowerCase()=="null") {
                                print("Execution page Repair_Type_DrpTxt_cntrlr is null or empty");
                                execution_api_validation=true;
                                Get_Execution_Data();
                              }else {
                                setState(() {
                                  showDialog<void>(
                                    context: context,
                                    barrierDismissible: false,
                                    // user must tap button!
                                    builder: (BuildContext context) {
                                      return Dialog(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(50),
                                        ),
                                        elevation: 0,
                                        backgroundColor: Colors.transparent,
                                        child: Execution_widget(context),
                                      );
                                    },
                                  );
                                });
                              }

                            });
                          },
                          child: Container(
                            height: height / 20,
                            margin: EdgeInsets.all(width / 80),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                    Radius.circular(width / 50)),
                                color: execution_btn
                                    ? Colour_configs.light_grey_clr
                                    : Colour_configs.jmbo_lgo_pink),
                            child: const Center(
                              child: Text(
                                "Execution",
                                style: TextStyle(
                                    color: Colour_configs.white_clr,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: height / 60,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      flex: 1,
                      child: AbsorbPointer(
                        absorbing: visitupdate_btn,
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              // get_VisitUpdate_ListData();
                              // get_VisitUpdate_status();
                              // check_vsitiUpdate_prdctifdummy();
                              get_VisitUpdate_status();
                              print("Clicked Visit Update");
                            });
                          },
                          child: Container(
                              height: height / 20,
                              margin: EdgeInsets.all(width / 80),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(width / 50)),
                                  color: visitupdate_btn
                                      ? Colour_configs.light_grey_clr
                                      : Colour_configs.jmbo_lgo_pink),
                              child: const Center(
                                  child: Text(
                                    "Visit Update",
                                    style: TextStyle(
                                        color: Colour_configs.white_clr,
                                        fontWeight: FontWeight.bold),
                                  ))),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: AbsorbPointer(
                        absorbing: estimation_btn,
                        child: InkWell(
                          onTap: () {

                            check_vsitiUpdate_prdctifdummy(0);

                            // setState(() {
                            //   print("Clicked Estimation");
                            //
                            //   print("Check Repairtypee : "+Repair_Type_DrpTxt_cntrlr.text.toString());
                            //   print("Check Repair_DrpTxt_cntrlr : "+Repair_DrpTxt_cntrlr.text.toString());
                            //   print("Check widget.group : "+widget.group.toString());
                            //   print("Check widget.JobNum : "+widget.category.toString());
                            //
                            //   if (Repair_Type_DrpTxt_cntrlr.text.toString()==""
                            //       || Repair_Type_DrpTxt_cntrlr.text.toString()=="null"
                            //   || Repair_Type_DrpTxt_cntrlr.text.toString()=="0") {
                            //     // Fluttertoast.showToast(msg: "Please fill the Execution Data then try again.!!",
                            //     Fluttertoast.showToast(msg: "Please fill Repair Type in Execution and try.!!",
                            //         textColor: Colour_configs.white_clr,
                            //         fontSize: height/55,
                            //         backgroundColor: Colour_configs.red_clr);
                            //   } else if (item_group_str.toString()=="" ||
                            //       item_group_str.toString()=="null") {
                            //     Fluttertoast.showToast(msg: "Product Group didn't left Empty.!!",
                            //         textColor: Colour_configs.white_clr,
                            //         fontSize: height/55,
                            //         backgroundColor: Colour_configs.red_clr);
                            //   } else if (item_category_str.toString()=="" ||
                            //       item_category_str.toString()=="null") {
                            //     Fluttertoast.showToast(msg: "Product Category didn't left Empty.!!",
                            //         textColor: Colour_configs.white_clr,
                            //         fontSize: height/55,
                            //         backgroundColor: Colour_configs.red_clr);
                            //   } else {
                            //
                            //     estimation_checkinjob_valid();
                            //
                            //    /* Navigator.push(
                            //         context,
                            //         MaterialPageRoute(
                            //             builder: (builder) =>
                            //                 Estimation_Tab(
                            //                   *//*Category: widget.category
                            //                       .toString(),*//*
                            //                   Category: item_category_str,
                            //                   *//*Group:
                            //                   widget.group.toString(),*//*
                            //                   Group: item_group_str,
                            //                   *//*Selected_Repair_Type:
                            //                       Selected_Rpair_Type_List
                            //                           .toString(),*//*
                            //                   Selected_Repair_Type:
                            //                   Repair_Type_DrpTxt_cntrlr.text.toString(),
                            //                   jobNo: widget.JobNum.toString(),
                            //                   DocEntry: widget.DocEntry.toString(),
                            //                 ItemCode: item_code_str,)));*/
                            //
                            //
                            //
                            //   }
                            //
                            //   // showDialog<void>(
                            //   //   context: context,
                            //   //   barrierDismissible: false,
                            //   //   // user must tap button!
                            //   //   builder: (BuildContext context) {
                            //   //     return Dialog(
                            //   //       shape: RoundedRectangleBorder(
                            //   //         borderRadius:
                            //   //             BorderRadius.circular(50),
                            //   //       ),
                            //   //       elevation: 0,
                            //   //       backgroundColor: Colors.transparent,
                            //   //       child: Estimation_Screen(context),
                            //   //     );
                            //   //   },
                            //   // );
                            // });

                          },
                          child: Container(
                              height: height / 20,
                              margin: EdgeInsets.all(width / 80),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(width / 50)),
                                  color: estimation_btn
                                      ? Colour_configs.light_grey_clr
                                      : Colour_configs.jmbo_lgo_pink),
                              child: const Center(
                                  child: Text(
                                    "Estimation",
                                    style: TextStyle(
                                        color: Colour_configs.white_clr,
                                        fontWeight: FontWeight.bold),
                                  ))),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: AbsorbPointer(
                        absorbing: photo_btn,
                        child: InkWell(
                          onTap: () async {

                            get_previous_Image_data();

                            /*showDialog<void>(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (BuildContext context) {
                                      return Dialog(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(50),
                                        ),
                                        elevation: 0,
                                        backgroundColor: Colors.transparent,
                                        child: Photo_Screen(context),
                                      );
                                    },
                                  );*/
                          },
                          child: Container(
                              height: height / 20,
                              margin: EdgeInsets.all(width / 80),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(width / 50)),
                                  color: photo_btn
                                      ? Colour_configs.light_grey_clr
                                      : Colour_configs.jmbo_lgo_pink),
                              child: const Center(
                                  child: Text(
                                    "Photo",
                                    style: TextStyle(
                                        color: Colour_configs.white_clr,
                                        fontWeight: FontWeight.bold),
                                  ))),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: AbsorbPointer(
                        absorbing: Repair_end_btn,
                        child: InkWell(
                          onTap: () {
                            print("Repair End Clicked");
                            print("Symptom_DrpTxt_cntrlr : "+Symptom_DrpTxt_cntrlr.text.toString());
                            print("Defect_DrpTxt_cntrlr : "+Defect_DrpTxt_cntrlr.text.toString());
                            print("Repair_Type_DrpTxt_cntrlr : "+Repair_DrpTxt_cntrlr.text.toString());
                            print("Repair_Type_DrpTxt_cntrlr : "+Repair_Type_DrpTxt_cntrlr.text.toString());

                            /*if (Symptom_DrpTxt_cntrlr.text == "" ||
                                      Symptom_DrpTxt_cntrlr.text == "null" &&
                                          Defect_DrpTxt_cntrlr.text == "" ||
                                      Defect_DrpTxt_cntrlr.text == "null" &&
                                          Repair_DrpTxt_cntrlr.text == "" ||
                                      Repair_DrpTxt_cntrlr.text == "null" &&
                                          Repair_Type_DrpTxt_cntrlr.text == "" ||
                                      Repair_Type_DrpTxt_cntrlr.text == "null") {
                                    // Fluttertoast.showToast(
                                    //     msg: "Execution Data's Already Updated.!!");
                                    // Fluttertoast.showToast(
                                    //     msg: "Please Select all field, then try again.!!");
                                    Fluttertoast.showToast(
                                        msg: "Please Select Execution all field, then try again.!!");
                                  } else {
                                    // Navigator.of(context);
                                    Repair_End_Update_Data();
                                  }*/

                            /* if (Symptom_DrpTxt_cntrlr.text == "" ||
                                      Symptom_DrpTxt_cntrlr.text == "null") {
                                    // Fluttertoast.showToast(
                                    //     msg: "Execution Data's Already Updated.!!");
                                    // Fluttertoast.showToast(
                                    //     msg: "Please Select all field, then try again.!!");
                                    Fluttertoast.showToast(
                                        msg: "Please Select Execution all field, then try again.!!");
                                  } else if (Defect_DrpTxt_cntrlr.text == "" ||
                                      Defect_DrpTxt_cntrlr.text == "null") {
                                    Fluttertoast.showToast(
                                        msg: "Please Select Execution all field, then try again.!!");
                                  } else if (Repair_DrpTxt_cntrlr.text == "" ||
                                      Repair_DrpTxt_cntrlr.text == "null") {
                                    Fluttertoast.showToast(
                                        msg: "Please Select Execution all field, then try again.!!");
                                  } else if (Repair_Type_DrpTxt_cntrlr.text == "" ||
                                      Repair_Type_DrpTxt_cntrlr.text == "null") {
                                    Fluttertoast.showToast(
                                        msg: "Please Select Execution all field, then try again.!!");
                                  } else {
                                    // Navigator.of(context);
                                    // Repair_End_Update_Data();
                                    // Repair_End_Bckend();
                                    repairEnd_validation_checkifA();
                                  }*/


                            if (Repair_Type_DrpTxt_cntrlr.text.toString() == "" ||
                                Repair_Type_DrpTxt_cntrlr.text.toString().toLowerCase() == "null") {

                              Fluttertoast.showToast(msg: "Please Update Service Type.!!",
                                  backgroundColor: Colors.red);

                            } else {
                              // repairEnd_validation_checkifA();
                              repair_end_visit_validation = true;
                              // Checkout_validation_check();
                              check_vsitiUpdate_prdctifdummy(1);
                            }

                            // Repair_End_Update_Data();
                          },
                          child: Container(
                              height: height / 20,
                              margin: EdgeInsets.all(width / 80),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(width / 50)),
                                  color: Repair_end_btn
                                      ? Colour_configs.light_grey_clr
                                      : Colour_configs.jmbo_lgo_pink),
                              child: const Center(
                                  child: Text(
                                    "Repair End",
                                    style: TextStyle(
                                        color: Colour_configs.white_clr,
                                        fontWeight: FontWeight.bold),
                                  ))),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: height / 30,
                ),

                // Product Detail  (Default)

                Visibility(
                  visible: vsble_cntlr_default_Details,
                  child: Container(
                    child: Column(
                      children: [
                        Container(
                          width: width,
                          height: height / 30,
                          margin: EdgeInsets.only(left: width / 30),
                          child: Text(
                            "Product Details",
                            style: TextStyle(
                                color: Colour_configs.black_clr,
                                fontSize: width / 20,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        // SizedBox(
                        //   height: height / 55,
                        // ),
                        Visibility(
                          visible: false,
                          child: Container(
                            width: width,
                            height: height / 30,
                            margin: EdgeInsets.only(left: width / 30),
                            child: Text(
                              "Model",
                              style: TextStyle(
                                  color: Colour_configs.black_clr,
                                  fontSize: width / 20,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: height / 55,
                        ),
                        Row(
                          children: [
                            Flexible(
                              flex: 3,
                              child: Container(
                                height: height / 30,
                                width: width,
                                margin: EdgeInsets.only(left: width / 30),
                                child: Text(
                                  "Item Code",
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                            Flexible(
                              flex: 1,
                              child: Container(
                                height: height / 30,
                                child: Text(
                                  " :",
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                            Flexible(
                              flex: 9,
                              child: Container(
                                width: width,
                                height: height / 30,
                                margin: EdgeInsets.only(left: width / 30),
                                child: Text(
                                  // widget.item_cde.toString(),
                                  item_code_str.toString(),
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Visibility(
                          visible: false,
                          child: Row(
                            children: [
                              Flexible(
                                flex: 3,
                                child: Container(
                                  height: height / 30,
                                  width: width,
                                  margin: EdgeInsets.only(left: width / 30),
                                  child: Text(
                                    "Item Desc",
                                    style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontSize: width / 25,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                              Flexible(
                                flex: 1,
                                child: Container(
                                  height: height / 30,
                                  child: Text(
                                    " :",
                                    style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontSize: width / 25,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                              Flexible(
                                flex: 9,
                                child: Container(
                                  width: width,
                                  height: height / 30,
                                  margin: EdgeInsets.only(left: width / 30),
                                  child: Text(
                                    widget.item_desc.toString(),
                                    style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontSize: width / 25,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Flexible(
                              flex: 3,
                              child: Container(
                                height: height / 30,
                                width: width,
                                margin: EdgeInsets.only(left: width / 30),
                                child: Text(
                                  "Model",
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                            Flexible(
                              flex: 1,
                              child: Container(
                                height: height / 30,
                                child: Text(
                                  " :",
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                            Flexible(
                              flex: 9,
                              child: Container(
                                width: width,
                                height: height / 30,
                                margin: EdgeInsets.only(left: width / 30),
                                child: Text(
                                  // widget.item_model.toString(),
                                  item_model_str.toString(),
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Flexible(
                              flex: 3,
                              child: Container(
                                height: height / 30,
                                width: width,
                                margin: EdgeInsets.only(left: width / 30),
                                child: Text(
                                  "Category",
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                            Flexible(
                              flex: 1,
                              child: Container(
                                height: height / 30,
                                child: Text(
                                  " :",
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                            Flexible(
                              flex: 9,
                              child: Container(
                                width: width,
                                height: height / 30,
                                margin: EdgeInsets.only(left: width / 30),
                                child: Text(
                                  // widget.category.toString(),
                                  item_category_str.toString(),
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Flexible(
                              flex: 3,
                              child: Container(
                                height: height / 30,
                                width: width,
                                margin: EdgeInsets.only(left: width / 30),
                                child: Text(
                                  "Group",
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                            Flexible(
                              flex: 1,
                              child: Container(
                                height: height / 30,
                                child: Text(
                                  " :",
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                            Flexible(
                              flex: 9,
                              child: Container(
                                width: width,
                                height: height / 30,
                                margin: EdgeInsets.only(left: width / 30),
                                child: Text(
                                  // widget.group.toString(),
                                  item_group_str.toString(),
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          // crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Flexible(
                              flex: 3,
                              child: Container(
                                height: height / 40,
                                // height: height / 18,
                                // alignment: Alignment.centerLeft,
                                width: width,
                                margin: EdgeInsets.only(left: width / 30),
                                child: Text(
                                  "Compliant",
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                            Flexible(
                              flex: 1,
                              child: Container(
                                // color: Colors.blue,
                                height: height / 30,
                                // height: height / 18,
                                // alignment: Alignment.centerLeft,
                                margin: EdgeInsets.only(top: 5),
                                child: Text(
                                  " :",
                                  style: TextStyle(
                                      color: Colour_configs.black_clr,
                                      fontSize: width / 25,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),



                            Flexible(
                              flex: 9,
                              child: Container(
                                // color: Colors.cyanAccent,
                                alignment: Alignment.centerLeft,
                                width: width,
                                // height: height / 30,
                                height: height / 18,
                                margin: EdgeInsets.only(left: width / 30),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.vertical,
                                  child: Text(
                                    // widget.Compliant.toString(),
                                    textAlign: TextAlign.left,
                                    item_compliant_str.toString(),
                                    // "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
                                    // +"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
                                    style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontSize: width / 29,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                            ),



                            /*Flexible(
                                    flex: 9,
                                    child: Container(
                                      color: Colors.cyanAccent,
                                      alignment: Alignment.centerLeft,
                                      width: width,
                                      // height: height / 30,
                                      height: height / 18,
                                      margin: EdgeInsets.only(left: width / 30),
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.vertical,
                                        child: Text(
                                          // widget.Compliant.toString(),
                                          textAlign: TextAlign.left,
                                            item_compliant_str.toString(),
                                          //   "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
                                          //   +"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
                                          style: TextStyle(
                                              color: Colour_configs.black_clr,
                                              fontSize: width / 29,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                    ),
                                  ),*/
                          ],
                        ),
                        SizedBox(height: height/45,),
                        Container(
                          height: height / 8,
                          width: width,
                          margin: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colour_configs.light_grey_clr)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Container(
                                  // color: Colors.teal,
                                  width: width,
                                  margin: const EdgeInsets.only(
                                      top: 8, left: 8),
                                  child: const Text(
                                    "Technical Remarks",
                                    style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 4,
                                child: Container(
                                  // color: Colors.blue,
                                  width: width,
                                  margin: const EdgeInsets.only(
                                      top: 0, right: 8, left: 8),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    child: TextField(
                                      controller: df_pdt_tchnician_rmrk,
                                      showCursor: true,
                                      // minLines: 1,
                                      maxLines: 4,
                                      enabled: false,
                                      readOnly: true,

                                      cursorColor:
                                      Colour_configs.jmbo_lgo_pink,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        errorBorder: InputBorder.none,
                                        disabledBorder: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Product Detail  (Product Click to view details)

                Visibility(
                  visible: vsble_cntlr_detail_tab,
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: Colour_configs.black_clr, width: 1),
                        borderRadius:
                        BorderRadius.all(Radius.circular(width / 50))),
                    child: Column(
                      children: [
                        Container(
                          width: width,
                          height: height / 30,
                          margin: EdgeInsets.only(left: width / 30),
                          child: Text(
                            "Product Details",
                            style: TextStyle(
                                color: Colour_configs.black_clr,
                                fontSize: width / 20,
                                fontWeight: FontWeight.bold),
                          ),
                        ),

                        // Group
                        SizedBox(
                          // height: height / 55,
                          height: 3,
                        ),
                        Container(
                          width: width,
                          // height: height / 53,
                          margin: EdgeInsets.only(left: width / 30),
                          child: Text(
                            "Select Group",
                            style: TextStyle(
                                color: Colour_configs.black_clr,
                                fontSize: width / 28,
                                fontWeight: FontWeight.normal),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(
                            left: width / 60,
                            right: width / 60,
                          ),
                          child: Center(
                            child: Container(
                              height: height / 18,
                              // margin: EdgeInsets.only(
                              //   left: 0, right: 0, top: height / 60),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius:
                                BorderRadius.circular(width / 25),
                              ),


                              /// Old DropDown
                              /*child: TypeAheadFormField(
                                      textFieldConfiguration:
                                      TextFieldConfiguration(
                                        enabled: true,
                                        controller:
                                        this.Product_group_DrpTxt_cntrlr,
                                        keyboardType: TextInputType.text,
                                        decoration: InputDecoration(
                                          suffixIcon:
                                          Icon(Icons.keyboard_arrow_down),
                                          // labelText: 'Select Product Model',
                                          hintText: "Select Product Group",
                                          hintStyle: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 16.0,
                                          ),
                                          contentPadding:
                                          EdgeInsets.only(bottom: 4, left: 8),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(width / 25),
                                          ),
                                        ),
                                      ),
                                      suggestionsCallback: (pattern) {
                                        return Drp_Dwn_Product_group.getSuggestions(
                                            pattern);
                                      },
                                      itemBuilder: (context, suggestion) {
                                        return ListTile(
                                          title: Text(suggestion.toString()),
                                        );
                                      },
                                      transitionBuilder:
                                          (context, suggestionsBox, controller) {
                                        return suggestionsBox;
                                      },
                                      onSuggestionSelected: (suggestion) {
                                        setState(() {
                                          Selected_Product_Group_data =
                                              suggestion.toString();

                                          // get_product_details_data();

                                          get_product_model_spinnerData();



                                          // for (int i = 0;
                                          //     i < addTruckModel.truckType!.length;
                                          //     i++) {
                                          //   print('ew' +
                                          //       addTruckModel
                                          //           .truckType![i].truckTypeName
                                          //           .toString());
                                          //   if (dropvalue ==
                                          //       addTruckModel
                                          //           .truckType![i].truckTypeName
                                          //           .toString()) {
                                          //     trucktypeid = addTruckModel
                                          //         .truckType![i].truckTypeCode
                                          //         .toString();
                                          //     print(
                                          //         'eew' + trucktypeid.toString());
                                          //   }
                                          // }
                                        });

                                        Product_group_DrpTxt_cntrlr.text =
                                            suggestion.toString();
                                      },
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'Please select Defect';
                                        } else
                                          return 'nothing';
                                      },
                                      // onSaved: (value) => this._selectedCity = value,
                                    ),*/


                              child: Autocomplete<Product_Group_DrpDwn_Model>(

                                optionsBuilder: (TextEditingValue textEditingValue) {
                                  return product_Dtl_group_drpden_list.details.where((Product_Group_DrpDwn_Model model) =>
                                      model.group.toString().toLowerCase().trim().contains(textEditingValue.text.toString().toLowerCase().trim())).toList();
                                },

                                displayStringForOption: (Product_Group_DrpDwn_Model components) => components.group.toString(),

                                fieldViewBuilder: (BuildContext context,
                                    TextEditingController fieldCntrlr, FocusNode fieldFocus, VoidCallback onfieldSubmited){

                                  fieldCntrlr.text = Product_group_DrpTxt_cntrlr.text.toString();
                                  // setState(() {});

                                  return TextField(
                                    decoration: InputDecoration(
                                      suffixIcon:
                                      Icon(Icons.keyboard_arrow_down),
                                      // labelText: 'Select Product Model',
                                      hintText: "Select Product Group",
                                      hintStyle: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 16.0,
                                      ),
                                      contentPadding:
                                      EdgeInsets.only(bottom: 4, left: 8),
                                      border: OutlineInputBorder(
                                        borderRadius:
                                        BorderRadius.circular(width / 25),
                                      ),
                                    ),
                                    controller: fieldCntrlr,
                                    // controller: Product_group_DrpTxt_cntrlr,
                                    focusNode: fieldFocus,
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  );
                                },

                                onSelected: (Product_Group_DrpDwn_Model selectedValue){
                                  print("Selected : ${selectedValue.group}");

                                  Product_group_DrpTxt_cntrlr.text =
                                      selectedValue.group.toString();

                                  setState(() {
                                    Selected_Product_Group_data =
                                        selectedValue.group.toString();

                                    // get_product_details_data();

                                    get_product_model_spinnerData();



                                    // for (int i = 0;
                                    //     i < addTruckModel.truckType!.length;
                                    //     i++) {
                                    //   print('ew' +
                                    //       addTruckModel
                                    //           .truckType![i].truckTypeName
                                    //           .toString());
                                    //   if (dropvalue ==
                                    //       addTruckModel
                                    //           .truckType![i].truckTypeName
                                    //           .toString()) {
                                    //     trucktypeid = addTruckModel
                                    //         .truckType![i].truckTypeCode
                                    //         .toString();
                                    //     print(
                                    //         'eew' + trucktypeid.toString());
                                    //   }
                                    // }
                                  });

                                  // Product_group_DrpTxt_cntrlr.text =
                                  //     selectedValue.group.toString();

                                },

                                optionsViewBuilder: (BuildContext context,
                                    AutocompleteOnSelected<Product_Group_DrpDwn_Model> onSelected,
                                    Iterable<Product_Group_DrpDwn_Model> componentsList) {

                                  return Align(
                                    alignment: Alignment.topLeft,
                                    child: Material(
                                      child: Container(
                                        width: width/1.080,
                                        // color: ColorsValue.primaryColor,
                                        child: ListView.builder(
                                            padding: EdgeInsets.all(10),
                                            // itemCount: seriesComponents.length,
                                            itemCount: componentsList.length,
                                            itemBuilder: (BuildContext context, int index) {

                                              final Product_Group_DrpDwn_Model option =
                                              componentsList.elementAt(index);

                                              return GestureDetector(
                                                onTap: () {
                                                  onSelected(option);
                                                },
                                                child: ListTile(
                                                  title: Text(option.group.toString(),
                                                    style: TextStyle(
                                                      fontWeight: FontWeight.w500,
                                                    ),),
                                                ),
                                              );

                                            }),
                                      ),
                                    ),
                                  );

                                },
                              ),



                            ),
                          ),
                        ),






                        /*Container(
                                  margin: EdgeInsets.only(
                                    left: width / 60,
                                    right: width / 60,
                                  ),
                                  child: Center(
                                      child: Container(
                                        height: height / 18,
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade200,
                                          borderRadius:
                                          BorderRadius.circular(width / 25),
                                        ),
                                        margin: EdgeInsets.only(
                                            left: 0,
                                            right: 0,
                                            top: height / 60),
                                        child: Autocomplete<Product_Group_DrpDwn_Model>(

                                          optionsBuilder: (TextEditingValue textEditingValue) {
                                            return product_Dtl_group_drpden_list.details.where((Product_Group_DrpDwn_Model model) =>
                                            model.group.toString().toLowerCase().trim().contains(textEditingValue.text.toString().toLowerCase().trim())).toList();
                                          },

                                          displayStringForOption: (Product_Group_DrpDwn_Model components) => components.group.toString(),

                                          fieldViewBuilder: (BuildContext context,
                                              TextEditingController fieldCntrlr, FocusNode fieldFocus, VoidCallback onfieldSubmited){

                                            return TextField(
                                              decoration: InputDecoration(
                                                suffixIcon:
                                                Icon(Icons.keyboard_arrow_down),
                                                // labelText: 'Select Product Model',
                                                hintText: "Select Product Group",
                                                hintStyle: TextStyle(
                                                  color: Colors.grey[600],
                                                  fontSize: 16.0,
                                                ),
                                                contentPadding:
                                                EdgeInsets.only(bottom: 4, left: 8),
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(width / 25),
                                                ),
                                              ),
                                              controller: fieldCntrlr,
                                              focusNode: fieldFocus,
                                              style: TextStyle(fontWeight: FontWeight.bold),
                                            );
                                          },

                                          onSelected: (Product_Group_DrpDwn_Model selectedValue){
                                            print("Selected : ${selectedValue.group}");

                                            Product_group_DrpTxt_cntrlr.text = selectedValue.group.toString();

                                            setState(() {

                                              Selected_Product_Group_data =
                                                  selectedValue.group.toString();

                                              get_product_model_spinnerData();

                                            });

                                          },

                                          optionsViewBuilder: (BuildContext context,
                                              AutocompleteOnSelected<Product_Group_DrpDwn_Model> onSelected,
                                              Iterable<Product_Group_DrpDwn_Model> componentsList) {

                                            return Align(
                                              alignment: Alignment.topLeft,
                                              child: Material(
                                                child: Container(
                                                  width: width/1.080,
                                                  // color: ColorsValue.primaryColor,
                                                  child: ListView.builder(
                                                      padding: EdgeInsets.all(10),
                                                      // itemCount: seriesComponents.length,
                                                      itemCount: componentsList.length,
                                                      itemBuilder: (BuildContext context, int index) {
                                                        final Product_Group_DrpDwn_Model option =
                                                        componentsList.elementAt(index);

                                                        return GestureDetector(
                                                          onTap: () {
                                                            onSelected(option);
                                                          },
                                                          child: ListTile(
                                                            title: Text(option.group.toString(),
                                                              style: TextStyle(
                                                                fontWeight: FontWeight.w500,
                                                              ),),
                                                          ),
                                                        );

                                                      }),
                                                ),
                                              ),
                                            );

                                          },
                                        ),
                                      ))),*/




                        // Model
                        SizedBox(
                          // height: height / 60,
                          height: 5,
                        ),

                        /// Select Model Dropdown Widget
                        Container(
                          width: width,
                          // height: height / 53,
                          margin: EdgeInsets.only(left: width / 30),
                          child: Text(
                            "Select Model",
                            style: TextStyle(
                                color: Colour_configs.black_clr,
                                fontSize: width / 28,
                                fontWeight: FontWeight.normal),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(
                            left: width / 60,
                            right: width / 60,
                          ),
                          child: Center(
                            child: Container(
                              height: height / 18,
                              // margin: EdgeInsets.only(
                              //     left: 0, right: 0, top: height / 60),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius:
                                BorderRadius.circular(width / 25),
                              ),

                              // Old DropDown
                              /*child: TypeAheadFormField(
                                      textFieldConfiguration:
                                          TextFieldConfiguration(
                                        enabled: true,
                                        controller:
                                            this.Product_mdl_DrpTxt_cntrlr,
                                        keyboardType: TextInputType.text,
                                        decoration: InputDecoration(
                                          suffixIcon:
                                              Icon(Icons.keyboard_arrow_down),
                                          // labelText: 'Select Product Model',
                                          hintText: "Select Product Model",
                                          hintStyle: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 16.0,
                                          ),
                                          contentPadding:
                                              EdgeInsets.only(bottom: 4, left: 8),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(width / 25),
                                          ),
                                        ),
                                      ),
                                      suggestionsCallback: (pattern) {
                                        return BackendService.getSuggestions(
                                            pattern);
                                      },

                                      itemBuilder: (context, suggestion) {
                                        return ListTile(
                                          title: Text(suggestion.toString()),
                                        );
                                      },

                                      transitionBuilder:
                                          (context, suggestionsBox, controller) {
                                        return suggestionsBox;
                                      },

                                      onSuggestionSelected: (suggestion) {
                                        setState(() {
                                          Selected_Product_Model_data =
                                              suggestion.toString();
                                          // Product_submit_BTN = false;
                                          // Product_cancel_BTN = false;
                                          get_product_details_data();
                                          // for (int i = 0;
                                          //     i < addTruckModel.truckType!.length;
                                          //     i++) {
                                          //   print('ew' +
                                          //       addTruckModel
                                          //           .truckType![i].truckTypeName
                                          //           .toString());
                                          //   if (dropvalue ==
                                          //       addTruckModel
                                          //           .truckType![i].truckTypeName
                                          //           .toString()) {
                                          //     trucktypeid = addTruckModel
                                          //         .truckType![i].truckTypeCode
                                          //         .toString();
                                          //     print(
                                          //         'eew' + trucktypeid.toString());
                                          //   }
                                          // }
                                        });

                                        Product_mdl_DrpTxt_cntrlr.text =
                                            suggestion.toString();
                                      },

                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'Please select Defect';
                                        } else
                                          return 'nothing';
                                      },
                                      // onSaved: (value) => this._selectedCity = value,
                                    ),*/

                              child: Autocomplete<Product_Spinner_Model>(

                                optionsBuilder: (TextEditingValue textEditingValue) {
                                  return Product_Spinner_list.details.where((Product_Spinner_Model model) =>
                                      model.modelCode.toString().toLowerCase().trim().contains(textEditingValue.text.toString().toLowerCase().trim())).toList();
                                },

                                displayStringForOption: (Product_Spinner_Model components) => components.modelCode.toString(),

                                fieldViewBuilder: (BuildContext context,
                                    TextEditingController fieldCntrlr, FocusNode fieldFocus, VoidCallback onfieldSubmited){
                                  fieldCntrlr.text = Product_mdl_DrpTxt_cntrlr.text.toString();
                                  return TextField(
                                    decoration: InputDecoration(
                                      suffixIcon:
                                      Icon(Icons.keyboard_arrow_down),
                                      // labelText: 'Select Product Model',
                                      hintText: "Select Product Model",
                                      hintStyle: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 16.0,
                                      ),
                                      contentPadding:
                                      EdgeInsets.only(bottom: 4, left: 8),
                                      border: OutlineInputBorder(
                                        borderRadius:
                                        BorderRadius.circular(width / 25),
                                      ),
                                    ),
                                    controller: fieldCntrlr,
                                    focusNode: fieldFocus,
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  );
                                },

                                onSelected: (Product_Spinner_Model selectedValue){
                                  print("Selected : ${selectedValue.modelCode}");

                                  Selected_Product_Model_data =
                                      selectedValue.modelCode.toString();

                                  setState(() {
                                    Product_mdl_DrpTxt_cntrlr.text =
                                        selectedValue.modelCode.toString();
                                    // Product_submit_BTN = false;
                                    // Product_cancel_BTN = false;
                                    get_product_details_data();
                                    // for (int i = 0;
                                    //     i < addTruckModel.truckType!.length;
                                    //     i++) {
                                    //   print('ew' +
                                    //       addTruckModel
                                    //           .truckType![i].truckTypeName
                                    //           .toString());
                                    //   if (dropvalue ==
                                    //       addTruckModel
                                    //           .truckType![i].truckTypeName
                                    //           .toString()) {
                                    //     trucktypeid = addTruckModel
                                    //         .truckType![i].truckTypeCode
                                    //         .toString();
                                    //     print(
                                    //         'eew' + trucktypeid.toString());
                                    //   }
                                    // }
                                  });

                                  // Product_mdl_DrpTxt_cntrlr.text =
                                  //     selectedValue.modelCode.toString();

                                },

                                optionsViewBuilder: (BuildContext context,
                                    AutocompleteOnSelected<Product_Spinner_Model> onSelected,
                                    Iterable<Product_Spinner_Model> componentsList) {

                                  return Align(
                                    alignment: Alignment.topLeft,
                                    child: Material(
                                      child: Container(
                                        width: width/1.080,
                                        // color: ColorsValue.primaryColor,
                                        child: ListView.builder(
                                            padding: EdgeInsets.all(10),
                                            // itemCount: seriesComponents.length,
                                            itemCount: componentsList.length,
                                            itemBuilder: (BuildContext context, int index) {

                                              final Product_Spinner_Model option =
                                              componentsList.elementAt(index);

                                              return GestureDetector(
                                                onTap: () {
                                                  onSelected(option);
                                                },
                                                child: ListTile(
                                                  title: Text(option.modelCode.toString(),
                                                    style: TextStyle(
                                                      fontWeight: FontWeight.w500,
                                                    ),),
                                                ),
                                              );

                                            }),
                                      ),
                                    ),
                                  );

                                },
                              ),

                            ),
                          ),
                        ),

                        // Model Text Widgets
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Container(
                                    margin: EdgeInsets.only(
                                      // top: height / 90,
                                        top: 5,
                                        left: width / 35),
                                    child: Text(
                                      "Model",
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontWeight: FontWeight.bold,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              ),
                              Expanded(
                                flex: 1,
                                child: Container(
                                    margin: EdgeInsets.only(
                                      // top: height / 45,
                                        top: 5,
                                        left: width / 35),
                                    child: Text(
                                      ":",
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontWeight: FontWeight.bold,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              ),
                              Expanded(
                                flex: 6,
                                child: Container(
                                    width: width / 5,
                                    margin: EdgeInsets.only(
                                      // top: height / 45,
                                        top: 5,
                                        left: width / 40),
                                    child: Text(
                                      // widget.item_model.toString(),
                                      Selected_Product_Model_data
                                          .toString(),
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              ),
                            ],
                          ),
                        ),

                        // Brand Text Widgets
                        Container(
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Container(
                                    margin: EdgeInsets.only(
                                      // top: height / 45,
                                        top: 5,
                                        left: width / 35),
                                    child: Text(
                                      "Brand",
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontWeight: FontWeight.bold,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              ),
                              Expanded(
                                flex: 1,
                                child: Container(
                                    margin: EdgeInsets.only(
                                      // top: height / 45,
                                        top: 5,
                                        left: width / 35),
                                    child: Text(
                                      ":",
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontWeight: FontWeight.bold,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              ),
                              Expanded(
                                flex: 6,
                                child: Container(
                                    width: width / 4.4,
                                    margin: EdgeInsets.only(
                                      // top: height / 45,
                                        top: 5,
                                        left: width / 50),
                                    child: Text(
                                      // widget.item_brand.toString(),
                                      prdt_slct_Brand.toString(),
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              )
                            ],
                          ),
                        ),

                        // Category Text Widgets
                        Container(
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Container(
                                    margin: EdgeInsets.only(
                                      // top: height / 45,
                                        top: 5,
                                        left: width / 35),
                                    child: Text(
                                      "Category",
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontWeight: FontWeight.bold,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              ),
                              Expanded(
                                flex: 1,
                                child: Container(
                                    margin: EdgeInsets.only(
                                      // top: height / 45,
                                        top: 5,
                                        left: width / 35),
                                    child: Text(
                                      ":",
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontWeight: FontWeight.bold,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              ),
                              Expanded(
                                flex: 6,
                                child: Container(
                                    width: width / 5,
                                    margin: EdgeInsets.only(
                                      // top: height / 45,
                                        top: 5,
                                        left: width / 40),
                                    child: Text(
                                      // widget.category.toString(),
                                      prdt_slct_Category.toString(),
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              ),
                            ],
                          ),
                        ),

                        // Group Text Widgets
                        Container(
                          margin: const EdgeInsets.all(0),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Container(
                                    margin: EdgeInsets.only(
                                      // top: height / 45,
                                        top: 5,
                                        left: width / 35),
                                    child: Text(
                                      "Group",
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontWeight: FontWeight.bold,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              ),
                              Expanded(
                                flex: 1,
                                child: Container(
                                    margin: EdgeInsets.only(
                                      // top: height / 45,
                                        top: 5,
                                        left: width / 35),
                                    child: Text(
                                      ":",
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontWeight: FontWeight.bold,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              ),
                              Expanded(
                                flex: 6,
                                child: Container(
                                    width: width / 4.4,
                                    margin: EdgeInsets.only(
                                      // top: height / 45,
                                        top: 5,
                                        left: width / 50),
                                    child: Text(
                                      // widget.group.toString(),
                                      prdt_slct_Group,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontSize: width / 28,
                                      ),
                                    )),
                              )
                            ],
                          ),
                        ),


                        Visibility(
                          visible: false,
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                flex: 1,
                                child: Container(
                                  child: Row(
                                    children: [
                                      Container(
                                          margin: EdgeInsets.only(
                                              top: height / 45,
                                              left: width / 35),
                                          child: Text(
                                            "Model :",
                                            style: TextStyle(
                                              color:
                                              Colour_configs.black_clr,
                                              fontWeight: FontWeight.bold,
                                              fontSize: width / 28,
                                            ),
                                          )),
                                      Container(
                                          width: width / 5,
                                          margin: EdgeInsets.only(
                                              top: height / 45,
                                              left: width / 40),
                                          child: Text(
                                            // widget.item_model.toString(),
                                            Selected_Product_Model_data
                                                .toString(),
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color:
                                              Colour_configs.black_clr,
                                              fontSize: width / 28,
                                            ),
                                          )),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  child: Row(
                                    children: [
                                      Container(
                                          margin: EdgeInsets.only(
                                            top: height / 45,
                                          ),
                                          child: Text(
                                            "Brand :",
                                            style: TextStyle(
                                              color:
                                              Colour_configs.black_clr,
                                              fontWeight: FontWeight.bold,
                                              fontSize: width / 28,
                                            ),
                                          )),
                                      Container(
                                          width: width / 4.4,
                                          margin: EdgeInsets.only(
                                              top: height / 45,
                                              left: width / 50),
                                          child: Text(
                                            // widget.item_brand.toString(),
                                            prdt_slct_Brand.toString(),
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color:
                                              Colour_configs.black_clr,
                                              fontSize: width / 28,
                                            ),
                                          ))
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Visibility(
                          visible: false,
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                flex: 1,
                                child: Container(
                                  child: Row(
                                    children: [
                                      Container(
                                          margin: EdgeInsets.only(
                                              top: height / 45,
                                              left: width / 35),
                                          child: Text(
                                            "Category :",
                                            style: TextStyle(
                                              color:
                                              Colour_configs.black_clr,
                                              fontWeight: FontWeight.bold,
                                              fontSize: width / 28,
                                            ),
                                          )),
                                      Container(
                                          width: width / 5,
                                          margin: EdgeInsets.only(
                                              top: height / 45,
                                              left: width / 40),
                                          child: Text(
                                            // widget.category.toString(),
                                            prdt_slct_Category.toString(),
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color:
                                              Colour_configs.black_clr,
                                              fontSize: width / 28,
                                            ),
                                          )),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  margin: const EdgeInsets.all(0),
                                  child: Row(
                                    children: [
                                      Container(
                                          margin: EdgeInsets.only(
                                            top: height / 45,
                                          ),
                                          child: Text(
                                            "Group :",
                                            style: TextStyle(
                                              color:
                                              Colour_configs.black_clr,
                                              fontWeight: FontWeight.bold,
                                              fontSize: width / 28,
                                            ),
                                          )),
                                      Container(
                                          width: width / 4.4,
                                          margin: EdgeInsets.only(
                                              top: height / 45,
                                              left: width / 50),
                                          child: Text(
                                            // widget.group.toString(),
                                            prdt_slct_Group,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color:
                                              Colour_configs.black_clr,
                                              fontSize: width / 28,
                                            ),
                                          ))
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          // height: height / 85,
                          height: 10,
                        ),
                        Container(
                          height: height / 12,
                          width: width,
                          // margin: const EdgeInsets.all(8),
                          margin: const EdgeInsets.only(left: 8,right: 8,bottom: 8),
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colour_configs.light_grey_clr),
                              borderRadius: BorderRadius.all(
                                  Radius.circular(width / 50))),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Container(
                                  // color: Colors.teal,
                                  width: width,
                                  margin: const EdgeInsets.only(left: 8),
                                  child: const Text(
                                    "Technical Issue",
                                    style: TextStyle(
                                        color: Colour_configs.black_clr,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 4,
                                child: Container(
                                  // color: Colors.blue,
                                  width: width,
                                  margin: const EdgeInsets.only(right: 8, left: 8),
                                  child: TextField(
                                    showCursor: true,
                                    controller: Technical_issue_cntrlr,
                                    // minLines: 1,
                                    maxLines: 4,
                                    autocorrect: true,
                                    enableSuggestions: true,
                                    enableIMEPersonalizedLearning: true,
                                    cursorColor:
                                    Colour_configs.jmbo_lgo_pink,
                                    obscureText: false,
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      errorBorder: InputBorder.none,
                                      disabledBorder: InputBorder.none,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          height: height / 18,
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: AbsorbPointer(
                                  absorbing: Product_cancel_BTN,
                                  child: InkWell(
                                    onTap: () {},
                                    child: Container(
                                        height: height / 20,
                                        margin: EdgeInsets.all(width / 80),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(width / 50)),
                                            color: Product_cancel_BTN
                                                ? Colour_configs.light_grey_clr
                                                : Colour_configs.jmbo_lgo_pink),
                                        child: const Center(
                                            child: Text(
                                              "Cancel",
                                              style: TextStyle(
                                                  color: Colour_configs.white_clr,
                                                  fontWeight: FontWeight.bold),
                                            ))),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: AbsorbPointer(
                                  absorbing: Product_submit_BTN,
                                  child: InkWell(
                                    onTap: () {
                                      if (prdt_slct_ItemCode == "" ||
                                          prdt_slct_ItemCode == "null") {
                                        Fluttertoast.showToast(
                                            msg: "Please Select a Model.!!");
                                      } else {
                                        // Insert_Product_Posting();
                                        get_service_amt(0);
                                      }
                                    },
                                    child: Container(
                                        height: height / 20,
                                        margin: EdgeInsets.all(width / 80),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(width / 50)),
                                            color: Product_submit_BTN
                                                ? Colour_configs.light_grey_clr
                                                : Colour_configs.jmbo_lgo_pink),
                                        child: const Center(
                                            child: Text(
                                              "Submit",
                                              style: TextStyle(
                                                  color: Colour_configs.white_clr,
                                                  fontWeight: FontWeight.bold),
                                            ))),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                      ],
                    ),
                  ),
                ),

                /*Container(
                        height: height / 18,
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: AbsorbPointer(
                                absorbing: Product_cancel_BTN,
                                child: InkWell(
                                  onTap: () {},
                                  child: Container(
                                      height: height / 20,
                                      margin: EdgeInsets.all(width / 80),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(width / 50)),
                                          color: Product_cancel_BTN
                                              ? Colour_configs.light_grey_clr
                                              : Colour_configs.jmbo_lgo_pink),
                                      child: const Center(
                                          child: Text(
                                        "Cancel",
                                        style: TextStyle(
                                            color: Colour_configs.white_clr,
                                            fontWeight: FontWeight.bold),
                                      ))),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: AbsorbPointer(
                                absorbing: Product_submit_BTN,
                                child: InkWell(
                                  onTap: () {
                                    if (prdt_slct_ItemCode == "" ||
                                        prdt_slct_ItemCode == "null") {
                                      Fluttertoast.showToast(
                                          msg: "Please Select a Model.!!");
                                    } else {
                                      Insert_Product_Posting();
                                    }
                                  },
                                  child: Container(
                                      height: height / 20,
                                      margin: EdgeInsets.all(width / 80),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(width / 50)),
                                          color: Product_submit_BTN
                                              ? Colour_configs.light_grey_clr
                                              : Colour_configs.jmbo_lgo_pink),
                                      child: const Center(
                                          child: Text(
                                        "Submitttt",
                                        style: TextStyle(
                                            color: Colour_configs.white_clr,
                                            fontWeight: FontWeight.bold),
                                      ))),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),*/

              ],
            ),
          ),
        ),
      ),
    );
  }

  // Visit Update Screen
  Visit_Update_widget(context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return StatefulBuilder(builder: (BuildContext context, void Function(void Function()) setState) {
      return ClipRRect(
        // borderRadius: BorderRadius.circular(30.0),
        // borderRadius: BorderRadius.only(
        //   topRight: Radius.circular(90),
        //   bottomLeft: Radius.circular(90),
        //   topLeft: Radius.circular(30),
        //   bottomRight: Radius.circular(30),
        // ),
        child: SingleChildScrollView(
          child: Container(
            // color: Colors.white.withOpacity(0.3),
            height: MediaQuery.of(context).size.height / 1.2,
            width: MediaQuery.of(context).size.width / 1,
            decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colour_configs.jmbo_lgo_pink, width: 2),
                borderRadius: BorderRadius.circular(30.0)),
            child: Stack(
              children: <Widget>[
                Column(
                  children: [

                    Container(
                        height: height / 20,
                        width: width / 1,
                        margin: const EdgeInsets.only(top: 15, left: 10),
                        // color: Colors.teal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              onTap: () {
                                Visit_update_submit_BTN=false;
                                Visit_update_submit_BTN_absoring=true;
                                setState(() {});
                                Navigator.pop(context);
                              },
                              child: Icon(
                                Icons.arrow_back,
                                size: width / 15,
                                color: Colour_configs.black_clr,
                              ),
                            ),
                            SizedBox(
                              width: width / 28,
                            ),
                            const Text(
                              "Visit Update",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold),
                            ),
                            Container(
                              width: width / 2.9,
                              alignment: Alignment.centerRight,
                              child: InkWell(
                                onTap: () {
                                  vst_updt_crnt_sts_DrpTxt_cntrlr.clear();
                                  vst_updt_remarks_cntrlr.clear();
                                  Visit_update_submit_BTN=false;
                                  Visit_update_submit_BTN_absoring=true;
                                  setState(() {});
                                  Navigator.pop(context);
                                },
                                child: Icon(
                                  Icons.cancel_outlined,
                                  size: width / 13,
                                  color: Colour_configs.jmbo_lgo_pink,
                                ),
                              ),
                            ),
                          ],
                        )),


                    Container(
                        height: height / 20,
                        width: width / 1,
                        margin: EdgeInsets.only(top: 10, left: 10),
                        // color: Colors.teal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Report Compliant",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w400),
                            ),
                            Container(
                              margin: const EdgeInsets.only(right: 10),
                              child: LiteRollingSwitch(
                                //initial value
                                width: width / 4.7,
                                value: false,
                                textOn: 'Yes',
                                textOff: 'No',
                                // animationDuration: Duration(milliseconds: 300),
                                colorOn: Colour_configs.jmbo_lgo_pink,
                                colorOff: Colour_configs.light_blue_clr,
                                iconOn: Icons.done,
                                iconOff: Icons.remove_circle_outline,
                                textSize: 14.0,
                                onChanged: (bool state) {
                                  //Use it to manage the different states
                                  print('Current State of SWITCH IS: $state');
                                },
                                onTap: () {},
                                onDoubleTap: () {},
                                onSwipe: () {},
                              ),
                            ),
                          ],
                        )),


                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          height: height / 35,
                          margin: EdgeInsets.only(left: width / 40),
                          alignment: Alignment.centerLeft,
                          child: const Text(
                            "Current Status",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),

                    // Old Dropdown in Current Status Visible False
                    /*Visibility(
                    visible: false,
                    child: Container(
                      height: height / 20,
                      width: width,
                      margin: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                          border: Border.all(width: 1, color: Colors.grey.shade300),
                          borderRadius:
                              BorderRadius.all(Radius.circular(width / 38))),
                      child: Center(
                        child: DropdownButtonHideUnderline(
                          child: DropdownTextSearch(
                            decorator: const InputDecoration(
                                hintText: "Select Status",
                                contentPadding: EdgeInsets.only(left: 7, top: 5),
                                suffixIcon: Icon(
                                  Icons.arrow_drop_down_sharp,
                                  color: Colour_configs.black_clr,
                                ),
                                enabledBorder: InputBorder.none),
                            onChange: (val) {
                              setState(() {
                              print(val);
                              vst_updt_crnt_sts_DrpTxt_cntrlr.text = "";
                              vst_updt_crnt_sts_DrpTxt_cntrlr.text = val;
                              for (int mk=0;mk<PreiviousVisit_crnt_sts_drpdwn.length;mk++) {
                                if (visit_update_sts_list.details[mk].nAME.toString()==val.toString()) {
                                  vst_updt_crnt_sts_Code = visit_update_sts_list.details[mk].cODE.toString();
                                }
                                // setState(() {});
                              }
                              setState(() {});
                              });
                            },
                            noItemFoundText: "Invalid Search",
                            controller: vst_updt_crnt_sts_DrpTxt_cntrlr,
                            overlayHeight: height / 2,
                            items: PreiviousVisit_crnt_sts_drpdwn,
                            filterFnc: (String a, String b) {
                              setState(() {});
                              return a.toLowerCase().startsWith(b.toLowerCase());
                            },
                            // decorator: UIComponents.inputDecoration(
                            //     context: context, hint: "All"),
                            // decorator: BoxDecoration(
                            //             border: Border.fromBorderSide(
                            //                 BorderSide.none)),
                            // ),
                          ),
                        ),
                      ),
                    ),
                  ),*/



                    // New Dropdown in Current Status
                    Container(
                      margin: const EdgeInsets.all(6),
                      child: Center(
                        child: Container(
                          height: height / 20,
                          decoration: BoxDecoration(
                            // color: Colors.grey.shade300,
                            borderRadius:
                            BorderRadius.circular(width / 38),
                          ),
                          // margin: const EdgeInsets.only(
                          //     top: 10, left: 5, right: 5),
                          // margin: const EdgeInsets.only(
                          //     left: 25.0, right: 25.0, top: 16),


                          // Old DropDown
                          /*child: TypeAheadFormField(
                          textFieldConfiguration:
                          TextFieldConfiguration(
                            controller: this.vst_updt_crnt_sts_DrpTxt_cntrlr,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              suffixIcon: const Icon(
                                  Icons.keyboard_arrow_down),
                              // labelText: 'Select Sym Model',
                              hintText: "Select Status",
                              hintStyle: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 16.0,
                              ),
                              contentPadding:
                              EdgeInsets.only(bottom: 4, left: 8),
                              border: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(width / 38),
                              ),
                            ),
                          ),
                          suggestionsCallback: (pattern) {
                            return Drp_dwn_ld_visti_crnt_status
                                .getSuggestions(pattern);
                          },
                          itemBuilder: (context, suggestion) {
                            return ListTile(
                              title: Text(suggestion.toString()),
                            );
                          },
                          transitionBuilder:
                              (context, suggestionsBox, controller) {
                            return suggestionsBox;
                          },
                          onSuggestionSelected: (suggestion) {
                            setState(() {
                              vst_updt_crnt_sts_DrpTxt_cntrlr.text =
                                  suggestion.toString();

                              for (int mk=0;mk<PreiviousVisit_crnt_sts_drpdwn.length;mk++) {
                                if (visit_update_sts_list.details[mk].nAME.toString()==suggestion.toString()) {
                                  vst_updt_sts_Code = visit_update_sts_list.details[mk].cODE.toString();
                                  print("Choosen Current Status Code : "+vst_updt_sts_Code.toString());
                                }
                                // setState(() {});
                              }

                              if (vst_updt_remarks_cntrlr.text.isEmpty ||
                                  vst_updt_remarks_cntrlr.text.toString().toLowerCase()=="null") {
                                Visit_update_submit_BTN=false;
                                Visit_update_submit_BTN_absoring=true;
                                setState(() {});
                              } else if (vst_updt_crnt_sts_DrpTxt_cntrlr.text.toString()=="" ||
                                  vst_updt_crnt_sts_DrpTxt_cntrlr.text.toString().toLowerCase()=="null") {
                                Visit_update_submit_BTN=false;
                                Visit_update_submit_BTN_absoring=true;
                                setState(() {});
                              } else {
                                Visit_update_submit_BTN = true;
                                Visit_update_submit_BTN_absoring = false;
                                setState(() {});
                              }

                            });

                          },
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Please select Defect';
                            } else
                              return 'nothing';
                          },
                          // onSaved: (value) => this._selectedCity = value,
                        ),*/


                          child: Autocomplete<Visit_update_Status_Model>(

                            optionsBuilder: (TextEditingValue textEditingValue) {
                              return visit_update_sts_list.details.where((Visit_update_Status_Model model) =>
                                  model.nAME.toString().toLowerCase().trim().contains(textEditingValue.text.toString().toLowerCase().trim())).toList();
                            },

                            displayStringForOption: (Visit_update_Status_Model components) => components.nAME.toString(),

                            fieldViewBuilder: (BuildContext context,
                                TextEditingController fieldCntrlr, FocusNode fieldFocus, VoidCallback onfieldSubmited){

                              return TextField(
                                decoration: InputDecoration(
                                  suffixIcon: const Icon(
                                      Icons.keyboard_arrow_down),
                                  // labelText: 'Select Sym Model',
                                  hintText: "Select Status",
                                  hintStyle: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 16.0,
                                  ),
                                  contentPadding:
                                  EdgeInsets.only(bottom: 4, left: 8),
                                  border: OutlineInputBorder(
                                    borderRadius:
                                    BorderRadius.circular(width / 38),
                                  ),
                                ),
                                controller: fieldCntrlr,
                                focusNode: fieldFocus,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              );
                            },

                            onSelected: (Visit_update_Status_Model selectedValue){
                              print("Selected : ${selectedValue.nAME}");
                              vst_updt_crnt_sts_DrpTxt_cntrlr.text = selectedValue.nAME.toString();
                              setState(() {
                                vst_updt_crnt_sts_DrpTxt_cntrlr.text =
                                    selectedValue.nAME.toString();

                                for (int mk=0;mk<PreiviousVisit_crnt_sts_drpdwn.length;mk++) {
                                  if (visit_update_sts_list.details[mk].nAME.toString()==selectedValue.nAME.toString()) {
                                    vst_updt_sts_Code = visit_update_sts_list.details[mk].cODE.toString();
                                    print("Choosen Current Status Code : "+vst_updt_sts_Code.toString());
                                  }
                                  // setState(() {});
                                }

                                if (vst_updt_remarks_cntrlr.text.isEmpty ||
                                    vst_updt_remarks_cntrlr.text.toString().toLowerCase()=="null") {
                                  Visit_update_submit_BTN=false;
                                  Visit_update_submit_BTN_absoring=true;
                                  setState(() {});
                                } else if (vst_updt_crnt_sts_DrpTxt_cntrlr.text.toString()=="" ||
                                    vst_updt_crnt_sts_DrpTxt_cntrlr.text.toString().toLowerCase()=="null") {
                                  Visit_update_submit_BTN=false;
                                  Visit_update_submit_BTN_absoring=true;
                                  setState(() {});
                                } else {
                                  Visit_update_submit_BTN = true;
                                  Visit_update_submit_BTN_absoring = false;
                                  setState(() {});
                                }

                              });

                            },

                            optionsViewBuilder: (BuildContext context,
                                AutocompleteOnSelected<Visit_update_Status_Model> onSelected,
                                Iterable<Visit_update_Status_Model> componentsList) {

                              return Align(
                                alignment: Alignment.topLeft,
                                child: Material(
                                  child: Container(
                                    width: width/1.080,
                                    // color: ColorsValue.primaryColor,
                                    child: ListView.builder(
                                        padding: EdgeInsets.all(10),
                                        // itemCount: seriesComponents.length,
                                        itemCount: componentsList.length,
                                        itemBuilder: (BuildContext context, int index) {

                                          final Visit_update_Status_Model option =
                                          componentsList.elementAt(index);

                                          return GestureDetector(
                                            onTap: () {
                                              onSelected(option);
                                            },
                                            child: ListTile(
                                              title: Text(option.nAME.toString(),
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                ),),
                                            ),
                                          );

                                        }),
                                  ),
                                ),
                              );

                            },
                          ),


                        ),
                      ),
                    ),



                    /*Visibility(
                    visible: false,
                    child: Container(
                        // height: height / 20,
                        width: width / 1,
                        margin: EdgeInsets.only(top: 10, left: 10),
                        // color: Colors.teal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 2,
                              child: Container(
                                margin: const EdgeInsets.all(0),
                                child: const Text(
                                  "Current Status",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400),
                                ),
                              ),
                            ),
                            Expanded(
                                flex: 3,
                                child: Container(
                                  height: height / 20,
                                  width: width,
                                  margin: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          width: 1, color: Colors.grey.shade300),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(height / 20))),
                                  child: Center(
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownTextSearch(
                                        decorator: const InputDecoration(
                                            hintText: "Select Current Staus",
                                            suffixIcon: Icon(
                                              Icons.arrow_drop_down_sharp,
                                              color: Colour_configs.black_clr,
                                            ),
                                            enabledBorder: InputBorder.none),
                                        onChange: (val) {
                                          print(val);
                                          Symptom_DrpTxt_cntrlr.text = val;
                                        },
                                        noItemFoundText: "Invalid Search",
                                        controller: Symptom_DrpTxt_cntrlr,
                                        overlayHeight: height / 2,
                                        items: SymptomList,
                                        filterFnc: (String a, String b) {
                                          return a
                                              .toLowerCase()
                                              .startsWith(b.toLowerCase());
                                        },
                                        // decorator: UIComponents.inputDecoration(
                                        //     context: context, hint: "All"),
                                        // decorator: BoxDecoration(
                                        //             border: Border.fromBorderSide(
                                        //                 BorderSide.none)),
                                        // ),
                                      ),
                                    ),
                                  ),
                                )
                            )
                          ],
                        )),
                  ),*/


                    Container(
                      height: height / 8,
                      width: width,
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          border: Border.all(color: Colour_configs.light_grey_clr)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 8,
                          ),
                          Expanded(
                            flex: 2,
                            child: Container(
                              // color: Colors.tealAccent,
                              child: const Text(
                                "  Remarks",
                                style: TextStyle(
                                    color: Colour_configs.black_clr,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 6,
                            child: Container(
                              // color: Colors.blue,
                              width: width,
                              margin: EdgeInsets.only(top: 0, right: 8, left: 12),
                              child: TextField(
                                controller: vst_updt_remarks_cntrlr,
                                showCursor: true,
                                // minLines: 1,
                                maxLines: 4,
                                maxLength: 250,
                                cursorColor: Colour_configs.jmbo_lgo_pink,
                                obscureText: false,
                                decoration: new InputDecoration(
                                  border: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  errorBorder: InputBorder.none,
                                  disabledBorder: InputBorder.none,
                                ),
                                onChanged: (val) {
                                  if (val.isEmpty) {
                                    Visit_update_submit_BTN=false;
                                    Visit_update_submit_BTN_absoring=true;
                                    setState(() {});
                                  } else if (vst_updt_crnt_sts_DrpTxt_cntrlr.text.toString()=="" ||
                                      vst_updt_crnt_sts_DrpTxt_cntrlr.text.toString().toLowerCase()=="null") {
                                    Visit_update_submit_BTN=false;
                                    Visit_update_submit_BTN_absoring=true;
                                    setState(() {});
                                  } else {
                                    Visit_update_submit_BTN = true;
                                    Visit_update_submit_BTN_absoring = false;
                                    setState(() {});
                                  }
                                  setState(() {});
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(
                      height: height / 50,
                    ),
                    AbsorbPointer(
                      absorbing: Visit_update_submit_BTN_absoring,
                      child: InkWell(
                        onTap: () {
                          // Navigator.pop(context);
                          // Visit_update_submit_BTN = true;
                          print("Button Satus : "+Visit_update_submit_BTN.toString());
                          // if (Visit_update_submit_BTN==true) {
                          //   Insert_visitUpdate_Posting();
                          // } else {
                          //   print("button Disabled");
                          // }



                          // Insert_visitUpdate_Posting();
                          print("check visit curent status name : "+vst_updt_sts_Code);
                          print("check visit curent status code : "+vst_updt_crnt_sts_DrpTxt_cntrlr.text.toString());

                          bool isvalidePosting = false;

                          for (int mk=0; mk<Previous_visitUpdate_list.details.length; mk++) {
                            if (Previous_visitUpdate_list.details[mk].currentStatusCode.toString()==
                                "R1") {
                              isvalidePosting=true;
                              setState;
                              setState(() {});
                            }
                          }



                          if (isvalidePosting) {
                            if (vst_updt_sts_Code == "R1") {
                              Fluttertoast.showToast(msg: "Repair End Already Available...!!",
                                  backgroundColor: App_Constants.jmbo_lgo_pink_appconstents,
                                  textColor: Colors.white,
                                  fontSize: 16,
                                  toastLength: Toast.LENGTH_SHORT
                              );
                            } else {
                              if (vst_updt_sts_Code.toString()=="X") {
                                // if estimation data is there X true to Allow
                                // Insert_visitUpdate_Posting();

                                // CheckIfValidVisitUpdatePosting();
                                Navigator.pop(context);
                                loading = true;
                                setState;
                                setState((){});
                                _getCurrentPosition().then((value) => CheckIfValidVisitUpdatePosting());

                              } else if (vst_updt_sts_Code.toString()=="X1") {
                                // if estimation not data is there X1 true to Allow
                                // CheckIfValidVisitUpdatePosting();
                                Navigator.pop(context);
                                loading = true;
                                setState;
                                setState((){});
                                _getCurrentPosition().then((value) => CheckIfValidVisitUpdatePosting());
                              } else {
                                Navigator.pop(context);
                                loading = true;
                                setState;
                                setState((){});
                                // Insert_visitUpdate_Posting();
                                _getCurrentPosition().then((value) => Insert_visitUpdate_Posting());
                              }
                            }

                          } else {

                            if (vst_updt_sts_Code.toString()=="X") {
                              // if estimation data is there X true to Allow
                              // Insert_visitUpdate_Posting();
                              // CheckIfValidVisitUpdatePosting();
                              Navigator.pop(context);
                              loading = true;
                              setState;
                              setState((){});
                              _getCurrentPosition().then((value) => CheckIfValidVisitUpdatePosting());
                            } else if (vst_updt_sts_Code.toString()=="X1") {
                              // if estimation not data is there X1 true to Allow
                              // CheckIfValidVisitUpdatePosting();
                              Navigator.pop(context);
                              loading = true;
                              setState;
                              setState((){});
                              _getCurrentPosition().then((value) => CheckIfValidVisitUpdatePosting());
                            } else {
                              // Insert_visitUpdate_Posting();
                              Navigator.pop(context);
                              loading = true;
                              setState;
                              setState((){});
                              _getCurrentPosition().then((value) => Insert_visitUpdate_Posting());
                            }

                          }






                        },
                        child: Container(
                          height: height / 18,
                          width: width / 2.5,
                          decoration: BoxDecoration(
                            // color: Colour_configs.jmbo_lgo_pink,
                              color: Visit_update_submit_BTN ? Colour_configs.jmbo_lgo_pink : Colour_configs.light_grey_clr,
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
                              )),
                        ),
                      ),
                    ),

                    SizedBox(
                      height: height / 50,
                    ),

                    Container(
                      height: height / 35,
                      width: width / 1,
                      margin: EdgeInsets.only(top: 0, left: 10),
                      // color: Colors.teal,
                      child: Text(
                        "Previous Visits",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.bold),
                      ),
                    ),

                    /// LIST VIEW ///
                    Container(
                      height: height / 3.1,
                      // color: Colors.tealAccent,
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          border: Border.all(
                            color: Colour_configs.jmbo_lgo_pink,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(25))),
                      child: Previous_visitUpdate_list.details.length>0 ? ListView.builder(
                        shrinkWrap: true,
                        // scrollDirection: Axis.vertical,
                        padding: EdgeInsets.all(width / 20),
                        physics: const BouncingScrollPhysics(
                            parent: AlwaysScrollableScrollPhysics()),
                        // physics: AlwaysScrollableScrollPhysics(),
                        itemCount: Previous_visitUpdate_list.details.length,
                        itemBuilder: (BuildContext context, int index_val) {
                          return Container(
                            margin: EdgeInsets.only(bottom: width / 25),
                            // height: height / 12.5,
                            // height: height / 5.70,
                            // Previous_visitUpdate_list.details[index_val].currentStatusRemarks.toString().length>41 ?
                            // height: height / 5.70 : height: height / 5.70,
                            height: Previous_visitUpdate_list.details[index_val].currentStatusRemarks.toString().length>41
                                ? height / 5.70 : height / 12.5,
                            decoration: BoxDecoration(
                              color: Colour_configs.white_clr,
                              border: Border.all(
                                  color: Colour_configs.jmbo_lgo_pink, width: 2),
                              borderRadius:
                              const BorderRadius.all(Radius.circular(20)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 40,
                                  spreadRadius: 10,
                                ),
                              ],
                            ),
                            // child: Row(
                            //   crossAxisAlignment: CrossAxisAlignment.center,
                            //   mainAxisAlignment: MainAxisAlignment.center,
                            //   children: [
                            //     Expanded(
                            //       flex: 2,
                            //       child: Stack(
                            //         children: [
                            //           Column(
                            //             // mainAxisAlignment:
                            //             //     MainAxisAlignment.spaceEvenly,
                            //             mainAxisAlignment:
                            //                 MainAxisAlignment.center,
                            //             crossAxisAlignment:
                            //                 CrossAxisAlignment.start,
                            //             children: [
                            //               Container(
                            //                 margin: const EdgeInsets.only(left: 8),
                            //                 child: Text(
                            //                   // "${Previous_visitUpdate_list.details[index_val].docDate.toString()}",
                            //
                            //
                            //                     Previous_visitUpdate_list.details[index_val].
                            //                     currentStatusDate.toString().toLowerCase()!="null" ?
                            //
                            //                   "${Previous_visitUpdate_list.details[index_val].
                            //                   currentStatusDate.toString().substring(0,10)}" : "",
                            //                   style: TextStyle(fontSize: height / 70),
                            //                 ),
                            //               ),
                            //               /*SizedBox(height: height / 180,),
                            //               Center(
                            //                 child: Container(
                            //                   // margin: const EdgeInsets.only(left: 8),
                            //                   child: Text(
                            //                     // "5:45 PM",
                            //                     "${Previous_visitUpdate_list.details[index_val].
                            //                     currentStatusDate.toString().substring(11,16)}",
                            //                     style: TextStyle(fontSize: height / 70),),
                            //                 ),
                            //               ),*/
                            //             ],
                            //           ),
                            //         ],
                            //       ),
                            //     ),
                            //     // SizedBox(width: width / 30),
                            //     Expanded(
                            //       flex: 4,
                            //       child: Container(
                            //         margin: EdgeInsets.only(left: width / 30),
                            //         width: width,
                            //         // height: height / 4,
                            //         child: Column(
                            //           mainAxisAlignment: MainAxisAlignment.center,
                            //           crossAxisAlignment: CrossAxisAlignment.start,
                            //           children: [
                            //             Text(
                            //               "${Previous_visitUpdate_list.details[index_val].currentStatus.toString()}",
                            //               maxLines: 2,
                            //               style: TextStyle(fontSize: height / 70),
                            //             ),
                            //             SizedBox(
                            //               height: height / 80,
                            //             ),
                            //             SingleChildScrollView(
                            //               scrollDirection: Axis.vertical,
                            //               child: Container(
                            //                 color: Colors.amber,
                            //                 height: 30,
                            //                 width: width,
                            //                 child: Text(
                            //                   // "${Previous_visitUpdate_list.details[index_val].currentStatusRemarks.toString()}",
                            //                   "jsvkjnvkjnskvskdvksjnsdkjvsvsdnvnsdnvkjdvkssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss"+
                            //                       "jsvkjnvkjnskvskdvksjnsdkjvsvsdnvnsdnvkjdvkssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss",
                            //                   maxLines: 2,
                            //                   style: TextStyle(fontSize: height / 70),
                            //                 ),
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //     ),
                            //     // Expanded(
                            //     //     child: Column(
                            //     //   crossAxisAlignment: CrossAxisAlignment.center,
                            //     //   mainAxisAlignment: MainAxisAlignment.center,
                            //     //   children: [
                            //     //     Container(
                            //     //       margin: const EdgeInsets.all(0),
                            //     //       child: Icon(
                            //     //         Icons.menu_open_sharp,
                            //     //         color: Colors.grey,
                            //     //         size: width / 11,
                            //     //       ),
                            //     //     ),
                            //     //   ],
                            //     // )),
                            //   ],
                            // ),

                            child: Column(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(left: 8,top: 5),
                                      child: Text(
                                        // "${Previous_visitUpdate_list.details[index_val].docDate.toString()}",


                                        Previous_visitUpdate_list.details[index_val].
                                        currentStatusDate.toString().toLowerCase()!="null" ?

                                        "${Previous_visitUpdate_list.details[index_val].
                                        currentStatusDate.toString().substring(0,10)}" : "",
                                        style: TextStyle(fontSize: height / 70),
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(top: 5),
                                      child: Text(
                                        "${Previous_visitUpdate_list.details[index_val].currentStatus.toString()}",
                                        maxLines: 2,
                                        style: TextStyle(fontSize: height / 70),
                                      ),
                                    ),
                                    /*SizedBox(height: height / 180,),
                                      Center(
                                        child: Container(
                                          // margin: const EdgeInsets.only(left: 8),
                                          child: Text(
                                            // "5:45 PM",
                                            "${Previous_visitUpdate_list.details[index_val].
                                            currentStatusDate.toString().substring(11,16)}",
                                            style: TextStyle(fontSize: height / 70),),
                                        ),
                                      ),*/

                                    /* Expanded(
                                    flex: 4,
                                    child: Container(
                                      margin: EdgeInsets.only(left: width / 30),
                                      width: width,
                                      // height: height / 4,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "${Previous_visitUpdate_list.details[index_val].currentStatus.toString()}",
                                            maxLines: 2,
                                            style: TextStyle(fontSize: height / 70),
                                          ),
                                          SizedBox(
                                            height: height / 80,
                                          ),
                                          SingleChildScrollView(
                                            scrollDirection: Axis.vertical,
                                            child: Container(
                                              color: Colors.amber,
                                              height: 30,
                                              width: width,
                                              child: Text(
                                                // "${Previous_visitUpdate_list.details[index_val].currentStatusRemarks.toString()}",
                                                "jsvkjnvkjnskvskdvksjnsdkjvsvsdnvnsdnvkjdvkssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss"+
                                                    "jsvkjnvkjnskvskdvksjnsdkjvsvsdnvnsdnvkjdvkssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss",
                                                maxLines: 2,
                                                style: TextStyle(fontSize: height / 70),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),*/

                                  ],
                                ),
                                Container(
                                  margin: EdgeInsets.only(left: width / 30),
                                  width: width,
                                  // height: height / 4,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Text(
                                      //   "${Previous_visitUpdate_list.details[index_val].currentStatus.toString()}",
                                      //   maxLines: 2,
                                      //   style: TextStyle(fontSize: height / 70),
                                      // ),
                                      SizedBox(
                                        height: height / 80,
                                      ),
                                      Center(
                                        child: Container(
                                          // color: Colors.amber,
                                          // height: 30,
                                          width: width,
                                          child: Text(
                                            textAlign: Previous_visitUpdate_list.details[index_val].currentStatusRemarks.toString().length>41
                                                ? TextAlign.justify : TextAlign.center,
                                            "${Previous_visitUpdate_list.details[index_val].currentStatusRemarks.toString()}",
                                            // "jsvkjnvkjnskvskdvksjnsdkjvsvsdnvnsdnvkjdvkssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssfasfasasds"+
                                            //     "jsvkjnvkjnskvskdvksjnsdkjvsvsdnvnsdnvkjdvkssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssDDDDDDDDDDDDDDDDDDD",
                                            // maxLines: 2,
                                            style: TextStyle(fontSize: height / 70),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                          );
                        },
                      )
                          : Center(child: Text("No Previous Data Found.!!",style: TextStyle(
                          color: Colour_configs.jmbo_lgo_pink,
                          fontWeight: FontWeight.bold,
                          fontSize: 16
                      ),)),
                    ),
                  ],
                ),

                // Positioned(
                //   left: Constants.padding,
                //   right: Constants.padding,
                //   child: CircleAvatar(
                //     backgroundColor: Colors.blue.shade900,
                //     radius: Constants.avatarRadius,
                //     child: ClipRRect(
                //         borderRadius: BorderRadius.all(
                //             Radius.circular(Constants.avatarRadius)),
                //         child: Image.asset("assets/menulogo.png")),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      );
    });
  }


  //  Execution Screen
  Execution_widget(context) {
    print("Inside Execution Widget");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return ClipRRect(
      // borderRadius: BorderRadius.circular(30.0),
      // borderRadius: BorderRadius.only(
      //   topRight: Radius.circular(90),
      //   bottomLeft: Radius.circular(90),
      //   topLeft: Radius.circular(30),
      //   bottomRight: Radius.circular(30),
      // ),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          // color: Colors.white.withOpacity(0.3),
          height: MediaQuery.of(context).size.height / 1.4,
          width: MediaQuery.of(context).size.width / 1,
          decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colour_configs.jmbo_lgo_pink, width: 2),
              borderRadius: BorderRadius.circular(30.0)),
          child: Stack(
            children: <Widget>[
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      height: height / 20,
                      width: width / 1,
                      margin:
                      EdgeInsets.only(left: width / 30, top: height / 80),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: const Icon(
                              Icons.arrow_back_outlined,
                              color: Colour_configs.black_clr,
                            ),
                          ),
                          SizedBox(
                            width: width / 35,
                          ),
                          Text(
                            "Execution",
                            style: TextStyle(
                                color: Colour_configs.black_clr,
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ),
                          SizedBox(
                            width: width / 25,
                          ),
                          Container(
                            width: width / 2.7,
                            alignment: Alignment.centerRight,
                            child: InkWell(
                              onTap: () {
                                // Symptom_DrpTxt_cntrlr.clear();
                                // Defect_DrpTxt_cntrlr.clear();
                                // Repair_DrpTxt_cntrlr.clear();
                                // Repair_Type_DrpTxt_cntrlr.clear();
                                setState(() {});
                                Navigator.pop(context);
                              },
                              child: Icon(
                                Icons.cancel_outlined,
                                color: Colour_configs.jmbo_lgo_pink,
                                size: width / 13,
                              ),
                            ),
                          ),
                        ],
                      )),

                  SizedBox(
                    height: height / 40,
                  ),

                  // Symptom Container

                  Container(
                    margin: EdgeInsets.only(left: width / 45),
                    width: width,
                    child: Text(
                      "Symptom",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  Container(
                      height: height / 15,
                      width: width / 1,
                      margin: const EdgeInsets.only(top: 0, left: 10),
                      // color: Colors.teal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Expanded(
                          //   flex: 2,
                          //   child: Container(
                          //     margin: const EdgeInsets.all(0),
                          //     child: const Text(
                          //       "Symptom Code",
                          //       style: TextStyle(
                          //           color: Colors.black,
                          //           fontSize: 18,
                          //           fontWeight: FontWeight.w400),
                          //     ),
                          //   ),
                          // ),
                          Expanded(
                            flex: 1,
                            // child: Container(
                            //     height: height / 18,
                            //     margin: const EdgeInsets.all(5),
                            //     decoration: BoxDecoration(
                            //         // color: Colors.tealAccent,
                            //         border: Border.all(
                            //             width: 1, color: Colors.grey.shade300),
                            //         borderRadius: BorderRadius.all(
                            //             Radius.circular(width / 35))),
                            //     child: Container(
                            //       margin: EdgeInsets.only(
                            //         left: 10,
                            //       ),
                            //       child: Center(
                            //         child: DropdownButtonHideUnderline(
                            //           child: DropdownTextSearch(
                            //             decorator: InputDecoration(
                            //                 hintText: "Select Symptom Code",
                            //                 suffixIcon: Icon(
                            //                   Icons.arrow_drop_down_sharp,
                            //                   color: Colour_configs.black_clr,
                            //                 ),
                            //                 enabledBorder: InputBorder.none),
                            //             onChange: (val) {
                            //               print(val);
                            //               Symptom_DrpTxt_cntrlr.text = val;
                            //             },
                            //             noItemFoundText: "Invalid Search",
                            //             controller: Symptom_DrpTxt_cntrlr,
                            //             overlayHeight: height,
                            //             items: SymptomList,
                            //             filterFnc: (String a, String b) {
                            //               return a
                            //                   .toLowerCase()
                            //                   .startsWith(b.toLowerCase());
                            //             },
                            //             // decorator: UIComponents.inputDecoration(
                            //             //     context: context, hint: "All"),
                            //             // decorator: BoxDecoration(
                            //             //             border: Border.fromBorderSide(
                            //             //                 BorderSide.none)),
                            //             // ),
                            //           ),
                            //         ),
                            //       ),
                            //     )),
                            child: Container(
                              margin: EdgeInsets.only(
                                left: width / 60,
                                right: width / 60,
                              ),
                              child: Center(
                                child: Container(
                                  height: height / 12,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius:
                                    BorderRadius.circular(width / 40),
                                  ),
                                  margin: const EdgeInsets.only(
                                      top: 10, left: 5, right: 5),


                                  /// Old  DropDown
                                  /*child: TypeAheadFormField(
                                    textFieldConfiguration:
                                        TextFieldConfiguration(
                                      enabled: Symptom_DrpTxt_isenable,
                                      controller: Symptom_DrpTxt_cntrlr,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        suffixIcon: const Icon(
                                            Icons.keyboard_arrow_down),
                                        hintText: "Select Symptom",
                                        hintStyle: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 16.0,
                                        ),
                                        contentPadding:
                                            EdgeInsets.only(bottom: 4, left: 8),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(width / 40),
                                        ),
                                      ),
                                    ),
                                    suggestionsCallback: (pattern) {
                                      return Drp_dwn_ld_Symptom_spnr
                                          .getSuggestions(pattern);
                                    },
                                    itemBuilder: (context, suggestion) {
                                      return ListTile(
                                        title: Text(suggestion.toString()),
                                      );
                                    },
                                    transitionBuilder:
                                        (context, suggestionsBox, controller) {
                                      return suggestionsBox;
                                    },
                                    onSuggestionSelected: (suggestion) {
                                      setState(() {
                                        Selected_SymptomList =
                                            suggestion.toString();
                                        validation_execution = true;
                                        for (int i = 0;
                                            i < Spinner_List_sym.details.length;
                                            i++) {
                                          print('ew' +
                                              Spinner_List_sym.details[i].nAME
                                                  .toString());
                                          if (Selected_SymptomList ==
                                              Spinner_List_sym.details[i].nAME
                                                  .toString()) {
                                            Select_Symptom_Code =
                                                Spinner_List_sym.details[i].cODE
                                                    .toString();
                                            // print(
                                            //     'eew' + trucktypeid.toString());
                                          }
                                        }
                                      });

                                      this.Symptom_DrpTxt_cntrlr.text =
                                          suggestion.toString();
                                    },
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please select Defect';
                                      } else
                                        return 'nothing';
                                    },
                                    // onSaved: (value) => this._selectedCity = value,
                                  ),*/



                                  child: Autocomplete<Spinner_Data_Model>(

                                    initialValue: TextEditingValue(
                                        text: Symptom_DrpTxt_cntrlr.text.toString() ?? ""
                                    ),

                                    optionsBuilder: (TextEditingValue textEditingValue) {

                                      List<Spinner_Data_Model> list = [];

                                      Spinner_List_sym.details.forEach((element){
                                        if (element.tYPECODE == "3") {
                                          if (element.nAME.toString().toLowerCase().contains(
                                              textEditingValue.text.toString().toLowerCase()
                                          ))
                                            list.add(element);
                                        }
                                      });

                                      return list.toList();

                                    },

                                    displayStringForOption: (Spinner_Data_Model components) =>
                                        components.nAME.toString(),

                                    fieldViewBuilder: (BuildContext context,
                                        TextEditingController fieldCntrlr, FocusNode fieldFocus, VoidCallback onfieldSubmited){

                                      fieldCntrlr.text = Symptom_DrpTxt_cntrlr.text;

                                      return TextField(
                                        enabled: Symptom_DrpTxt_isenable,
                                        decoration: InputDecoration(
                                          suffixIcon: const Icon(
                                              Icons.keyboard_arrow_down),
                                          hintText: "Select Symptom",
                                          hintStyle: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 16.0,
                                          ),
                                          contentPadding:
                                          EdgeInsets.only(bottom: 4, left: 8),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(width / 40),
                                          ),
                                        ),
                                        controller: fieldCntrlr,
                                        focusNode: fieldFocus,
                                        style: TextStyle(fontWeight: FontWeight.bold),
                                      );
                                    },

                                    onSelected: (Spinner_Data_Model selectedValue){
                                      print("Selected : ${selectedValue.nAME}");

                                      setState(() {
                                        Selected_SymptomList =
                                            selectedValue.nAME.toString();
                                        validation_execution = true;
                                        for (int i = 0;
                                        i < Spinner_List_sym.details.length;
                                        i++) {
                                          print('ew' +
                                              Spinner_List_sym.details[i].nAME
                                                  .toString());
                                          if (Selected_SymptomList ==
                                              Spinner_List_sym.details[i].nAME
                                                  .toString()) {
                                            Select_Symptom_Code =
                                                Spinner_List_sym.details[i].cODE
                                                    .toString();
                                            // print(
                                            //     'eew' + trucktypeid.toString());
                                          }
                                        }
                                      });

                                      Symptom_DrpTxt_cntrlr.text =
                                          selectedValue.nAME.toString();

                                    },

                                    optionsViewBuilder: (BuildContext context,
                                        AutocompleteOnSelected<Spinner_Data_Model> onSelected,
                                        Iterable<Spinner_Data_Model> componentsList) {

                                      return Align(
                                        alignment: Alignment.topLeft,
                                        child: Material(
                                          child: Container(
                                            width: width/1.080,
                                            child: ListView.builder(
                                                padding: EdgeInsets.all(10),
                                                itemCount: componentsList.length,
                                                itemBuilder: (BuildContext context, int index) {

                                                  final Spinner_Data_Model option =
                                                  componentsList.elementAt(index);

                                                  return GestureDetector(
                                                    onTap: () {
                                                      onSelected(option);
                                                    },
                                                    child: ListTile(
                                                      title: Text(option.nAME.toString(),
                                                        style: const TextStyle(
                                                          fontWeight: FontWeight.w500,
                                                        ),),
                                                    ),
                                                  );

                                                }),
                                          ),
                                        ),
                                      );

                                    },
                                  ),




                                ),
                              ),
                            ),
                          )
                        ],
                      )),

                  SizedBox(
                    height: height / 60,
                  ),

                  // Defect Drop down Widget
                  Container(
                    margin: EdgeInsets.only(left: width / 45),
                    width: width,
                    child: const Text(
                      "Defect",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Container(
                      height: height / 15,
                      width: width / 1,
                      margin: const EdgeInsets.only(top: 0, left: 10),
                      // color: Colors.teal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Expanded(
                          //   flex: 2,
                          //   child: Container(
                          //     margin: const EdgeInsets.all(0),
                          //     child: const Text(
                          //       "Defect Code",
                          //       style: TextStyle(
                          //           color: Colors.black,
                          //           fontSize: 18,
                          //           fontWeight: FontWeight.w400),
                          //     ),
                          //   ),
                          // ),
                          Expanded(
                            flex: 1,
                            // child: Container(
                            //     height: height / 18,
                            //     margin: const EdgeInsets.all(5),
                            //     decoration: BoxDecoration(
                            //         // color: Colors.tealAccent,
                            //         border: Border.all(
                            //             width: 1, color: Colors.grey.shade300),
                            //         borderRadius: BorderRadius.all(
                            //             Radius.circular(width / 35))),
                            //     child: Container(
                            //       margin: EdgeInsets.only(
                            //         left: 10,
                            //       ),
                            //       child: Center(
                            //         child: DropdownButtonHideUnderline(
                            //           child: DropdownTextSearch(
                            //             decorator: InputDecoration(
                            //                 hintText: "Select Defect Code",
                            //                 suffixIcon: Icon(
                            //                   Icons.arrow_drop_down_sharp,
                            //                   color: Colour_configs.black_clr,
                            //                 ),
                            //                 enabledBorder: InputBorder.none),
                            //             onChange: (val) {
                            //               print(val);
                            //               Defect_DrpTxt_cntrlr.text = val;
                            //             },
                            //             noItemFoundText: "Invalid Search",
                            //             controller: Defect_DrpTxt_cntrlr,
                            //             overlayHeight: height,
                            //             items: DefectList,
                            //             filterFnc: (String a, String b) {
                            //               return a
                            //                   .toLowerCase()
                            //                   .startsWith(b.toLowerCase());
                            //             },
                            //             // decorator: UIComponents.inputDecoration(
                            //             //     context: context, hint: "All"),
                            //             // decorator: BoxDecoration(
                            //             //             border: Border.fromBorderSide(
                            //             //                 BorderSide.none)),
                            //             // ),
                            //           ),
                            //         ),
                            //       ),
                            //     ))
                            child: Container(
                              margin: EdgeInsets.only(
                                left: width / 60,
                                right: width / 60,
                              ),
                              child: Center(
                                child: Container(
                                  height: height / 12,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius:
                                    BorderRadius.circular(width / 40),
                                  ),
                                  margin: const EdgeInsets.only(
                                      top: 10, left: 5, right: 5),



                                  /// Old DropDown
                                  /*child: TypeAheadFormField(
                                    // enabled: Defect_DrpTxt_isenable,
                                    textFieldConfiguration:
                                        TextFieldConfiguration(
                                      enabled: Defect_DrpTxt_isenable,
                                      controller: this.Defect_DrpTxt_cntrlr,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        suffixIcon:
                                            Icon(Icons.keyboard_arrow_down),
                                        // labelText: 'Select Product Model',
                                        hintText: "Select Defect",
                                        hintStyle: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 16.0,
                                        ),
                                        contentPadding:
                                            EdgeInsets.only(bottom: 4, left: 8),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(width / 40),
                                        ),
                                      ),
                                    ),
                                    suggestionsCallback: (pattern) {
                                      return Drp_dwn_Defect_spnr.getSuggestions(
                                          pattern);
                                    },
                                    itemBuilder: (context, suggestion) {
                                      return ListTile(
                                        title: Text(suggestion.toString()),
                                      );
                                    },
                                    transitionBuilder:
                                        (context, suggestionsBox, controller) {
                                      return suggestionsBox;
                                    },
                                    onSuggestionSelected: (suggestion) {
                                      setState(() {
                                        Selected_Defectvalue =
                                            suggestion.toString();
                                        validation_execution = true;
                                        for (int i = 0;
                                            i < Spinner_List.details.length;
                                            i++) {
                                          print('ew' +
                                              Spinner_List.details[i].nAME
                                                  .toString());
                                          if (Selected_Defectvalue ==
                                              Spinner_List.details[i].nAME
                                                  .toString()) {
                                            Select_Defect_Code = Spinner_List
                                                .details[i].cODE
                                                .toString();
                                            // print(
                                            //     'eew' + trucktypeid.toString());
                                          }
                                        }
                                      });

                                      this.Defect_DrpTxt_cntrlr.text =
                                          suggestion.toString();
                                    },
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please select Defect';
                                      } else
                                        return 'nothing';
                                    },
                                    // onSaved: (value) => this._selectedCity = value,
                                  ),*/


                                  child: Autocomplete<Spinner_Data_Model>(

                                    initialValue: TextEditingValue(
                                        text: Defect_DrpTxt_cntrlr.text.toString() ?? ""
                                    ),

                                    optionsBuilder: (TextEditingValue textEditingValue) {

                                      List<Spinner_Data_Model> list = [];

                                      Spinner_List.details.forEach((element){
                                        if (element.tYPECODE == "5") {
                                          if (element.nAME.toString().toLowerCase().contains(
                                              textEditingValue.text.toString().toLowerCase()
                                          ))
                                            list.add(element);
                                        }
                                      });

                                      return list.toList();

                                    },

                                    displayStringForOption: (Spinner_Data_Model components) =>
                                        components.nAME.toString(),

                                    fieldViewBuilder: (BuildContext context,
                                        TextEditingController fieldCntrlr, FocusNode fieldFocus, VoidCallback onfieldSubmited){

                                      fieldCntrlr.text = Defect_DrpTxt_cntrlr.text;

                                      return TextField(
                                        enabled: Defect_DrpTxt_isenable,
                                        decoration: InputDecoration(
                                          suffixIcon:
                                          Icon(Icons.keyboard_arrow_down),
                                          // labelText: 'Select Product Model',
                                          hintText: "Select Defect",
                                          hintStyle: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 16.0,
                                          ),
                                          contentPadding:
                                          EdgeInsets.only(bottom: 4, left: 8),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(width / 40),
                                          ),
                                        ),
                                        controller: fieldCntrlr,
                                        focusNode: fieldFocus,
                                        style: TextStyle(fontWeight: FontWeight.bold),
                                      );
                                    },

                                    onSelected: (Spinner_Data_Model selectedValue){
                                      print("Selected : ${selectedValue.nAME}");

                                      setState(() {
                                        Selected_Defectvalue =
                                            selectedValue.nAME.toString();
                                        validation_execution = true;
                                        for (int i = 0;
                                        i < Spinner_List.details.length;
                                        i++) {
                                          print('ew' +
                                              Spinner_List.details[i].nAME
                                                  .toString());
                                          if (Selected_Defectvalue ==
                                              Spinner_List.details[i].nAME
                                                  .toString()) {
                                            Select_Defect_Code = Spinner_List
                                                .details[i].cODE
                                                .toString();
                                            // print(
                                            //     'eew' + trucktypeid.toString());
                                          }
                                        }
                                      });

                                      Defect_DrpTxt_cntrlr.text =
                                          selectedValue.nAME.toString();

                                    },

                                    optionsViewBuilder: (BuildContext context,
                                        AutocompleteOnSelected<Spinner_Data_Model> onSelected,
                                        Iterable<Spinner_Data_Model> componentsList) {

                                      return Align(
                                        alignment: Alignment.topLeft,
                                        child: Material(
                                          child: Container(
                                            width: width/1.080,
                                            child: ListView.builder(
                                                padding: EdgeInsets.all(10),
                                                itemCount: componentsList.length,
                                                itemBuilder: (BuildContext context, int index) {

                                                  final Spinner_Data_Model option =
                                                  componentsList.elementAt(index);

                                                  return GestureDetector(
                                                    onTap: () {
                                                      onSelected(option);
                                                    },
                                                    child: ListTile(
                                                      title: Text(option.nAME.toString(),
                                                        style: const TextStyle(
                                                          fontWeight: FontWeight.w500,
                                                        ),),
                                                    ),
                                                  );

                                                }),
                                          ),
                                        ),
                                      );

                                    },
                                  ),




                                ),
                              ),
                            ),
                          )
                        ],
                      )),

                  SizedBox(
                    height: height / 60,
                  ),

                  // Repair Code Container
                  Container(
                    margin: EdgeInsets.only(left: width / 45),
                    width: width,
                    child: Text(
                      "Repair Code",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Container(
                      height: height / 15,
                      width: width / 1,
                      margin: const EdgeInsets.only(top: 0, left: 10),
                      // color: Colors.teal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Expanded(
                          //   flex: 2,
                          //   child: Container(
                          //     margin: const EdgeInsets.all(0),
                          //     child: const Text(
                          //       "Repair Code",
                          //       style: TextStyle(
                          //           color: Colors.black,
                          //           fontSize: 18,
                          //           fontWeight: FontWeight.w400),
                          //     ),
                          //   ),
                          // ),
                          Expanded(
                            flex: 1,
                            child: Container(
                              margin: EdgeInsets.only(
                                left: width / 60,
                                right: width / 60,
                              ),
                              child: Center(
                                child: Container(
                                  height: height / 12,
                                  decoration: new BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius:
                                    BorderRadius.circular(width / 40),
                                  ),
                                  margin: const EdgeInsets.only(
                                      top: 10, left: 5, right: 5),

                                  /// Old DropDown Code
                                  /*child: TypeAheadFormField(
                                    textFieldConfiguration:
                                        TextFieldConfiguration(
                                      enabled: Repair_DrpTxt_isenable,
                                      controller: this.Repair_DrpTxt_cntrlr,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        suffixIcon:
                                            Icon(Icons.keyboard_arrow_down),
                                        // labelText: 'Select Sym Model',
                                        hintText: "Select Repair Code",
                                        hintStyle: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 16.0,
                                        ),
                                        contentPadding:
                                            EdgeInsets.only(bottom: 4, left: 8),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(width / 40),
                                        ),
                                      ),
                                    ),
                                    suggestionsCallback: (pattern) {
                                      return Drp_dwn_Repair_code.getSuggestions(
                                          pattern);
                                    },
                                    itemBuilder: (context, suggestion) {
                                      return ListTile(
                                        title: Text(suggestion.toString()),
                                      );
                                    },
                                    transitionBuilder:
                                        (context, suggestionsBox, controller) {
                                      return suggestionsBox;
                                    },
                                    onSuggestionSelected: (suggestion) {
                                      setState(() {

                                        // Defect_List

                                        // print("Defect_List length : "+Defect_List.length.toString());
                                        // for (int mk=0;mk<Defect_List.length;mk++) {
                                        //
                                        //   if (Defect_List[mk].nAME.toString()
                                        //       ==suggestion.toString()) {
                                        //     print("Name Matcheddd : "+Defect_List[mk].nAME.toString());
                                        //     print("Name Matcheddd suggestion : "+suggestion.toString());
                                        //     if (Defect_List[mk].cODE.toString()=="A")
                                        //     ifValid_Execution = true;
                                        //     print("Check code on selection : "+Defect_List[mk].cODE.toString());
                                        //   }
                                        //
                                        // }

                                        RepairTye_validation = true;
                                        Selected_RpairCode_List =
                                            suggestion.toString();
                                        validation_execution = true;
                                        for (int i = 0;
                                            i < Spinner_List.details.length;
                                            i++) {
                                          print('ew' +
                                              Spinner_List.details![i].nAME
                                                  .toString());
                                          if (Selected_RpairCode_List ==
                                              Spinner_List.details![i].nAME
                                                  .toString()) {
                                            Select_Repair_Code = Spinner_List
                                                .details![i].cODE
                                                .toString();
                                            // print(
                                            //     'eew' + trucktypeid.toString());
                                          }
                                        }
                                      });

                                      print("RpairCode_detail_List length : "+RpairCode_detail_List.length.toString());
                                      for (int mk=0;mk<RpairCode_detail_List.length;mk++) {
                                        print("RpairCode_detail_List of pos : "+RpairCode_detail_List[mk].toString());
                                        print("Name Matcheddd : "+RpairCode_detail_List[mk].nAME.toString());
                                        print("Name Matcheddd suggestion : "+suggestion.toString());
                                        if (RpairCode_detail_List[mk].nAME.toString()
                                            ==suggestion.toString()) {
                                          if (RpairCode_detail_List[mk].cODE.toString()=="A")
                                            ifValid_Execution = true;
                                          print("Check code on selection : "+RpairCode_detail_List[mk].cODE.toString());
                                        }

                                      }

                                      Repair_DrpTxt_cntrlr.text =
                                          suggestion.toString();
                                    },
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please select Defect';
                                      } else
                                        return 'nothing';
                                    },
                                    // onSaved: (value) => this._selectedCity = value,
                                  ),*/



                                  child: Autocomplete<Spinner_Data_Model>(

                                    initialValue: TextEditingValue(
                                        text: Repair_DrpTxt_cntrlr.text.toString() ?? ""
                                    ),

                                    optionsBuilder: (TextEditingValue textEditingValue) {

                                      List<Spinner_Data_Model> list = [];

                                      Spinner_List.details.forEach((element){
                                        if (element.tYPECODE == "6") {
                                          if (element.nAME.toString().toLowerCase().contains(
                                              textEditingValue.text.toString().toLowerCase()
                                          ))
                                            list.add(element);
                                        }
                                      });

                                      return list.toList();

                                    },

                                    displayStringForOption: (Spinner_Data_Model components) =>
                                        components.nAME.toString(),

                                    fieldViewBuilder: (BuildContext context,
                                        TextEditingController fieldCntrlr, FocusNode fieldFocus, VoidCallback onfieldSubmited){

                                      fieldCntrlr.text = Repair_DrpTxt_cntrlr.text;

                                      return TextField(
                                        enabled: Repair_DrpTxt_isenable,
                                        decoration: InputDecoration(
                                          suffixIcon:
                                          Icon(Icons.keyboard_arrow_down),
                                          // labelText: 'Select Sym Model',
                                          hintText: "Select Repair Code",
                                          hintStyle: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 16.0,
                                          ),
                                          contentPadding:
                                          EdgeInsets.only(bottom: 4, left: 8),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(width / 40),
                                          ),
                                        ),
                                        controller: fieldCntrlr,
                                        focusNode: fieldFocus,
                                        style: TextStyle(fontWeight: FontWeight.bold),
                                      );
                                    },

                                    onSelected: (Spinner_Data_Model selectedValue){
                                      print("Selected : ${selectedValue.nAME}");

                                      setState(() {


                                        RepairTye_validation = true;
                                        Selected_RpairCode_List = selectedValue.nAME.toString();
                                        validation_execution = true;
                                        Select_Repair_Code = selectedValue.cODE.toString();

                                        /*for (int i = 0;
                                        i < Spinner_List.details.length;
                                        i++) {

                                          if (Selected_RpairCode_List ==
                                              Spinner_List.details[i].nAME
                                                  .toString()) {
                                            Select_Repair_Code = Spinner_List
                                                .details[i].cODE
                                                .toString();
                                          }
                                        }*/

                                      });

                                      print("RpairCode_detail_List length : "+RpairCode_detail_List.length.toString());
                                      for (int mk=0;mk<RpairCode_detail_List.length;mk++) {
                                        print("RpairCode_detail_List of pos : "+RpairCode_detail_List[mk].toString());
                                        print("Name Matcheddd : "+RpairCode_detail_List[mk].nAME.toString());
                                        print("Name Matcheddd suggestion : "+selectedValue.nAME.toString());
                                        if (RpairCode_detail_List[mk].nAME.toString()
                                            ==selectedValue.nAME.toString()) {
                                          if (RpairCode_detail_List[mk].cODE.toString()=="A")
                                            ifValid_Execution = true;
                                          print("Check code on selection : "+RpairCode_detail_List[mk].cODE.toString());
                                        }

                                      }

                                      Repair_DrpTxt_cntrlr.text =
                                          selectedValue.nAME.toString();

                                    },

                                    optionsViewBuilder: (BuildContext context,
                                        AutocompleteOnSelected<Spinner_Data_Model> onSelected,
                                        Iterable<Spinner_Data_Model> componentsList) {

                                      return Align(
                                        alignment: Alignment.topLeft,
                                        child: Material(
                                          child: Container(
                                            width: width/1.080,
                                            child: ListView.builder(
                                                padding: EdgeInsets.all(10),
                                                itemCount: componentsList.length,
                                                itemBuilder: (BuildContext context, int index) {

                                                  final Spinner_Data_Model option =
                                                  componentsList.elementAt(index);

                                                  return GestureDetector(
                                                    onTap: () {
                                                      onSelected(option);
                                                    },
                                                    child: ListTile(
                                                      title: Text(option.nAME.toString(),
                                                        style: const TextStyle(
                                                          fontWeight: FontWeight.w500,
                                                        ),),
                                                    ),
                                                  );

                                                }),
                                          ),
                                        ),
                                      );

                                    },
                                  ),







                                ),
                              ),
                            ),
                          )
                        ],
                      )),

                  SizedBox(
                    height: height / 30,
                  ),

                  // Repair Type Container
                  Container(
                    margin: EdgeInsets.only(left: width / 45),
                    width: width,
                    child: Text(
                      "Repair Type",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Container(
                      height: height / 15,
                      width: width / 1,
                      margin: const EdgeInsets.only(top: 0, left: 10),
                      // color: Colors.teal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Expanded(
                          //   flex: 2,
                          //   child: Container(
                          //     margin: const EdgeInsets.all(0),
                          //     child: const Text(
                          //       "Repair Type",
                          //       style: TextStyle(
                          //           color: Colors.black,
                          //           fontSize: 18,
                          //           fontWeight: FontWeight.w400),
                          //     ),
                          //   ),
                          // ),
                          Expanded(
                            flex: 1,
                            // child: Container(
                            //     height: height / 18,
                            //     margin: const EdgeInsets.all(5),
                            //     decoration: BoxDecoration(
                            //         // color: Colors.tealAccent,
                            //         border: Border.all(
                            //             width: 1, color: Colors.grey.shade300),
                            //         borderRadius: BorderRadius.all(
                            //             Radius.circular(width / 35))),
                            //     child: Container(
                            //       margin: EdgeInsets.only(
                            //         left: 10,
                            //       ),
                            //       child: Center(
                            //         child: DropdownButtonHideUnderline(
                            //           child: DropdownTextSearch(
                            //             decorator: InputDecoration(
                            //                 hintText: "Select Repair Type",
                            //                 suffixIcon: Icon(
                            //                   Icons.arrow_drop_down_sharp,
                            //                   color: Colour_configs.black_clr,
                            //                 ),
                            //                 enabledBorder: InputBorder.none),
                            //             onChange: (val) {
                            //               print(val);
                            //               Repair_Type_DrpTxt_cntrlr.text = val;
                            //             },
                            //             noItemFoundText: "Invalid Search",
                            //             controller: Repair_Type_DrpTxt_cntrlr,
                            //             overlayHeight: height,
                            //             items: Rpair_Type_List,
                            //             filterFnc: (String a, String b) {
                            //               return a
                            //                   .toLowerCase()
                            //                   .startsWith(b.toLowerCase());
                            //             },
                            //             // decorator: UIComponents.inputDecoration(
                            //             //     context: context, hint: "All"),
                            //             // decorator: BoxDecoration(
                            //             //             border: Border.fromBorderSide(
                            //             //                 BorderSide.none)),
                            //             // ),
                            //           ),
                            //         ),
                            //       ),
                            //     ))
                            child: Container(
                              margin: EdgeInsets.only(
                                left: width / 60,
                                right: width / 60,
                              ),
                              child: Center(
                                child: Container(
                                  height: height / 12,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius:
                                    BorderRadius.circular(width / 40),
                                  ),
                                  margin: const EdgeInsets.only(
                                      top: 10, left: 5, right: 5),

                                  /// Old DropDown Code
                                  /*child: TypeAheadFormField(
                                    // enabled: Repair_Type_DrpTxt_isenable,
                                    textFieldConfiguration:
                                        TextFieldConfiguration(
                                          enabled: Repair_Type_DrpTxt_isenable,
                                      controller:
                                          this.Repair_Type_DrpTxt_cntrlr,
                                      autofocus: false,
                                      keyboardType: TextInputType.text,
                                      onTap: () {
                                        FocusScopeNode currentFocus =
                                            FocusScope.of(context);
                                        if (!currentFocus.hasPrimaryFocus) {
                                          currentFocus.unfocus();
                                        }
                                      },
                                      decoration: InputDecoration(
                                        suffixIcon:
                                            Icon(Icons.keyboard_arrow_down),
                                        // labelText: 'Select Sym Model',
                                        hintText: "Select Repair Type",
                                        hintStyle: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 16.0,
                                        ),
                                        contentPadding: const EdgeInsets.only(
                                            bottom: 4, left: 8),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                              width / 40),
                                        ),
                                      ),
                                    ),
                                    suggestionsCallback: (pattern) {
                                      return Drp_dwn_Repair_Type
                                          .getSuggestions(pattern);
                                    },
                                    itemBuilder: (context, suggestion) {
                                      return ListTile(
                                        title: Text(suggestion.toString()),
                                      );
                                    },
                                    transitionBuilder: (context,
                                        suggestionsBox, controller) {
                                      return suggestionsBox;
                                    },
                                    onSuggestionSelected: (suggestion) {
                                      setState(() {
                                        RepairTye_validation = true;
                                        Selected_Rpair_Type_List =
                                            suggestion.toString();

                                        validation_execution = true;
                                        // for (int i = 0;
                                        //     i < addTruckModel.truckType!.length;
                                        //     i++) {
                                        //   print('ew' +
                                        //       addTruckModel
                                        //           .truckType![i].truckTypeName
                                        //           .toString());
                                        //   if (dropvalue ==
                                        //       addTruckModel
                                        //           .truckType![i].truckTypeName
                                        //           .toString()) {
                                        //     trucktypeid = addTruckModel
                                        //         .truckType![i].truckTypeCode
                                        //         .toString();
                                        //     print(
                                        //         'eew' + trucktypeid.toString());
                                        //   }
                                        // }
                                      });

                                      Repair_Type_DrpTxt_cntrlr.text =
                                          suggestion.toString();
                                    },
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please select Defect';
                                      } else
                                        return 'nothing';
                                    },
                                    // onSaved: (value) => this._selectedCity = value,
                                  ),*/


                                  child: Autocomplete<Spinner_Data_Model>(

                                    initialValue: TextEditingValue(
                                        text:  Repair_Type_DrpTxt_cntrlr.text.toString() ?? ''),

                                    optionsBuilder: (TextEditingValue textEditingValue) {

                                      List<Spinner_Data_Model> list = [];

                                      Spinner_List.details.forEach((element){
                                        if (element.tYPECODE == "7") {
                                          if (element.nAME.toString().toLowerCase().contains(
                                              textEditingValue.text.toString().toLowerCase()
                                          ))
                                            list.add(element);
                                        }
                                      });

                                      return list.toList();

                                    },

                                    displayStringForOption: (Spinner_Data_Model components) =>
                                        components.nAME.toString(),

                                    fieldViewBuilder: (BuildContext context,
                                        TextEditingController fieldCntrlr, FocusNode fieldFocus, VoidCallback onfieldSubmited){
                                      fieldCntrlr.text = Repair_Type_DrpTxt_cntrlr.text;
                                      return TextField(
                                        enabled: Repair_Type_DrpTxt_isenable,
                                        decoration: InputDecoration(
                                          suffixIcon:
                                          Icon(Icons.keyboard_arrow_down),
                                          // labelText: 'Select Sym Model',
                                          hintText: "Select Repair Type",
                                          hintStyle: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 16.0,
                                          ),
                                          contentPadding: const EdgeInsets.only(
                                              bottom: 4, left: 8),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                width / 40),
                                          ),
                                        ),
                                        controller: fieldCntrlr,
                                        focusNode: fieldFocus,
                                        onTap: () {
                                          FocusScopeNode currentFocus =
                                          FocusScope.of(context);
                                          if (!currentFocus.hasPrimaryFocus) {
                                            currentFocus.unfocus();
                                          }
                                        },
                                        style: TextStyle(fontWeight: FontWeight.bold),
                                      );
                                    },

                                    onSelected: (Spinner_Data_Model selectedValue){
                                      print("Selected : ${selectedValue.nAME}");

                                      setState(() {
                                        RepairTye_validation = true;
                                        Selected_Rpair_Type_List =
                                            selectedValue.nAME.toString();

                                        validation_execution = true;
                                        // for (int i = 0;
                                        //     i < addTruckModel.truckType!.length;
                                        //     i++) {
                                        //   print('ew' +
                                        //       addTruckModel
                                        //           .truckType![i].truckTypeName
                                        //           .toString());
                                        //   if (dropvalue ==
                                        //       addTruckModel
                                        //           .truckType![i].truckTypeName
                                        //           .toString()) {
                                        //     trucktypeid = addTruckModel
                                        //         .truckType![i].truckTypeCode
                                        //         .toString();
                                        //     print(
                                        //         'eew' + trucktypeid.toString());
                                        //   }
                                        // }
                                      });

                                      Repair_Type_DrpTxt_cntrlr.text =
                                          selectedValue.nAME.toString();

                                    },

                                    optionsViewBuilder: (BuildContext context,
                                        AutocompleteOnSelected<Spinner_Data_Model> onSelected,
                                        Iterable<Spinner_Data_Model> componentsList) {

                                      return Align(
                                        alignment: Alignment.topLeft,
                                        child: Material(
                                          child: Container(
                                            width: width/1.080,
                                            child: ListView.builder(
                                                padding: EdgeInsets.all(10),
                                                itemCount: componentsList.length,
                                                itemBuilder: (BuildContext context, int index) {

                                                  final Spinner_Data_Model option =
                                                  componentsList.elementAt(index);

                                                  return GestureDetector(
                                                    onTap: () {
                                                      onSelected(option);
                                                    },
                                                    child: ListTile(
                                                      title: Text(option.nAME.toString(),
                                                        style: const TextStyle(
                                                          fontWeight: FontWeight.w500,
                                                        ),),
                                                    ),
                                                  );

                                                }),
                                          ),
                                        ),
                                      );

                                    },
                                  ),



                                ),
                              ),
                            ),
                          )
                        ],
                      )),

                  SizedBox(height:height/40),

                  // SERIAL NUMBER TEXT FEILD
                  Container(
                    alignment: Alignment.centerLeft,
                    margin: EdgeInsets.only(left: width / 45),
                    child: Text(
                      "Serial Number",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: Container(
                          height: height/23,
                          // width: width,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colour_configs.light_grey_clr),
                              borderRadius: BorderRadius.all(
                                  Radius.circular(width / 50))),
                          // margin: EdgeInsets.only(left: width/40,right: width/40,top: height/85),
                          margin: EdgeInsets.only(left:8,right: 8,top: height/85),
                          child: TextField(
                              onChanged: (value) {
                                serial_validation = true;
                                validation_serial = true;
                              },
                              controller: serial_txt_cntrlr,
                              cursorColor: Colour_configs.jmbo_lgo_pink,
                              decoration: InputDecoration(
                                hintText: "Enter a Serial Number",
                                contentPadding: EdgeInsets.only(bottom: 11,left: 12),
                                border: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                              )

                            /*decoration: InputDecoration(
                                        hintText: "Enter a Serial Number",
                                        contentPadding: EdgeInsets.only(bottom: 2.6,left: 12),
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(10)),
                                            borderSide: BorderSide(color: Colour_configs.jmbo_lgo_pink)
                                        ),
                                        *//*focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(10)),
                                            borderSide: BorderSide(color: Colour_configs.jmbo_lgo_pink)
                                        ),*//*
                                        *//*enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(10)),
                                            borderSide: BorderSide(color: Colour_configs.jmbo_lgo_pink)
                                        ),*//*
                                        *//*disabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(10)),
                                            borderSide: BorderSide(color: Colour_configs.jmbo_lgo_pink)
                                        ),*//*
                                      ),*/
                          ),
                        ),
                      ),
                      Expanded(
                          child: GestureDetector(
                            onTap: () async {
                              print("Clicked Scanning Image");

                              try {
                                await Permission.camera.request();
                                var status = await Permission.camera.status;

                                if (status.isDenied) {
                                  await Permission.camera.request();
                                  // We didn't ask for permission yet or the permission has been denied before but not permanently.
                                  print("Permission is denined.");
                                }else if(status.isGranted){
                                  //permission is already granted.
                                  print("Permission is already granted.");

                                  scanQR();

                                }else if(status.isPermanentlyDenied){
                                  await Permission.camera.request();
                                  //permission is permanently denied.
                                  print("Permission is permanently denied");
                                }else if(status.isRestricted){
                                  await Permission.camera.request();
                                  //permission is OS restricted.
                                  print("Permission is OS restricted.");
                                }
                              } catch (e) {
                                Fluttertoast.showToast(
                                    msg: ""+e.toString(),
                                    backgroundColor: Colors.red,
                                    toastLength: Toast.LENGTH_SHORT,
                                    textColor: Colors.white,
                                    fontSize: 14
                                );
                                print("Exception throw on : "+e.toString());
                              }


                            },
                            child: Container(
                              height: height/23,
                              // margin: EdgeInsets.only(left:8,right: 8,top: height/85),
                              margin: EdgeInsets.only(top: height/85),
                              // color: Colors.red,
                              child: Image.asset("assets/qr_scan_logo.png",
                                  cacheHeight: 30,
                                  cacheWidth: 40),
                            ),
                          )
                      )
                    ],
                  ),

                  SizedBox(height:height/40),

                  InkWell(
                    onTap: () {
                      print("clicked exec submit");
                      // if (RepairTye_validation == true) {
                      //   Navigator.pop(context);
                      //   Insert_Execution_Posting();
                      // } else {
                      //   Fluttertoast.showToast(
                      //       msg: "Please Select all Details...");
                      // }


                      // if (Repair_DrpTxt_isenable || Repair_Type_DrpTxt_isenable
                      // || Defect_DrpTxt_isenable ||Symptom_DrpTxt_isenable) {
                      //   print(
                      //       "click submit Symptom_DrpTxt_cntrlr.text value : " +
                      //           Symptom_DrpTxt_cntrlr.text.toString());
                      //   print(
                      //       "click submit Defect_DrpTxt_cntrlr.text value : " +
                      //           Defect_DrpTxt_cntrlr.text.toString());
                      //   print(
                      //       "click submit Repair_DrpTxt_cntrlr.text value : " +
                      //           Repair_DrpTxt_cntrlr.text.toString());
                      //   print(
                      //       "click submit Repair_Type_DrpTxt_cntrlr.text value : " +
                      //           Repair_Type_DrpTxt_cntrlr.text.toString());
                      //
                      //   /*if (Symptom_DrpTxt_cntrlr.text == "" ||
                      //       Symptom_DrpTxt_cntrlr.text == "null" ||
                      //       Symptom_DrpTxt_cntrlr == "" &&
                      //           Defect_DrpTxt_cntrlr.text == "" ||
                      //       Defect_DrpTxt_cntrlr.text == "null" &&
                      //           Repair_DrpTxt_cntrlr.text == "" ||
                      //       Repair_DrpTxt_cntrlr.text == "null" &&
                      //           Repair_Type_DrpTxt_cntrlr.text == "" ||
                      //       Repair_Type_DrpTxt_cntrlr.text == "null") {
                      //     *//*Fluttertoast.showToast(
                      //       msg: "Execution Data's Already Updated.!!");*//*
                      //     Fluttertoast.showToast(
                      //         msg: "Please Select all field, then try again.!!");
                      //   } else {
                      //     Navigator.of(context);
                      //     Insert_Execution_Posting();
                      //   }*/
                      //   validation_serial = false;
                      //   validation_execution = true;
                      //
                      //   // Insert_Execution_Posting();
                      //
                      // }
                      // else {
                      //   validation_execution = false;
                      //   /*Fluttertoast.showToast(
                      //       msg: "Execution Data's Already Updated.!!");*/
                      // }

                      /*if (serial_txt_cntrlr.text.toString()=="" ||
                      serial_txt_cntrlr.text.toString().toLowerCase()=="null") {
                        validation_serial = false;
                      } else {
                        validation_serial = true;
                      }*/
                      print("validation_serial : "+validation_serial.toString());
                      print("validation_execution : "+validation_execution.toString());
                      print("serial_validation : "+serial_validation.toString());

                      if (validation_serial && validation_execution) {
                        /*Fluttertoast.showToast(
                            msg: "Execution Data's Already Updated.!!");*/

                        print("Both are true");
                        validation_serial=false;
                        validation_execution=false;
                        // update_serialNum_Prdctdetail().then((value) => Insert_Execution_Posting());
                        // update_serialNum_Prdctdetail().then((value) => Check_if_executionInsertion_validation());

                        if (ifValid_Execution) {
                          update_serialNum_Prdctdetail().then((value) => Check_if_executionInsertion_validation());
                          ifValid_Execution=false;
                        } else {
                          get_service_amt(2);
                        }

                        /*if (serial_validation==true) {
                          update_serialNum_Prdctdetail();
                          validation_serial = false;
                          serial_validation=false;
                        }*/
                      } else if (validation_execution) {
                        /*Fluttertoast.showToast(
                            msg: "Execution Data's Already Updated.!!");*/

                        /*Symptom_DrpTxt_cntrlr.text.toString()
                        Defect_DrpTxt_cntrlr.text.toString()
                        Repair_DrpTxt_cntrlr.text.toString()
                        Repair_Type_DrpTxt_cntrlr.text.toString()*/

                        // Insert_Execution_Posting();
                        // Check_if_executionInsertion_validation();

                        if (ifValid_Execution) {
                          Check_if_executionInsertion_validation();
                          ifValid_Execution=false;
                        } else {
                          // Insert_Execution_Posting();
                          get_service_amt(2);
                        }

                        validation_execution =  false;
                        /*if (serial_validation==false) {
                          Insert_Execution_Posting();
                          validation_execution =  false;
                        }*/

                        print("validation_execution true");
                      } else if (validation_serial) {
                        print("vvmvvhjvjhv true");
                        update_serialNum_Prdctdetail();
                        validation_serial = false;
                      } else if (!validation_serial && validation_execution) {
                        print("validation_serial Not true");
                        Fluttertoast.showToast(
                            msg: "Please fill serial Number and try again.!!");
                      } else if (validation_serial && !validation_execution) {
                        print("validation_execution Not true");
                        Fluttertoast.showToast(
                            msg: "Execution Data's Already Updated.!!");
                      } else {
                        print("validation_execution validation_serial Not true");
                        Fluttertoast.showToast(
                            msg: "Please choose any Data and try again.!!");
                      }


                      /*if (validation_serial) {
                        Fluttertoast.showToast(
                            msg: "Execution Data's Already Updated.!!");
                      } else {

                      }*/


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
            ],
          ),
        ),
      ),
    );
  }


//   Estimation Screen
  Estimation_Screen(context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colour_configs.jmbo_lgo_pink,
        title: const Text("Details"),
        centerTitle: true,
      ),

      // Body

      body: !loading
          ? SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                  margin: EdgeInsets.all(width / 30),
                  height: height / 5,
                  width: width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(
                        Radius.circular(width / 25),
                      ),
                      border: Border.all(
                          color: Colour_configs.white_clr, width: 2),
                      color: Colour_configs.jmbo_lgo_pink),
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                        borderRadius:
                        BorderRadius.all(Radius.circular(width / 25)),
                        border: Border.all(
                            color: Colour_configs.white_clr, width: 2)),
                    child: Column(
                      children: [
                        SizedBox(height: 3),
                        Expanded(
                          flex: 1,
                          child: Container(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment:
                              CrossAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        margin: EdgeInsets.only(
                                            left: width / 35),
                                        child: const Text(
                                          "Item Code",
                                          style: TextStyle(
                                              color: Colour_configs
                                                  .white_clr,
                                              fontWeight:
                                              FontWeight.normal,
                                              fontSize: 14),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                          width: width / 5,
                                          margin: EdgeInsets.only(
                                              left: width / 40),
                                          child: Text(
                                            ":",
                                            // overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                color: Colour_configs
                                                    .white_clr,
                                                fontWeight:
                                                FontWeight.bold,
                                                fontSize: height / 50),
                                          )),
                                    ),
                                    Expanded(
                                      flex: 5,
                                      child: Container(
                                        margin: EdgeInsets.only(
                                            left: width / 60,
                                            right: width / 60,
                                            top: 2),
                                        child: Center(
                                          child: Container(
                                            height: height / 25,
                                            decoration:
                                            const BoxDecoration(
                                              // color: Colors.grey.shade200,
                                              color: Colour_configs
                                                  .jmbo_lgo_pink,
                                              // borderRadius:
                                              //     BorderRadius.circular(
                                              //         width / 100),
                                              // border: Border.fromBorderSide(
                                              //     BorderSide.none)
                                            ),
                                            margin: const EdgeInsets.only(
                                                left: 0, right: 5),


                                            /*child: TypeAheadFormField(
                                                    textFieldConfiguration:
                                                        TextFieldConfiguration(
                                                      enabled: true,
                                                      controller: this
                                                          .Itm_cde_DrpTxt_cntrlr,
                                                      cursorColor: Colors.white,
                                                      keyboardType:
                                                          TextInputType.text,
                                                      style: TextStyle(
                                                          color: Colors.white),
                                                      decoration:
                                                          InputDecoration(
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderSide: const BorderSide(
                                                              color:
                                                                  Colour_configs
                                                                      .white_clr,
                                                              width: 2.0),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      width /
                                                                          35),
                                                        ),
                                                        enabledBorder:
                                                            const OutlineInputBorder(
                                                                borderSide: BorderSide(
                                                                    width: 2,
                                                                    color: Colors
                                                                        .white)),
                                                        border: const OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                                    color: Colors
                                                                        .white,
                                                                    width: 2)),

                                                        suffixIcon: const Icon(
                                                          Icons
                                                              .keyboard_arrow_down,
                                                          color: Colors.white,
                                                        ),
                                                        // labelText: 'Select Sym Model',
                                                        hintText:
                                                            "Select Item Code",
                                                        hintStyle:
                                                            const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 16.0,
                                                        ),
                                                        contentPadding:
                                                            const EdgeInsets
                                                                    .only(
                                                                bottom: 4,
                                                                left: 8),
                                                      ),
                                                    ),
                                                    suggestionsCallback:
                                                        (pattern) {
                                                      return Drp_dwn_ld_ItemCode_spnr
                                                          .getSuggestions(
                                                              pattern);
                                                    },
                                                    itemBuilder:
                                                        (context, suggestion) {
                                                      return ListTile(
                                                        title: Text(suggestion
                                                            .toString()),
                                                      );
                                                    },
                                                    transitionBuilder: (context,
                                                        suggestionsBox,
                                                        controller) {
                                                      return suggestionsBox;
                                                    },
                                                    onSuggestionSelected:
                                                        (suggestion) {
                                                      setState(() {
                                                        Selected_ItemCode =
                                                            suggestion
                                                                .toString();
                                                        get_slctd_itm_data();
                                                        // for (int i = 0;
                                                        //     i < addTruckModel.truckType!.length;
                                                        //     i++) {
                                                        //   print('ew' +
                                                        //       addTruckModel
                                                        //           .truckType![i].truckTypeName
                                                        //           .toString());
                                                        //   if (dropvalue ==
                                                        //       addTruckModel
                                                        //           .truckType![i].truckTypeName
                                                        //           .toString()) {
                                                        //     trucktypeid = addTruckModel
                                                        //         .truckType![i].truckTypeCode
                                                        //         .toString();
                                                        //     print(
                                                        //         'eew' + trucktypeid.toString());
                                                        //   }
                                                        // }
                                                      });

                                                      Itm_cde_DrpTxt_cntrlr
                                                              .text =
                                                          suggestion.toString();
                                                    },
                                                    validator: (value) {
                                                      if (value!.isEmpty) {
                                                        return 'Please select Defect';
                                                      } else {
                                                        return 'nothing';
                                                      }
                                                    },
                                                    // onSaved: (value) => this._selectedCity = value,
                                                  ),*/



                                            child: Autocomplete<Estimation_itm_cde_spnr_mdl>(

                                              optionsBuilder: (TextEditingValue textEditingValue) {

                                                return itm_cde_Spinner_List.details.where((Estimation_itm_cde_spnr_mdl model) =>
                                                    model.iTEMCODE.toString().toLowerCase().trim().contains(textEditingValue.text.toString().toLowerCase().trim())).toList();

                                              },

                                              displayStringForOption: (Estimation_itm_cde_spnr_mdl components) =>
                                                  components.iTEMCODE.toString(),

                                              fieldViewBuilder: (BuildContext context,
                                                  TextEditingController fieldCntrlr, FocusNode fieldFocus, VoidCallback onfieldSubmited){

                                                return TextField(
                                                  enabled: Repair_DrpTxt_isenable,
                                                  decoration: InputDecoration(
                                                    focusedBorder:
                                                    OutlineInputBorder(
                                                      borderSide: const BorderSide(
                                                          color:
                                                          Colour_configs
                                                              .white_clr,
                                                          width: 2.0),
                                                      borderRadius:
                                                      BorderRadius
                                                          .circular(
                                                          width /
                                                              35),
                                                    ),
                                                    enabledBorder:
                                                    const OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                            width: 2,
                                                            color: Colors
                                                                .white)),
                                                    border: const OutlineInputBorder(
                                                        borderSide:
                                                        BorderSide(
                                                            color: Colors
                                                                .white,
                                                            width: 2)),

                                                    suffixIcon: const Icon(
                                                      Icons
                                                          .keyboard_arrow_down,
                                                      color: Colors.white,
                                                    ),
                                                    // labelText: 'Select Sym Model',
                                                    hintText:
                                                    "Select Item Code",
                                                    hintStyle:
                                                    const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 16.0,
                                                    ),
                                                    contentPadding:
                                                    const EdgeInsets
                                                        .only(
                                                        bottom: 4,
                                                        left: 8),
                                                  ),
                                                  controller: fieldCntrlr,
                                                  focusNode: fieldFocus,
                                                  style: TextStyle(fontWeight: FontWeight.bold),
                                                );
                                              },

                                              onSelected: (Estimation_itm_cde_spnr_mdl selectedValue){
                                                print("Selected : ${selectedValue.iTEMCODE}");

                                                setState(() {
                                                  Selected_ItemCode =
                                                      selectedValue.iTEMCODE
                                                          .toString();
                                                  get_slctd_itm_data();
                                                  // for (int i = 0;
                                                  //     i < addTruckModel.truckType!.length;
                                                  //     i++) {
                                                  //   print('ew' +
                                                  //       addTruckModel
                                                  //           .truckType![i].truckTypeName
                                                  //           .toString());
                                                  //   if (dropvalue ==
                                                  //       addTruckModel
                                                  //           .truckType![i].truckTypeName
                                                  //           .toString()) {
                                                  //     trucktypeid = addTruckModel
                                                  //         .truckType![i].truckTypeCode
                                                  //         .toString();
                                                  //     print(
                                                  //         'eew' + trucktypeid.toString());
                                                  //   }
                                                  // }
                                                });

                                                Itm_cde_DrpTxt_cntrlr.text =
                                                    selectedValue.iTEMCODE.toString();

                                              },

                                              optionsViewBuilder: (BuildContext context,
                                                  AutocompleteOnSelected<Estimation_itm_cde_spnr_mdl> onSelected,
                                                  Iterable<Estimation_itm_cde_spnr_mdl> componentsList) {

                                                return Align(
                                                  alignment: Alignment.topLeft,
                                                  child: Material(
                                                    child: Container(
                                                      width: width/1.080,
                                                      child: ListView.builder(
                                                          padding: EdgeInsets.all(10),
                                                          itemCount: componentsList.length,
                                                          itemBuilder: (BuildContext context, int index) {

                                                            final Estimation_itm_cde_spnr_mdl option =
                                                            componentsList.elementAt(index);

                                                            return GestureDetector(
                                                              onTap: () {
                                                                onSelected(option);
                                                              },
                                                              child: ListTile(
                                                                title: Text(option.iTEMCODE.toString(),
                                                                  style: const TextStyle(
                                                                    fontWeight: FontWeight.w500,
                                                                  ),),
                                                              ),
                                                            );

                                                          }),
                                                    ),
                                                  ),
                                                );

                                              },
                                            ),




                                          ),
                                        ),
                                      ),
                                      // child: Container(
                                      //     width: width / 5,
                                      //     margin: EdgeInsets.only(
                                      //         left: width / 40),
                                      //     child: Text(
                                      //       "widget.JobNum.toString()",
                                      //       // overflow: TextOverflow.ellipsis,
                                      //       style: TextStyle(
                                      //           color:
                                      //               Colour_configs.white_clr,
                                      //           fontWeight: FontWeight.bold,
                                      //           fontSize: height / 50),
                                      //     )),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Container(
                            margin: const EdgeInsets.all(0),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                      margin: EdgeInsets.only(
                                          left: width / 35),
                                      child: const Text(
                                        "Item Desc",
                                        style: TextStyle(
                                            color:
                                            Colour_configs.white_clr,
                                            fontWeight: FontWeight.normal,
                                            fontSize: 14),
                                      )),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                      width: width / 5,
                                      margin: EdgeInsets.only(
                                          left: width / 40),
                                      child: Text(
                                        ":",
                                        // overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            color:
                                            Colour_configs.white_clr,
                                            fontWeight: FontWeight.bold,
                                            fontSize: height / 50),
                                      )),
                                ),
                                Expanded(
                                  flex: 5,
                                  child: Container(
                                      width: width / 5,
                                      margin: EdgeInsets.only(
                                          left: width / 40),
                                      child: Text(
                                        ItemDesc.toString(),
                                        // overflow: TextOverflow.ellipsis,
                                        maxLines: 2,
                                        style: const TextStyle(
                                            color:
                                            Colour_configs.white_clr,
                                            fontWeight: FontWeight.normal,
                                            fontSize: 14),
                                      )),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Container(
                            margin: const EdgeInsets.all(0),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                      margin: EdgeInsets.only(
                                          left: width / 35),
                                      child: const Text(
                                        "Listed Prz",
                                        maxLines: 1,
                                        style: TextStyle(
                                            color:
                                            Colour_configs.white_clr,
                                            fontWeight: FontWeight.normal,
                                            fontSize: 14),
                                      )),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                      width: width / 5,
                                      margin: EdgeInsets.only(
                                          left: width / 40),
                                      child: Text(
                                        ":",
                                        // overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            color:
                                            Colour_configs.white_clr,
                                            fontWeight: FontWeight.bold,
                                            fontSize: height / 50),
                                      )),
                                ),
                                Expanded(
                                  flex: 5,
                                  child: Container(
                                      width: width / 5,
                                      margin: EdgeInsets.only(
                                          left: width / 40),
                                      child: Text(
                                        ListedPrize.toString(),
                                        // overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            color:
                                            Colour_configs.white_clr,
                                            fontWeight: FontWeight.normal,
                                            fontSize: 14),
                                      )),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Container(
                            margin: const EdgeInsets.all(0),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                      margin: EdgeInsets.only(
                                          left: width / 35),
                                      child: const Text(
                                        "Quantity",
                                        style: TextStyle(
                                            color:
                                            Colour_configs.white_clr,
                                            fontWeight: FontWeight.normal,
                                            fontSize: 14),
                                      )),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                      width: width / 5,
                                      margin: EdgeInsets.only(
                                          left: width / 40),
                                      child: Text(
                                        ":",
                                        // overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            color:
                                            Colour_configs.white_clr,
                                            fontWeight: FontWeight.bold,
                                            fontSize: height / 50),
                                      )),
                                ),
                                Expanded(
                                  flex: 5,
                                  child: Container(
                                      width: width / 5,
                                      margin: EdgeInsets.only(
                                          right: width / 60,
                                          left: width / 60),
                                      // margin: EdgeInsets.all(3),
                                      // child: Text(
                                      //   "widget.JobType.toString()",
                                      //   // overflow: TextOverflow.ellipsis,
                                      //   style: TextStyle(
                                      //       color:
                                      //           Colour_configs.white_clr,
                                      //       fontWeight: FontWeight.bold,
                                      //       fontSize: height / 50),
                                      // )
                                      child: TextField(
                                        controller: bill_rate_cntrlr,
                                        cursorColor: Colors.white,
                                        keyboardType:
                                        TextInputType.number,
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .allow(RegExp('[0-9]')),
                                        ],
                                        decoration: InputDecoration(
                                          // focusColor: Colors.white,
                                            focusedBorder:
                                            OutlineInputBorder(
                                              borderSide:
                                              const BorderSide(
                                                  color:
                                                  Colour_configs
                                                      .white_clr,
                                                  width: 2.0),
                                              borderRadius:
                                              BorderRadius.circular(
                                                  width / 35),
                                            ),
                                            enabledBorder:
                                            const OutlineInputBorder(
                                                borderSide:
                                                BorderSide(
                                                    width: 2,
                                                    color: Colors
                                                        .white)),
                                            border:
                                            const OutlineInputBorder(
                                                borderSide:
                                                BorderSide(
                                                    color: Colors
                                                        .white,
                                                    width: 2))),
                                        style: TextStyle(
                                            color:
                                            Colour_configs.white_clr,
                                            fontWeight: FontWeight.bold,
                                            fontSize: height / 50),
                                      )),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        )
                      ],
                    ),
                  )),
              InkWell(
                onTap: () {
                  print(
                      "item Code chhhhhhheck : ${Itm_cde_DrpTxt_cntrlr.text.toString()}");
                  // sumfuc(ListedPrize, bill_rate_cntrlr.text.toString());
                  int value =
                      40 * int.parse(bill_rate_cntrlr.text.toString());
                  tableModel.add(tableadd_model(
                    Itm_cde_DrpTxt_cntrlr.text.toString(),
                    ItemDesc,
                    bill_rate_cntrlr.text.toString(),
                    ListedPrize.toString(),
                    value.toString(),
                  ));

                  sumvalues.clear();
                  sumvalues.add(
                      double.parse(bill_rate_cntrlr.text.toString()));

                  for (int mk = 0; mk < sumvalues.length; mk++) {
                    Total_Amout += sumvalues[mk];
                    print("Total lne amt : ${Total_Amout.toString()}");
                  }

                  // Total_Amout = sumvalues.Total_Amout;
                  // double int_listed_prz = double.parse(ListedPrize);
                  // double int_total_amt =
                  //     double.parse(bill_rate_cntrlr.text.toString());
                  // Total_Amout = int_listed_prz + int_total_amt;

                  Itm_cde_DrpTxt_cntrlr.text = "";
                  ItemDesc = "";
                  ListedPrize = "";
                  bill_rate_cntrlr.text = "";

                  print(
                      "check addressdddd : ${tableModel[0].ItemDesc.toString()}");
                  setState(() {});
                },
                child: Container(
                  height: height / 23,
                  width: width / 4,
                  decoration: BoxDecoration(
                      color: Colour_configs.jmbo_lgo_pink,
                      borderRadius:
                      BorderRadius.all(Radius.circular(width / 35))),
                  child: Center(
                    child: Container(
                      height: height / 23,
                      width: width / 4,
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: Colour_configs.white_clr,
                              width: 1.5),
                          borderRadius: BorderRadius.all(
                              Radius.circular(width / 35))),
                      child: Center(
                        child: Text(
                          "Add",
                          style: TextStyle(
                            color: Colour_configs.white_clr,
                            fontSize: height / 60,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              tableModel.length != 0
                  ? Container(
                height: height / 2.5,
                width: width,
                margin: EdgeInsets.all(5),
                child: SingleChildScrollView(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      showBottomBorder: true,
                      columnSpacing: 8,
                      // decoration: BoxDecoration(
                      //     border: Border(
                      //         right: Divider.createBorderSide(context, width: 2),
                      //         left: Divider.createBorderSide(context, width: 2)),
                      //     color: Colors.grey,
                      //     ),
                      columns: const <DataColumn>[
                        DataColumn(label: Text("S.No")),
                        DataColumn(label: Text("ItemCode")),
                        DataColumn(label: Text("Desc")),
                        DataColumn(label: Text("Qty")),
                        DataColumn(label: Text("Rate")),
                        DataColumn(label: Text("Amount")),
                      ],
                      rows: tableModel
                          .map(
                            (list) => DataRow(
                          cells: [
                            DataCell(
                              Text(
                                (tableModel.indexOf(list) + 1)
                                    .toString(),
                                style: const TextStyle(
                                    fontSize: 13),
                              ),
                            ),
                            DataCell(
                              Text(
                                list.ItemCode.toString(),
                                style: const TextStyle(
                                    fontSize: 13),
                              ),
                            ),
                            DataCell(
                              Text(
                                list.ItemDesc.toString()
                                    .substring(0, 10),
                                style: const TextStyle(
                                    fontSize: 13),
                              ),
                            ),
                            DataCell(
                              Text(
                                list.qty.toString(),
                                style: const TextStyle(
                                    fontSize: 13),
                              ),
                            ),
                            DataCell(
                              Text(
                                list.prize.toString(),
                                style: const TextStyle(
                                    fontSize: 13),
                              ),
                            ),
                            DataCell(
                              Text(
                                list.Amount.toString(),
                                style: const TextStyle(
                                    fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      )
                          .toList(),
                    ),
                  ),
                ),
              )
                  : Container(
                height: height / 2.5,
                width: width,
                margin: const EdgeInsets.all(0),
                child: Center(
                  child: Container(
                      margin: EdgeInsets.only(top: height / 10),
                      child: const Text(
                        'Please Add a Item.!!',
                        style:
                        TextStyle(fontWeight: FontWeight.w600),
                      )),
                ),
              ),
              Container(
                margin: EdgeInsets.all(width / 60),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Flexible(
                          flex: 6,
                          child: Container(
                            alignment: Alignment.centerRight,
                            height: height / 30,
                            width: width,
                            margin: EdgeInsets.only(left: width / 30),
                            child: Text(
                              "Total",
                              style: TextStyle(
                                  color: Colour_configs.black_clr,
                                  fontSize: width / 25,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: Container(
                            height: height / 30,
                            alignment: Alignment.centerRight,
                            child: Text(
                              " :",
                              style: TextStyle(
                                  color: Colour_configs.black_clr,
                                  fontSize: width / 25,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 2,
                          child: Container(
                            width: width,
                            height: height / 30,
                            alignment: Alignment.centerRight,
                            margin: EdgeInsets.only(left: width / 30),
                            child: Text(
                              "${Total_Amout.toStringAsFixed(2)}",
                              style: TextStyle(
                                  color: Colour_configs.black_clr,
                                  fontSize: width / 25,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Visibility(
                      visible: false,
                      child: Row(
                        children: [
                          Flexible(
                            flex: 6,
                            child: Container(
                              height: height / 30,
                              width: width,
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.only(left: width / 30),
                              child: Text(
                                "Service Charge",
                                style: TextStyle(
                                    color: Colour_configs.black_clr,
                                    fontSize: width / 25,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                          Flexible(
                            flex: 1,
                            child: Container(
                              height: height / 30,
                              alignment: Alignment.centerRight,
                              child: Text(
                                " :",
                                style: TextStyle(
                                    color: Colour_configs.black_clr,
                                    fontSize: width / 25,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                          Flexible(
                            flex: 2,
                            child: Container(
                              width: width,
                              height: height / 30,
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.only(left: width / 30),
                              child: Text(
                                "200",
                                style: TextStyle(
                                    color: Colour_configs.black_clr,
                                    fontSize: width / 25,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Visibility(
                      visible: false,
                      child: Row(
                        children: [
                          Flexible(
                            flex: 6,
                            child: Container(
                              height: height / 30,
                              width: width,
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.only(left: width / 30),
                              child: Text(
                                "Discount",
                                style: TextStyle(
                                    color: Colour_configs.black_clr,
                                    fontSize: width / 25,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                          Flexible(
                            flex: 1,
                            child: Container(
                              height: height / 30,
                              alignment: Alignment.centerRight,
                              child: Text(
                                " :",
                                style: TextStyle(
                                    color: Colour_configs.black_clr,
                                    fontSize: width / 25,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                          Flexible(
                            flex: 2,
                            child: Container(
                              width: width,
                              height: height / 30,
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.only(left: width / 30),
                              child: Text(
                                "300",
                                style: TextStyle(
                                    color: Colour_configs.black_clr,
                                    fontSize: width / 25,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: height / 100,
                    ),
                    Container(
                      margin: const EdgeInsets.only(
                          bottom: 10, left: 10, right: 10),
                      child: CustomPaint(
                          painter: DrawDottedhorizontalline()),
                    ),
                    Row(
                      children: [
                        Flexible(
                          flex: 6,
                          child: Container(
                            height: height / 30,
                            width: width,
                            alignment: Alignment.centerRight,
                            margin: EdgeInsets.only(left: width / 30),
                            child: Text(
                              "Net Inv Amt",
                              style: TextStyle(
                                  color: Colour_configs.black_clr,
                                  fontSize: width / 25,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: Container(
                            height: height / 30,
                            alignment: Alignment.centerRight,
                            child: Text(
                              " :",
                              style: TextStyle(
                                  color: Colour_configs.black_clr,
                                  fontSize: width / 25,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 2,
                          child: Container(
                            width: width,
                            height: height / 30,
                            alignment: Alignment.centerRight,
                            margin: EdgeInsets.only(left: width / 30),
                            child: Text(
                              "${Total_Amout.toStringAsFixed(2)}",
                              style: TextStyle(
                                  color: Colour_configs.black_clr,
                                  fontSize: width / 25,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      margin: const EdgeInsets.only(
                          top: 10, left: 10, right: 10),
                      child: CustomPaint(
                          painter: DrawDottedhorizontalline()),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      )
          : Container(
        margin: EdgeInsets.zero,
        child: Center(
          child: Lottie.asset('assets/linear_loding_anim.json',
              repeat: true,
              reverse: true,
              animate: true,
              width: width / 1.5),
        ),
      ),
    );
  }





  showInformationDialog(BuildContext context) async {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return await showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setState) {
            return AlertDialog(

            );
          });
        });
  }






// Photo Screen
  Photo_Screen(context) {
    print("Inside Execution Widget");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return StatefulBuilder(builder: (BuildContext context, void Function(void Function()) setState) {
      return ClipRRect(
        // borderRadius: BorderRadius.circular(30.0),
        // borderRadius: BorderRadius.only(
        //   topRight: Radius.circular(90),
        //   bottomLeft: Radius.circular(90),
        //   topLeft: Radius.circular(30),
        //   bottomRight: Radius.circular(30),
        // ),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            // color: Colors.white.withOpacity(0.3),
/*            height: image_isselected ? MediaQuery.of(context).size.height / 2.1
                : MediaQuery.of(context).size.height / 2.7,*/
            height: image_isselected ? MediaQuery.of(context).size.height/1.2
                : MediaQuery.of(context).size.height/1.5,
            width: MediaQuery.of(context).size.width / 1,
            decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colour_configs.jmbo_lgo_pink, width: 2),
                borderRadius: BorderRadius.circular(30.0)),
            child: Stack(
              children: <Widget>[
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                        height: height / 20,
                        width: width / 1,
                        margin:
                        EdgeInsets.only(left: width / 30, top: height / 80),
                        child: Row(
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: const Icon(
                                Icons.arrow_back_outlined,
                                color: Colour_configs.black_clr,
                              ),
                            ),
                            SizedBox(
                              width: width / 35,
                            ),
                            Text(
                              "Photo",
                              style: TextStyle(
                                  color: Colour_configs.black_clr,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18),
                            ),
                            SizedBox(
                              width: width / 25,
                            ),
                            Container(
                              width: width / 2.7,
                              alignment: Alignment.centerRight,
                              child: InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Icon(
                                  Icons.cancel_outlined,
                                  color: Colour_configs.jmbo_lgo_pink,
                                  size: width / 13,
                                ),
                              ),
                            ),
                          ],
                        )),

                    SizedBox(
                      height: height / 40,
                    ),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            print("check permission : 123");
                            // await Permission.camera.request();

                            try {
                              await Permission.camera.request();
                              var status = await Permission.camera.status;

                              if (status.isDenied) {
                                await Permission.camera.request();
                                // We didn't ask for permission yet or the permission has been denied before but not permanently.
                                print("Permission is denined.");
                              }else if(status.isGranted){
                              //   //permission is already granted.
                              //   print("Permission is already granted.");
                              //   // PickedFile? pickedFile = await ImagePicker().getImage(
                              //   XFile? pickedFile = await ImagePicker().pickImage(
                              //     // source: ImageSource.gallery,
                              //     source: ImageSource.camera,
                              //     maxWidth: 1800,
                              //     maxHeight: 1800,
                              //   );
                              //
                              //
                              //
                              //   final bytes = await pickedFile!.readAsBytes();
                              //   final kb = bytes.length / 1024;
                              //   final mb = kb / 1024;
                              //
                              //   print('original image size:'+mb.toString());
                              //
                              //   final dir = await path_provider.getTemporaryDirectory();
                              //   // final targetPath = '${dir.absolute.path}/temp.jpg';
                              //   final targetPath = '${dir.absolute.path}'+pickedFile!.path.split("/").last;
                              //
                              //   // converting original image to compress it
                              //   /*final result = await FlutterImageCompress.compressAndGetFile(
                              //   pickedFile!.path,
                              //   targetPath,
                              //   minHeight: 1080, //you can play with this to reduce siz
                              //   minWidth: 1080,
                              //   quality: 90, // keep this high to get the original quality of image
                              // );
                              //
                              // final data = await result!.readAsBytes() ;
                              // final newKb = data.length / 1024;
                              // final newMb = newKb / 1024;
                              // print('compress image size:'+newMb.toString());*/
                              //
                              //
                              //   /// new Method Image Compress
                              //   File imageFilelocal = File(pickedFile.path);
                              //   List<int> imageBytes = await imageFilelocal.readAsBytes();
                              //   Uint8List compressedImageBytes = Uint8List.fromList(imageBytes);
                              //   img.Image? originalImage = img.decodeImage(compressedImageBytes);
                              //   List<int> compressedImage = img.encodeJpg(originalImage!, quality: 90);
                              //   // img.Image? originalImage = img.decodeImage(imageBytes);
                              //   // File compressedFile = await File(imageFile.parent.path)
                              //   File compressedFile = await File(imageFilelocal.path)
                              //       .writeAsBytes(compressedImage);
                              //
                              //
                              //
                              //   if (pickedFile != null) {
                              //     // imagefile = File(pickedFile.path);
                              //
                              //     // imagefile = File(result.path);
                              //     imagefile = File(compressedFile.path);
                              //     image_isselected = true;
                              //     setState(() {});
                              //     print ("check Image file : "+imagefile.toString());
                              //   }
                              }else if(status.isPermanentlyDenied){
                                await Permission.camera.request();
                                //permission is permanently denied.
                                print("Permission is permanently denied");
                              }else if(status.isRestricted){
                                await Permission.camera.request();
                                //permission is OS restricted.
                                print("Permission is OS restricted.");
                              }
                            } catch (e) {
                              Fluttertoast.showToast(
                                  msg: ""+e.toString(),
                                  backgroundColor: Colors.red,
                                  toastLength: Toast.LENGTH_SHORT,
                                  textColor: Colors.white,
                                  fontSize: 14
                              );
                              print("Exception throw on : "+e.toString());
                            }
                          },
                          child: Container(
                            // height: height/10,
                            // width: width/8,
                            child: Column(
                              children: [
                                Image.asset("assets/camera.png",width: width/5,),
                                SizedBox(height: height/70,),
                                Text("Camera",
                                  style: TextStyle(
                                    fontSize: height/60,
                                    fontWeight: FontWeight.w600,
                                  ),),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () async {
                            try {
                              // await Permission.mediaLibrary.request();
                              await Permission.storage.request();
                              var status = await Permission.storage.status;

                              if (status.isDenied) {
                                await Permission.storage.request();
                                // We didn't ask for permission yet or the permission has been denied before but not permanently.
                                print("Permission is denined.");
                              }else if(status.isGranted){
                                //permission is already granted.
                                print("Permission is already granted.");
                                // setState(() async {
                                //   // PickedFile? pickedFile = await ImagePicker().getImage(
                                //   XFile? pickedFile = await ImagePicker().pickImage(
                                //     // source: ImageSource.gallery,
                                //     source: ImageSource.gallery,
                                //     maxWidth: 1800,
                                //     maxHeight: 1800,
                                //   );
                                //
                                //
                                //   final bytes = await pickedFile!.readAsBytes();
                                //   final kb = bytes.length / 1024;
                                //   final mb = kb / 1024;
                                //   // imagefile!.path.split("/").last
                                //   print('gallery original image size:'+mb.toString());
                                //   print('path name :'+pickedFile!.path.split("/").last);
                                //
                                //   final dir = await path_provider.getTemporaryDirectory();
                                //   // final targetPath = '${dir.absolute.path}/temp.jpg';
                                //   final targetPath = '${dir.absolute.path}'+pickedFile!.path.split("/").last;
                                //   // final targetPath = pickedFile!.path.split("/").last;
                                //   // final targetPath = '${dir.absolute.path.split("/").last}';
                                //   print('sfafsfsd  :'+targetPath.toString());
                                //   // converting original image to compress it
                                //   /*final result = await FlutterImageCompress.compressAndGetFile(
                                //   pickedFile!.path,
                                //   // pickedFile!.path,
                                //   targetPath,
                                //   minHeight: 1080, //you can play with this to reduce siz
                                //   minWidth: 1080,
                                //   quality: 90, // keep this high to get the original quality of image
                                // );
                                //
                                // final data = await result!.readAsBytes() ;
                                // final newKb = data.length / 1024;
                                // final newMb = newKb / 1024;
                                //
                                // print('gallery compress image size:'+newMb.toString());*/
                                //
                                //
                                //
                                //   /// new Method Image Compress
                                //   File imageFilelocal = File(pickedFile.path);
                                //   List<int> imageBytes = await imageFilelocal.readAsBytes();
                                //   Uint8List compressedImageBytes = Uint8List.fromList(imageBytes);
                                //   img.Image? originalImage = img.decodeImage(compressedImageBytes);
                                //   List<int> compressedImage = img.encodeJpg(originalImage!, quality: 90);
                                //   // img.Image? originalImage = img.decodeImage(imageBytes);
                                //   // File compressedFile = await File(imageFile.parent.path)
                                //   File compressedFile = await File(imageFilelocal.path)
                                //       .writeAsBytes(compressedImage);
                                //
                                //
                                //
                                //   if (pickedFile != null) {
                                //     setState(() {
                                //       // imagefile = File(pickedFile.path);
                                //       // imagefile = File(result.path);
                                //       imagefile = File(compressedFile.path);
                                //       image_isselected = true;
                                //       //setState(() {});
                                //       print ("check Image file : "+imagefile.toString());
                                //     });
                                //
                                //   }
                                // }
                                //
                                //
                                // );
                              }else if(status.isPermanentlyDenied){
                                await Permission.storage.request();
                                //permission is permanently denied.
                                print("Permission is permanently denied");
                              }else if(status.isRestricted){
                                await Permission.storage.request();
                                //permission is OS restricted.
                                print("Permission is OS restricted.");
                              }
                            } catch (e) {
                              Fluttertoast.showToast(
                                  msg: ""+e.toString(),
                                  backgroundColor: Colors.red,
                                  toastLength: Toast.LENGTH_SHORT,
                                  textColor: Colors.white,
                                  fontSize: 14
                              );
                              print("Exception throw on : "+e.toString());
                            }
                          },
                          child: Container(
                            // height: height/10,
                            // width: width/8,
                            child: Column(
                              children: [
                                Image.asset("assets/gallery.png",width: width/5,),
                                SizedBox(height: height/70,),
                                Text("Gallery",
                                  style: TextStyle(
                                    fontSize: height/60,
                                    fontWeight: FontWeight.w600,
                                  ),)
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height:height/60),

                    Visibility(
                      visible: image_isselected,
                      // visible: false,
                      child: Center(
                          child: Container(
                              margin: EdgeInsets.only(top: height/80,bottom: height/80),
                              height: height/10,
                              width: width/5,
                              child: image_isselected ? Image.file(
                                File(imagefile!.path),fit: BoxFit.cover,
                                // "assets/camera.png",width: width/5,height: height/8,
                                // imagefile!,width: width/5,height: height/8,
                              ) : Container())),
                    ),

                    SizedBox(height:height/60),

                    InkWell(
                      onTap: () {
                        print("Submit button clicked");

                        if (image_isselected==true) {
                          Navigator.pop(context);
                          Photoupload();
                        } else {
                          Fluttertoast.showToast(msg: "Please Select a Image then try again.!!",
                              backgroundColor: Colors.red);
                        }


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

                    SizedBox(height:height/60),

                    Container(
                      // height: height / 3.150,
                      height: image_isselected ? height/2.810 : height / 3.150,
                      // color: Colors.tealAccent,
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          border: Border.all(
                            color: Colour_configs.jmbo_lgo_pink,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(25))),
                      child: previous_image_list.details.length>0 ? ListView.builder(
                        shrinkWrap: true,
                        // scrollDirection: Axis.vertical,
                        padding: EdgeInsets.all(width / 20),
                        physics: const BouncingScrollPhysics(
                            parent: AlwaysScrollableScrollPhysics()),
                        // physics: AlwaysScrollableScrollPhysics(),
                        itemCount: previous_image_list.details.length,
                        itemBuilder: (BuildContext context, int index_val) {
                          return Container(
                            margin: EdgeInsets.only(bottom: width / 25),
                            height: height / 12.5,
                            decoration: BoxDecoration(
                              color: Colour_configs.white_clr,
                              border: Border.all(
                                  color: Colour_configs.jmbo_lgo_pink, width: 2),
                              borderRadius:
                              const BorderRadius.all(Radius.circular(20)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 40,
                                  spreadRadius: 10,
                                ),
                              ],
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Stack(
                                    children: [
                                      Column(
                                        // mainAxisAlignment:
                                        //     MainAxisAlignment.spaceEvenly,
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              print("Select Image name : "+
                                                  previous_image_list.details[index_val].uScrPath.toString());
                                              Navigator.push(context, MaterialPageRoute(builder: (builder)=> ImageOpenFullScrn(ImageURL: previous_image_list.details[index_val].uScrPath.toString(),)));
                                            },
                                            child: Container(
                                              margin: const EdgeInsets.only(left: 8),
                                              child: Center(
                                                  child:
                                                  // https://www.google.com/imgres?imgurl=https%3A%2F%2Fcdn.dribbble.com%2Fusers%2F308682%2Fscreenshots%2F16316303%2Fmedia%2Ff9b4306971586e66bf77c5a63101e762.png%3Fresize%3D400x0&tbnid=dlRSFDDBke-EbM&vet=12ahUKEwjIqdCzt-CAAxWT5TgGHRprBvgQMygAegQIARB0..i&imgrefurl=https%3A%2F%2Fdribbble.com%2Ftags%2Flogin%2520screen&docid=5wJ6ZFOJHrDRXM&w=400&h=300&q=login%20screen&ved=2ahUKEwjIqdCzt-CAAxWT5TgGHRprBvgQMygAegQIARB0
                                                  previous_image_list.details[index_val].uScrPath.toString()!=null ? Image.network(
                                                    height: height/25,
                                                    cacheHeight: 75,
                                                    cacheWidth: 100,
                                                    //'http://51.141.10.178:8000/scaled_f1495b7f-3714-4c1a-ae64-4c26b2e0b1958719719294055259657.jpg'
                                                    previous_image_list.details[index_val].uScrPath.toString(),

                                                  ) :
                                                  Image.network(
                                                      height: height/25,
                                                      cacheHeight: 75,
                                                      cacheWidth: 100,
                                                      //'http://51.141.10.178:8000/scaled_f1495b7f-3714-4c1a-ae64-4c26b2e0b1958719719294055259657.jpg'
                                                      'https://cdn-icons-png.flaticon.com/128/11696/11696725.png'
                                                  )
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                // Expanded(
                                //     child: Column(
                                //   crossAxisAlignment: CrossAxisAlignment.center,
                                //   mainAxisAlignment: MainAxisAlignment.center,
                                //   children: [
                                //     Container(
                                //       margin: const EdgeInsets.all(0),
                                //       child: Icon(
                                //         Icons.menu_open_sharp,
                                //         color: Colors.grey,
                                //         size: width / 11,
                                //       ),
                                //     ),
                                //   ],
                                // )),
                              ],
                            ),
                          );
                        },
                      )
                          : Container(),
                    ),




                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });


    // return ClipRRect(
    //   // borderRadius: BorderRadius.circular(30.0),
    //   // borderRadius: BorderRadius.only(
    //   //   topRight: Radius.circular(90),
    //   //   bottomLeft: Radius.circular(90),
    //   //   topLeft: Radius.circular(30),
    //   //   bottomRight: Radius.circular(30),
    //   // ),
    //   child: SingleChildScrollView(
    //     scrollDirection: Axis.vertical,
    //     child: Container(
    //       // color: Colors.white.withOpacity(0.3),
    //       height: image_isselected ? MediaQuery.of(context).size.height / 2.1
    //           : MediaQuery.of(context).size.height / 2.7,
    //       width: MediaQuery.of(context).size.width / 1,
    //       decoration: BoxDecoration(
    //           color: Colors.white,
    //           border: Border.all(color: Colour_configs.jmbo_lgo_pink, width: 2),
    //           borderRadius: BorderRadius.circular(30.0)),
    //       child: Stack(
    //         children: <Widget>[
    //           Column(
    //             mainAxisAlignment: MainAxisAlignment.start,
    //             children: [
    //               Container(
    //                   height: height / 20,
    //                   width: width / 1,
    //                   margin:
    //                   EdgeInsets.only(left: width / 30, top: height / 80),
    //                   child: Row(
    //                     children: [
    //                       InkWell(
    //                         onTap: () {
    //                           Navigator.pop(context);
    //                         },
    //                         child: const Icon(
    //                           Icons.arrow_back_outlined,
    //                           color: Colour_configs.black_clr,
    //                         ),
    //                       ),
    //                       SizedBox(
    //                         width: width / 35,
    //                       ),
    //                       Text(
    //                         "Photo",
    //                         style: TextStyle(
    //                             color: Colour_configs.black_clr,
    //                             fontWeight: FontWeight.bold,
    //                             fontSize: 18),
    //                       ),
    //                       SizedBox(
    //                         width: width / 25,
    //                       ),
    //                       Container(
    //                         width: width / 2.7,
    //                         alignment: Alignment.centerRight,
    //                         child: InkWell(
    //                           onTap: () {
    //                             Navigator.pop(context);
    //                           },
    //                           child: Icon(
    //                             Icons.cancel_outlined,
    //                             color: Colour_configs.jmbo_lgo_pink,
    //                             size: width / 13,
    //                           ),
    //                         ),
    //                       ),
    //                     ],
    //                   )),
    //
    //               SizedBox(
    //                 height: height / 40,
    //               ),
    //
    //             Row(
    //               crossAxisAlignment: CrossAxisAlignment.center,
    //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    //               children: [
    //                 GestureDetector(
    //                   onTap: () async {
    //                     print("check permission : 123");
    //                     // await Permission.camera.request();
    //
    //                     try {
    //                       await Permission.camera.request();
    //                       var status = await Permission.camera.status;
    //
    //                       if (status.isDenied) {
    //                         await Permission.camera.request();
    //                         // We didn't ask for permission yet or the permission has been denied before but not permanently.
    //                         print("Permission is denined.");
    //                       }else if(status.isGranted){
    //                         //permission is already granted.
    //                         print("Permission is already granted.");
    //                         _getFromCamera();
    //                       }else if(status.isPermanentlyDenied){
    //                         await Permission.camera.request();
    //                         //permission is permanently denied.
    //                         print("Permission is permanently denied");
    //                       }else if(status.isRestricted){
    //                         await Permission.camera.request();
    //                         //permission is OS restricted.
    //                         print("Permission is OS restricted.");
    //                       }
    //                     } catch (e) {
    //                       Fluttertoast.showToast(
    //                           msg: ""+e.toString(),
    //                           backgroundColor: Colors.red,
    //                           toastLength: Toast.LENGTH_SHORT,
    //                           textColor: Colors.white,
    //                           fontSize: 14
    //                       );
    //                       print("Exception throw on : "+e.toString());
    //                     }
    //                   },
    //                   child: Container(
    //                     // height: height/10,
    //                     // width: width/8,
    //                     child: Column(
    //                       children: [
    //                         Image.asset("assets/camera.png",width: width/5,),
    //                         SizedBox(height: height/70,),
    //                         Text("Camera",
    //                           style: TextStyle(
    //                             fontSize: height/60,
    //                             fontWeight: FontWeight.w600,
    //                           ),),
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //                 GestureDetector(
    //                   onTap: () async {
    //                     try {
    //                       // await Permission.mediaLibrary.request();
    //                       await Permission.storage.request();
    //                       var status = await Permission.storage.status;
    //
    //                       if (status.isDenied) {
    //                         await Permission.storage.request();
    //                         // We didn't ask for permission yet or the permission has been denied before but not permanently.
    //                         print("Permission is denined.");
    //                       }else if(status.isGranted){
    //                         //permission is already granted.
    //                         print("Permission is already granted.");
    //                         _getFromGallery();
    //                       }else if(status.isPermanentlyDenied){
    //                         await Permission.storage.request();
    //                         //permission is permanently denied.
    //                         print("Permission is permanently denied");
    //                       }else if(status.isRestricted){
    //                         await Permission.storage.request();
    //                         //permission is OS restricted.
    //                         print("Permission is OS restricted.");
    //                       }
    //                     } catch (e) {
    //                       Fluttertoast.showToast(
    //                           msg: ""+e.toString(),
    //                         backgroundColor: Colors.red,
    //                         toastLength: Toast.LENGTH_SHORT,
    //                         textColor: Colors.white,
    //                         fontSize: 14
    //                       );
    //                       print("Exception throw on : "+e.toString());
    //                     }
    //                   },
    //                   child: Container(
    //                     // height: height/10,
    //                     // width: width/8,
    //                     child: Column(
    //                       children: [
    //                         Image.asset("assets/gallery.png",width: width/5,),
    //                         SizedBox(height: height/70,),
    //                         Text("Gallery",
    //                         style: TextStyle(
    //                           fontSize: height/60,
    //                           fontWeight: FontWeight.w600,
    //                         ),)
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //
    //               SizedBox(height:height/60),
    //
    //               Visibility(
    //                 visible: image_isselected,
    //                 // visible: false,
    //                 child: Center(
    //                     child: Container(
    //                       margin: EdgeInsets.only(top: height/80,bottom: height/80),
    //                       height: height/10,
    //                         width: width/5,
    //                         child: image_isselected ? Image.file(
    //                           File(imagefile!.path),fit: BoxFit.cover,
    //                           // "assets/camera.png",width: width/5,height: height/8,
    //                           // imagefile!,width: width/5,height: height/8,
    //                         ) : Container())),
    //               ),
    //
    //               SizedBox(height:height/60),
    //
    //               InkWell(
    //                 onTap: () {
    //
    //                 },
    //                 child: Container(
    //                   height: height / 18,
    //                   width: width / 2.5,
    //                   decoration: BoxDecoration(
    //                       color: Colour_configs.jmbo_lgo_pink,
    //                       borderRadius:
    //                       BorderRadius.all(Radius.circular(width / 30))),
    //                   child: Container(
    //                     margin: const EdgeInsets.all(2.5),
    //                     decoration: BoxDecoration(
    //                       // color: Colour_configs.white_clr,
    //                         borderRadius:
    //                         BorderRadius.all(Radius.circular(width / 30)),
    //                         border: Border.all(
    //                             color: Colour_configs.white_clr, width: 2)),
    //                     child: const Center(
    //                       child: Text(
    //                         "Submit",
    //                         style: TextStyle(
    //                           color: Colour_configs.white_clr,
    //                           fontWeight: FontWeight.bold,
    //                           fontSize: 18,
    //                         ),
    //                       ),
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //             ],
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );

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

// class Constants {
//   Constants._();
//   static const double padding = 20;
//   static const double avatarRadius = 45;
// }

class BackendService {
  static Future<List> getSuggestions(String query) async {
    List<String> s = [];
    // if (AddtruckState.addTruckModel.truckType!.length == 0) {
    //   // return ["No details"];product_Dtl_group_drpden_list
    // } else {Product_Spinner_list
    for (int i = 0;
    i < Ticket_Details_pageState.Product_Spinner_list.details.length;
    i++)
      if (Ticket_Details_pageState.Product_Spinner_list.details[i].modelCode != null)
        if (Ticket_Details_pageState
            .Product_Spinner_list.details[i].modelCode!
            .toLowerCase()
            .contains(query.toLowerCase()))
          s.add(
              "${Ticket_Details_pageState.Product_Spinner_list.details[i].modelCode}");
    // s.add("${AddNewState.li3.data[i].itemName}-${AddNewState.li3.data[i].itemCode}");
    return s;
    //}
  }
}


class Drp_Dwn_Product_group {
  static Future<List> getSuggestions(String query) async {
    List<String> s = [];
    // if (AddtruckState.addTruckModel.truckType!.length == 0) {
    //   // return ["No details"];product_Dtl_group_drpden_list
    // } else {Product_Spinner_list
    for (int i = 0;
    i < Ticket_Details_pageState.product_Dtl_group_drpden_list.details.length;
    i++)
      if (Ticket_Details_pageState.product_Dtl_group_drpden_list.details[i].group != null)
        if (Ticket_Details_pageState
            .product_Dtl_group_drpden_list.details[i].group!
            .toLowerCase()
            .contains(query.toLowerCase()))
          s.add(
              "${Ticket_Details_pageState.product_Dtl_group_drpden_list.details[i].group}");
    // s.add("${AddNewState.li3.data[i].itemName}-${AddNewState.li3.data[i].itemCode}");
    return s;
    //}
  }
}


class Drp_dwn_ld_visti_crnt_status {
  static Future<List> getSuggestions(String query) async {
    List<String> s = [];
    // if (AddtruckState.addTruckModel.truckType!.length == 0) {
    //   // return ["No details"];
    // } else { DefectList
    for (int i = 0;
    i < Ticket_Details_pageState.PreiviousVisit_crnt_sts_drpdwn.length;
    i++) {
      if (Ticket_Details_pageState.PreiviousVisit_crnt_sts_drpdwn[i].toString()
          .toLowerCase()
          .contains(query.toLowerCase())) {
        s.add(
            "${Ticket_Details_pageState.PreiviousVisit_crnt_sts_drpdwn[i].toString()}");
      }
    }
    // s.add("${AddNewState.li3.data[i].itemName}-${AddNewState.li3.data[i].itemCode}");
    return s;
    //}
  }
}


class Drp_dwn_ld_Symptom_spnr {
  static Future<List> getSuggestions(String query) async {
    List<String> s = [];
    // if (AddtruckState.addTruckModel.truckType!.length == 0) {
    //   // return ["No details"];
    // } else { DefectList
    for (int i = 0;
    i < Ticket_Details_pageState.Spinner_List_sym.details!.length;
    i++) {
      if (Ticket_Details_pageState.Spinner_List_sym.details[i].tYPECODE ==
          "3") {
        if (Ticket_Details_pageState.Spinner_List_sym.details![i].nAME!
            .toLowerCase()
            .contains(query.toLowerCase())) {
          s.add(
              "${Ticket_Details_pageState.Spinner_List_sym.details![i].nAME}");
        }
      }
    }
    // s.add("${AddNewState.li3.data[i].itemName}-${AddNewState.li3.data[i].itemCode}");
    return s;
    //}
  }
}


class Drp_dwn_Defect_spnr {
  static Future<List> getSuggestions(String query) async {
    List<String> s = [];
    // if (AddtruckState.addTruckModel.truckType!.length == 0) {
    //   // return ["No details"];
    // } else { DefectList
    for (int i = 0;
    i < Ticket_Details_pageState.Spinner_List.details!.length;
    i++) {
      if (Ticket_Details_pageState.Spinner_List.details[i].tYPECODE == "5") {
        if (Ticket_Details_pageState.Spinner_List.details![i].nAME!
            .toLowerCase()
            .contains(query.toLowerCase())) {
          s.add("${Ticket_Details_pageState.Spinner_List.details![i].nAME}");
        }
      }
    }
    // s.add("${AddNewState.li3.data[i].itemName}-${AddNewState.li3.data[i].itemCode}");
    return s;
    //}
  }
}


class Drp_dwn_Repair_code {
  static Future<List> getSuggestions(String query) async {
    List<String> s = [];
    // if (AddtruckState.addTruckModel.truckType!.length == 0) {
    //   // return ["No details"];
    // } else { DefectList
    for (int i = 0;
    i < Ticket_Details_pageState.Spinner_List.details!.length;
    i++) {
      if (Ticket_Details_pageState.Spinner_List.details[i].tYPECODE == "6") {
        if (Ticket_Details_pageState.Spinner_List.details![i].nAME!
            .toLowerCase()
            .contains(query.toLowerCase())) {
          s.add("${Ticket_Details_pageState.Spinner_List.details![i].nAME}");
        }
      }
    }
    // s.add("${AddNewState.li3.data[i].itemName}-${AddNewState.li3.data[i].itemCode}");
    return s;
    //}
  }
}


class Drp_dwn_Repair_Type {
  static Future<List> getSuggestions(String query) async {
    List<String> s = [];
    // if (AddtruckState.addTruckModel.truckType!.length == 0) {
    //   // return ["No details"];
    // } else { DefectList
    for (int i = 0;
    i < Ticket_Details_pageState.Spinner_List.details!.length;
    i++) {
      if (Ticket_Details_pageState.Spinner_List.details[i].tYPECODE == "7") {
        if (Ticket_Details_pageState.Spinner_List.details![i].nAME!
            .toLowerCase()
            .contains(query.toLowerCase())) {
          s.add("${Ticket_Details_pageState.Spinner_List.details![i].nAME}");
        }
      }
    }
    // s.add("${AddNewState.li3.data[i].itemName}-${AddNewState.li3.data[i].itemCode}");
    return s;
    //}
  }
}


class Defect_Spinner_Model {
  String? tYPECODE;
  String? tYPE;
  String? cODE;
  String? nAME;

  Defect_Spinner_Model({this.tYPECODE, this.tYPE, this.cODE, this.nAME});
}


class Drp_dwn_ld_ItemCode_spnr {
  static Future<List> getSuggestions(String query) async {
    List<String> s = [];
    // if (AddtruckState.addTruckModel.truckType!.length == 0) {
    //   // return ["No details"];
    // } else { DefectList
    for (int i = 0;
    i < Ticket_Details_pageState.itm_cde_Spinner_List.details!.length;
    i++) {
      // if (Estimation_TabState.itm_cde_Spinner_List.details[i].tYPECODE == "3") {
      if (Ticket_Details_pageState.itm_cde_Spinner_List.details![i].iTEMCODE!
          .toLowerCase()
          .contains(query.toLowerCase())) {
        s.add(
            "${Ticket_Details_pageState.itm_cde_Spinner_List.details![i].iTEMCODE}");
        // print(
        //     " estimation spinner data test : ${Ticket_Details_pageState.itm_cde_Spinner_List.details![i].iTEMCODE}");
      }
      // }
    }
    // s.add("${AddNewState.li3.data[i].itemName}-${AddNewState.li3.data[i].itemCode}");
    return s;
    //}
  }
}


class tableadd_model {
  var ItemCode;
  var ItemDesc;
  var prize;
  var qty;
  var Amount;

  tableadd_model(
      this.ItemCode, this.ItemDesc, this.prize, this.qty, this.Amount);
}
