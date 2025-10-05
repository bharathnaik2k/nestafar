import 'package:bloc/bloc.dart';

import '../../core/errors.dart';
import '../../repositories/mock_repository.dart';
import 'restaurant_event.dart';
import 'restaurant_state.dart';

class RestaurantBloc extends Bloc<RestaurantEvent, RestaurantState> {
  final MockRepository repository;
  RestaurantBloc({required this.repository}) : super(RestaurantInitial()) {
    on<LoadRestaurants>(_onLoad);
  }

  Future<void> _onLoad(
      LoadRestaurants event, Emitter<RestaurantState> emit) async {
    emit(RestaurantLoading());
    try {
      final restaurants = await repository.fetchRestaurants();
      if (restaurants.isEmpty) {
        emit(RestaurantError('No restaurants available at the moment.'));
      } else {
        emit(RestaurantLoaded(restaurants));
      }
    } on RepositoryException catch (e) {
      emit(RestaurantError(e.message));
    } catch (e) {
      emit(RestaurantError('Unexpected error: ${e.toString()}'));
    }
  }
}
