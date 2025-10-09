import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mottu_teste_pratico/model/pokemon_habilidade_model.dart';
import 'package:mottu_teste_pratico/model/pokemon_model.dart';
import 'package:mottu_teste_pratico/view/pagina_poke_detalhes.dart';

class GlobalWidget {

  static Widget cardPokeGrid ({required PokemonModel pokemon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 150,
        height: 150,
        child: GridTile(
          header: Container(
            padding: EdgeInsets.all(8),
            alignment: Alignment.topRight,
            child: Observer(
              builder: (_) => IconButton(
                onPressed: () => pokemon.addRemoveFavorito(),
                icon: Icon(pokemon.favorito ? Icons.favorite : Icons.favorite_border),
                color: Colors.red,
              ),
            ),
          ),
          footer: Container(
            padding: EdgeInsets.all(5),
            color: Colors.black,
            child: tituloDescricao(
              texto:'#${pokemon.pokeId} - ${pokemon.pokeName}',
              cores: pokeTypeColor(tipo: pokemon.pokeType),
            ),
          ),
          child: imagemCard(pokemon: pokemon, formatoMoldura: BoxShape.rectangle),
        ),
      ),
    );
  }

  static Widget cardPokeList ({required PokemonModel pokemon, required VoidCallback onTap, required BuildContext context}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),      
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              ClipOval(
                child: imagemCard(pokemon: pokemon, tamanho: 75, formatoMoldura: BoxShape.circle),
              ),
              
              const SizedBox(width: 16),
      
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  tituloDescricao(
                    texto:'#${pokemon.pokeId} - ${pokemon.pokeName}',
                    cores: pokeTypeColor(tipo: pokemon.pokeType),
                    tamanhoFonte: 18
                  ),
                  GlobalWidget.pokeType(pokemonSelecionado: pokemon, context: context,),                  
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static List<Color> pokeTypeColor ({required String tipo}){
    switch(tipo.toLowerCase()){
      case 'grass' : return [Color.fromARGB(255, 14, 226, 7), Color.fromARGB(255, 50, 179, 25)];
      case 'fire' : return [Color.fromARGB(255, 235, 22, 22), Color.fromARGB(255, 247, 74, 43)];
      case 'water' : return [Color.fromARGB(255, 113, 139, 255), Color.fromARGB(255, 134, 152, 255)];
      case 'bug' : return [Color(0xFF76A866), Color(0xFF8BD674)];
      case 'poison' : return [Color(0xFFAD61AE), Color(0xFFB97FC9)];
      case 'electric' : return [Color(0xFFEED535), Color(0xFFF7D02C)];
      case 'ground' : return [Color(0xFFF78551), Color(0xFFF7DE3F)];
      case 'fairy' : return [Color(0xFFED6EC7), Color(0xFFF4B1F4)];
      case 'fighting' : return [Color(0xFFD04164), Color(0xFFE83030)];
      case 'psychic' : return [Color(0xFFFF6568), Color(0xFFFF6F91)];
      case 'rock' : return [Color(0xFFC9BB8A), Color(0xFFD4C294)];
      case 'ghost' : return [Color(0xFF8571BE), Color(0xFF7B62A3)];
      default: return [Colors.grey.shade400, Colors.grey.shade200];
    }
  }

  static IconData pokeTypeIcon ({required String tipo}){
    switch(tipo.toLowerCase()){
      case 'grass' : return Icons.grass;
      case 'fire' : return Icons.local_fire_department;
      case 'water' : return Icons.water_drop_rounded;
      case 'bug' : return Icons.bug_report;
      case 'poison' : return Icons.coronavirus;
      case 'psychic' : return Icons.psychology;
      case 'electric' : return Icons.electric_bolt;
      case 'fairy' : return Icons.auto_awesome;
      case 'fighting' : return Icons.sports_mma;
      case 'rock' : return Icons.terrain;
      default : return Icons.circle_outlined;
    }
  }


  static Widget pokeType ({required PokemonModel pokemonSelecionado, required BuildContext context, List<PokemonModel>? pokeRelacionados}){
    String tipo = pokemonSelecionado.pokeType;
    return InkWell(
      onTap: pokeRelacionados != null ?
      () async {
        List<PokemonModel> list = pokeRelacionados.where((element) => element.pokeId != pokemonSelecionado.pokeId).toList();
        await showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('Relacionados'),
              content: SizedBox(
                width: 500,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    return cardPokeList(
                      pokemon: list[index], 
                      context: context,
                      onTap: (){
                        Navigator.push(
                          context, 
                          MaterialPageRoute(
                            builder: (context) => PaginaPokeDetalhes(
                              pokemon: list[index], 
                              pokeRelacionados: list,
                            ),
                          ),
                        );
                      }, 
                    );
                  },
                ),
              ),
            );
          }, 
        );
      }
      : null,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: pokeTypeColor(tipo: tipo).first.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: pokeTypeColor(tipo: tipo).first, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(pokeTypeIcon(tipo: tipo), color: pokeTypeColor(tipo: tipo).first, size: 16),
            SizedBox(width: 4),
            Text(
              tipo[0].toUpperCase() + tipo.substring(1).toLowerCase(),
              style: TextStyle(
                color: pokeTypeColor(tipo: tipo).first,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );

  }

  static Widget tituloDescricao ({required String texto, double tamanhoFonte = 15, List<Color>? cores }){
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: cores ?? [Color(0xFF667eea), Color(0xFF764ba2)],
      ).createShader(bounds),
      child: SelectableText(
        texto,
        style: TextStyle(
          fontSize: tamanhoFonte,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  static Widget botaoFiltroListagem({
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        elevation: 5,
      ),
      child: Icon(
        icon,
        color: isSelected ? Colors.purple : Colors.grey,
        size: 24,
      ),
    );
  }

  static Widget imagemCard ({required PokemonModel pokemon, double tamanho = 80, required BoxShape formatoMoldura}){
    return Container(
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(
        shape: formatoMoldura,
        border: Border.all(color: pokeTypeColor(tipo: pokemon.pokeType).first, width: 3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Image.network(
        pokemon.pokeUrlImagem,
        fit: BoxFit.scaleDown,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: tamanho,
            height: tamanho,
            alignment: Alignment.center,
            child: Icon(
              Icons.image_not_supported,
              size: 20,
              color: (Colors.grey.shade700),
            ),
          );
        },
      ),
    );    
  }


  static Widget detalhesGeral ({required String titulo, required String valor}){
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            titulo,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            valor,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }


  static Widget cardHabilidade ({required PokemonHabilidadeModel habilidade, required String pokemonTipo}) {
    return Container(
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: pokeTypeColor(tipo: pokemonTipo)[0]),
        borderRadius: BorderRadius.circular(16),
      ),
      constraints: BoxConstraints(
        minWidth: double.infinity,
        maxWidth: double.infinity,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            tituloDescricao(
              texto: habilidade.habilidadeNome.toUpperCase(),
              cores: pokeTypeColor(tipo: pokemonTipo),
            ),
            const SizedBox(height: 4),
            
            // Efeito
            Text(
              'EFEITO',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              habilidade.habilidadeEfeito,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

}