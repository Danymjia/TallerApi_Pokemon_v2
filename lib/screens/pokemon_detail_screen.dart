import 'package:flutter/material.dart';

class PokemonDetailScreen extends StatelessWidget {
  final Map<String, dynamic> pokemonDetails;

  PokemonDetailScreen({required this.pokemonDetails});

  String _translateStat(String statName) {
    switch (statName) {
      case 'hp':
        return 'Puntos de Vida';
      case 'attack':
        return 'Ataque';
      case 'defense':
        return 'Defensa';
      case 'special-attack':
        return 'Ataque Especial';
      case 'special-defense':
        return 'Defensa Especial';
      case 'speed':
        return 'Velocidad';
      default:
        return statName;
    }
  }

  @override
  Widget build(BuildContext context) {
    final stats = pokemonDetails['stats'] as List;
    final types = pokemonDetails['types'] as List;
    final name = pokemonDetails['name'].toString().toUpperCase();
    final imageUrl = pokemonDetails['sprites']['other']['official-artwork']
            ['front_default'] ??
        pokemonDetails['sprites']['front_default'];

    return Scaffold(
      appBar: AppBar(
        title: Text(name),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (imageUrl != null)
              Image.network(
                imageUrl,
                height: 250,
                fit: BoxFit.contain,
              ),
            SizedBox(height: 20),
            Text(
              name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: types.map((t) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 5),
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    t['type']['name'].toString().toUpperCase(),
                    style: TextStyle(color: Colors.white),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 20),
            Text(
              'Estadísticas',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: stats.length,
              itemBuilder: (context, index) {
                final stat = stats[index];
                final statName = stat['stat']['name'];
                final baseStat = stat['base_stat'];
                return ListTile(
                  title: Text(_translateStat(statName)),
                  trailing: Text(baseStat.toString(),
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  leading: Icon(Icons.bar_chart),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
