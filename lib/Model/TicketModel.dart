class TicketList {
  final List<TicketListModel> details;

  TicketList({
    required this.details,
  });

  factory TicketList.fromJson(List<dynamic> parsedJson) {
    List<TicketListModel> details = [];
    details = parsedJson.map((i) => TicketListModel.fromJson(i)).toList();

    return TicketList(details: details);
  }
}



class TicketListModel {
  String? docDate;
  int? docEntry;
  String? jOBNO;
  String? lGNO;
  String? status;
  String? jobStatus;
  String? jobType;
  String? complaint;
  String? currentTechnicianCode;
  String? currentTechnicianName;
  String? technicianRemarks;
  String? customerCode;
  String? customerName;
  String? mobileNO1;
  String? zone;
  String? model;
  String? serialNo;
  String? latitude;
  String? longitude;
  String? itemCode;
  String? brand;
  String? family;
  String? category;
  String? subCategory;
  String? group;
  String? subGroup;
  String? type;
  String? location;
  String? address;
  String? address2;
  String? mobileNO2;
  String? mobileNO3;
  String? current_status_name;
  String? estimation_value;
  String? message_send;

  TicketListModel(
      {this.docDate,
        this.docEntry,
        this.jOBNO,
        this.lGNO,
        this.status,
        this.jobStatus,
        this.jobType,
        this.complaint,
        this.currentTechnicianCode,
        this.currentTechnicianName,
        this.technicianRemarks,
        this.customerCode,
        this.customerName,
        this.mobileNO1,
        this.zone,
        this.model,
        this.serialNo,
        this.latitude,
        this.longitude,
        this.itemCode,
        this.brand,
        this.family,
        this.category,
        this.subCategory,
        this.group,
        this.subGroup,
        this.type,
        this.location,
        this.address,
        this.address2,
        this.mobileNO2,
        this.mobileNO3,
        this.current_status_name,
        this.estimation_value,
        this.message_send,

      });

