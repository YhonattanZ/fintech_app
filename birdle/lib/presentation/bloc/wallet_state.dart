// lib/presentation/bloc/wallet_state.dart
import 'package:birdle/domain/entities/billetera.dart';

abstract class WalletState {}

class WalletInitial extends WalletState {}

class WalletLoading extends WalletState {}

class WalletLoaded extends WalletState {
  final Billetera billetera;
  WalletLoaded(this.billetera);
}

class WalletError extends WalletState {
  final String message;
  WalletError(this.message);
}
