import 'package:mobx/mobx.dart';
import 'package:mottu_teste_pratico/global/request.dart';
import 'package:mottu_teste_pratico/model/pokemon_habilidade_model.dart';
import 'package:mottu_teste_pratico/model/pokemon_model.dart';
part 'pagina_detalhes_controller.g.dart';

class PaginaDetalhesController = PaginaDetalhesControllerBase with _$PaginaDetalhesController;

abstract class PaginaDetalhesControllerBase with Store {

  @observable
  List<PokemonHabilidadeModel> listPokeHabilidade = [];

  @observable
  List<PokemonModel> pokeRelacionados = [];

  @observable
  bool loadingPaginaDetalhes = false;

  @action
  Future<void> getPokeHabilidade ({required PokemonModel pokemon}) async {
    try{
      loadingPaginaDetalhes = true;
      listPokeHabilidade = [];
      for (Map<String,dynamic> habilidades in pokemon.pokeHabilidades){
        Map<String,dynamic> habilidadeCompleta = await Request.getRequest(
          url: '',
          novaUrlCompleta: habilidades['ability']['url'],
        );
        listPokeHabilidade.add(PokemonHabilidadeModel.fromJson(habilidadeCompleta));
      }
    }catch(e){
      listPokeHabilidade = [];
    }finally{
      loadingPaginaDetalhes = false;
    }
  }

  void getPokeRelacionados({required List<PokemonModel> pokemonList, required String tipo}){
    pokeRelacionados = [];
    pokeRelacionados.addAll(pokemonList.where((element) => element.pokeType == tipo,));
  }


}