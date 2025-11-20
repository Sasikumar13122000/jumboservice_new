class TicketList_Dummy {
  final List<TicketListModel_dummy> details;

  TicketList_Dummy({
    required this.details,
  });

  factory TicketList_Dummy.fromJson(List<dynamic> parsedJson) {
    List<TicketListModel_dummy> details = [];
    details = parsedJson.map((i) => TicketListModel_dummy.fromJson(i)).toList();

    return TicketList_Dummy(details: details);
  }
}

class TicketListModel_dummy {
  String? docDate;

  TicketListModel_dummy({this.docDate});

  TicketListModel_dummy.fromJson(Map<String, dynamic> json) {
    docDate = json['DocDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DocDate'] = this.docDate;

    return data;
  }
}
