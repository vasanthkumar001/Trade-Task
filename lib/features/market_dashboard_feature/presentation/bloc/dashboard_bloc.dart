import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample_task/features/market_dashboard_feature/domain/usecase/dashboard_usecase.dart';

import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final DashboardDataUseCase fetchUseCase;
  final UpdateStockPricesUseCase updateUseCase;

  Timer? _timer;

  DashboardBloc({required this.fetchUseCase, required this.updateUseCase})
    : super(DashboardInitialState()) {
    on<DashboardLoginEvent>(_onDashboardLogin);
    on<DashboardUpdatePricesEvent>(_onUpdatePrices);
  }

  Future<void> _onDashboardLogin(
    DashboardLoginEvent event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardLoadingState());

    try {
      final stocks = fetchUseCase();
      emit(DashboardStockState(stocks: stocks));

      _startLiveUpdates();
    } catch (e) {
      emit(DashboardErrorState(message: e.toString()));
    }
  }

  void _startLiveUpdates() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      add(DashboardUpdatePricesEvent());
    });
  }

  void _onUpdatePrices(
    DashboardUpdatePricesEvent event,
    Emitter<DashboardState> emit,
  ) {
    final currentState = state as DashboardStockState;

    final updatedStocks = updateUseCase(currentState.stocks);

    emit(currentState.copyWith(stocks: updatedStocks));
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
