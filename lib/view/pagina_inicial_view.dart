import 'package:flutter/material.dart';
import 'package:mottu_teste_pratico/controller/pagina_inicial_controller.dart';
import 'package:mottu_teste_pratico/global/global_widgets.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

class PaginaInicialView extends StatefulWidget {
  const PaginaInicialView({super.key});

  @override
  State<PaginaInicialView> createState() => _PaginaInicialViewState();
}

class _PaginaInicialViewState extends State<PaginaInicialView> {
  
  PaginaInicialController controller = PaginaInicialController();

  @override
  void initState() {
    controller.getPokeList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GlobalWidget.tituloDescricao(
          texto: "Poké List",
          tamanhoFonte: 25,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Cabeçalho com o campo de busca e mudança de visualização
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Buscar Pokémon...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.red, width: 0.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.blue, width: 2),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                GlobalWidget.botaoFiltroListagem(
                  icon: Icons.grid_view, 
                  isSelected: true, 
                  onTap: (){},
                ),
                SizedBox(width: 10,),
                GlobalWidget.botaoFiltroListagem(
                  icon: Icons.list, 
                  isSelected: false, 
                  onTap: (){},
                ),
              ],
            ),
          ),
        
          // Listagem de itens buscadois
          Expanded(
            child: Observer(
              builder: (_) => GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2 / 0.9,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,                  
                ),
                scrollDirection: Axis.vertical,
                itemCount: controller.listPokemon.length,
                itemBuilder: (context, index) {
                  var pokemon = controller.listPokemon[index];
                  return GlobalWidget.cardPokeGrid(pokemon: pokemon);
                },
              ),
            ),
          )
        ],
      )
    );
  }
}