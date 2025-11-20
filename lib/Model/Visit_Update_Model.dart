class Previous_Visit_Update_List {
  final List<Visit_Update_Model> details;

  Previous_Visit_Update_List({
    required this.details,
  });

  factory Previous_Visit_Update_List.fromJson(List<dynamic> parsedJson) {
    List<Visit_Update_Model> details = [];
    details = parsedJson.map((i) => Visit_Update_Model.fromJson(i)).toList();

    return Previous_Visit_Update_List(details: details);
  }
}

class Visit_Update_Model {
  int? docEntry;
  String? sourceType;
  int? jOBSAPDocNo;
  String? docDate;
  String? jOBNO;
  String? lGNO;
  String? statusCode;
  String? status;
  String? jobStatus;
  String? jobType;
  String? complaint;
  String? currentTechnicianCode;
  String? currentTechnicianName;
  String? technicianRemarks;
  String? currentStatus;
  String? currentStatusCode;
  String? currentStatusDate;
  String? currentStatusRemarks;

  Visit_Update_Model(
      {this.docEntry,
      this.sourceType,
      this.jOBSAPDocNo,
      this.docDate,
      this.jOBNO,
      this.lGNO,
      this.statusCode,
      this.status,
      this.jobStatus,
      this.jobType,
      this.complaint,
      this.currentTechnicianCode,
      this.currentTechnicianName,
      this.technicianRemarks,
      this.currentStatus,
      this.currentStatusDate,
      this.currentStatusRemarks,
      this.currentStatusCode});

  Visit_Update_Model.fromJson(Map<String, dynamic> json) {
    docEntry = json['DocEntry'];
    sourceType = json['Source Type'];
    jOBSAPDocNo = json['JOB SAP Doc No'];
    docDate = json['DocDate'];
    jOBNO = json['JOB NO'];
    lGNO = json['LG NO'];
    statusCode = json['Status Code'];
    status = json['Status'];
    jobStatus = json['Job Status'];
    jobType = json['Job Type'];
    complaint = json['Complaint'];
    currentTechnicianCode = json['Current Technician Code'];
    currentTechnicianName = json['Current Technician Name'];
    technicianRemarks = json['Technician Remarks'];
    currentStatus = json['Current Status'];
    currentStatusCode = json['Current status Code'];
    // currentStatusDate = json['Current Status Date'];
    currentStatusDate = json['CurrentStatusDate'];
    currentStatusRemarks = json['Current Status Remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DocEntry'] = this.docEntry;
    data['Source Type'] = this.sourceType;
    data['JOB SAP Doc No'] = this.jOBSAPDocNo;
    data['DocDate'] = this.docDate;
    data['JOB NO'] = this.jOBNO;
    data['LG NO'] = this.lGNO;
    data['Status Code'] = this.statusCode;
    data['Status'] = this.status;
    data['Job Status'] = this.jobStatus;
    data['Job Type'] = this.jobType;
    data['Complaint'] = this.complaint;
    data['Current Technician Code'] = this.currentTechnicianCode;
    data['Current Technician Name'] = this.currentTechnicianName;
    data['Technician Remarks'] = this.technicianRemarks;
    data['Current Status'] = this.currentStatus;
    data['Current status Code'] = this.currentStatusCode;
    // data['Current Status Date'] = this.currentStatusDate;
    data['CurrentStatusDate'] = this.currentStatusDate;
    data['Current Status Remarks'] = this.currentStatusRemarks;
    return data;
  }
}
