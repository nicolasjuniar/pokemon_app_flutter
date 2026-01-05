import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/pokemon_bloc.dart';
import 'data/pokemon_repository.dart';
import 'ui/pokemon_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: RepositoryProvider(
        create: (_) => PokemonRepository(),
        child: BlocProvider(
          create: (context) =>
              PokemonBloc(context.read<PokemonRepository>()),
          child: const PokemonPage(),
        ),
      ),
    );
  }
}
