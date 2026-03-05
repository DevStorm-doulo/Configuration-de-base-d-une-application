import 'package:app5_mvvm/config/routeur.dart';
import 'package:app5_mvvm/core/app_state/app_state.dart';
import 'package:app5_mvvm/core/constant/app_constants.dart';
import 'package:app5_mvvm/core/theme/theme_perso.dart';
import 'package:app5_mvvm/repositories/api_user_repository.dart';
import 'package:app5_mvvm/view_models/user_view_models.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  //regles d'or a savoir
  WidgetsFlutterBinding.ensureInitialized();
  AppState appState = AppState();
  await appState.initialiser();

  ApiUserRepository repository = ApiUserRepository();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AppState>.value(value: appState),
        ChangeNotifierProvider<UserViewModel>(
          create: (context) => UserViewModel(repository),
        ),
      ],
      builder: (context, child) {
        return const MonAppli();
      },
    ),
  );
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    return MaterialApp(
      // Titre de l'application
      title: AppConstants.titreApplication,

      //supprime la banniére
      debugShowCheckedModeBanner: false,

      //Gestion de routes
      initialRoute: Routeur.routeInitiale,
      onGenerateRoute: Routeur.lesRoutesGenerees,
      onUnknownRoute: Routeur.siLaRouteEstInconnue,

      //gestion de théme
      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,
      themeMode: appState.themeMode,
    );
  }
}
