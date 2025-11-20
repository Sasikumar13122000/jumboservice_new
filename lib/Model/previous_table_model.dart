
class previous_table_List {
  final List<previous_table_model> details;

  previous_table_List({
    required this.details,
  });

  factory previous_table_List.fromJson(List<dynamic> parsedJson) {
    List<previous_table_model> details = [];
    details =
        parsedJson.map((i) => previous_table_model.fromJson(i)).toList();

    return previous_table_List(details: details);
  }
}





class previous_table_model {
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
  String? itemCode;
  String? description;
  String? warehouse;
  String? quantity;
  String? rate;
  String? amount;
  String? materialReqNo;
  String? goodsIssueNo;
  String? returnRequestNo;
  String? goodsReceiptNo;
  String? pWarrenty;
  String? pWApproval;
  String? approval;
  int addnew=0;
  String? inStock;
  String? freeStock;

  previous_table_model(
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
        this.itemCode,
        this.description,
        this.warehouse,
        this.quantity,
        this.rate,
        this.amount,
        this.materialReqNo,
        this.goodsIssueNo,
        this.returnRequestNo,
        this.goodsReceiptNo,
        this.pWarrenty,
        this.pWApproval,
        this.approval,
        this.addnew=0,
      this.inStock,
      this.freeStock});

  previous_table_model.fromJson(Map<String, dynamic> json) {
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
    itemCode = json['ItemCode'];
    description = json['Description'];
    warehouse = json['Warehouse'];
    quantity = json['Quantity'];
    rate = json['Rate'];
    amount = json['Amount'];
    materialReqNo = json['Material ReqNo'];
    goodsIssueNo = json['Goods Issue No'];
    returnRequestNo = json['Return Request No'];
    goodsReceiptNo = json['Goods Receipt No'];
    pWarrenty = json['PWarrenty'];
    pWApproval = json['PWApproval'];
    approval = json['Approval'];
    inStock = json['InStock'];
    freeStock = json['FreeStock'];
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
    data['ItemCode'] = this.itemCode;
    data['Description'] = this.description;
    data['Warehouse'] = this.warehouse;
    data['Quantity'] = this.quantity;
    data['Rate'] = this.rate;
    data['Amount'] = this.amount;
    data['Material ReqNo'] = this.materialReqNo;
    data['Goods Issue No'] = this.goodsIssueNo;
    data['Return Request No'] = this.returnRequestNo;
    data['Goods Receipt No'] = this.goodsReceiptNo;
    data['PWarrenty'] = this.pWarrenty;
    data['PWApproval'] = this.pWApproval;
    data['Approval'] = this.approval;
    data['InStock'] = this.inStock;
    data['FreeStock'] = this.freeStock;
    return data;
  }
}