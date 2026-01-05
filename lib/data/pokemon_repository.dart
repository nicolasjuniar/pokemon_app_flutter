import 'package:dio/dio.dart';
import 'models/pokemon.dart';

class PokemonRepository {
  final Dio _dio = Dio();
  static const _baseUrl = 'https://pokeapi.co/api/v2/pokemon';

  Future<List<Pokemon>> fetchPokemon({
    required int limit,
    required int offset,
  }) async {
    final response = await _dio.get(
      _baseUrl,
      queryParameters: {
        'limit': limit,
        'offset': offset,
      },
    );

    final List results = response.data['results'];

    return List.generate(results.length, (index) {
      return Pokemon(
        id: offset + index + 1,
        name: results[index]['name'],
      );
    });
  }
}
