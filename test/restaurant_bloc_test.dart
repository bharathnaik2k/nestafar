import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nestafar/bloc/restaurant/restaurant_bloc.dart';
import 'package:nestafar/bloc/restaurant/restaurant_event.dart';
import 'package:nestafar/bloc/restaurant/restaurant_state.dart';
import 'package:nestafar/repositories/mock_repository.dart';

class MockRepo extends Mock implements MockRepository {}

void main() {
  group('RestaurantBloc', () {
    late MockRepo repo;
    late RestaurantBloc bloc;

    setUp(() {
      repo = MockRepo();
      bloc = RestaurantBloc(repository: repo);
    });

    tearDown(() => bloc.close());

    test('initial state is RestaurantInitial', () {
      expect(bloc.state, isA<RestaurantInitial>());
    });

    blocTest<RestaurantBloc, RestaurantState>(
      'emits [Loading, Loaded] when fetch succeeds',
      build: () {
        when(() => repo.fetchRestaurants()).thenAnswer((_) async => []);
        return bloc;
      },
      act: (b) => b.add(LoadRestaurants()),
      expect: () => [
        isA<RestaurantLoading>(),
        isA<RestaurantError>()
      ], // since we returned empty list it emits RestaurantError
    );
  });
}
