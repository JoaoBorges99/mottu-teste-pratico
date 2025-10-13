import 'package:flutter/material.dart';
import 'package:mottu_teste_pratico/controller/pagina_inicial_controller.dart';
import 'package:mottu_teste_pratico/global/global_widgets.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mottu_teste_pratico/view/pagina_poke_detalhes.dart';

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
      body: Observer(
        builder: (_) => Visibility(
          visible: !controller.loadingPaginaInicia,
          replacement: Center(
            child: CircularProgressIndicator(),
          ),
          child: Column(
            children: [
              // Cabeçalho com o campo de busca e mudança de visualização
              
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        initialValue: controller.textoPesquisaPoke,
                        onChanged: (value) {
                          controller.textoPesquisaPoke = value;
                        },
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
                    Observer(
                      builder: (_) => SegmentedButton(
                        segments: [
                          ButtonSegment(icon: Icon(Icons.grid_view), value: true, label: Text('Grid')),
                          ButtonSegment(icon: Icon(Icons.list), value: false, label: Text('Lista')),
                        ], 
                        selected: {controller.gridView,},
                        onSelectionChanged: (Set<bool> newSelection) {
                          controller.mudarVisualizacao();
                        },
                      ),
                    )
                  ],
                ),
              ),
            
              // Listagem de itens buscadois
              Expanded(
                child: Observer(
                  builder: (_) => Visibility(
                    visible: controller.gridView,
                    // LISTA
                    replacement: Observer(
                      builder: (_) => ListView.builder(
                        itemCount: controller.listaPokemonFiltrada.length + 1,
                        itemBuilder: (context, index) {
                          if (index < controller.listaPokemonFiltrada.length){
                            var pokemon = controller.listaPokemonFiltrada[index];
                            return GlobalWidget.cardPokeList(
                              pokemon: pokemon,
                              context: context,
                              onTap: (){
                                Navigator.push(
                                  context, 
                                  MaterialPageRoute(
                                    builder: (context) => PaginaPokeDetalhes(
                                      pokemon: pokemon, 
                                      pokeRelacionados: controller.listPokemon.toList(),
                                    ),
                                  ),
                                );
                              },
                            );                            
                          }

                          if(controller.textoPesquisaPoke.isEmpty){
                            if (controller.addMaisPoke) {
                              return Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Observer(
                                  builder: (_) => ElevatedButton.icon(
                                    onPressed: controller.loadingMorePoke ? null : () async {await controller.getMorePoke();},
                                    icon: const Icon(Icons.download),
                                    label: Text(controller.loadingMorePoke ? 'Carregando...' : 'Carregar mais'),
                                  ),
                                ),
                              );
                            } else {
                              return const Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Center(child: Text('Não há mais itens')),
                              );
                            }                          
                          }else{
                            return const SizedBox.shrink();
                          }
                        },
                      ),
                    ),
          
                    // GRID
                    child: Observer(
                      builder: (_) => SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Column(
                          children: [
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              direction: Axis.horizontal,
                              children: controller.listaPokemonFiltrada.map((pokemon){
                                return GlobalWidget.cardPokeGrid(
                                  pokemon: pokemon, 
                                  onTap: (){
                                    Navigator.push(
                                      context, 
                                      MaterialPageRoute(
                                        builder: (context) => PaginaPokeDetalhes(
                                          pokemon: pokemon, 
                                          pokeRelacionados: controller.listPokemon.toList(),
                                        ),
                                      ),
                                    );
                                  },
                                ); 
                              }).toList(),
                            ),

                            if(controller.textoPesquisaPoke.isEmpty)
                              if (controller.addMaisPoke) 
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Observer(
                                    builder: (_) => ElevatedButton.icon(
                                      onPressed: controller.loadingMorePoke ? null : () async {await controller.getMorePoke();},
                                      icon: const Icon(Icons.download),
                                      label: Text(controller.loadingMorePoke ? 'Carregando...' : 'Carregar mais'),
                                    ),
                                  ),
                                )
                               else 
                                const Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Center(child: Text('Não há mais itens')),
                                )
                                                      
                            else
                              const SizedBox.shrink()
                                            
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}