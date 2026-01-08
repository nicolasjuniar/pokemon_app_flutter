import 'package:flutter_bloc/flutter_bloc.dart';
import 'pokemon_event.dart';
import 'pokemon_state.dart';
import '../../data/pokemon_repository.dart';
import '../../data/models/pokemon.dart';

class PokemonBloc extends Bloc<PokemonEvent, PokemonState> {
  final PokemonRepository repository;

  static const int _limit = 20;
  int _offset = 0;
  bool _hasReachedMax = false;
  final List<Pokemon> _pokemon = [];

  PokemonBloc(this.repository) : super(PokemonInitial()) {
    on<FetchPokemon>(_onFetchPokemon);
  }

  Future<void> _onFetchPokemon(
    FetchPokemon event,
    Emitter<PokemonState> emit,
  ) async {
    if (_hasReachedMax) return;

    try {
      if (state is PokemonInitial) {
        emit(PokemonLoading());
      }

      final result = await repository.fetchPokemon(
        limit: _limit,
        offset: _offset,
      );

      _offset += _limit;
      _hasReachedMax = result.isEmpty;
      _pokemon.addAll(result);

      emit(
        PokemonLoaded(
          pokemon: List.from(_pokemon),
          hasReachedMax: _hasReachedMax,
        ),
      );
    } catch (e) {
      emit(PokemonError(e.toString()));
    }
  }
}
