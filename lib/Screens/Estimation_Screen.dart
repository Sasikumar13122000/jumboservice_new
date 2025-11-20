import 'dart:convert';
import 'dart:ffi';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:jumboservice_new/Screens/Ticket_Details_page.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../App_Constatnts.dart';
import '../Colour_configs.dart';
import '../Dotted_line.dart';
import '../Model/Estimation_itm_cde_spnr_mdl.dart';
import '../Model/Estimation_tble_mdl.dart';
import '../Model/Visit_Update_Model.dart';
import '../Model/partAdviser_model.dart';
import '../Model/previous_table_model.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../SFDataGridsource.dart';

class Estimation_Tab extends StatefulWidget {
  Estimation_Tab(
      {Key? key,
        this.Category,
        this.Group,
        this.Selected_Repair_Type,
        this.jobNo,
        this.DocEntry,
        this.ItemCode
      })
      : super(key: key);

  var Category;
  var Group;
  var Selected_Repair_Type;
  var jobNo;
  var DocEntry;
  var ItemCode;

  @override
  State<Estimation_Tab> createState() => Estimation_TabState();
}

class Estimation_TabState extends State<Estimation_Tab> {
  Previous_Visit_Update_List Previous_visitUpdate_list =
  Previous_Visit_Update_List(details: []);
  bool loading = false;
  bool validate = true;

  static Estimation_itm_cde_spnr_List itm_cde_Spinner_List =
  Estimation_itm_cde_spnr_List(details: []);

  TextEditingController Itm_cde_DrpTxt_cntrlr = TextEditingController();

  TextEditingController Itm_Dscp_DrpTxt_cntrlr = TextEditingController();

  TextEditingController bill_rate_cntrlr = TextEditingController();

  String? Selected_ItemCode = "";

  String? Selected_ItemDesc = "Select Type";

  Estimation_tble_List table_list = Estimation_tble_List(details: []);

  Estimation_tble_mdl modeldata = Estimation_tble_mdl();

  List<tableadd_model> tableModel = [];
  // List<Defect_Spinner_Model> Defect_List = [];

  // tableadd_model table_Model = tableadd_model();

  List<double> sumvalues = [];

  String ItemCode = "";
  String ItemDesc = "";
  String ListedPrize = "";
  double Total_Amout = 0.0;

  String get_str_Service_Amount = "";

  String get_str_Discount_Amount = "";

  int get_int_Service_Amount = 0;
  double get_double_Service_Amount = 0.0;
  double get_double_Discount_Amount = 0.0;
  double qty_rate_sum_total = 0;
  double grand_Total = 0.0;
  double net_inv_amt = 0.0;
  String Part_Num = "";
  String In_stk = "";
  String Free_Stk = "";
  String Warrenty = "";

  previous_table_List previouvtablelist = previous_table_List(details: []);
  PartAdviser_Data_List partAdviser_data_list = PartAdviser_Data_List(details: []);

  // late SfGridDataSource employeeDataSource;
  SfGridDataSource employeeDataSource = SfGridDataSource(previous_table_List: []);

  String Emp_ID = "";
  String User_name_str = "";

  List<String> itemcode_suggestionlist = [];

  String SelectedItemCode = "";


  @override
  void initState() {
    super.initState();
    shared_prefer();
  }

  Future<void> shared_prefer() async {
    final shrd_prfrnce = await SharedPreferences.getInstance();
    Emp_ID = shrd_prfrnce.getString('Username')!;
    User_name_str = shrd_prfrnce.getString('User_name_str')!;
    print("check Username initsate : " + Emp_ID);
    print("check Username_str initsate : " + User_name_str);
    // get_Spinner_data();
    get_service_amt();
  }

  void testfunc() {
    int mk_int = 0;
    for (var mk in previouvtablelist.details) {
      mk_int=mk_int+1;
      print("loop inside : "+mk_int.toString());
      if (mk.addnew.toString()=="1") {
        // print("check new added data posting : "+mk.description.toString());
      }
    }
    print("mk_int size : "+mk_int.toString());
    if (previouvtablelist.details.length == mk_int) {
      print("cmcnjnjnv");
    }

    // for (i in 0 until spinnerList.size){
    //
    // }
    // previouvtablelist.details.forEach((element) {
    //   element.description.toString();
    // });
  }

