class Spinner_Data_List {
  final List<Spinner_Data_Model> details;

  Spinner_Data_List({
    required this.details,
  });

  factory Spinner_Data_List.fromJson(List<dynamic> parsedJson) {
    List<Spinner_Data_Model> details = [];
    details = parsedJson.map((i) => Spinner_Data_Model.fromJson(i)).toList();

    return Spinner_Data_List(details: details);
  }
}

class Spinner_Data_Model {
  String? tYPECODE;
  String? tYPE;
  String? cODE;
  String? nAME;
  String? gROUP;

  Spinner_Data_Model(
      {this.tYPECODE, this.tYPE, this.cODE, this.nAME, this.gROUP});

  Spinner_Data_Model.fromJson(Map<String, dynamic> json) {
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
