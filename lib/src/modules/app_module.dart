import 'package:flutter_modular/flutter_modular.dart';
import 'package:teste_tutorial_coach/src/modules/home/home_view.dart';
import 'package:teste_tutorial_coach/src/modules/home/tutorial_coach_mark_view.dart';
import 'package:teste_tutorial_coach/src/modules/home/tutorial_view_.dart';

class AppModule extends Module {
  @override
  void routes(RouteManager r) {
    r.child(Modular.initialRoute, child: (_) => const HomeViewPage());
    r.child('/tutorial_coach_mark', child: (_) => const TutorialCoachMarkView());
    r.child('/tutorial', child: (_) => const TutorialView());
  }
}
