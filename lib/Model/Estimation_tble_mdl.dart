class Estimation_tble_List {
  final List<Estimation_tble_mdl> details;

  Estimation_tble_List({
    required this.details,
  });

  factory Estimation_tble_List.fromJson(List<dynamic> parsedJson) {
    List<Estimation_tble_mdl> details = [];
    details = parsedJson.map((i) => Estimation_tble_mdl.fromJson(i)).toList();

    return Estimation_tble_List(details: details);
  }
}

class Estimation_tble_mdl {
  String? iTEMCODE;
  String? iTEMNAME;
  String? iTEMGROUP;
  String? bRAND;
  String? pRODUCTMODEL;
  String? sERVICEMODEL;
  String? cATEGORY;
  String? gROUP;
  String? lISTEDPRICE;

  Estimation_tble_mdl(
      {this.iTEMCODE,
      this.iTEMNAME,
      this.iTEMGROUP,
      this.bRAND,
      this.pRODUCTMODEL,
      this.sERVICEMODEL,
      this.cATEGORY,
      this.gROUP,
      this.lISTEDPRICE});

  Estimation_tble_mdl.fromJson(Map<String, dynamic> json) {
    iTEMCODE = json['ITEM CODE'];
    iTEMNAME = json['ITEM NAME'];
    iTEMGROUP = json['ITEM GROUP'];
    bRAND = json['BRAND'];
    pRODUCTMODEL = json['PRODUCT MODEL'];
    sERVICEMODEL = json['SERVICE MODEL'];
    cATEGORY = json['CATEGORY'];
    gROUP = json['GROUP'];
    lISTEDPRICE = json['LISTED PRICE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ITEM CODE'] = this.iTEMCODE;
    data['ITEM NAME'] = this.iTEMNAME;
    data['ITEM GROUP'] = this.iTEMGROUP;
    data['BRAND'] = this.bRAND;
    data['PRODUCT MODEL'] = this.pRODUCTMODEL;
    data['SERVICE MODEL'] = this.sERVICEMODEL;
    data['CATEGORY'] = this.cATEGORY;
    data['GROUP'] = this.gROUP;
    data['LISTED PRICE'] = this.lISTEDPRICE;
    return data;
  }
}
