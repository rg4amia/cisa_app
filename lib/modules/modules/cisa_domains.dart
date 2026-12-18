import 'package:flutter/material.dart';

import '../../widgets/app_components.dart';

/// CISA domain a course module belongs to (from the docs-rag module sheets).
class CisaDomain {
  const CisaDomain(this.id, this.short, this.name, this.weight, this.color);

  final int id; // 0 = foundations (module 1, no domain in its sheet)
  final String short;
  final String name;
  final String? weight;
  final Color color;

  static const foundations = CisaDomain(
    0,
    'Socle',
    'Socle de la certification',
    null,
    AppTints.mint,
  );
  static const d1 = CisaDomain(
    1,
    'Domaine 1',
    'Processus d’audit des SI',
    '18 %',
    AppTints.blue,
  );
  static const d2 = CisaDomain(
    2,
    'Domaine 2',
    'Gouvernance et gestion des TI',
    '18 %',
    AppTints.green,
  );
  static const d3 = CisaDomain(
    3,
    'Domaine 3',
    'Acquisition, développement et mise en œuvre',
    '12 %',
    Color(0xFFF6E6B8),
  );
  static const d4 = CisaDomain(
    4,
    'Domaine 4',
    'Exploitation et résilience',
    '26 %',
    Color(0xFFF3CFC6),
  );
  static const d5 = CisaDomain(
    5,
    'Domaine 5',
    'Protection des actifs informationnels',
    '26 %',
    Color(0xFFD9D2F0),
  );
  static const review = CisaDomain(
    6,
    'Révision',
    'Révision et examens blancs',
    null,
    Color(0xFFE3E3E3),
  );

  static const all = [foundations, d1, d2, d3, d4, d5, review];

  /// Module numbers (1..24) that belong to [domainId].
  static List<int> modulesOf(int domainId) => [
    for (var m = 1; m <= 24; m++)
      if (forModule(m).id == domainId) m,
  ];

  static CisaDomain forModule(int module) {
    if (module <= 1) return foundations;
    if (module <= 5) return d1;
    if (module <= 8) return d2;
    if (module <= 11) return d3;
    if (module <= 16) return d4;
    if (module <= 21) return d5;
    return review;
  }
}
