import 'package:flutter/material.dart';
import 'package:mottu_teste_pratico/global/global_widgets.dart';
import 'package:mottu_teste_pratico/model/pokemon_model.dart';

class PaginaPokeDetalhes extends StatefulWidget {
  final PokemonModel pokemon;
  const PaginaPokeDetalhes({super.key, required this.pokemon});

  @override
  State<PaginaPokeDetalhes> createState() => _PaginaPokeDetalhesState();
}

class _PaginaPokeDetalhesState extends State<PaginaPokeDetalhes> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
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
        
                GlobalWidget.pokeType(tipo: widget.pokemon.pokeType,),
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
          ],
        ),
      ),
    );
  }
}