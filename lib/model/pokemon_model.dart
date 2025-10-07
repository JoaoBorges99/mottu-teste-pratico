import 'package:mobx/mobx.dart';
part 'pokemon_model.g.dart';

class PokemonModel = PokemonModelBase with _$PokemonModel;

abstract class PokemonModelBase with Store{

  late int pokeId;
  late String pokeName;
  late String pokeUrlImagem;
  late int pokePeso;
  late int pokeAltura;
  
  @observable
  bool favorito = false;

  PokemonModelBase({
    required this.pokeId,
    required this.pokeName,
    required this.pokeUrlImagem,
    required this.pokePeso,
    required this.pokeAltura,
    this.favorito = false,
  });

  @action
  void addRemoveFavorito (){
    favorito = !favorito;
  }

}