  TicketListModel.fromJson(Map<String, dynamic> json) {
    docDate = json['DocDate'];
    docEntry = json['DocEntry'];
    jOBNO = json['JOB NO'];
    lGNO = json['LG NO'];
    status = json['Status'];
    jobStatus = json['Job Status'];
    jobType = json['Job Type'];
    complaint = json['Complaint'];
    currentTechnicianCode = json['Current Technician Code'];
    currentTechnicianName = json['Current Technician Name'];
    technicianRemarks = json['Technician Remarks'];
    customerCode = json['Customer Code'];
    customerName = json['Customer Name'];
    mobileNO1 = json['Mobile NO 1'];
    zone = json['Zone'];
    model = json['Model'];
    serialNo = json['Serial No'];
    latitude = json['Latitude'];
    longitude = json['Longitude'];
    itemCode = json['ItemCode'];
    brand = json['Brand'];
    family = json['Family'];
    category = json['Category'];
    subCategory = json['Sub Category'];
    group = json['Group'];
    subGroup = json['Sub Group'];
    type = json['Type'];
    location = json['Location'];
    address = json['Address'];
    address2 = json['Address2'];
    mobileNO2 = json['Mobile NO 2'];
    mobileNO3 = json['Mobile NO 3'];
    current_status_name = json['Current status name'];
    estimation_value = json['Estimation value'];
    message_send = json['Message Link'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DocDate'] = this.docDate;
    data['DocEntry'] = this.docEntry;
    data['JOB NO'] = this.jOBNO;
    data['LG NO'] = this.lGNO;
    data['Status'] = this.status;
    data['Job Status'] = this.jobStatus;
    data['Job Type'] = this.jobType;
    data['Complaint'] = this.complaint;
    data['Current Technician Code'] = this.currentTechnicianCode;
    data['Current Technician Name'] = this.currentTechnicianName;
    data['Technician Remarks'] = this.technicianRemarks;
    data['Customer Code'] = this.customerCode;
    data['Customer Name'] = this.customerName;
    data['Mobile NO 1'] = this.mobileNO1;
    data['Zone'] = this.zone;
    data['Model'] = this.model;
    data['Serial No'] = this.serialNo;
    data['Latitude'] = this.latitude;
    data['Longitude'] = this.longitude;
    data['ItemCode'] = this.itemCode;
    data['Brand'] = this.brand;
    data['Family'] = this.family;
    data['Category'] = this.category;
    data['Sub Category'] = this.subCategory;
    data['Group'] = this.group;
    data['Sub Group'] = this.subGroup;
    data['Type'] = this.type;
    data['Location'] = this.location;
    data['Address'] = this.address;
    data['Address2'] = this.address2;
    data['Mobile NO 2'] = this.mobileNO2;
    data['Mobile NO 3'] = this.mobileNO3;
    data['Current status name'] = this.current_status_name;
    data['Estimation value'] = this.estimation_value;
    data['Message Link'] = this.message_send;
    return data;
  }
}





// class TicketListModel {
//   String? docDate;
//   String? jOBNO;
//   String? lGNO;
//   String? status;
//   String? jobStatus;
//   String? jobType;
//   String? complaint;
//   String? currentTechnicianCode;
//   String? currentTechnicianName;
//   String? technicianRemarks;
//   String? customerCode;
//   String? customerName;
//   String? mobileNO1;
//   String? zone;
//   String? model;
//   String? serialNo;
//   String? itemCode;
//   String? brand;
//   String? family;
//   String? category;
//   String? subCategory;
//   String? group;
//   String? subGroup;
//   String? type;
//   String? location;
//   var docEntry;
//
//   TicketListModel(
//       {this.docDate,
//       this.jOBNO,
//       this.lGNO,
//       this.status,
//       this.jobStatus,
//       this.jobType,
//       this.complaint,
//       this.currentTechnicianCode,
//       this.currentTechnicianName,
//       this.technicianRemarks,
//       this.customerCode,
//       this.customerName,
//       this.mobileNO1,
//       this.zone,
//       this.model,
//       this.serialNo,
//       this.itemCode,
//       this.brand,
//       this.family,
//       this.category,
//       this.subCategory,
//       this.group,
//       this.subGroup,
//       this.type,
//       this.location,
//       this.docEntry});
//
//   TicketListModel.fromJson(Map<String, dynamic> json) {
//     docDate = json['DocDate'];
//     jOBNO = json['JOB NO'];
//     lGNO = json['LG NO'];
//     status = json['Status'];
//     jobStatus = json['Job Status'];
//     jobType = json['Job Type'];
//     complaint = json['Complaint'];
//     currentTechnicianCode = json['Current Technician Code'];
//     currentTechnicianName = json['Current Technician Name'];
//     technicianRemarks = json['Technician Remarks'];
//     customerCode = json['Customer Code'];
//     customerName = json['Customer Name'];
//     mobileNO1 = json['Mobile NO 1'];
//     zone = json['Zone'];
//     model = json['Model'];
//     serialNo = json['Serial No'];
//     itemCode = json['ItemCode'];
//     brand = json['Brand'];
//     family = json['Family'];
//     category = json['Category'];
//     subCategory = json['Sub Category'];
//     group = json['Group'];
//     subGroup = json['Sub Group'];
//     type = json['Type'];
//     location = json['Location'];
//     docEntry = json['DocEntry'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['DocDate'] = this.docDate;
//     data['JOB NO'] = this.jOBNO;
//     data['LG NO'] = this.lGNO;
//     data['Status'] = this.status;
//     data['Job Status'] = this.jobStatus;
//     data['Job Type'] = this.jobType;
//     data['Complaint'] = this.complaint;
//     data['Current Technician Code'] = this.currentTechnicianCode;
//     data['Current Technician Name'] = this.currentTechnicianName;
//     data['Technician Remarks'] = this.technicianRemarks;
//     data['Customer Code'] = this.customerCode;
//     data['Customer Name'] = this.customerName;
//     data['Mobile NO 1'] = this.mobileNO1;
//     data['Zone'] = this.zone;
//     data['Model'] = this.model;
//     data['Serial No'] = this.serialNo;
//     data['ItemCode'] = this.itemCode;
//     data['Brand'] = this.brand;
//     data['Family'] = this.family;
//     data['Category'] = this.category;
//     data['Sub Category'] = this.subCategory;
//
//     data['Group'] = this.group;
//     data['Sub Group'] = this.subGroup;
//     data['Type'] = this.type;
//     data['Location'] = this.location;
//     data['docEntry'] = this.docEntry;
//     return data;
//   }
// }
