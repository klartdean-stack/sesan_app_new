import 'package:flutter/widgets.dart';

String appText(
  BuildContext context, {
  required String km,
  required String en,
}) {
  return Localizations.localeOf(context).languageCode == 'en' ? en : km;
}

const stockUnitLabels = <String, String>{
      'ដុំ': 'Pieces',
      'គ្រឿង': 'Units',
      'ដើម': 'Stems',
      'គ្រាប់': 'Pieces / seeds',
      'គីឡូក្រាម': 'Kilograms',
      'លីត្រ': 'Liters',
      'កញ្ចប់': 'Packs',
      'បាវ': 'Sacks',
      'កេស': 'Boxes',
      'ឡូ': 'Dozens',
      'ឈុត': 'Sets',
      'បាច់': 'Bunches',
      'ក្បាល': 'Head',
      'កូន': 'Young animals',
      'គូ': 'Pairs',
      'ហ្វូង': 'Herds',
      'តោន': 'Tonnes',
      'ខាំ': '100 g',
      'ស្រះ': 'Ponds',
      'អាង': 'Tanks',
      'ដប': 'Bottles',
      'ប៊ីដុង': 'Canisters',
      'កាន': 'Jerry cans',
      'ម៉ាស៊ីន': 'Machines',
      'ទូកុងតឺន័រ': 'Containers',
      'ម៉ែត្រ': 'Meters',
      'លើក': 'Sessions',
      'ថ្ងៃ': 'Days',
      'ម៉ោង': 'Hours',
      'គម្រោង': 'Projects',
};

String canonicalStockUnit(String value) {
  final trimmed = value.trim();
  for (final entry in stockUnitLabels.entries) {
    if (entry.value.toLowerCase() == trimmed.toLowerCase()) return entry.key;
  }
  return trimmed;
}

String localizedStockUnit(BuildContext context, String value) {
  final canonical = canonicalStockUnit(value);
  return appText(context, km: canonical, en: stockUnitLabels[canonical] ?? value);
}
