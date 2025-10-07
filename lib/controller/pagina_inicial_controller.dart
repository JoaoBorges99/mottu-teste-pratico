import 'package:mobx/mobx.dart';
import 'package:mottu_teste_pratico/global/request.dart';
import 'package:mottu_teste_pratico/model/pokemon_model.dart';
part 'pagina_inicial_controller.g.dart';

class PaginaInicialController = PaginaInicialControllerBase with _$PaginaInicialController;

abstract class PaginaInicialControllerBase with Store{
  
  @observable
  List<PokemonModel> listPokemon = [];

  @observable
  bool gridView = true;

  @action
  void mudarVisualizacao (){
    gridView = !gridView;
  }

  Future<void> getPokeList () async {
    try{
      Map dados = await Request.getRequest(
        url: "pokemon?offset=0&limit=20",
      );
      for(Map<String, dynamic> pokemon in dados['results']){
        Map<String,dynamic> pokeinfo = await Request.getRequest(
          url: "pokemon/${pokemon['name']}",
        );
        pokeinfo.addAll({'name' : pokemon['name']});
        listPokemon.add(PokemonModel.fromJson(pokeinfo));
      }      
    }catch(e){
      listPokemon = [];
    }

  }

}