
import 'dart:convert';
import 'dart:math';
import 'package:jumboservice_new/Model/ForgotModel.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import '../App_Constatnts.dart';
import '../Colour_configs.dart';
import 'package:http/http.dart' as http;

import 'Login_page.dart';

class Forget_password_screen extends StatefulWidget {
  const Forget_password_screen({Key? key}) : super(key: key);

  @override
  State<Forget_password_screen> createState() => _Forget_password_screenState();
}

class _Forget_password_screenState extends State<Forget_password_screen> {

  TextEditingController usrnamectrlr = TextEditingController();
  bool loading = false;
  String mailpassword = "";
  String mail_ID = "";
  String newpassword = "";
  ForgotModel? foeget_password_list;



  String generateRandomString(int len) {
    var r = Random();
    const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
    return List.generate(len, (index) => _chars[r.nextInt(_chars.length)]).join();
  }


  // Forget_Password
  Future mailRequest() async {
    print("Inside mailRequest");
    try {
      setState(() {
        loading = true;
        print('mailRequest API Runing');
      });

      var body = {
        "UserName": usrnamectrlr.text.toString(),
        "Password": newpassword.toString(),
        "Extra1": "",
        "Extra2": ""
      };
      var Header = {"Content-Type": "application/json"};
      var responce = await http.post(
        //Uri.parse('http://103.252.117.204:901/getClassMaster'),
          Uri.parse(App_Constants.IPAddress + 'Forget_Password'),
          body: json.encode(body),
          headers: Header);
      print(Uri.parse(App_Constants.IPAddress + 'Forget_Password'));
      if (responce.statusCode == 200) {
        print("mailRequest API Response : "+responce.body);

        print("jsonDecode(responce.body)[0] : "+jsonDecode(responce.body)[0]["status"].toString());
        // final decode = jsonDecode(responce.body);
        final decode = jsonDecode(responce.body);
        // if (decode[0].toString() == 'status') {
        if (jsonDecode(responce.body)[0]["status"].toString() == '404') {
          print("notvlaiddd");
          Fluttertoast.showToast(msg: "Invalid UserName.!!!",
              textColor: Colors.white,
              backgroundColor: Colors.red,
              toastLength: Toast.LENGTH_SHORT);
          loading = false;
          setState(() {});
          print('NoResponse');
          print("notvlaiddd 1");
          } else {
          print('Yes Response');
          if (jsonDecode(responce.body)[0]["status"]=="1") {
            print('Yes Response 1');
            // Fluttertoast.showToast(msg: "New Password ll be Share in Your Mail Id...",
            //     textColor: Colors.white,
            //     backgroundColor: Colors.green,
            //     toastLength: Toast.LENGTH_SHORT);
            // mailpassword=foeget_password_list!.uWebUserPWD!;
            mail_ID = jsonDecode(responce.body)[0]["email"].toString();
            // mail=foeget_password_list!.email!;
            // mail_ID=foeget_password_list!.email!;
            mailpassword = jsonDecode(responce.body)[0]["U_ServiceAppPwd"].toString();
            print("check newasswrd :"+ mailpassword);
            print("check mail_ID :"+ mail_ID);

            Fluttertoast.showToast(msg: "New Password send Your Register Mail ID...",
                textColor: Colors.white,
                backgroundColor: Colors.green,
                toastLength: Toast.LENGTH_SHORT);
                SendMail();
        } else {
            Fluttertoast.showToast(msg: "Invalid UserName.!!!",
                textColor: Colors.white,
                backgroundColor: Colors.red,
                toastLength: Toast.LENGTH_SHORT);
          }

          loading = false;
          setState(() {});
        }
      } else {
        print("Response Code not 200");
        Fluttertoast.showToast(msg: "Invalid UserName.!!!",
            textColor: Colors.white,
            backgroundColor: Colors.red,
            toastLength: Toast.LENGTH_SHORT);
      }
    } catch (e) {
      print("mailRequest Func Exception Throw on : "+e.toString());
      Fluttertoast.showToast(msg: "Invalid UserName.!!!",
          textColor: Colors.white,
          backgroundColor: Colors.red,
          toastLength: Toast.LENGTH_SHORT);
      loading = false;
      setState(() {});
    }
  }


//   Future<http.Response> mailRequest_old() async {
//     setState(() {
//       loading = true;
//     });
//     var envelope = '''
//   <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
//   <soap:Body>
//     <INDUSMOBILE_JUMBO_FORGOTPASSWORD xmlns="http://tempuri.org/">
//       <UserName>${usrnamectrlr.text}</UserName>
//       <Password>${newpassword}</Password>
//     </INDUSMOBILE_JUMBO_FORGOTPASSWORD>
//   </soap:Body>
// </soap:Envelope>
// ''';
//     print(envelope);
//     // var url = String_Values.url;
//     var url = "http://51.141.10.178:99/JumboLive/Service.asmx?op=";
//
//
//     var response = await http.post(Uri.parse(url),
//         headers: {
//           "Content-Type": "text/xml; charset=utf-8",
//         },
//         body: envelope);
//     if (response.statusCode == 200) {
//       setState(() {
//         loading = false;
//       });
//       xml.XmlDocument parsedXml = xml.XmlDocument.parse(response.body);
//       print(parsedXml.text);
//       if (parsedXml.text != "[]")
//       {
//         final decoded = json.decode(parsedXml.text);
//         foeget_password_list = ForgotModel.fromJson(decoded[0]);
//         mailpassword=foeget_password_list!.uWebUserPWD!;
//         // mail=foeget_password_list!.email!;
//         mail_ID=foeget_password_list!.email!;
//         print(mailpassword);
//         mainmail();
//
//       }
//       else
//         Fluttertoast.showToast(
//             msg: "No Data found",
//             toastLength: Toast.LENGTH_LONG,
//             gravity: ToastGravity.SNACKBAR,
//             timeInSecForIosWeb: 1,
//             backgroundColor: Colors.green,
//             textColor: Colors.white,
//             fontSize: 16.0);
//     }
//     else {
//       Fluttertoast.showToast(
//           msg: "Http error!, Response code ${response.statusCode}",
//           toastLength: Toast.LENGTH_LONG,
//           gravity: ToastGravity.SNACKBAR,
//           timeInSecForIosWeb: 1,
//           backgroundColor:  Colors.green,
//           textColor: Colors.white,
//           fontSize: 16.0);
//       setState(() {
//         loading = false;
//       });
//       print("Retry");
//     }
//     // print("response: ${response.statusCode}");
//     // print("response: ${response.body}");
//     return response;
//   }



