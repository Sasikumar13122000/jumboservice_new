class Visit_update_Status_List {
  final List<Visit_update_Status_Model> details;

  Visit_update_Status_List({
    required this.details,
  });

  factory Visit_update_Status_List.fromJson(List<dynamic> parsedJson) {
    List<Visit_update_Status_Model> details = [];
    details = parsedJson.map((i) => Visit_update_Status_Model.fromJson(i)).toList();

    return Visit_update_Status_List(details: details);
  }
}


class Visit_update_Status_Model {
  String? tYPECODE;
  String? tYPE;
  String? cODE;
  String? nAME;
  String? gROUP;

  Visit_update_Status_Model(
      {this.tYPECODE, this.tYPE, this.cODE, this.nAME, this.gROUP});

  Visit_update_Status_Model.fromJson(Map<String, dynamic> json) {
    tYPECODE = json['TYPE CODE'];
    tYPE = json['TYPE'];
    cODE = json['CODE'];
    nAME = json['NAME'];
    gROUP = json['GROUP'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TYPE CODE'] = this.tYPECODE;
    data['TYPE'] = this.tYPE;
    data['CODE'] = this.cODE;
    data['NAME'] = this.nAME;
    data['GROUP'] = this.gROUP;
    return data;
  }
}