import 'package:gcube3/globals/mode.dart' as mode;

class Essence {
  static int _counter = 0;
  final int id = _counter++;
  final String frenchName;
  String get name => frenchName;

  Essence(this.frenchName);
}

Map<String, Essence> essencesD = {for (var it in dagnelieCodeToFrenchNames.keys) it: Essence(dagnelieCodeToFrenchNames[it]!)};
const Map<String, String> dagnelieCodeToFrenchNames = {
  'QUERCUS_SP': 'Chêne sp.',
  'QUERCUS_ROBUR': 'Chêne pédonculé',
  'QUERCUS_PUBESCENS': 'Chêne pubescent',
  'QUERCUS_PETRAEA': 'Chêne sessile',
  'QUERCUS_RUBRA': 'Chêne rouge',
  'FAGUS_SYLVATICA': 'Hêtre commun',
  'ACER_PSEUDOPLANUS': 'Érable sycomore',
  'FRAXINUS_EXCELSIOR': 'Frêne élevé',
  'ULMUS_SP': 'Orme sp.',
  'PRUNUS_AVIUM': 'Merisier',
  'BETULA_SP': 'Bouleau sp.',
  'ALNUS_GLUTINOSA': 'Aulne glutineux',
  'PICEA_ABIES': 'Épicéa commun',
  'PSEUDOTSUGA_MENZIESII': 'Douglas',
  'LARIX_SP': 'Mélèze sp.',
  'PINUS_SYLVESTRIS': 'Pin sylvestre',
  'CRATAEGUS_SP': 'Aubépine sp.',
  'PRUNUS_SP': 'Prunier sp.',
  'CARPINUS_SP': 'Charme sp.',
  'CASTANEA_SATIVA': 'Châtaignier',
  'CORYLUS_AVELLANA': 'Noisetier',
  'MALUS_SP': 'Pommier sp.',
  'PYRUS_SP': 'Poirier sp.',
  'SORBUS_ARIA': 'Alisier blanc',
  'SAMBUCUS_SP': 'Sureau sp.',
  'RHAMNUS_FRANGULA': 'Bourdaine',
  'PRUNUS_CERASUS': 'Cerisier',
  'ALNUS_INCANA': 'Aulne gris',
  'POPULUSxCANADENSIS': 'Peuplier hybride',
  'POPULUS_TREMULA': 'Peuplier tremble',
  'PINUS_NIGRA': 'Pin noir',
  'PINUS_LARICIO': 'Pin de Calédonie',
  'TAXUS_BACCATA': 'If',
  'ACER_PLATANOIDES': 'Érable plane',
  'ACER_CAMPESTR_E': 'Érable champêtre',
  'SORBUS_AUCUPARIA': 'Sorbier des oiselets',
  'JUNGLANS_SP': 'Noyer sp.',
  'TILLIA_SP': 'Tilleul sp.',
  'PICEA_SITCHENSIS': 'Épicéa de Sitchen',
  'ABIES_ALBA': 'Sapin blanc',
  'TSUGA_CANADENSIS': 'Tsuga de l\'Est',
  'ABIES_GRANDIS': 'Sapin de Grand',
  'CUPRESSUS_SP': 'Cyprès sp.',
  'THUJA_PLICATA': 'Thuja géant',
  'AESCULUS_HIPPOCASTANUM': 'Marronnier d\'Inde',
  'ROBINIA_PSEUDOACACIA': 'Robinier faux-acacia',
  'SALIX_SP': 'Saule sp.',
};
Map<String, String> get frenchNamesToDagnelieCode => dagnelieCodeToFrenchNames.map((String code, String french) {
  return MapEntry(french, code);
});

Map<String, Essence> essencesJ = {for (var it in justinCodeToFrenchNames.keys) it: Essence(justinCodeToFrenchNames[it]!)};
const Map<String, String> justinCodeToFrenchNames = {'CH': 'Chêne', 'BO': 'Bouleau', 'HE': 'Hêtre'};
Map<String, String> get frenchNamesToJustinCode => justinCodeToFrenchNames.map((String code, String french) {
  return MapEntry(french, code);
});

Map<String, Essence> get essences => mode.useDangelieEquations ? essencesD : essencesJ;
Map<String, String> get frenchNamesToCode => mode.useDangelieEquations
    ? dagnelieCodeToFrenchNames.map((String code, String french) {
        return MapEntry(french, code);
      })
    : justinCodeToFrenchNames.map((String code, String french) {
        return MapEntry(french, code);
      });

Map<String, String> get codeToFrenchNames =>
    mode.useDangelieEquations ? dagnelieCodeToFrenchNames : justinCodeToFrenchNames;
