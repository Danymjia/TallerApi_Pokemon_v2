import 'package:flutter/material.dart';
import '../services/pokemon_service.dart';
import 'pokemon_detail_screen.dart';

class PokemonScreen extends StatefulWidget {
  @override
  _PokemonScreenState createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  final PokemonService _pokemonService = PokemonService();
  List<dynamic> _allPokemon = [];
  List<dynamic> _filteredPokemon = [];
  bool _isLoading = true;
  TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchPokemon();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredPokemon = _allPokemon.where((pokemon) {
        final name = pokemon['name'].toString().toLowerCase();
        return name.contains(query);
      }).toList();
    });
  }

  Future<void> _fetchPokemon() async {
    try {
      // Fetching 1000 to have a good search base without pagination complexity for now
      final pokemon = await _pokemonService.getPokemonList(limit: 1000);
      setState(() {
        _allPokemon = pokemon;
        _filteredPokemon = pokemon;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error loading Pokemon')));
    }
  }

  void _openPokemonDetail(dynamic pokemon) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => Center(child: CircularProgressIndicator()),
      );

      final details = await _pokemonService.getPokemonDetails(pokemon['url']);

      Navigator.pop(context); // Close loading dialog

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PokemonDetailScreen(pokemonDetails: details),
        ),
      );
    } catch (e) {
      Navigator.pop(context); // Close loading dialog
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error loading details')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              labelText: 'Buscar Pokémon',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: _isLoading
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                  itemCount: _filteredPokemon.length,
                  itemBuilder: (context, index) {
                    final pokemon = _filteredPokemon[index];
                    return ListTile(
                      title: Text(pokemon['name'].toString().toUpperCase()),
                      onTap: () => _openPokemonDetail(pokemon),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
