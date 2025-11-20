class Product_Spinner_List {
  final List<Product_Spinner_Model> details;

  Product_Spinner_List({
    required this.details,
  });

  factory Product_Spinner_List.fromJson(List<dynamic> parsedJson) {
    List<Product_Spinner_Model> details = [];
    details = parsedJson.map((i) => Product_Spinner_Model.fromJson(i)).toList();

    return Product_Spinner_List(details: details);
  }
}

class Product_Spinner_Model {
  var modelCode;
  String? itemCode;
  String? itemName;
  String? itemGroup;
  String? brnad;
  String? familly;
  String? category;
  String? subCategory;
  String? group;
  String? subGroup;
  String? itemType;

  Product_Spinner_Model(
      {this.modelCode,
      this.itemCode,
      this.itemName,
      this.itemGroup,
      this.brnad,
      this.familly,
      this.category,
      this.subCategory,
      this.group,
      this.subGroup,
      this.itemType});

  Product_Spinner_Model.fromJson(Map<String, dynamic> json) {
    modelCode = json['Model Code'];
    itemCode = json['ItemCode'];
    itemName = json['ItemName'];
    itemGroup = json['Item Group'];
    brnad = json['Brnad'];
    familly = json['Familly'];
    category = json['Category'];
    subCategory = json['Sub Category'];
    group = json['Group'];
    subGroup = json['Sub Group'];
    itemType = json['ItemType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Model Code'] = this.modelCode;
    data['ItemCode'] = this.itemCode;
    data['ItemName'] = this.itemName;
    data['Item Group'] = this.itemGroup;
    data['Brnad'] = this.brnad;
    data['Familly'] = this.familly;
    data['Category'] = this.category;
    data['Sub Category'] = this.subCategory;
    data['Group'] = this.group;
    data['Sub Group'] = this.subGroup;
    data['ItemType'] = this.itemType;
    return data;
  }
}
