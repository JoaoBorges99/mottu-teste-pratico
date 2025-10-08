import 'package:mobx/mobx.dart';
part 'pokemon_model.g.dart';

class PokemonModel = PokemonModelBase with _$PokemonModel;

abstract class PokemonModelBase with Store{

  late int pokeId;
  late String pokeName;
  late String pokeType;
  late String pokeUrlImagem;
  late int pokePeso;
  late int pokeAltura;
  late List<Map<String,dynamic>> pokeHabilidades = [];
  
  @observable
  bool favorito = false;

  PokemonModelBase({
    required this.pokeId,
    required this.pokeName,
    required this.pokeType,
    required this.pokeUrlImagem,
    required this.pokePeso,
    required this.pokeAltura,
    required this.pokeHabilidades,
    this.favorito = false,
  });

  @action
  void addRemoveFavorito (){
    favorito = !favorito;
  }

  double get pokePesokilos {
    return pokePeso * 0.453592;
  }

  double get pokeAlturaCM {
    return pokeAltura * 30.48;
  }

  PokemonModelBase.fromJson(Map<String, dynamic> json) {
    pokeId = json['id'] ?? 0;
    pokeName = json['name'];
    pokeType = json['types'][0]['type']['name'] ?? 'não informado';
    pokeUrlImagem = json['sprites']['other']['official-artwork']['front_default'] ?? '';
    pokePeso = json['weight'] ?? 0;
    pokeAltura = json['height'] ?? 0;
    pokeHabilidades = json['abilities'] != null
        ? List<Map<String, dynamic>>.from(json['abilities'])
        : [];
  }

}