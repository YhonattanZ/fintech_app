// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'data/repositories/billetera_repository_impl.dart';
import 'presentation/bloc/wallet_bloc.dart';
import 'presentation/bloc/wallet_event.dart';
import 'presentation/pages/wallet_page.dart';

void main() {
  // Nota: Aquí inyectarías el token real que obtuviste en tu Login
  final repository = BilleteraRepositoryImpl(
    client: http.Client(),
    token: "TU_TOKEN_AQUI",
  );

  runApp(
    MaterialApp(
      home: BlocProvider(
        create: (context) => WalletBloc(repository)..add(GetWalletEvent()),
        child: WalletPage(),
      ),
    ),
  );
}
