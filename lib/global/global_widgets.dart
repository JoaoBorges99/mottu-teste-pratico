import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mottu_teste_pratico/model/pokemon_model.dart';

class GlobalWidget {

  static Widget cardPokeGrid ({required PokemonModel pokemon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: GridTile(
          header: Container(
            padding: EdgeInsets.all(8),
            alignment: Alignment.topRight,
            child: Observer(
              builder: (_) => IconButton(
                onPressed: () => pokemon.addRemoveFavorito(),
                icon: Icon(pokemon.favorito ? Icons.thumb_up_alt_rounded : Icons.thumb_up_alt_outlined),
                color: Colors.blue,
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

  static Widget cardPokeList ({required PokemonModel pokemon, required VoidCallback onTap}) {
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
      
              tituloDescricao(
                texto:'#${pokemon.pokeId} - ${pokemon.pokeName}',
                cores: pokeTypeColor(tipo: pokemon.pokeType),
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
      case 'normal' : return [Color(0xFFBF9762), Color(0xFFD1C17D)];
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


}