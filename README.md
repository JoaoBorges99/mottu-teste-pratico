# mottu-teste-pratico

Aplicação Flutter desenvolvida como teste prático para avaliação de candidatos à vaga de desenvolvedor Flutter. O projeto consiste em uma Pokédex que consome a [PokeAPI](https://pokeapi.co/) para listar, buscar e exibir detalhes de Pokémon, incluindo habilidades, tipos e imagens oficiais.

---

## Sumário

- [Arquitetura](#arquitetura)
- [Principais Funcionalidades](#principais-funcionalidades)
- [Widgets Globais](#widgets-globais)
- [Controllers](#controllers)
- [Models](#models)
- [Como Executar](#como-executar)
- [Plug-ins e Dependências](#plug-ins-e-dependências)
- [Estrutura de Pastas](#estrutura-de-pastas)

---

## Arquitetura

A aplicação segue o padrão **MVVM (Model-View-ViewModel)** utilizando o pacote [MobX](https://pub.dev/packages/mobx) para gerenciamento de estado reativo. A separação de responsabilidades é feita da seguinte forma:

- **Model:** Representa os dados (ex: Pokémon, habilidades).
- **Controller (ViewModel):** Gerencia o estado e lógica de negócio, faz requisições e expõe dados para a View.
- **View:** Interface do usuário, observa mudanças nos controllers e exibe os dados.

---

## Principais Funcionalidades

- **Listagem de Pokémon:** Exibe uma lista paginada de Pokémon, com opção de visualização em grid ou lista.
- **Busca:** Campo de busca para filtrar Pokémon por nome, ID ou tipo.
- **Favoritar:** Permite marcar/desmarcar Pokémon como favorito.
- **Detalhes do Pokémon:** Mostra informações detalhadas, incluindo habilidades e efeitos.
- **Carregar Mais:** Paginação para buscar mais Pokémon dinamicamente.

---

## Widgets Globais

Os widgets reutilizáveis estão em [`global/global_widgets.dart`](lib/global/global_widgets.dart):

- **GlobalWidget.cardPokeGrid:** Cartão para exibir Pokémon no grid.
- **GlobalWidget.cardPokeList:** Cartão para exibir Pokémon na lista.
- **GlobalWidget.pokeType:** Widget estilizado para exibir o tipo do Pokémon.
- **GlobalWidget.tituloDescricao:** Título com gradiente customizável.
- **GlobalWidget.cardHabilidade:** Cartão para exibir habilidades do Pokémon.
- **GlobalWidget.imagemCard:** Widget para exibir a imagem do Pokémon.
- **GlobalWidget.detalhesGeral:** Exibe pares de título/valor (ex: altura, peso).

---

## Controllers

Os controllers utilizam MobX para reatividade e estão em [`controller/`](lib/controller/):

### [`PaginaInicialController`](lib/controller/pagina_inicial_controller.dart)

- **getPokeList:** Busca a lista inicial de Pokémon.
- **getMorePoke:** Busca mais Pokémon para paginação.
- **mudarVisualizacao:** Alterna entre grid e lista.
- **listaPokemonFiltrada:** Computed para filtrar Pokémon conforme busca.

### [`PaginaDetalhesController`](lib/controller/pagina_detalhes_controller.dart)

- **getPokeHabilidade:** Busca detalhes das habilidades do Pokémon selecionado.

---

## Models

- [`PokemonModel`](lib/model/pokemon_model.dart): Representa um Pokémon, com atributos como nome, tipo, imagem, peso, altura e habilidades.
- [`PokemonHabilidadeModel`](lib/model/pokemon_habilidade_model.dart): Representa uma habilidade do Pokémon, incluindo nome, efeito e efeito curto.

---

## Como Executar

1. **Instale as dependências:**
   ```sh
   flutter pub get

2. **Execute o projeto:**
     ```sh
          flutter run

3. **Build produção:**
     ```sh
          flutter build apk
          # ou para web
          flutter build web