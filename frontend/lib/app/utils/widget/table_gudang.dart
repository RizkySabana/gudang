import 'package:flutter/material.dart';

import '../style/AppColors.dart';

class TableGudang<T> extends StatelessWidget {
  final List<T> data;
  final List<DataColumn> columns;
  final List<DataCell> Function(T item) buildCells;
  final void Function(T item) onEdit;
  final void Function(T item) onDelete;

  const TableGudang({
    super.key,
    required this.data,
    required this.columns,
    required this.buildCells,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Menyesuaikan jumlah baris dengan tinggi layar.
        const tinggiHeader = 48.0;
        const tinggiBaris = 54.0;
        const tinggiFooter = 150.0;

        final ruangBaris = constraints.maxHeight - tinggiHeader - tinggiFooter;

        final jumlahBaris = (ruangBaris / tinggiBaris).floor().clamp(1, 10);

        final rowsPerPage = data.isEmpty
            ? 1
            : (data.length < 2 ? data.length : 2);

        return SizedBox(
          width: double.infinity,
          child: Theme(
            data: Theme.of(context).copyWith(
              cardTheme: const CardThemeData(
                color: Colors.white,
                elevation: 0,
                margin: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                  side: BorderSide(color: Appcolors.cardBg),
                ),
              ),
              dividerColor: Appcolors.cardBg,
              dataTableTheme: DataTableThemeData(
                headingRowColor: WidgetStateProperty.all(Colors.orange.shade50),
                dataRowColor: WidgetStateProperty.all(Colors.white),
                headingTextStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Appcolors.primaryText,
                ),
                dataTextStyle: const TextStyle(
                  fontSize: 13,
                  color: Appcolors.primaryText,
                ),
                horizontalMargin: 20,
                columnSpacing: 24,
                headingRowHeight: tinggiHeader,
                dataRowMinHeight: tinggiBaris,
                dataRowMaxHeight: tinggiBaris,
              ),
            ),
            child: PaginatedDataTable(
              rowsPerPage: rowsPerPage,
              showEmptyRows: false,
              showFirstLastButtons: true,
              columns: [
                ...columns,
                const DataColumn(label: Text('Aksi')),
              ],
              source: _WarehouseDataSource<T>(
                data: data,
                buildCells: buildCells,
                onEdit: onEdit,
                onDelete: onDelete,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _WarehouseDataSource<T> extends DataTableSource {
  final List<T> data;
  final List<DataCell> Function(T item) buildCells;
  final void Function(T item) onEdit;
  final void Function(T item) onDelete;

  _WarehouseDataSource({
    required this.data,
    required this.buildCells,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  DataRow? getRow(int index) {
    if (index >= data.length) return null;

    final item = data[index];

    return DataRow.byIndex(
      index: index,
      cells: [
        ...buildCells(item),
        DataCell(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: 'Ubah',
                icon: const Icon(
                  Icons.edit_outlined,
                  color: Appcolors.primaryBg,
                ),
                onPressed: () => onEdit(item),
              ),
              IconButton(
                tooltip: 'Hapus',
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () => onDelete(item),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  int get rowCount => data.length;

  @override
  bool get isRowCountApproximate => false;

  @override
  int get selectedRowCount => 0;
}
