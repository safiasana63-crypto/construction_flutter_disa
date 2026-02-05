import 'package:app_mvvm_construction/repository/api_construction_repository.dart';
import 'package:app_mvvm_construction/app_state.dart';
import 'package:app_mvvm_construction/view_models/construction_view_models.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  late ConstructionViewModel _cvm;

  @override
  void initState() {
    super.initState();

    _cvm = ConstructionViewModel(ApiConstructionRepository());

    _recupereConstructions();
  }

  Future<void> _recupereConstructions() async {
    setState(() {}); // permet de rafraichir la page dans un StatefulWidget
    await _cvm.chargementConstructions();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Projets de Construction"),
        actions: [
          IconButton(
            onPressed: () {
              print("Passe en mode clair");
              AppState().themeChoisi = ThemeMode.light;
              AppState().update(() {});
            },
            icon: Icon(Icons.light_mode),
          ),
          IconButton(
            onPressed: () {
              print("Passer en mode sombre");
              AppState().themeChoisi = ThemeMode.dark;
              AppState().update(() {});
            },
            icon: Icon(Icons.dark_mode),
          ),
        ],
      ),
      body: Center(child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_cvm.isLoading) // 1. Chargement en cours, on affiche le chargeur
    {
      return CircularProgressIndicator();
    }

    if (_cvm.erreur != null) // 2. Si erreur
    {
      return Text(
        "Une erreur est survenue : ${_cvm.erreur!}",
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      );
    }

    // 3. Si liste vide
    if (_cvm.constructions.isEmpty) {
      return Text("Aucun projet de construction trouvé");
    }

    // 4. Affichage de la liste des projets
    return ListView.separated(
      itemBuilder: (context, index) {
        // Récupération du projet en cours
        final construction = _cvm.constructions[index];
        return Card(
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundColor: construction.statut == "Terminé"
                  ? Colors.green
                  : Colors.orange,
              child: Icon(
                construction.statut == "Terminé"
                    ? Icons.check_circle
                    : Icons.construction,
                color: Colors.white,
              ),
            ),
            title: Text(
              construction.nom,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 4),
                Text("Chef: ${construction.chefProjet}"),
                Text("Budget: ${construction.budget.toStringAsFixed(0)} FCFA"),
                Text("Lieu: ${construction.localisation}"),
                Text(
                  "Statut: ${construction.statut}",
                  style: TextStyle(
                    color: construction.statut == "Terminé"
                        ? Colors.green
                        : Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Début",
                  style: TextStyle(fontSize: 10),
                ),
                Text(
                  construction.dateDebut,
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => Divider(height: 3),
      itemCount: _cvm.constructions.length,
    );
  }
}