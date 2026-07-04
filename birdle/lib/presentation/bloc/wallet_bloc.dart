// lib/presentation/bloc/wallet_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/billetera_repository.dart';
import 'wallet_event.dart';
import 'wallet_state.dart';

class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final BilleteraRepository repository;

  WalletBloc(this.repository) : super(WalletInitial()) {
    on<GetWalletEvent>((event, emit) async {
      emit(WalletLoading());

      final result = await repository.obtenerMiBilletera();
      result.fold(
        (failure) => emit(WalletError(failure.message)),
        (billetera) => emit(WalletLoaded(billetera)),
      );
    });
  }
}