  SendMail() async {
    print("SendMail Inside Func");
    loading = true;
    setState(() {});
    // String username = 'notification@Jumboqatar.com';
    // String password = 'Hup46853';
    String username = 'notification@Jumboqatar.com';
    String password = 'jeelan@1234';
    // String mail='vignesht@indusnovateur.com';
    final smtpServer = SmtpServer( 'smtp.office365.com',
        port: 587,
        ignoreBadCertificate: false,
        ssl: false,
        username: username,
        password: password);

    final message = Message()
      ..from = Address(username, 'Jumbo')
      // ..recipients.add(mail)
      ..recipients.add('vignesht@indusnovateur.com')
      // ..ccRecipients.addAll(['vignesht@indusnovateur.com'])
      // ..bccRecipients.add(Address('bccAddress@example.com'))
      ..subject = 'Mail for Forgot Password :'
      ..text = 'Jumbo Electronics.\nThis is line 2 of the text part.'
      // ..html = "<p> Jumbo Electronics New Password : ${mailpassword}</p>";
      ..html = "<p> Jumbo Electronics New Password : ${mailpassword}</p>";
    try {
      loading = false;
      usrnamectrlr.text='';
      setState(() {});
      final sendReport = await send(message, smtpServer);
      print('Message sent: ' + sendReport.toString());
      Fluttertoast.showToast(
          msg: "New Password Mailed to your Email ID...",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 1,
          backgroundColor:  Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
      Navigator.pop(context);
      setState(() {});
      // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (builder)=> Login_Page()), (route) => false);

    } on MailerException catch (e) {
      loading = false;
      usrnamectrlr.text='';
      setState(() {});
      print('Message not sent.');
      print("SendMail Func Exception Throw on : "+e.toString());
      Fluttertoast.showToast(
          msg: "Forgot password not Updated ",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.SNACKBAR,
          timeInSecForIosWeb: 1,
          backgroundColor:  Colors.green,
          textColor: Colors.white,
          fontSize: 16.0);
      for (var p in e.problems) {
        loading = false;
        usrnamectrlr.text='';
        print('Problem: ${p.code}: ${p.msg}');
        Fluttertoast.showToast(
            msg: "Message sent problem: ",
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.SNACKBAR,
            timeInSecForIosWeb: 1,
            backgroundColor:  Colors.green,
            textColor: Colors.white,
            fontSize: 16.0);
      }
    }
    var connection = PersistentConnection(smtpServer);
    // Send the first message
    await connection.send(message);
    // close the connection
    await connection.close();
  }



  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Placeholder(
      child: Scaffold(
        appBar: AppBar(
          title: App_Constants.isTest==false ? const Text("Forget Password") : const Text("Forget Password (TEST)"),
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
        body:  loading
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
                      labelText: "UserID",
                      labelStyle:
                      const TextStyle(color: Colour_configs.jmbo_lgo_pink),
                      hintText: "Enter Your UserID",
                      focusColor: Colour_configs.jmbo_lgo_pink,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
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
              GestureDetector(
                onTap: () {
                  // Reset_password_Api();
                  print("passwordnewgenerate : "+generateRandomString(5).toString());
                  newpassword = generateRandomString(5);
                  mailRequest();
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
