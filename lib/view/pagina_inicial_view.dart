import 'package:flutter/material.dart';
import 'package:mottu_teste_pratico/controller/pagina_inicial_controller.dart';

class PaginaInicialView extends StatefulWidget {
  const PaginaInicialView({super.key});

  @override
  State<PaginaInicialView> createState() => _PaginaInicialViewState();
}

class _PaginaInicialViewState extends State<PaginaInicialView> {
  
  PaginaInicialController controller = PaginaInicialController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () async {
            controller.getPokeList();
          }, 
          child: Text("Testar requisição")
        ),
      ),
    );
  }
}