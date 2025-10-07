import 'package:flutter/material.dart';
import 'package:mottu_teste_pratico/model/pokemon_model.dart';

class GlobalWidget {


  static Widget cardPokeGrid ({required PokemonModel pokemon}) {
    return GestureDetector(
      onTap: () {
        // Ação ao clicar no card
      },
      child: Container(
        constraints: const BoxConstraints(
          maxHeight: 150,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Center(
                child: Text(
                  "✅",
                  style: const TextStyle(fontSize: 64),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  tituloDescricao(
                    texto:'#${pokemon.pokeId} - ${pokemon.pokeName}',
                    cores: pokeTypoColor(tipo: pokemon.pokeType),
                  ),
                  const SizedBox(height: 8),
                  Chip(label: Text('Peso: ${pokemon.pokePeso} \t Altura: ${pokemon.pokeAltura}')),
                  
                  // Container(
                  //   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  //   decoration: BoxDecoration(
                  //     color: Colors.purple.shade100,
                  //     borderRadius: BorderRadius.circular(12),
                  //   ),
                  //   child: Text(
                  //     pokemon.pokeType,
                  //     style: TextStyle(
                  //       fontSize: 11,
                  //       color: Colors.purple.shade800,
                  //       fontWeight: FontWeight.w600,
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget cardPokeList (){
    return Container();
  }


  static List<Color> pokeTypoColor ({required String tipo}){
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
      child: Text(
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


}