  Future get_PartAdvisor_data() async {
    setState(() {
      loading = true;
      print('get_PartAdvisor_data API Inside');
    });

    var body = {
      "ITEMCODE": widget.ItemCode.toString(),
      // "ITEMCODE": "101002000000225",
    };
    var Header = {"Content-Type": "application/json"};
    var response = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'PartAdvisor_data'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'PartAdvisor_data'));
    print("Sended Data's get_PartAdvisor_data API : "+body.toString());
    print("get_PartAdvisor_data API Response : "+response.body);
    if (response.statusCode == 200) {
      final decode = jsonDecode(response.body);

      if (decode[0]["status"].toString() == '404') {
        //SecClassRoomPeoble.clear();
        Fluttertoast.showToast(msg: "No data Found.!!",backgroundColor: Colors.red);
        setState(() {
          loading = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        partAdviser_data_list.details.clear();
        partAdviser_data_list = PartAdviser_Data_List.fromJson(jsonDecode(response.body));
        print("check part adviser length : "+partAdviser_data_list.details[0].result!.length.toString());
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
                child: Part_Adviser_widget(context),
              );
            },
          );
          loading = false;
        });
        setState(() {
          loading = false;
        });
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
      "EmpId": Emp_ID,
      "EmpName": "0",
      "Status": 0,
      "Remarks": "0"
    };
    var Header = {"Content-Type": "application/json"};
    var response = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    print("Sended Data's get_Spinner_data API : "+body.toString());
    print("get_Spinner_data API Response : "+response.body);
    if (response.statusCode == 200) {
      final decode = jsonDecode(response.body);
      if (decode[0].toString() == '[]') {
        //SecClassRoomPeoble.clear();
        loading = false;
        validate = false;
        setState(() {});
        print('NoResponse');
      } else {
        print('Yes Response');
        // setState(() {
        itemcode_suggestionlist.clear();
        itm_cde_Spinner_List.details.clear();
        itm_cde_Spinner_List = Estimation_itm_cde_spnr_List.fromJson(jsonDecode(response.body));

        for (int i = 0; i < itm_cde_Spinner_List.details.length; i++) {
          itemcode_suggestionlist.add(itm_cde_Spinner_List.details[i].iTEMNAME.toString());
          // print("check Date time : " +
          //     Previous_visitUpdate_list.details[1].docDate.toString());
          // Previous_visitUpdate_list.details
          // PreiviousVisit_crnt_sts_drpdwn.add(
          //     Previous_visitUpdate_list.details[i].currentStatus.toString());
        }
        // });
        // setState(() {
        print("itm_cde_Spinner_List size : "+itm_cde_Spinner_List.details.length.toString());
        loading = false;
        validate = false;
        // get_service_amt();
        // });
        setState(() {});
      }
    } else {
      loading = false;
      validate = false;
      setState(() {});
      Fluttertoast.showToast(msg: "Something went wrong.!!!",
          backgroundColor: Colors.red.shade800);
      print('No Data');
    }
  }

  Future get_service_amt() async {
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
  }

  Future get_discount_amt() async {
    setState(() {
      loading = true;
      print('get_discount_amt API Inside');
    });

    var body = {
      "FORMID": 13,
      "EmpID": widget.Category.toString(),
      "EmpName": widget.jobNo.toString(),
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
    print("get_discount_amt API BODY : "+body.toString());
    if (responce.statusCode == 200) {
      print("get_discount_amt API RESPONSE : "+responce.body);
      final decode = jsonDecode(responce.body);
      if (decode[0]["status"].toString() == '0') {
        //SecClassRoomPeoble.clear();
        Fluttertoast.showToast(msg: "No Data Found.!!",
            backgroundColor: Colors.white);
        setState(() {
          // loading = false;
          get_prvs_table_data();
          validate = false;
        });
        print('NoResponse');
      } else {
        print('Yes Response');
        if (decode[0]["Discount"].toString()=="null" ||
            decode[0]["Discount"].toString()=="") {
          get_str_Discount_Amount = "0.0";
        } else {
          get_str_Discount_Amount = decode[0]["Discount"].toString();
        }
        // get_str_Service_Amount = decode[0]["SERVICE CHARGE"].toString();
        print("Discount Amount : " + get_str_Discount_Amount.toString());
        // get_int_Service_Amount = int.parse(get_str_Service_Amount);
        get_double_Discount_Amount = double.parse(get_str_Discount_Amount);

        // net_inv_amt = grand_Total - get_double_Discount_Amount;

        setState(() {
          get_prvs_table_data();
          loading = false;
        });
      }
    } else {
      loading = false;
      Fluttertoast.showToast(msg: "Something wen Wrong.!!",
          backgroundColor: Colors.white);
      setState(() {});
      print('No Data');
    }
  }

  Future get_prvs_table_data() async {

    try {
      setState(() {
        loading = true;
        print('get_prvs_table_data API Inside');
      });

      var body = {
        "FORMID": 12,
        "EmpID": Emp_ID,
        "EmpName": widget.jobNo.toString(),
        "Status": 0,
        "Remarks": "0"
      };
      var Header = {"Content-Type": "application/json"};
      var response = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
          body: json.encode(body),
          headers: Header);
      print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
      print("get_prvs_table_data API body check : "+body.toString());
      if (response.statusCode == 200) {
        if (jsonDecode(response.body)[0]["status"]!="0") {
          print("get_prvs_table_data api response : "+response.body);
          final decode = jsonDecode(response.body);
          // if (decode[0].toString() == '[]') {
          if (jsonDecode(response.body)[0]["status"].toString() != '0') {
            //SecClassRoomPeoble.clear();
            print('Yes Response');
            previouvtablelist = previous_table_List.fromJson(jsonDecode(response.body));
            print("Check list Size : "+previouvtablelist.details.length.toString());
            print("Check list data Description : "+previouvtablelist.details[0].description.toString());

            if (previouvtablelist.details.length!=0) {
              for (int mk = 0; mk < previouvtablelist.details.length; mk++) {
                print("loop amt : ${previouvtablelist.details[mk].amount.toString()}");
                Total_Amout += double.parse(previouvtablelist.details[mk].amount.toString());
                print("Total lne amt : ${Total_Amout.toString()}");
              }

              grand_Total = Total_Amout + get_double_Service_Amount;

              net_inv_amt = grand_Total - get_double_Discount_Amount;

              print("net_inv_amt check previous : "+net_inv_amt.toString());

              employeeDataSource =
                  SfGridDataSource(previous_table_List:previouvtablelist.details);
              /*for (int mk=0;mk<previouvtablelist.details.length;mk++) {
                previouvtablelist.details[mk].
              }*/
            } else {
              print("previouvtablelist.details get Empty");
              grand_Total = get_double_Service_Amount - 0;

              net_inv_amt = grand_Total - 0;
              net_inv_amt = grand_Total - get_double_Discount_Amount;
              print("net_inv_amt check previous lit empty : "+net_inv_amt.toString());
            }
          } else {
            print('status == 0 no data found');
            setState(() {
              loading = false;
            });
            Fluttertoast.showToast(
                msg: "No previous data found..!",
                backgroundColor: Colors.white,
                textColor: Colors.black
            );
            print('NoResponse');

            grand_Total = get_double_Service_Amount - 0;
            net_inv_amt = grand_Total - 0;
            print("net_inv_amt check previous lit empty--2 : "+net_inv_amt.toString());
            loading = false;
            setState(() {});
          }
          loading = false;
          setState(() {});
        } else {
          Fluttertoast.showToast(msg: "No Data Found.!!",
              backgroundColor: Colors.white,
              textColor: Colors.black);

          loading = false;
          setState(() {});
        }

      } else {
        print('No Status Code 200 need to Check');
        Fluttertoast.showToast(msg: "Something went wrong.!!",
            backgroundColor: Colors.white,
            textColor: Colors.black);
      }
    } catch (e) {
      print("get_prvs_table_data API Exception Throw On : "+e.toString());
      Fluttertoast.showToast(msg: "Something went wrong.!!",
          backgroundColor: Colors.white,
          textColor: Colors.black);
    }

  }

  // After Selected item Dscription get Data
  Future get_slctd_itm_data(int formid) async {
    setState(() {
      loading = true;
      print('get_slctd_itm_data API Inside');
    });

    var body = {
      "FORMID": formid,
      "EmpId": Emp_ID,
      "EmpName": Selected_ItemCode.toString(),
      "Status": 0,
      "Remarks": Selected_ItemDesc.toString()
    };
    var Header = {"Content-Type": "application/json"};
    var responce = await http.post(
      //Uri.parse('http://103.252.117.204:901/getClassMaster'),
        Uri.parse(App_Constants.IPAddress + 'getSpinnerData'),
        body: json.encode(body),
        headers: Header);
    print(Uri.parse(App_Constants.IPAddress + 'getSpinnerData'));
    print("get_slctd_itm_data Body Send : "+body.toString());
    print("get_slctd_itm_data Response  : "+responce.body);
    if (responce.statusCode == 200) {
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
        // ListedPrize = decode[0]["LISTED PRICE"].toString();
        if (decode[0]["NET PRICE"].toString()==""
            || decode[0]["NET PRICE"].toString().toLowerCase()=="null") {
          ListedPrize = "0";
        } else {
          ListedPrize = decode[0]["NET PRICE"].toString();
        }
        Selected_ItemDesc = ItemDesc.toString();
        Itm_Dscp_DrpTxt_cntrlr.text = Selected_ItemDesc!;
        Selected_ItemCode = decode[0]["ITEM CODE"].toString();
        Itm_cde_DrpTxt_cntrlr.text = Selected_ItemCode.toString();
        Part_Num = decode[0]["PRODUCT MODEL"].toString();
        In_stk = decode[0]["ON HAND"].toString();
        Free_Stk = decode[0]["FREE STOCK"].toString();
        Warrenty = decode[0]["PWARRENTY"].toString();

        print("Itemname check : ${ItemDesc.toString()}");
        print("ListedPrize check : ${ListedPrize.toString()}");
        print("In_stk check : ${In_stk.toString()}");
        print("Free_Stk check : ${Free_Stk.toString()}");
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

  // Insert Estimation
  Future Insert_Estimation() async {
    setState(() {
      loading = true;
      print('Insert_Estimation API Inside');
    });

    try {

      int mkg = 0;

      for (int mk=0;mk<previouvtablelist.details.length;mk++) {
        // for (var mk in previouvtablelist.details) {
        mkg = mkg + 1;
        if (previouvtablelist.details[mk].addnew==1) {
          print("loop count : " + mkg.toString());
          int number = int.parse(widget.DocEntry.toString());
          print("Check Number : " + number.toString());
          print("Check rate :   ${double.parse(previouvtablelist.details[mk].rate.toString())}");
          print("Check quantity :   ${double.parse(previouvtablelist.details[mk].quantity.toString())}");
          print("Check amount :   ${double.parse(previouvtablelist.details[mk].amount.toString())}");
          print("Check DOCNUMber :   ${int.parse(widget.DocEntry.toString())}");
          print("Check DOCNUMber :   ${Emp_ID.toString()}");

          var body = {
            "DOCNO": int.parse(widget.DocEntry.toString()),
            "ItemCode": previouvtablelist.details[mk].itemCode.toString(),
            "ItemDesc": previouvtablelist.details[mk].description.toString().length>50 ?
            previouvtablelist.details[mk].description.toString().substring(0,49) :
            previouvtablelist.details[mk].description.toString(),
            "Qty": double.parse(
                previouvtablelist.details[mk].quantity.toString()),
            "Rate": double.parse(previouvtablelist.details[mk].rate.toString()),
            "Amount": double.parse(
                previouvtablelist.details[mk].amount.toString()),
            "ListPrice": double.parse(
                previouvtablelist.details[mk].rate.toString()),
            "WhsCode": previouvtablelist.details[mk].warehouse.toString(),
            "PWarranty": previouvtablelist.details[mk].pWarrenty.toString(),
            "InStk":  previouvtablelist.details[mk].inStock.toString(), //previouvtablelist.details[0]..toString(),
            "FreeStk": previouvtablelist.details[mk].freeStock.toString(), //previouvtablelist.details[0]..toString(),
            "UserIDStr": Emp_ID.toString(),
            "Name": User_name_str.toString(),
            "IMEI_No": "",
            "Extra1": get_double_Service_Amount.toStringAsFixed(2).toString(),
            "Extra2": "",
            "FORMID": 0,
            "LineID": 0,
            "SpareTotal":Total_Amout.toString(),
            "ServiceCharge":get_double_Service_Amount.toString(),
            "GrandTotal":grand_Total.toString(),
            "Discount":get_double_Discount_Amount.toString(),
            "NetAmount":net_inv_amt.toString()
          };

          var Header = {"Content-Type": "application/json"};
          var response = await http.post(
            //Uri.parse('http://103.252.117.204:901/getClassMaster'),
              Uri.parse(App_Constants.IPAddress + 'Estimation_Insert'),
              body: json.encode(body),
              headers: Header).timeout(Duration(minutes: 1));
          print("Insert_Estimation Body Data" + body.toString());
          print(Uri.parse(App_Constants.IPAddress + 'Estimation_Insert'));
          // print("Sended Data : " + body.toString());
          print("Insert_Estimation response data : " + response.toString());

          if (previouvtablelist.details.length == mkg) {
            if (response.statusCode == 200) {
              print(response.body);
              final decode = jsonDecode(response.body);
              var sts_cde = jsonDecode(response.body)[0]["status"].toString();
              print("sts_cde check : "+sts_cde.toString());
              print("sts_cde checkfdf : "+(sts_cde.toString().trim() == "0").toString());
              print("sts_cde vgzvsdzv : "+jsonDecode(response.body)[0]["result"][0]["STATUSID"].toString());
              if (sts_cde.toString().trim() == "0") {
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

                var decode = jsonDecode(response.body);
                print("reponse get Successfully" + decode.toString());
                // if (jsonDecode(response.body)[0]["STATUSID"] == "1") {

                var status_message = jsonDecode(response.body)[0]["result"][0]["STATUS"];
                var status_Code = jsonDecode(response.body)[0]["result"][0]["STATUSID"];
                print("Check Insert est status_message : "+status_message);
                print("Check Insert est status_Code : "+status_Code);


                if (jsonDecode(response.body)[0]["result"][0]["STATUSID"] == "1") {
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
                      Insert_Estimation_updateSAP();
                      /*setState(() {
                        Navigator.pop(context);
                      });*/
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
          }
        }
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

  Future Insert_Estimation_updateSAP() async {
    setState(() {
      loading = true;
      print('Insert_Estimation_updateSAP API Inside');
    });

    try {

      int number = int.parse(widget.DocEntry.toString());
      print("Check Number : " + number.toString());
      print("Check DOCNUMber :   ${int.parse(widget.DocEntry.toString())}");
      print("Check Emp_ID :   ${Emp_ID.toString()}");
      print("Check User_name_str :   ${User_name_str.toString()}");

      var body = {
        "FORMID": 0,
        "DOCNO": 0,
        "LineID": 0,
        "UserID": Emp_ID.toString(),
        "Emp_Name": 0,
        "IMEI_No": "",
        "Extra1": "",
        "Extra2": "",
        "Extra3":  User_name_str.toString(),
        "Extra4": widget.DocEntry
      };

      var Header = {"Content-Type": "application/json"};
      var response = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress + 'Estimation_Insert_updateSAP'),
          body: json.encode(body),
          headers: Header).timeout(Duration(minutes: 1));

      print("Insert_Estimation_updateSAP Body Data" + body.toString());
      print("Insert_Estimation_updateSAP URL : "+Uri.parse(App_Constants.IPAddress + 'Estimation_Insert_updateSAP').toString());
      // print("Sended Data : " + body.toString());
      print("Insert_Estimation_updateSAP response data : " + response.toString());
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
          print("Insert_Estimation_updateSAP reponse get Successfully" + decode.toString());
          if (jsonDecode(response.body)[0]["STATUSID"] == "1") {
            Update_SAP();
            /*AwesomeDialog(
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
                        Update_SAP();
                        // Navigator.pop(context);
                      });
                    },
                  ).show();*/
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
          // loading = false;
          // setState(() {});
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
        print("check Status Na,e : " + jsonDecode(responce.body)[0]["STATUS"].toString());

        if (jsonDecode(responce.body)[0]["STATUSID"] == "1") {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.success,
            animType: AnimType.rightSlide,
            title: 'Process Completed',
            dismissOnTouchOutside: false,
            // desc: 'Data Posted Successfully...',
            desc: ''+jsonDecode(responce.body)[0]["STATUS"].toString(),
            // btnCancelOnPress: () {},
            btnOkOnPress: () {
              Navigator.pop(context);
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



  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colour_configs.jmbo_lgo_pink,
        title: App_Constants.isTest==false ? const Text("Estimation") : const Text("Estimation (TEST)"),
        centerTitle: true,
      ),

      // Body

      body: !loading
          ? SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                // margin: EdgeInsets.all(width / 30),
                  margin: EdgeInsets.only(
                      left: width / 30,
                      right: width / 30,
                      top: width/30
                  ),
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
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment:
                            CrossAxisAlignment.center,
                            children: [
                              Container(
                                height : height/25,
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
                                                color: Colour_configs
                                                    .white_clr,
                                                fontWeight:
                                                FontWeight.normal,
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
                                                color: Colour_configs
                                                    .white_clr,
                                                fontWeight:
                                                FontWeight.bold,
                                                fontSize: height / 50),
                                          )),
                                    ),
                                    Expanded(
                                      flex: 5,
                                      // child: Container(
                                      //     width: width / 5,
                                      //     margin: EdgeInsets.only(
                                      //         left: width / 40),
                                      //     child: Text(
                                      //       ItemDesc.toString(),
                                      //       // overflow: TextOverflow.ellipsis,
                                      //       maxLines: 2,
                                      //       style: const TextStyle(
                                      //           color:
                                      //               Colour_configs.white_clr,
                                      //           fontWeight: FontWeight.normal,
                                      //           fontSize: 14),
                                      //     )),
                                      child: GestureDetector(
                                        onTap: () {
                                          get_Spinner_data();
                                        },
                                        child: Container(
                                          margin: EdgeInsets.only(
                                              left: width / 60,
                                              right: width / 60,
                                              top: 2),
                                          child: Center(
                                            child: Container(
                                              height: height / 25,
                                              decoration: const BoxDecoration(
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

                                              /// Old DropDown Code
                                              /*child: TypeAheadFormField(

                                                      textFieldConfiguration:
                                                          TextFieldConfiguration(
                                                        // enabled: true,
                                                        enabled: itm_cde_Spinner_List.details.length>0 ? true : false,
                                                        controller: this
                                                            .Itm_Dscp_DrpTxt_cntrlr,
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
                                                              OutlineInputBorder(
                                                                  borderSide: BorderSide(
                                                                      width: 2,
                                                                      color: Colors
                                                                          .white)),
                                                              disabledBorder: OutlineInputBorder(
                                                                  borderSide: BorderSide(
                                                                      width: 2,
                                                                      color: Colors
                                                                          .white)),
                                                          border: OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                      color: Colors
                                                                          .white,
                                                                      width: 2)),

                                                              suffixIcon: GestureDetector(
                                                                onTap: () {
                                                                  Itm_Dscp_DrpTxt_cntrlr.clear();
                                                                  setState(() {});
                                                                },
                                                                child: Icon(
                                                                  Icons.highlight_remove_sharp,
                                                                  color: Colors.white,
                                                                  // size: width/15,
                                                                ),
                                                              ),
                                                          // labelText: 'Select Sym Model',
                                                          hintText:
                                                              "Select Item Desc",
                                                          hintStyle: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 16.0,
                                                          ),
                                                          contentPadding:
                                                              EdgeInsets.only(
                                                                  bottom: 4,
                                                                  left: 8),
                                                        ),
                                                      ),
                                                      suggestionsCallback:
                                                          (pattern) {
                                                        return Drp_dwn_ld_Item_Desc_spnr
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
                                                          Selected_ItemDesc =
                                                              suggestion
                                                                  .toString();
                                                          get_slctd_itm_data(6);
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

                                                        Itm_Dscp_DrpTxt_cntrlr
                                                                .text =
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




                                              child: Autocomplete<Estimation_itm_cde_spnr_mdl>(

                                                optionsBuilder: (TextEditingValue textEditingValue) {
                                                  return itm_cde_Spinner_List.details.where((Estimation_itm_cde_spnr_mdl model) =>
                                                      model.iTEMNAME.toString().toLowerCase().trim().contains(textEditingValue.text.toString().toLowerCase().trim())).toList();

                                                  /*List<Estimation_itm_cde_spnr_mdl> list = [];

                                                        // itm_cde_Spinner_List.details.forEach((element) {
                                                        for (var element in itm_cde_Spinner_List.details) {
                                                          print("jsbvhjb : "+element.bRAND.toString());
                                                          if (element.iTEMNAME.toString().toLowerCase().contains(
                                                              textEditingValue.toString().toLowerCase()) ||
                                                              element.iTEMCODE.toString().toLowerCase().contains(
                                                                  textEditingValue.toString().toLowerCase())) {
                                                            list.add(element);
                                                          }
                                                        }

                                                        return list;*/
                                                },

                                                displayStringForOption: (Estimation_itm_cde_spnr_mdl components) => components.iTEMNAME.toString(),

                                                fieldViewBuilder: (BuildContext context,
                                                    TextEditingController fieldCntrlr, FocusNode fieldFocus, VoidCallback onfieldSubmited){
                                                  fieldCntrlr.text = Itm_Dscp_DrpTxt_cntrlr.text;
                                                  return TextField(
                                                    enabled: itm_cde_Spinner_List.details.length>0 ? true : false,

                                                    decoration: InputDecoration(
                                                      focusedBorder: OutlineInputBorder(
                                                        borderSide: const BorderSide(
                                                            color:
                                                            Colour_configs
                                                                .white_clr,
                                                            width: 2.0),
                                                        borderRadius: BorderRadius.circular(
                                                            width /
                                                                35),
                                                      ),
                                                      enabledBorder: const OutlineInputBorder(
                                                          borderSide: BorderSide(
                                                              width: 2,
                                                              color: Colors
                                                                  .white)),
                                                      disabledBorder: const OutlineInputBorder(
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

                                                      /*suffixIcon: Icon(
                                                            Icons.keyboard_arrow_down,
                                                            color: Colors.white,),*/
                                                      suffixIcon: GestureDetector(
                                                        onTap: () {
                                                          fieldCntrlr.clear();
                                                          Itm_Dscp_DrpTxt_cntrlr.clear();
                                                          setState(() {});
                                                        },
                                                        child: const Icon(
                                                          Icons.highlight_remove_sharp,
                                                          color: Colors.white,
                                                          // size: width/15,
                                                        ),
                                                      ),
                                                      // labelText: 'Select Sym Model',
                                                      hintText:
                                                      "Select Item Desc",
                                                      hintStyle: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 16.0,
                                                      ),
                                                      contentPadding:
                                                      EdgeInsets.only(
                                                          top: 2,
                                                          left: 8),
                                                    ),
                                                    controller: fieldCntrlr,
                                                    focusNode: fieldFocus,
                                                    style: const TextStyle(fontWeight: FontWeight.bold,
                                                        color: Colors.white),
                                                  );
                                                },

                                                onSelected: (Estimation_itm_cde_spnr_mdl selectedValue){
                                                  print("Selected : ${selectedValue.iTEMNAME}");

                                                  setState(() {
                                                    Selected_ItemDesc =
                                                        selectedValue.iTEMNAME
                                                            .toString();

                                                    Itm_Dscp_DrpTxt_cntrlr.text =
                                                        selectedValue.iTEMNAME.toString();

                                                    get_slctd_itm_data(6);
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


                                                },

                                                optionsViewBuilder: (BuildContext context,
                                                    AutocompleteOnSelected<Estimation_itm_cde_spnr_mdl> onSelected,
                                                    Iterable<Estimation_itm_cde_spnr_mdl> componentsList) {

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

                                                              final Estimation_itm_cde_spnr_mdl option =
                                                              componentsList.elementAt(index);

                                                              return GestureDetector(
                                                                onTap: () {
                                                                  onSelected(option);
                                                                },
                                                                child: ListTile(
                                                                  title: Text(option.iTEMNAME.toString(),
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









                                              /*child: Container(
                                                        width: width,
                                                        // margin: EdgeInsets.all(10),
                                                        child: RawAutocomplete(
                                                          optionsBuilder: (TextEditingValue textEditingValue) {
                                                            if (textEditingValue.text == '') {
                                                              return const Iterable<String>.empty();
                                                            }else{
                                                              List<String> matches = <String>[];
                                                              matches.addAll(itemcode_suggestionlist);

                                                              matches.retainWhere((s){
                                                                return s.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                                              });
                                                              return matches;
                                                            }
                                                          },

                                                          onSelected: (String selection) {
                                                            print('You just selected : $selection');
                                                            SelectedItemCode = selection.toString();
                                                          },

                                                          fieldViewBuilder: (BuildContext context, TextEditingController textEditingController,
                                                              FocusNode focusNode,
                                                              VoidCallback onFieldSubmitted) {
                                                            return TextField(
                                                              decoration: InputDecoration(
                                                                border: OutlineInputBorder(
                                                                  borderSide: const BorderSide(
                                                                      color: Colors.blue, width: 5.0),
                                                                  borderRadius:
                                                                  BorderRadius.circular(15.0),
                                                                ),
                                                                hintText: "Select Item",
                                                                prefixIcon: const Icon(Icons.lock),
                                                              ),
                                                              controller: textEditingController,
                                                              // controller: bin_txt_cntrlr,
                                                              focusNode: focusNode,
                                                              onSubmitted: (String value) {

                                                              },
                                                            );
                                                          },

                                                          optionsViewBuilder: (BuildContext context, void Function(String) onSelected,
                                                              Iterable<String> options) {
                                                            return Material(
                                                                child:SingleChildScrollView(
                                                                    child: Column(
                                                                      children: options.map((opt){
                                                                        return InkWell(
                                                                            onTap: (){
                                                                              onSelected(opt);
                                                                            },
                                                                            child:Container(
                                                                              // width: width/2,
                                                                                padding: EdgeInsets.only(right:60),
                                                                                child:Card(
                                                                                    child: Container(
                                                                                      width: double.infinity,
                                                                                      padding: EdgeInsets.all(10),
                                                                                      child:Text(opt),
                                                                                    )
                                                                                )
                                                                            )
                                                                        );
                                                                      }).toList(),
                                                                    )
                                                                )
                                                            );
                                                          },
                                                        ),
                                                      )*/
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    /*Expanded(
                                            flex: 1,
                                              child: Icon(Icons.highlight_remove_sharp,
                                            color: Colour_configs.white_clr,))*/
                                  ],
                                ),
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
                                  flex: 2,
                                  child: Container(
                                      margin: EdgeInsets.only(
                                          left: width / 35),
                                      child: const Text(
                                        "Item Code",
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
                                  /*child: Container(
                                            width: width / 5,
                                            margin: EdgeInsets.only(
                                                left: width / 40),
                                            child: Text(
                                              Selected_ItemCode.toString(),
                                              // overflow: TextOverflow.ellipsis,
                                              maxLines: 2,
                                              style: const TextStyle(
                                                  color:
                                                      Colour_configs.white_clr,
                                                  fontWeight: FontWeight.normal,
                                                  fontSize: 14),
                                            )),*/
                                  child: GestureDetector(
                                    onTap: () {
                                      get_Spinner_data();
                                    },
                                    child: Container(
                                      margin: EdgeInsets.only(
                                          left: width / 60,
                                          right: width / 60,
                                          top: 2),
                                      child: Center(
                                        child: Container(
                                          height: height / 25,
                                          decoration: new BoxDecoration(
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
                                                    // enabled: true,
                                                    enabled: itm_cde_Spinner_List.details.length>0 ? true : false,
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
                                                      OutlineInputBorder(
                                                          borderSide: BorderSide(
                                                              width: 2,
                                                              color: Colors
                                                                  .white)),
                                                      disabledBorder: OutlineInputBorder(
                                                          borderSide: BorderSide(
                                                              width: 2,
                                                              color: Colors
                                                                  .white)),
                                                      border: OutlineInputBorder(
                                                          borderSide:
                                                          BorderSide(
                                                              color: Colors
                                                                  .white,
                                                              width: 2)),
                                                      suffixIcon: GestureDetector(
                                                        onTap: () {
                                                          Itm_cde_DrpTxt_cntrlr.clear();
                                                          setState(() {});
                                                        },
                                                        child: Icon(
                                                          Icons.highlight_remove_sharp,
                                                          color: Colors.white,
                                                          // size: width/15,
                                                        ),
                                                      ),
                                                      // labelText: 'Select Sym Model',
                                                      hintText:
                                                      "Select Item Code",
                                                      hintStyle: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 16.0,
                                                      ),
                                                      contentPadding:
                                                      EdgeInsets.only(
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
                                                      get_slctd_itm_data(14);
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
                                                    } else
                                                      return 'nothing';
                                                  },
                                                  // onSaved: (value) => this._selectedCity = value,
                                                ),*/


                                          child: Autocomplete<Estimation_itm_cde_spnr_mdl>(

                                            optionsBuilder: (TextEditingValue textEditingValue) {
                                              return itm_cde_Spinner_List.details.where((Estimation_itm_cde_spnr_mdl model) =>
                                                  model.iTEMCODE.toString().toLowerCase().trim().contains(textEditingValue.text.toString().toLowerCase().trim())).toList();

                                              /* List<Estimation_itm_cde_spnr_mdl> list = [];

                                                    itm_cde_Spinner_List.details.forEach((element) {
                                                      if (element.iTEMNAME.toString().toLowerCase().contains(
                                                          textEditingValue.toString().toLowerCase()) ||
                                                          element.iTEMCODE.toString().toLowerCase().contains(
                                                              textEditingValue.toString().toLowerCase())) {
                                                        list.add(element);
                                                      }
                                                    });

                                                    return list;*/

                                            },

                                            displayStringForOption: (Estimation_itm_cde_spnr_mdl components) => components.iTEMNAME.toString(),

                                            fieldViewBuilder: (BuildContext context, TextEditingController fieldCntrlr,
                                                FocusNode fieldFocus, VoidCallback onfieldSubmited){

                                              fieldCntrlr.text = Itm_cde_DrpTxt_cntrlr.text;

                                              return TextField(
                                                enabled: itm_cde_Spinner_List.details.length>0 ? true : false,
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
                                                  OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                          width: 2,
                                                          color: Colors
                                                              .white)),
                                                  disabledBorder: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                          width: 2,
                                                          color: Colors
                                                              .white)),
                                                  border: OutlineInputBorder(
                                                      borderSide:
                                                      BorderSide(
                                                          color: Colors
                                                              .white,
                                                          width: 2)),

                                                  suffixIcon: GestureDetector(
                                                    onTap: () {
                                                      fieldCntrlr.clear();
                                                      Itm_cde_DrpTxt_cntrlr.clear();
                                                      setState(() {});
                                                    },
                                                    child: Icon(
                                                      Icons.highlight_remove_sharp,
                                                      color: Colors.white,
                                                      // size: width/15,
                                                    ),
                                                  ),
                                                  // labelText: 'Select Sym Model',
                                                  hintText:
                                                  "Select Item Code",
                                                  hintStyle: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 16.0,
                                                  ),
                                                  contentPadding:
                                                  EdgeInsets.only(
                                                      bottom: 4,
                                                      left: 8),
                                                ),
                                                controller: fieldCntrlr,
                                                focusNode: fieldFocus,
                                                style: TextStyle(fontWeight: FontWeight.bold,
                                                    color: Colors.white),
                                              );
                                            },

                                            onSelected: (Estimation_itm_cde_spnr_mdl selectedValue){
                                              print("Selected : ${selectedValue.iTEMCODE}");

                                              setState(() {
                                                Selected_ItemCode =
                                                    selectedValue.iTEMCODE
                                                        .toString();

                                                Itm_cde_DrpTxt_cntrlr
                                                    .text =
                                                    selectedValue.iTEMCODE.toString();

                                                get_slctd_itm_data(14);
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


                                            },

                                            optionsViewBuilder: (BuildContext context,
                                                AutocompleteOnSelected<Estimation_itm_cde_spnr_mdl> onSelected,
                                                Iterable<Estimation_itm_cde_spnr_mdl> componentsList) {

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

                                                          final Estimation_itm_cde_spnr_mdl option =
                                                          componentsList.elementAt(index);

                                                          return GestureDetector(
                                                            onTap: () {
                                                              onSelected(option);
                                                            },
                                                            child: ListTile(
                                                              title: Text(option.iTEMCODE.toString(),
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
                                  ),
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
                                          // hintText: "Enter to the Qty",
                                          // contentPadding:
                                          //     EdgeInsets.only(
                                          //         top: 6, left: 7),
                                          // hintStyle: TextStyle(
                                          //     color: Colors.white),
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
                                            OutlineInputBorder(
                                                borderSide:
                                                BorderSide(
                                                    width: 2,
                                                    color: Colors
                                                        .white)),
                                            border: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                    color: Colors.white,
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
                        SizedBox(
                          height: 5,
                        )
                      ],
                    ),
                  )),
              // SizedBox(height: height/70,),

              // ADD Button Widgets
              Visibility(
                visible: false,
                child: InkWell(
                  onTap: () {
                    print(
                        "item Code cjeck : ${Itm_cde_DrpTxt_cntrlr.text.toString()}");

                    double dble_ListedPrize_cnvrt = 0.0;

                    // sumfuc(ListedPrize, bill_rate_cntrlr.text.toString());
                    if (ListedPrize.toString()=="null" || ListedPrize.toString().toLowerCase()=="null") {
                      ListedPrize = "0";
                      dble_ListedPrize_cnvrt = 0.0;
                    } else {
                      dble_ListedPrize_cnvrt = double.parse(ListedPrize);
                    }

                    if (In_stk.toString()==""
                        || In_stk.toString().toLowerCase()=="null") {
                      In_stk = "0.00";
                    } else {
                      print("In_stk stock Valuable");
                    }

                    if (Free_Stk.toString()==""
                        || Free_Stk.toString().toLowerCase()=="null") {
                      Free_Stk = "0.00";
                    } else {
                      print("free_stk isvalue : "+Free_Stk.toString());
                      print("In_stk isvalue : "+In_stk.toString());
                      print("Free_Stk stock Valuable");
                    }

                    qty_rate_sum_total = dble_ListedPrize_cnvrt *
                        int.parse(bill_rate_cntrlr.text.toString());

                    print("Multiple of values Check : "+qty_rate_sum_total.toString());

                    tableModel.add(tableadd_model(
                        Selected_ItemCode.toString(),
                        Itm_Dscp_DrpTxt_cntrlr.text.toString(),
                        bill_rate_cntrlr.text.toString(),
                        ListedPrize.toString(),
                        qty_rate_sum_total.toString(),
                        Part_Num.toString(),
                        In_stk.toString(),
                        Free_Stk.toString()
                    ));




                    // var ItemCode;
                    // var ItemDesc;
                    // var prize;
                    // var qty;
                    // var Amount;
                    // var Part_no;


                    // tableadd_model(this.ItemCode, this.ItemDesc, this.prize, this.qty,
                    //     this.Amount, this.Part_no);


                    previouvtablelist.details.add(
                        previous_table_model(
                            itemCode: Selected_ItemCode.toString(),
                            description: Itm_Dscp_DrpTxt_cntrlr.text.toString(),
                            rate: ListedPrize.toString(),
                            quantity: bill_rate_cntrlr.text.toString(),
                            amount: qty_rate_sum_total.toString(),
                            lGNO: Part_Num.toString(),
                            addnew: 1,
                            inStock: In_stk.toString(),
                            freeStock: Free_Stk.toString(),
                            pWarrenty: Warrenty.toString()
                        )
                    );


                    employeeDataSource =
                        SfGridDataSource(previous_table_List:previouvtablelist.details);

                    sumvalues.clear();
                    sumvalues
                        .add(double.parse(qty_rate_sum_total.toString()));

                    for (int mk = 0; mk < sumvalues.length; mk++) {
                      print("loop amt : ${sumvalues[mk].toString()}");
                      Total_Amout += sumvalues[mk];
                      print("Total lne amt : ${Total_Amout.toString()}");
                    }

                    grand_Total = Total_Amout + get_double_Service_Amount;

                    net_inv_amt = grand_Total - get_double_Discount_Amount;

                    print("Check discount - net amt : "+net_inv_amt.toString());
                    print("Check get_double_Discount_Amount : "+get_double_Discount_Amount.toString());

                    // Total_Amout = sumvalues.Total_Amout;

                    // double int_listed_prz = double.parse(ListedPrize);
                    // double int_total_amt =
                    //     double.parse(bill_rate_cntrlr.text.toString());
                    //
                    // Total_Amout = int_listed_prz + int_total_amt;

                    // Itm_cde_DrpTxt_cntrlr.text = "";
                    Itm_Dscp_DrpTxt_cntrlr.text = "";
                    Itm_cde_DrpTxt_cntrlr.text = "";
                    ItemDesc = "";
                    Selected_ItemCode = "";
                    ListedPrize = "";
                    bill_rate_cntrlr.text = "";
                    qty_rate_sum_total = 0;
                    Part_Num = "";
                    Free_Stk = "";
                    In_stk = "";

                    print(
                        "check adddedee : ${tableModel[0].ItemDesc.toString()}");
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
              ),


              SizedBox(
                height: height/70,
              ),
              // ADD BUTTON Widgets AND PART ADVISER BUTTON
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: () {
                      print(
                          "item Code cjeck : ${Itm_cde_DrpTxt_cntrlr.text.toString()}");

                      double dble_ListedPrize_cnvrt = 0;

                      // sumfuc(ListedPrize, bill_rate_cntrlr.text.toString());
                      if (ListedPrize.toString()=="null" || ListedPrize.toString().toLowerCase()=="null") {
                        ListedPrize = "0";
                        dble_ListedPrize_cnvrt = 0;
                      } else {
                        dble_ListedPrize_cnvrt = double.parse(ListedPrize);
                      }

                      if (In_stk.toString()==""
                          || In_stk.toString().toLowerCase()=="null") {
                        In_stk = "0.00";
                      } else {
                        print("In_stk stock Valuable");
                      }

                      if (Free_Stk.toString()==""
                          || Free_Stk.toString().toLowerCase()=="null") {
                        Free_Stk = "0.00";
                      } else {
                        print("free_stk isvalue : "+Free_Stk.toString());
                        print("In_stk isvalue : "+In_stk.toString());
                        print("Free_Stk stock Valuable");
                      }

                      qty_rate_sum_total = dble_ListedPrize_cnvrt *
                          int.parse(bill_rate_cntrlr.text.toString());

                      print("Multiple of values Check : "+qty_rate_sum_total.toString());

                      tableModel.add(tableadd_model(
                          Selected_ItemCode.toString(),
                          Itm_Dscp_DrpTxt_cntrlr.text.toString(),
                          bill_rate_cntrlr.text.toString(),
                          ListedPrize.toString(),
                          qty_rate_sum_total.toString(),
                          Part_Num.toString(),
                          In_stk.toString(),
                          Free_Stk.toString()
                      ));




                      // var ItemCode;
                      // var ItemDesc;
                      // var prize;
                      // var qty;
                      // var Amount;
                      // var Part_no;


                      // tableadd_model(this.ItemCode, this.ItemDesc, this.prize, this.qty,
                      //     this.Amount, this.Part_no);


                      previouvtablelist.details.add(
                          previous_table_model(
                              itemCode: Selected_ItemCode.toString(),
                              description: Itm_Dscp_DrpTxt_cntrlr.text.toString(),
                              rate: ListedPrize.toString(),
                              quantity: bill_rate_cntrlr.text.toString(),
                              amount: qty_rate_sum_total.toString(),
                              lGNO: Part_Num.toString(),
                              addnew: 1,
                              inStock: In_stk.toString(),
                              freeStock: Free_Stk.toString(),
                              pWarrenty: Warrenty.toString()
                          )
                      );


                      employeeDataSource =
                          SfGridDataSource(previous_table_List:previouvtablelist.details);

                      sumvalues.clear();
                      sumvalues
                          .add(double.parse(qty_rate_sum_total.toString()));

                      for (int mk = 0; mk < sumvalues.length; mk++) {
                        print("loop amt : ${sumvalues[mk].toString()}");
                        Total_Amout += sumvalues[mk];
                        print("Total lne amt : ${Total_Amout.toString()}");
                      }

                      grand_Total = Total_Amout + get_double_Service_Amount;

                      net_inv_amt = grand_Total - get_double_Discount_Amount;

                      print("Check discount - net amt : "+net_inv_amt.toString());
                      print("Check get_double_Discount_Amount : "+get_double_Discount_Amount.toString());

                      // Total_Amout = sumvalues.Total_Amout;

                      // double int_listed_prz = double.parse(ListedPrize);
                      // double int_total_amt =
                      //     double.parse(bill_rate_cntrlr.text.toString());
                      //
                      // Total_Amout = int_listed_prz + int_total_amt;

                      // Itm_cde_DrpTxt_cntrlr.text = "";
                      Itm_Dscp_DrpTxt_cntrlr.text = "";
                      Itm_cde_DrpTxt_cntrlr.text = "";
                      ItemDesc = "";
                      Selected_ItemCode = "";
                      ListedPrize = "";
                      bill_rate_cntrlr.text = "";
                      qty_rate_sum_total = 0;
                      Part_Num = "";
                      Free_Stk = "";
                      In_stk = "";

                      print(
                          "check adddedee : ${tableModel[0].ItemDesc.toString()}");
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
                  GestureDetector(
                    onTap: () {
                      get_PartAdvisor_data();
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
                              "Part Adviser",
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
                ],
              ),


              // tableModel.length != 0
              previouvtablelist.details.length != 0
                  ? Visibility(
                visible: false,
                child: Container(
                  height: height / 2.5,
                  width: width,
                  margin: EdgeInsets.all(2),
                  child: SingleChildScrollView(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        showBottomBorder: true,
                        columnSpacing: width / 30,
                        // decoration: BoxDecoration(
                        //     border: Border(
                        //         right: Divider.createBorderSide(context, width: 2),
                        //         left: Divider.createBorderSide(context, width: 2)),
                        //     color: Colors.grey,
                        //     ),
                        columns: const <DataColumn>[
                          DataColumn(label: Text("S.No")),
                          DataColumn(label: Text("ItemCode")),
                          DataColumn(label: Text("Part No")),
                          DataColumn(label: Text("Qty")),
                          DataColumn(label: Text("Rate")),
                          DataColumn(label: Text("Amount")),
                        ],
                        // rows: tableModel
                        rows: previouvtablelist.details
                            .map(
                              (list) => DataRow(
                            cells: [
                              DataCell(
                                Text(
                                  (previouvtablelist.details.indexOf(list) + 1)
                                      .toString(),
                                  style: const TextStyle(
                                      fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  list.itemCode.toString(),
                                  style: const TextStyle(
                                      fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  list.description.toString(),
                                  style: const TextStyle(
                                      fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  list.quantity.toString(),
                                  style: const TextStyle(
                                      fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  list.rate.toString(),
                                  style: const TextStyle(
                                      fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  list.amount.toString(),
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
                ),
              )
                  : Visibility(
                visible: false,
                child: Container(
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
              ),

              Container(
                height: height / 2.5,
                width: width,
                margin: EdgeInsets.only(top: height/70,left: width/100,right: width/100,),
                child: previouvtablelist.details.length > 0
                    ? SfDataGridTheme(
                  data: SfDataGridThemeData(headerColor: Colour_configs.jmbo_lgo_pink),
                  child: SfDataGrid(
                    frozenColumnsCount: 0,
                    /*snsfnj
                          columnSizer: ColumnSizer(
                            w
                          ),*/
                    columnWidthMode: ColumnWidthMode.fitByCellValue,
                    allowColumnsResizing: false,
                    // columnResizeMode: ColumnResizeMode.onResize,
                    // columnSizer: _customColumnSizer,
                    gridLinesVisibility: GridLinesVisibility.both,
                    headerGridLinesVisibility: GridLinesVisibility.both,
                    source: employeeDataSource,
                    headerRowHeight: height/25,
                    // rowHeight: 45,
                    // footerHeight: height/25,
                    // rowHeight: height/25,
                    // onQueryRowHeight: (RowHeightDetails details) {
                    //   // return details.getIntrinsicRowHeight(details.rowIndex);
                    //   return details.getIntrinsicRowHeight(30);
                    // },
                    // columnWidthMode: ColumnWidthMode.lastColumnFill,
                    columns: <GridColumn>[
                      /*GridColumn(
                                  columnName: 'View',
                                  label: Container(
                                      alignment: Alignment.center,
                                      child: Text(
                                        'View',
                                        style: TextStyle(color: Colors.white),
                                      ))),*/
                      GridColumn(
                          columnName: 'SNo',
                          label: Container(
                              alignment: Alignment.center,
                              child: Center(
                                child: Text(
                                  'S.No',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ))),
                      GridColumn(
                          columnName: 'ItemCode',
                          label: Container(
                              alignment: Alignment.center,
                              child: Text(
                                'ItemCode',
                                style: TextStyle(color: Colors.white),
                              ))),
                      GridColumn(
                          columnName: 'PartNo',
                          label: Container(
                              alignment: Alignment.center,
                              child: Text(
                                'Part No',
                                style: TextStyle(color: Colors.white),
                              ))),
                      GridColumn(
                          columnName: 'Qty',
                          label: Container(
                              alignment: Alignment.center,
                              child: Text(
                                'Qty',
                                style: TextStyle(color: Colors.white),
                              ))),
                      GridColumn(
                          columnName: 'Rate',
                          label: Container(
                              alignment: Alignment.center,
                              child: Text(
                                'Rate',
                                style: TextStyle(color: Colors.white),
                              ))),
                      GridColumn(
                          columnName: 'Amount',
                          label: Container(
                              alignment: Alignment.center,
                              child: Text(
                                'Amount',
                                style: TextStyle(color: Colors.white),
                              ))),
                      // GridColumn(
                      //     columnName: 'InStock',
                      //     label: Container(
                      //         alignment: Alignment.center,
                      //         child: Text(
                      //           'InStk',
                      //           style: TextStyle(color: Colors.white),
                      //         ))),
                      GridColumn(
                          columnName: 'Fr.Stk',
                          label: Container(
                              alignment: Alignment.center,
                              child: Text(
                                'FreeStock',
                                style: TextStyle(color: Colors.white),
                              ))),
                    ],
                    selectionMode: SelectionMode.none,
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
                            height: height / 35,
                            width: width,
                            margin: EdgeInsets.only(left: width / 30),
                            child: Text(
                              "Spare Total",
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
                            height: height / 35,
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
                            height: height / 35,
                            alignment: Alignment.centerRight,
                            margin: EdgeInsets.only(left: width / 30),
                            child: Text(
                              "${double.parse(Total_Amout.toString()).toStringAsFixed(2)}",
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
                          flex: 6,
                          child: Container(
                            height: height / 35,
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
                            height: height / 35,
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
                            height: height / 35,
                            alignment: Alignment.centerRight,
                            margin: EdgeInsets.only(left: width / 30),
                            child: Text(
                              // Total_Amout.toStringAsFixed(2)
                              get_double_Service_Amount
                                  .toStringAsFixed(2),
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
                          flex: 6,
                          child: Container(
                            height: height / 35,
                            width: width,
                            alignment: Alignment.centerRight,
                            margin: EdgeInsets.only(left: width / 30),
                            child: Text(
                              "Grand Total",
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
                            height: height / 35,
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
                            height: height / 35,
                            alignment: Alignment.centerRight,
                            margin: EdgeInsets.only(left: width / 30),
                            child: Text(
                              // Total_Amout.toStringAsFixed(2)
                              grand_Total.toStringAsFixed(2),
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
                          flex: 6,
                          child: Container(
                            height: height / 35,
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
                            height: height / 35,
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
                            height: height / 35,
                            alignment: Alignment.centerRight,
                            margin: EdgeInsets.only(left: width / 30),
                            child: Text(
                              // 0.toStringAsFixed(2).toString(),
                              get_double_Discount_Amount.toStringAsFixed(2).toString(),
                              style: TextStyle(
                                  color: Colour_configs.black_clr,
                                  fontSize: width / 25,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                      ],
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
                              // "${net_inv_amt.toStringAsFixed(2)}",
                              "${net_inv_amt.toStringAsFixed(2)}",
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

              GestureDetector(
                onTap: () {
                  // testfunc();
                  Insert_Estimation();
                },
                child: Container(
                    height: height / 20,
                    margin: EdgeInsets.all(width / 90),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(
                            Radius.circular(width / 50)),
                        color: Colour_configs.jmbo_lgo_pink),
                    child: Container(
                      margin: EdgeInsets.all(3),
                      decoration: BoxDecoration(
                          border: Border.all(color: Colour_configs.white_clr,width: 2),
                          borderRadius: BorderRadius.all(
                              Radius.circular(width / 50))),
                      child: Center(
                          child: Text(
                            "Submit",
                            style: TextStyle(
                                color: Colour_configs.white_clr,
                                fontWeight: FontWeight.bold),
                          )),
                    )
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



  Part_Adviser_widget(context) {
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
                              Navigator.pop(context);
                            },
                            child: Icon(
                              Icons.arrow_back,
                              size: width / 15,
                              color: Colour_configs.black_clr,
                            ),
                          ),
                          SizedBox(
                            width: width / 50,
                          ),
                          const Text(
                            "Part Adviser List",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                          ),
                          Container(
                            width: width / 3.9,
                            alignment: Alignment.centerRight,
                            child: InkWell(
                              onTap: () {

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


                  /// LIST VIEW ///
                  Container(
                    // height: height / 1.335,
                    height: height / 1.360,
                    // color: Colors.tealAccent,
                    margin: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: Colour_configs.jmbo_lgo_pink,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(25))),
                    child: partAdviser_data_list.details.length>0 ? ListView.builder(
                      shrinkWrap: true,
                      // scrollDirection: Axis.vertical,
                      padding: EdgeInsets.all(width / 20),
                      physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics()),
                      // physics: AlwaysScrollableScrollPhysics(),
                      itemCount: partAdviser_data_list.details[0].result!.length,
                      itemBuilder: (BuildContext context, int index_val) {
                        return GestureDetector(
                          onTap: () {
                            print("Select List Value : "+
                                partAdviser_data_list.details[0]
                                    .result![index_val].dECS.toString());

                            for (int mk=0;mk<partAdviser_data_list.details[0].result!.length;mk++) {

                              if (partAdviser_data_list.details[0]
                                  .result![index_val].dECS.toString()==
                                  partAdviser_data_list.details[0].result![mk].dECS.toString()) {



                                ItemDesc = partAdviser_data_list.details[0].result![mk].dECS.toString();
                                // ListedPrize = decode[0]["LISTED PRICE"].toString();
                                if (partAdviser_data_list.details[0].result![mk].price.toString()==""
                                    || partAdviser_data_list.details[0].result![mk].price.toString().toLowerCase()=="null") {
                                  ListedPrize = "0";
                                } else {
                                  // ListedPrize = double.parse(partAdviser_data_list.details[0].result![mk].price.toString()).toStringAsFixed(2).toString();
                                  ListedPrize = double.parse(partAdviser_data_list.details[0].result![mk].price.toString()).round().toString();
                                }
                                Selected_ItemDesc = ItemDesc.toString();
                                Itm_Dscp_DrpTxt_cntrlr.text = Selected_ItemDesc!;
                                Selected_ItemCode = partAdviser_data_list.details[0].result![mk].uItemCode.toString();
                                Itm_cde_DrpTxt_cntrlr.text = Selected_ItemCode.toString();
                                // Part_Num = decode[0]["PRODUCT MODEL"].toString();
                                Part_Num = "need product model";
                                In_stk = partAdviser_data_list.details[0].result![mk].inStock.toString();
                                Free_Stk = partAdviser_data_list.details[0].result![mk].freeStock.toString();
                                Warrenty = partAdviser_data_list.details[0].result![mk].partialWarranty.toString();





                                print("index value and loop value matched in PartAdviser");


                                /* int int_ListedPrize_cnvrt = 0;
                                                String ListedPrize_new = "0";
                                                String In_stk_new = "0.0";
                                                String Free_Stk_new = "0.0";

                                                // sumfuc(ListedPrize, bill_rate_cntrlr.text.toString());
                                                if (partAdviser_data_list.details[0].result![mk].price.toString()=="null"
                                                    || partAdviser_data_list.details[0].result![mk].price.toString().toLowerCase()=="null") {
                                                  ListedPrize_new = "0";
                                                  int_ListedPrize_cnvrt = 0;
                                                } else {
                                                  int_ListedPrize_cnvrt = int.parse(ListedPrize_new);
                                                }

                                                if (partAdviser_data_list.details[0].result![mk].inStock.toString()==""
                                                    || partAdviser_data_list.details[0].result![mk].inStock.toString().toLowerCase()=="null") {
                                                  In_stk_new = "0.00";
                                                } else {
                                                  print("In_stk stock Valuable");
                                                }

                                                if (partAdviser_data_list.details[0].result![mk].freeStock.toString()==""
                                                    || partAdviser_data_list.details[0].result![mk].freeStock.toString().toLowerCase()=="null") {
                                                  Free_Stk_new = "0.00";
                                                } else {
                                                  print("part Adviser free_stk isvalue : "+Free_Stk_new.toString());
                                                  print("part Adviser In_stk isvalue : "+In_stk_new.toString());
                                                  print("Free_Stk stock Valuable");
                                                }

                                                qty_rate_sum_total = int_ListedPrize_cnvrt *
                                                    int.parse(bill_rate_cntrlr.text.toString());

                                                print("Multiple of values Check : "+qty_rate_sum_total.toString());

                                                tableModel.add(tableadd_model(
                                                    Selected_ItemCode.toString(),
                                                    Itm_Dscp_DrpTxt_cntrlr.text.toString(),
                                                    bill_rate_cntrlr.text.toString(),
                                                    ListedPrize.toString(),
                                                    qty_rate_sum_total.toString(),
                                                    Part_Num.toString(),
                                                    In_stk.toString(),
                                                    Free_Stk.toString()
                                                ));




                                                // var ItemCode;
                                                // var ItemDesc;
                                                // var prize;
                                                // var qty;
                                                // var Amount;
                                                // var Part_no;


                                                // tableadd_model(this.ItemCode, this.ItemDesc, this.prize, this.qty,
                                                //     this.Amount, this.Part_no);


                                                previouvtablelist.details.add(
                                                    previous_table_model(
                                                        itemCode: Selected_ItemCode.toString(),
                                                        description: Itm_Dscp_DrpTxt_cntrlr.text.toString(),
                                                        rate: ListedPrize.toString(),
                                                        quantity: bill_rate_cntrlr.text.toString(),
                                                        amount: qty_rate_sum_total.toString(),
                                                        lGNO: Part_Num.toString(),
                                                        addnew: 1,
                                                        inStock: In_stk.toString(),
                                                        freeStock: Free_Stk.toString(),
                                                        pWarrenty: Warrenty.toString()
                                                    )
                                                );


                                                employeeDataSource =
                                                    SfGridDataSource(previous_table_List:previouvtablelist.details);

                                                sumvalues.clear();
                                                sumvalues
                                                    .add(double.parse(qty_rate_sum_total.toString()));

                                                for (int mk = 0; mk < sumvalues.length; mk++) {
                                                  print("loop amt : ${sumvalues[mk].toString()}");
                                                  Total_Amout += sumvalues[mk];
                                                  print("Total lne amt : ${Total_Amout.toString()}");
                                                }

                                                grand_Total = Total_Amout + get_double_Service_Amount;

                                                net_inv_amt = grand_Total - get_double_Discount_Amount;

                                                print("Check discount - net amt : "+net_inv_amt.toString());
                                                print("Check get_double_Discount_Amount : "+get_double_Discount_Amount.toString());

                                                // Total_Amout = sumvalues.Total_Amout;

                                                // double int_listed_prz = double.parse(ListedPrize);
                                                // double int_total_amt =
                                                //     double.parse(bill_rate_cntrlr.text.toString());
                                                //
                                                // Total_Amout = int_listed_prz + int_total_amt;

                                                // Itm_cde_DrpTxt_cntrlr.text = "";
                                                Itm_Dscp_DrpTxt_cntrlr.text = "";
                                                Itm_cde_DrpTxt_cntrlr.text = "";
                                                ItemDesc = "";
                                                Selected_ItemCode = "";
                                                ListedPrize = "";
                                                bill_rate_cntrlr.text = "";
                                                qty_rate_sum_total = 0;
                                                Part_Num = "";
                                                Free_Stk = "";
                                                In_stk = "";

                                                print(
                                                    "check adddedee : ${tableModel[0].ItemDesc.toString()}");*/
                                Navigator.pop(context);
                                setState(() {});


                              }

                            }


                          },
                          child: Container(
                            margin: EdgeInsets.only(bottom: width / 25),
                            // height: height / 7.4,
                            height: height / 7.4,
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
                            child: Container(
                              margin: EdgeInsets.only(left: width/40),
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
                                          MainAxisAlignment.start,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [

                                            SizedBox(height: height/120,),
                                            Container(
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Container(
                                                      child: Text(
                                                        "Item Desc",
                                                        style: TextStyle(fontSize: height / 70,
                                                            fontWeight: FontWeight.w700),
                                                        maxLines: 2,
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Container(
                                                      child: Text(
                                                        ": ",
                                                        style: TextStyle(fontSize: height / 70,
                                                            fontWeight: FontWeight.w700),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 8,
                                                    child: Container(
                                                      child: Text(
                                                        partAdviser_data_list.details[0].result![index_val].dECS.toString(),
                                                        style: TextStyle(fontSize: height / 70),
                                                        maxLines: 2,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(height: height/120,),
                                            Container(
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      "Item Code",
                                                      style: TextStyle(fontSize: height / 70,
                                                          fontWeight: FontWeight.w700),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text(
                                                      ": ",
                                                      style: TextStyle(fontSize: height / 70,
                                                          fontWeight: FontWeight.w700),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 8,
                                                    child: Text(
                                                      partAdviser_data_list.details[0].result![index_val].uItemCode.toString(),
                                                      style: TextStyle(fontSize: height / 70),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            // SizedBox(height: height/70,),
                                            Visibility(
                                              visible: false,
                                              child: Container(
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      flex: 3,
                                                      child: Text(
                                                        "Warehouse",
                                                        style: TextStyle(fontSize: height / 70,
                                                            fontWeight: FontWeight.w700),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text(
                                                        ": ",
                                                        style: TextStyle(fontSize: height / 70,
                                                            fontWeight: FontWeight.w700),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 8,
                                                      child: Text(
                                                        partAdviser_data_list.details[0].result![index_val].warehouse.toString(),
                                                        style: TextStyle(fontSize: height / 70),
                                                      ),)
                                                  ],
                                                ),
                                              ),
                                            ),

                                            SizedBox(height: height/120,),
                                            Row(
                                              children: [
                                                Expanded(
                                                  flex: 2,
                                                  child:
                                                  // Used Qty
                                                  Container(
                                                    child: Row(
                                                      children: [
                                                        Expanded(
                                                          flex: 6,
                                                          child: Container(
                                                            // color: Colors.cyanAccent,
                                                            child: Text(
                                                              "Usedqty",
                                                              style: TextStyle(fontSize: height / 70,
                                                                  fontWeight: FontWeight.w700),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Container(
                                                            // color: Colors.blue,
                                                            child: Text(
                                                              ": ",
                                                              style: TextStyle(fontSize: height / 70,
                                                                  fontWeight: FontWeight.w700),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 7,
                                                          child: Container(
                                                            // color: Colors.red,
                                                            child: Text(
                                                              double.parse(partAdviser_data_list.details[0].result![index_val].usedQty.toString()).round().toString(),
                                                              style: TextStyle(fontSize: height / 70),
                                                            ),
                                                          ),)
                                                      ],
                                                    ),
                                                  ),),
                                                Expanded(
                                                  flex: 2,
                                                  child:
                                                  //Price
                                                  Container(
                                                    child: Row(
                                                      children: [
                                                        Expanded(
                                                          flex: 4,
                                                          child: Container(
                                                            // color: Colors.red,
                                                            child: Text(
                                                              "Price",
                                                              style: TextStyle(fontSize: height / 70,
                                                                  fontWeight: FontWeight.w700),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Container(
                                                            // color: Colors.blueAccent,
                                                            child: Text(
                                                              ": ",
                                                              style: TextStyle(fontSize: height / 70,
                                                                  fontWeight: FontWeight.w700),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 6,
                                                          child: Container(
                                                            // color: Colors.amberAccent,
                                                            child: Text(
                                                              partAdviser_data_list.details[0].result![index_val].price.toString().toLowerCase() == "null" ? '0.00' :
                                                              double.parse(partAdviser_data_list.details[0].result![index_val].price.toString()).toStringAsFixed(2),
                                                              // double.parse(partAdviser_data_list.details[0].result![index_val].price.toString()).round().toString(),
                                                              style: TextStyle(fontSize: height / 70),
                                                            ),
                                                          ),)
                                                      ],
                                                    ),
                                                  ),)
                                              ],
                                            ),

                                            SizedBox(height: height/120,),

                                            Row(
                                              children: [
                                                Expanded(
                                                  flex: 2,
                                                  child:
                                                  // InStock
                                                  Container(
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                            flex: 6,
                                                            child: Container(
                                                              // color: Colors.amber,
                                                              child: Text(
                                                                "Instock",
                                                                style: TextStyle(fontSize: height / 70,
                                                                    fontWeight: FontWeight.w700),
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 1,
                                                            child: Container(
                                                              // color: Colors.amber,
                                                              child: Text(
                                                                ": ",
                                                                style: TextStyle(fontSize: height / 70,
                                                                    fontWeight: FontWeight.w700),
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 7,
                                                            child: Container(
                                                              // color: Colors.red,
                                                              child: Text(
                                                                double.parse(partAdviser_data_list.details[0].result![index_val].inStock.toString()).round().toString(),
                                                                style: TextStyle(fontSize: height / 70),
                                                              ),
                                                            ),)
                                                        ],
                                                      )
                                                  ),),
                                                Expanded(
                                                  flex: 2,
                                                  //Free Stock
                                                  child: Container(
                                                    child: Row(
                                                      children: [
                                                        Expanded(
                                                          flex: 4,
                                                          child: Container(
                                                            // color: Colors.blue,
                                                            child: Text(
                                                              "FrStock",
                                                              style: TextStyle(fontSize: height / 70,
                                                                  fontWeight: FontWeight.w700),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Container(
                                                            // color: Colors.amber,
                                                            child: Text(
                                                              ": ",
                                                              style: TextStyle(fontSize: height / 70,
                                                                  fontWeight: FontWeight.w700),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 6,
                                                          child: Container(
                                                            // color: Colors.cyanAccent,
                                                            child: Text(
                                                              double.parse(partAdviser_data_list.details[0].result![index_val].freeStock.toString()).round().toString(),
                                                              style: TextStyle(fontSize: height / 70),
                                                            ),
                                                          ),)
                                                      ],
                                                    ),
                                                  ),)
                                              ],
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
                            ),
                          ),
                        );
                      },
                    )
                        : Center(child: Text("No Part Adviser Data Found.!!",style: TextStyle(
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
  }




}




class Drp_dwn_ld_ItemCode_spnr {
  static Future<List> getSuggestions(String query) async {
    List<String> s = [];
    // if (AddtruckState.addTruckModel.truckType!.length == 0) {
    //   // return ["No details"];
    // } else { DefectList
    for (int i = 0;
    i < Estimation_TabState.itm_cde_Spinner_List.details!.length;
    i++) {
      // if (Estimation_TabState.itm_cde_Spinner_List.details[i].tYPECODE == "3") {
      if (Estimation_TabState.itm_cde_Spinner_List.details![i].iTEMCODE!
          .toLowerCase()
          .contains(query.toLowerCase())) {
        s.add(
            "${Estimation_TabState.itm_cde_Spinner_List.details![i].iTEMCODE}");
      }
      // }
    }
    // s.add("${AddNewState.li3.data[i].itemName}-${AddNewState.li3.data[i].itemCode}");
    return s;
    //}
  }
}

class Drp_dwn_ld_Item_Desc_spnr {
  static Future<List> getSuggestions(String query) async {
    List<String> s = [];
    // if (AddtruckState.addTruckModel.truckType!.length == 0) {
    //   // return ["No details"];
    // } else { DefectList
    for (int i = 0;
    i < Estimation_TabState.itm_cde_Spinner_List.details!.length;
    i++) {
      // if (Estimation_TabState.itm_cde_Spinner_List.details[i].tYPECODE == "3") {
      if (Estimation_TabState.itm_cde_Spinner_List.details![i].iTEMNAME!
          .toLowerCase()
          .contains(query.toLowerCase()) || Estimation_TabState.itm_cde_Spinner_List.details![i].iTEMCODE!
          .toLowerCase()
          .contains(query.toLowerCase())
      ) {
        s.add(
            "${Estimation_TabState.itm_cde_Spinner_List.details![i].iTEMNAME}");
      }
      /*else if (Estimation_TabState.itm_cde_Spinner_List.details![i].iTEMCODE!
          .toLowerCase()
          .contains(query.toLowerCase())) {
        s.add(
            "${Estimation_TabState.itm_cde_Spinner_List.details![i].iTEMNAME}");
      }*/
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
  var Part_no;
  var inStock;
  var FreeStock;

  tableadd_model(this.ItemCode, this.ItemDesc, this.prize, this.qty,
      this.Amount, this.Part_no, this.inStock, this.FreeStock);
}


class CustomColumnSizer extends ColumnSizer {
  @override
  double computeHeaderCellWidth(GridColumn column, TextStyle style) {
    style = const TextStyle(fontWeight: FontWeight.bold);

    return super.computeHeaderCellWidth(column, style);
  }

  @override
  double computeCellWidth(GridColumn column, DataGridRow row, Object? cellValue,
      TextStyle textStyle) {
    textStyle = const TextStyle(fontWeight: FontWeight.bold);

    return super.computeCellWidth(column, row, cellValue, textStyle);
  }
}
