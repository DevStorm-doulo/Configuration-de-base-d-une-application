import 'package:app5_mvvm/view_models/user_view_models.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PageAcceuil extends StatefulWidget {
  const PageAcceuil({super.key});

  @override
  State<PageAcceuil> createState() => _PageAcceuilState();
}

class _PageAcceuilState extends State<PageAcceuil> {
  @override
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserViewModel>().chargerUtilisateurs();
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, value) {
          return [
            SliverAppBar(
              pinned: true,
              floating: true,
              expandedHeight: 200,
              flexibleSpace: const FlexibleSpaceBar(
                title: Text("Solde : 2000 F"),
              ),
            ),
          ];
        },
        body: ListView(children: [Text("contenu de la page")]),
      ),
    );
  }
}
