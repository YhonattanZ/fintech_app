// lib/data/repositories/billetera_repository_impl.dart
import 'dart:convert';
import 'package:birdle/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import '../../domain/entities/billetera.dart';
import '../../domain/repositories/billetera_repository.dart';
import '../models/billetera_model.dart';

class BilleteraRepositoryImpl implements BilleteraRepository {
  final http.Client client;
  final String token;

  BilleteraRepositoryImpl({required this.client, required this.token});

  @override
  Future<Either<Failure, Billetera>> obtenerMiBilletera() async {
    try {
      final response = await client.get(
        Uri.parse('http://10.0.2.2:3000/wallet/me'), // IP para emulador Android
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return Right(BilleteraModel.fromJson(json.decode(response.body)));
      } else {
        return Left(ServerFailure('Fallo la conexión con el servidor'));
      }
    } catch (e) {
      return Left(ServerFailure('No se pudo conectar: ${e.toString()}'));
    }
  }
}
