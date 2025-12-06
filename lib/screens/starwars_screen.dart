import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seal_project/utils/app_colors.dart';
import 'package:seal_project/utils/app_theme.dart';
import '../providers/starwars_provider.dart';

class StarWarsScreen extends StatefulWidget {
  const StarWarsScreen({super.key});

  @override
  State<StarWarsScreen> createState() => _StarWarsScreenState();
}

class _StarWarsScreenState extends State<StarWarsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<StarWarsProvider>(
        context,
        listen: false,
      ).fetchCharacters(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StarWarsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Karakter Star Wars', style: AppTextStyles.heading),
      ),
      body: provider.isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            )
          : ListView.builder(
              itemCount: provider.characters.length,
              itemBuilder: (context, index) {
                final character = provider.characters[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Card(
                    child: ListTile(
                      leading: const Icon(Icons.person),
                      title: Text(
                        'Nama: ${character.name}',
                        style: AppTextStyles.bodyLarge,
                      ),
                      subtitle: Text(
                        'Tinggi: ${character.height} cm',
                        style: AppTextStyles.bodyMedium,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
