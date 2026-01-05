import 'package:equatable/equatable.dart';
import '../data/models/pokemon.dart';

abstract class PokemonState extends Equatable {
  @override
  List<Object?> get props => [];
}

class PokemonInitial extends PokemonState {}

class PokemonLoading extends PokemonState {}

class PokemonLoaded extends PokemonState {
  final List<Pokemon> pokemon;
  final bool hasReachedMax;

  PokemonLoaded({
    required this.pokemon,
    required this.hasReachedMax,
  });

  @override
  List<Object?> get props => [pokemon, hasReachedMax];
}

class PokemonError extends PokemonState {
  final String message;

  PokemonError(this.message);

  @override
  List<Object?> get props => [message];
}
