

class Product_Group_DrpDwn_List {
  final List<Product_Group_DrpDwn_Model> details;

  Product_Group_DrpDwn_List({
    required this.details,
  });

  factory Product_Group_DrpDwn_List.fromJson(List<dynamic> parsedJson) {
    List<Product_Group_DrpDwn_Model> details = [];
    details = parsedJson.map((i) => Product_Group_DrpDwn_Model.fromJson(i)).toList();

    return Product_Group_DrpDwn_List(details: details);
  }
}





class Product_Group_DrpDwn_Model {
  String? group;

  Product_Group_DrpDwn_Model({this.group});

  Product_Group_DrpDwn_Model.fromJson(Map<String, dynamic> json) {
    group = json['Group'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Group'] = this.group;
    return data;
  }
}