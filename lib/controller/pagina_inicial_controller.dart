import 'package:mobx/mobx.dart';
import 'package:mottu_teste_pratico/global/request.dart';
import 'package:mottu_teste_pratico/model/pokemon_model.dart';
part 'pagina_inicial_controller.g.dart';

class PaginaInicialController = PaginaInicialControllerBase with _$PaginaInicialController;

abstract class PaginaInicialControllerBase with Store{
  
  @observable
  List<PokemonModel> listPokemon = [];

  Future<void> getPokeList () async {
    Map dados = await Request.getRequest(
      url: "pokemon?offset=0&limit=20",
    );
    print(dados['results']);
  }

}