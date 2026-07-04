// lib/domain/repositories/billetera_repository.dart
import 'package:birdle/core/error/failure.dart';
import 'package:dartz/dartz.dart';

import '../entities/billetera.dart';

abstract class BilleteraRepository {
  Future<Either<Failure, Billetera>> obtenerMiBilletera();
}
