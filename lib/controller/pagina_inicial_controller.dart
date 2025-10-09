import 'package:mobx/mobx.dart';
import 'package:mottu_teste_pratico/global/request.dart';
import 'package:mottu_teste_pratico/model/pokemon_model.dart';
part 'pagina_inicial_controller.g.dart';

class PaginaInicialController = PaginaInicialControllerBase with _$PaginaInicialController;

abstract class PaginaInicialControllerBase with Store{
  
  @observable
  ObservableSet<PokemonModel> listPokemon = ObservableSet<PokemonModel>.of({});

  @observable
  bool gridView = true;

  @observable
  bool loadingPaginaInicia = false;

  @observable
  bool loadingMorePoke = false;

  @observable
  bool addMaisPoke = true;

  int gapBusca = 0;

  @observable
  String textoPesquisaPoke = "";

  @action
  void mudarVisualizacao (){
    gridView = !gridView;
  }

  @action
  Future<void> getPokeList () async {
    try{
      loadingPaginaInicia = true;
      listPokemon = ObservableSet<PokemonModel>.of({});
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
      listPokemon = ObservableSet<PokemonModel>.of({});
    }finally{
      loadingPaginaInicia = false;
    }

  }

  @computed
  List<PokemonModel> get listaPokemonFiltrada {
    return listPokemon.where((pokemon) {
      final pesquisaFeita = pokemon.pokeName.toLowerCase().contains(textoPesquisaPoke.toLowerCase()) 
      || pokemon.pokeId.toString().toLowerCase().contains(textoPesquisaPoke.toLowerCase())
      || pokemon.pokeType.toString().toLowerCase().contains(textoPesquisaPoke.toLowerCase());

      return pesquisaFeita;
    }).toList();
  }

  @action
  Future<void> getMorePoke () async {
    try{
      loadingMorePoke = true;
      gapBusca += 20;
      Map dados = await Request.getRequest(
        url: "pokemon?offset=$gapBusca&limit=20",
      );

      if(dados['results'] == null || dados['results'].isEmpty){
        addMaisPoke = false;
        return;
      }

      for(Map<String, dynamic> pokemon in dados['results']){
        Map<String,dynamic> pokeinfo = await Request.getRequest(
          url: "pokemon/${pokemon['name']}",
        );
        for (PokemonModel item in listPokemon){
          if(item.pokeId == pokeinfo['id']){
            return;
          }
        }
        
        pokeinfo.addAll({'name' : pokemon['name']});
        listPokemon.add(PokemonModel.fromJson(pokeinfo));
      }       
    }catch(e){
      return;
    }finally{
      loadingMorePoke = false;
    }
  }

}