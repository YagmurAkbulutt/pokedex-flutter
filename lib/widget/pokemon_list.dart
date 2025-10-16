import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pokedex_flutter/model/pokemen_model.dart';
import 'package:pokedex_flutter/services/pokedex_api.dart';
import 'package:pokedex_flutter/widget/pokelist_item.dart';

class PokemonList extends StatefulWidget {
  const PokemonList({super.key});

  @override
  State<PokemonList> createState() => _PokemonListState();
}

class _PokemonListState extends State<PokemonList> {
  late Future<List<PokemonModel>> _pokemonListFuture;

  @override
  void initState() {
    super.initState();
    _pokemonListFuture = PokeApi.getPokemonData();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<PokemonModel>>(
      future: _pokemonListFuture,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<PokemonModel> _listem = snapshot.data!;
          bool isPortrait = ScreenUtil().orientation == Orientation.portrait;

          return GridView.builder(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
            itemCount: _listem.length,
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: ScreenUtil().orientation == Orientation.portrait
                  ? 200.w
                  : 160.w,
              childAspectRatio: 1,
              crossAxisSpacing: 10.w,
              mainAxisSpacing: 10.h,
            ),

            itemBuilder: (context, index) =>
                PokelistItem(pokemon: _listem[index]),
          );
        } else if (snapshot.hasError) {
          return const Center(child: Text("Bir hata oluştu."));
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
