import 'dart:math';
import 'package:csv/csv.dart';
import 'package:gcube3/globals/gcube_assets.dart';
import 'log.dart' as log;

class Dagnelie {
  static Map<String, List<dynamic>> dagnelie1E = {};
  static Map<String, int> dagnelie1ETuples = {};
  static Map<String, List<dynamic>> dagnelie1 = {};
  static Map<String, int> dagnelie1Tuples = {};
  static bool init = false;

  static void initEquationsData() async {
    List<List<dynamic>> data = csv.decode((await loadDagnelieCoefficients1()).replaceAll(";", ","));
    for (int i = 1; i < data.length; i++) {
      dagnelie1[data[i][0].toString()] = data[i].sublist(1);
    }
    for (int i = 1; i < data[0].length; i++) {
      dagnelie1Tuples[data[0][i].toString()] = i - 1;
    }
    data = csv.decode((await loadDagnelieCoefficients1E()).replaceAll(";", ","));
    for (int i = 1; i < data.length; i++) {
      dagnelie1E[data[i][0].toString()] = data[i].sublist(1);
    }
    for (int i = 1; i < data[0].length; i++) {
      dagnelie1ETuples[data[0][i].toString()] = i - 1;
    }
    init = true;
  }

  static double _val(String essence, String key) {
    return _val_(essence, key) ??
        () {
          log.print("Error: cannot find key $key for $essence!");
          return 0.0;
        }();
  }

  static double? _val_(String essence, String key) {
    if (!dagnelie1.containsKey(essence)) {
      log.print("Error: cannot find $essence!");
      return null;
    } else if (!dagnelie1Tuples.containsKey(key)) {
      log.print("Error: cannot find $key");
      return null;
    }
    return double.parse(dagnelie1[essence]![dagnelie1Tuples[key]!]);
  }

  static double computeDagnelie1(String essence, double c130) {
    return _val(essence, "coeff_a") +
        _val(essence, "coeff_b") * c130 +
        _val(essence, "coeff_c") * _square(c130) +
        _val(essence, "coeff_d") * _cube(c130);
  }

  static double computeDagnelie1E(String essence, double c130, double hdom) {
    return _val(essence, "coeff_a") +
        _val(essence, "coeff_b") * c130 +
        _val(essence, "coeff_c") * _square(c130) +
        _val(essence, "coeff_d") * _cube(c130) +
        _val(essence, "coeff_e") * hdom +
        _val(essence, "coeff_f") * hdom * _square(c130);
  }

  static double computeDagnelie2E(String essence, double c130, double hdom) {
    return _val(essence, "coeff_a") +
        _val(essence, "coeff_b") * c130 +
        _val(essence, "coeff_c") * _square(c130) +
        _val(essence, "coeff_d") * _cube(c130) +
        _val(essence, "coeff_e") * hdom +
        _val(essence, "coeff_f") * hdom * _square(c130);
  }

  static double _square(double a) => a * a;
  static double _cube(double a) => _square(a) * a;
}

class Justin {
  static final Map<String, List<Map<String, dynamic>>> speciesData = {};
  static bool init = false;

  static void initEquationsData() async {
    for (final String name in ["HE", "CH", "BO"]) {
      speciesData[name] = [];
    }
    List<List<dynamic>> data = csv.decode((await loadBirchParameter()).replaceAll(",", ".").replaceAll(";", ","));
    for (int i = 1; i < data.length; i++) {
      speciesData["HE"]?.add({});
      for (int j = 0; j < data[0].length; j++) {
        speciesData["HE"]?.last[data[0][j].toString()] = data[i][j];
      }
    }
    data = csv.decode((await loadOakParameter()).replaceAll(",", ".").replaceAll(";", ","));
    for (int i = 1; i < data.length; i++) {
      speciesData["CH"]?.add({});
      for (int j = 0; j < data[0].length; j++) {
        speciesData["CH"]?.last[data[0][j].toString()] = data[i][j];
      }
    }
    data = csv.decode((await loadBeechParameter()).replaceAll(",", ".").replaceAll(";", ","));
    for (int i = 1; i < data.length; i++) {
      speciesData["BO"]?.add({});
      for (int j = 0; j < data[0].length; j++) {
        speciesData["BO"]?.last[data[0][j].toString()] = data[i][j];
      }
    }
    init = true;
  }

