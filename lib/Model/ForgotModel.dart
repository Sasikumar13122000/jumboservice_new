
class ForgotModel {
  int? empID;
  String? email;
  String? uWebUserPWD;

  ForgotModel({this.empID, this.email, this.uWebUserPWD});

  ForgotModel.fromJson(Map<String, dynamic> json) {
    empID = json['empID'];
    email = json['email'];
    uWebUserPWD = json['U_WebUserPWD'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['empID'] = this.empID;
    data['email'] = this.email;
    data['U_WebUserPWD'] = this.uWebUserPWD;
    return data;
  }
}