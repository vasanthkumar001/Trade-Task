import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/market_dashboard_feature/data/repository/dashboard_repository_imp.dart';
import 'features/market_dashboard_feature/domain/usecase/dashboard_usecase.dart';
import 'features/market_dashboard_feature/presentation/bloc/dashboard_bloc.dart';
import 'features/market_dashboard_feature/presentation/bloc/dashboard_event.dart';
import 'features/market_dashboard_feature/presentation/view/my_home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) {
            final repository = DashboardRepositoryImp();
            // final marketPlaceRepository = MarketRepositoryImpl();

            return DashboardBloc(
              fetchUseCase: DashboardDataUseCase(repository),
              updateUseCase: UpdateStockPricesUseCase(),
              // buyStockUseCase: BuyStockUseCase(marketPlaceRepository),
            )..add(DashboardLoginEvent());
          },
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Task',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const MyHomePage(title: 'Flutter Task'),
      ),
    );
  }
}
