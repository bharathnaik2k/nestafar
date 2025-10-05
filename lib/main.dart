import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nestafar/bloc/cart/cart_cubit.dart';
import 'package:nestafar/bloc/restaurant/restaurant_bloc.dart';
import 'package:nestafar/bloc/restaurant/restaurant_event.dart';
import 'package:nestafar/repositories/mock_repository.dart';
import 'package:nestafar/router/app_router.dart';

void main() {
  final MockRepository repository = MockRepository();
  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final MockRepository? repository;
  const MyApp({
    super.key,
    this.repository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<RestaurantBloc>(
          create: (_) =>
              RestaurantBloc(repository: repository!)..add(LoadRestaurants()),
        ),
        BlocProvider<CartCubit>(
          create: (_) => CartCubit(),
        ),
      ],
      child: MaterialApp(
        title: 'Nestafar',
        // debugShowCheckedModeBanner: false,
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
  }
}
