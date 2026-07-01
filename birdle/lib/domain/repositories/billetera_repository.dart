// lib/domain/repositories/billetera_repository.dart
import '../entities/billetera.dart';

abstract class BilleteraRepository {
  Future<Billetera> obtenerMiBilletera();
}
