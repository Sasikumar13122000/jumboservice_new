

class PartAdviser_Data_List {
  final List<partAdviser_model> details;

  PartAdviser_Data_List({
    required this.details,
  });

  factory PartAdviser_Data_List.fromJson(List<dynamic> parsedJson) {
    List<partAdviser_model> details = [];
    details =
        parsedJson.map((i) => partAdviser_model.fromJson(i)).toList();

    return PartAdviser_Data_List(details: details);
  }
}



class partAdviser_model {
  int? status;
  List<Result>? result;

  partAdviser_model({this.status, this.result});

  partAdviser_model.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['result'] != null) {
      result = <Result>[];
      json['result'].forEach((v) {
        result!.add(new Result.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.result != null) {
      data['result'] = this.result!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Result {
  String? chk;
  String? uItemCode;
  String? dECS;
  String? warehouse;
  String? partialWarranty;
  String? usedQty;
  String? inStock;
  String? freeStock;
  String? price;

  Result(
      {this.chk,
        this.uItemCode,
        this.dECS,
        this.warehouse,
        this.partialWarranty,
        this.usedQty,
        this.inStock,
        this.freeStock,
        this.price});

  Result.fromJson(Map<String, dynamic> json) {
    chk = json['Chk'];
    uItemCode = json['U_ItemCode'];
    dECS = json['DECS'];
    warehouse = json['Warehouse'];
    partialWarranty = json['Partial Warranty'];
    usedQty = json['Used Qty'];
    inStock = json['InStock'];
    freeStock = json['FreeStock'];
    price = json['Price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Chk'] = this.chk;
    data['U_ItemCode'] = this.uItemCode;
    data['DECS'] = this.dECS;
    data['Warehouse'] = this.warehouse;
    data['Partial Warranty'] = this.partialWarranty;
    data['Used Qty'] = this.usedQty;
    data['InStock'] = this.inStock;
    data['FreeStock'] = this.freeStock;
    data['Price'] = this.price;
    return data;
  }
}