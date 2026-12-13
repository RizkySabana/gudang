part of 'supplier_bloc.dart';

abstract class SupplierEvent {}

class SupplierLoad extends SupplierEvent {}

class SupplierTambah extends SupplierEvent {
  final Supplier supplier;
  SupplierTambah(this.supplier);
}

class SupplierUbah extends SupplierEvent {
  final Supplier supplier;
  SupplierUbah(this.supplier);
}

class SupplierHapus extends SupplierEvent {
  final int id;
  SupplierHapus(this.id);
}
