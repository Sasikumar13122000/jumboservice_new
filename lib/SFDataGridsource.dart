import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jumboservice_new/Model/previous_table_model.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class SfGridDataSource extends DataGridSource {
  /// Creates the employee data source class with required details.
  SfGridDataSource({required List<previous_table_model> previous_table_List}) {
    _employeeData = previous_table_List
        .map<DataGridRow>((e) => DataGridRow(cells: [
      /*DataGridCell<String>(columnName: 'View', value: "${e.uEmpid}"),*/
      DataGridCell<String>(columnName: 'SNo', value:(previous_table_List.indexOf(e)+1).toString(),),
      DataGridCell<String>(columnName: 'ItemCode', value: e.itemCode.toString()),
      DataGridCell<String>(columnName: 'PartNo', value: e.description.toString()),
      // DataGridCell<String>(columnName: 'Qty', value: e.quantity.toString()),
      DataGridCell<String>(columnName: 'Qty', value: double.parse(e.quantity.toString()).toStringAsFixed(0).toString()),
      // DataGridCell<String>(columnName: 'Rate', value: e.rate.toString()),
      DataGridCell<String>(columnName: 'Rate', value: double.parse(e.rate.toString()).toStringAsFixed(0).toString()),
      // DataGridCell<String>(columnName: 'Amount', value: e.amount.toString()),
      DataGridCell<String>(columnName: 'Amount', value: double.parse(e.amount.toString()).toStringAsFixed(0).toString()),

      // DataGridCell<String>(columnName: 'InStock', value: double.parse(e.inStock.toString()).toStringAsFixed(0).toString()),

      DataGridCell<String>(columnName: 'FreeStock', value: double.parse(e.freeStock.toString()).toStringAsFixed(0).toString()),

    ]))
        .toList();

    print(_employeeData);
  }

  List<DataGridRow> _employeeData = [];

  @override
  List<DataGridRow> get rows => _employeeData;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(
        cells: row.getCells().map<Widget>((e) {
          return Container(
        //     /*alignment: Alignment.centerLeft,
        // padding: EdgeInsets.all(8.0),
        // child: Text(
        //   e.value.toString(),
        //   textAlign: TextAlign.left,
        // ),*/
            // padding: const EdgeInsets.all(16.0),
            child: e.columnName != 'View'
                ? Center(child: Text(e.value.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(),
            ))
                : InkWell(
                onTap: () {
                  print(e.value.toString());
                },
                child: Icon(
                  Icons.remove_red_eye_outlined,
                  size: 30,
                )),
          );
        }).toList());
  }
}