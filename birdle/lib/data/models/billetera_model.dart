// lib/data/models/billetera_model.dart
import '../../domain/entities/billetera.dart';

class BilleteraModel extends Billetera {
  BilleteraModel({required super.numeroCuenta, required super.saldo});

  factory BilleteraModel.fromJson(Map<String, dynamic> json) {
    // Ajustado a la estructura de tu backend: data -> cuenta
    final cuenta = json['data']['cuenta'];
    return BilleteraModel(
      numeroCuenta: cuenta['numeroCuenta'],
      saldo: double.parse(cuenta['saldo'].toString()),
    );
  }
}
