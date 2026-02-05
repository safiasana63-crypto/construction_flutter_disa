import 'package:app_mvvm_construction/view/page_accueil.dart';
import 'package:app_mvvm_construction/view/page_details.dart';
import 'package:app_mvvm_construction/view/page_statistique.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const String routeInitiale = "/page-accueil";
  static final Map<String, WidgetBuilder> routes = {
    routeInitiale: (context) => PageAccueil(),
    '/page-details': (context) => PageDetails(),
    '/page-statistiques': (context) => PageStatistiques(),
  };
}