  static double calculateVolumeBetweenBounds(String species, double dbh, double totalHeight, double h1, double h2) {
    final double hRel1 = h1 / totalHeight;
    final double hRel2 = h2 / totalHeight;

    final double cumInt1 = _getCumInt(species, hRel1);
    final double cumInt2 = _getCumInt(species, hRel2);

    return (pi / 40000) * dbh * dbh * totalHeight * (cumInt2 - cumInt1);
  }

  static double computeTotalVolume(String species, double dbh, double totalHeight) {
    final cumIntTotal = _getCumInt(species, 1.0);
    return (pi / 40000) * dbh * dbh * totalHeight * cumIntTotal;
  }

  static double calculateVolumeBetweenDiameters(String species, double dbh, double totalHeight, double d1, double d2) {
    final double dRel1 = d1 / dbh;
    final double dRel2 = d2 / dbh;

    final hRel1 = _getHrel(species, dRel1);
    final hRel2 = _getHrel(species, dRel2);

    final h1 = hRel1 * totalHeight;
    final h2 = hRel2 * totalHeight;

    return calculateVolumeBetweenBounds(species, dbh, totalHeight, h1, h2);
  }

  static double _getCumInt(String species, double hRel) {
    final data = speciesData[species] ?? [];
    for (final entry in data) {
      if (((double.tryParse((entry['H_rel']) ?? 0.0))! - hRel).abs() < 0.0001) {
        return double.tryParse(entry['Cum_Int']) ?? 0.0;
      }
    }
    return data.isNotEmpty ? double.tryParse(data.last['Cum_Int']) ?? 0.0 : 0.0;
  }

  static double _getHrel(String species, double dRel) {
    final data = speciesData[species] ?? [];
    for (final entry in data) {
      if ((entry['D_rel'] - dRel).abs() < 0.0001) {
        return double.tryParse(entry['H_rel']) ?? 0.0;
      }
    }
    return data.isNotEmpty ? double.tryParse(data.last['H_rel']) ?? 0.0 : 0.0;
  }
}

class Jerome {
  static final List<Map<String, dynamic>> parameterHeight = [];
  static bool init = false;

  static void initEquationsData() async {
    List<List<dynamic>> data = csv.decode((await loadHeightParameters()).replaceAll(",", ".").replaceAll(";", ","));
    for (int i = 1; i < data.length; i++) {
      parameterHeight.add({});
      for (int j = 1; j < data[0].length; j++) {
        parameterHeight.last[data[0][j].toString()] = data[i][j];
      }
    }
    init = true;
  }

  static double calculateTotalHeight(String species, double dbh, {int year = 2015}) {
    const double yearBase = 2000;
    final double k1 = getParam(species, "hk1");
    final double k2 = getParam(species, "hk2");
    final double k3 = getParam(species, "hk3");
    final double k4 = getParam(species, "hk4_WAL");
    return 1.3 + (1 + k4 * (year - yearBase)) * k1 * pow(1 - exp(-k2 * dbh), k3);
  }

  static double getParam(String species, String param) {
    for (Map<String, dynamic> parameter in parameterHeight) {
      if (parameter["SP"] == species) {
        return double.tryParse(parameter[param]) ?? 0.0;
      }
    }
    return 0.0;
  }
}

class Equationdescripitons {
  static String equationDescription(String equation) {
    switch (equation) {
      case 'justin1':
        return justin1;
      case 'justin2':
        return justin2;
      case 'dagnelie1':
        return dagnelie1;
      case 'dagnelie2':
        return dagnelie2;
      case 'dagnelie3':
        return dagnelie3;
      default:
        return "not found!";
    }
  }

  static String get justinTitle => "Justin (Décembre 2026)";
  static String get justinEntry1 => "1 Entrée: (dbh)";
  static String get justinEntry2 => "2 Entrées: (dbh, hauteur)";
  static String get justin1 => "$justinTitle\n$justinEntry1\n";
  static String get justin2 => "$justinTitle\n$justinEntry2\n";
  static String get dagnelieTitle => "Dagnelie (m[m] yyyy)";
  static String get dagnelieEntry1 => "1 Entrées: (circonférence)";
  static String get dagnelieEntry2 => "2 Entrées: (circonférence, hauteur)";
  static String get dagnelieEntry3 => "3 Entrées: (circonférence, hauteur, angle)";
  static String get dagnelie1 => "$dagnelieTitle\n$dagnelieEntry1\n";
  static String get dagnelie2 => "$dagnelieTitle\n$dagnelieEntry2\n";
  static String get dagnelie3 => "$dagnelieTitle\n$dagnelieEntry3\n";
}
