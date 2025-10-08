class PokemonHabilidadeModel {

  late String habilidadeNome;
  late String habilidadeEfeito;
  late String habilidadeEfeitoCurto;

  PokemonHabilidadeModel({
    required this.habilidadeNome,
    required this.habilidadeEfeito,
    required this.habilidadeEfeitoCurto,
  });

  PokemonHabilidadeModel.fromJson(Map<String, dynamic> json) {
    habilidadeNome = json['name'];
    habilidadeEfeito = (json['effect_entries'] as List).firstWhere(
      (entry) => entry['language']['name'] == 'en',
      orElse: () => {'effect': 'No effect information available.'},
    )['effect'];
    habilidadeEfeitoCurto = (json['effect_entries'] as List).firstWhere(
      (entry) => entry['language']['name'] == 'en',
      orElse: () => {'short_effect': 'No short effect information available.'},
    )['short_effect'];
  }
}