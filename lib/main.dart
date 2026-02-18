import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:teste_tutorial_coach/src/app_widget.dart';
import 'package:teste_tutorial_coach/src/modules/app_module.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('pt', 'BR')],
      path: 'assets/translations',
      child: ModularApp(module: AppModule(), child: AppWidget()),
    ),
  );
}

const Map<String, String> kSupportedLocales = {'pt-BR': 'Português'};
