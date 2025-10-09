import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mottu_teste_pratico/controller/pagina_detalhes_controller.dart';
import 'package:mottu_teste_pratico/global/global_widgets.dart';
import 'package:mottu_teste_pratico/model/pokemon_model.dart';

class PaginaPokeDetalhes extends StatefulWidget {
  final PokemonModel pokemon;
  final List<PokemonModel> pokeRelacionados;
  const PaginaPokeDetalhes({super.key, required this.pokemon, required this.pokeRelacionados});

  @override
  State<PaginaPokeDetalhes> createState() => _PaginaPokeDetalhesState();
}

class _PaginaPokeDetalhesState extends State<PaginaPokeDetalhes> {

  PaginaDetalhesController controllerDetalhes = PaginaDetalhesController();

  @override
  void initState() {
    controllerDetalhes.getPokeHabilidade(pokemon: widget.pokemon);
    controllerDetalhes.getPokeRelacionados(tipo: widget.pokemon.pokeType, pokemonList: widget.pokeRelacionados);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GlobalWidget.pokeTypeColor(tipo: widget.pokemon.pokeType)[0].withValues(alpha: 0.27),
      ),
      body: Center(
        child: Observer(
          builder: (_) => Visibility(
            visible: !controllerDetalhes.loadingPaginaDetalhes,
            replacement: CircularProgressIndicator(),          
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [GlobalWidget.pokeTypeColor(tipo: widget.pokemon.pokeType)[0].withValues(alpha: 0.1), Colors.white],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: GlobalWidget.pokeTypeColor(tipo: widget.pokemon.pokeType)[0].withValues(alpha: 0.1),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                          child: ClipOval(
                            child: GlobalWidget.imagemCard(pokemon: widget.pokemon, tamanho: 150, formatoMoldura: BoxShape.circle),
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                
                        GlobalWidget.tituloDescricao(
                          texto:'#${widget.pokemon.pokeId} - ${widget.pokemon.pokeName}',
                          tamanhoFonte: 25,
                          cores: GlobalWidget.pokeTypeColor(tipo: widget.pokemon.pokeType),
                        ),
                        
                        const SizedBox(height: 8),              
                
                        GlobalWidget.pokeType(
                          pokemonSelecionado: widget.pokemon,
                          pokeRelacionados: controllerDetalhes.pokeRelacionados,
                          context: context,
                        ),
                      ],
                    ),
                
                    const SizedBox(height: 15),
                
                    Text('Detalhes do Pokémon', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                    const SizedBox(height: 10),
                
                    GlobalWidget.detalhesGeral(
                      titulo: 'Altura', 
                      valor: "${widget.pokemon.pokeAltura.toString()}ft / ${widget.pokemon.pokeAlturaCM.toStringAsFixed(2)}cm",
                    ), 
                    GlobalWidget.detalhesGeral(
                      titulo: 'Peso', 
                      valor: '${widget.pokemon.pokePeso.toString()}lbs / ${widget.pokemon.pokePesokilos.toStringAsFixed(2)}kg',
                    ), 
                
                    Text('Habilidades', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                    const SizedBox(height: 10),
                          
                    if(controllerDetalhes.listPokeHabilidade.isNotEmpty)
                      for (int i = 0; i <= controllerDetalhes.listPokeHabilidade.length - 1; i++)
                        GlobalWidget.cardHabilidade(habilidade: controllerDetalhes.listPokeHabilidade[i], pokemonTipo: widget.pokemon.pokeType),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}