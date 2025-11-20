


class Previous_Image_List {
  final List<Previous_Image_model> details;

  Previous_Image_List({
    required this.details,
  });

  factory Previous_Image_List.fromJson(List<dynamic> parsedJson) {
    List<Previous_Image_model> details = [];
    details =
        parsedJson.map((i) => Previous_Image_model.fromJson(i)).toList();

    return Previous_Image_List(details: details);
  }
}


class Previous_Image_model {
  String? status;
  int? docEntry;
  int? lineId;
  var visOrder;
  String? object;
  String? logInst;
  String? uTrgtPath;
  String? uScrPath;
  String? uFileName;
  String? uFileExt;
  String? uDate;

  Previous_Image_model(
      {this.status,
        this.docEntry,
        this.lineId,
        this.visOrder,
        this.object,
        this.logInst,
        this.uTrgtPath,
        this.uScrPath,
        this.uFileName,
        this.uFileExt,
        this.uDate});

  Previous_Image_model.fromJson(Map<String, dynamic> json) {
    status = json['Status'];
    docEntry = json['DocEntry'];
    lineId = json['LineId'];
    visOrder = json['VisOrder'];
    object = json['Object'];
    logInst = json['LogInst'];
    uTrgtPath = json['U_TrgtPath'];
    uScrPath = json['U_ScrPath'];
    uFileName = json['U_FileName'];
    uFileExt = json['U_FileExt'];
    uDate = json['U_Date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Status'] = this.status;
    data['DocEntry'] = this.docEntry;
    data['LineId'] = this.lineId;
    data['VisOrder'] = this.visOrder;
    data['Object'] = this.object;
    data['LogInst'] = this.logInst;
    data['U_TrgtPath'] = this.uTrgtPath;
    data['U_ScrPath'] = this.uScrPath;
    data['U_FileName'] = this.uFileName;
    data['U_FileExt'] = this.uFileExt;
    data['U_Date'] = this.uDate;
    return data;
  }
}