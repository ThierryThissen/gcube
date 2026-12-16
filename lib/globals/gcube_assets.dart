import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gcube3/globals/display.dart' as dsp;
import 'package:gcube3/globals/font_sizes.dart' as ft;

Widget gcubeIcon({double width = 0, double height = 0}) {
  return Container(
    padding: EdgeInsets.only(right: dsp.eqPx * 2),
    width: width == 0 ? dsp.eqPx * ft.xs : width,
    height: height == 0 ? dsp.eqPx * ft.xs : height,
    child: Image.asset("assets/images/LogsAlphaBackground.png", fit: BoxFit.fill),
  );
}

Widget uliegeGrfIcon({double width = 0, double height = 0}) {
  return Container(
    padding: EdgeInsets.only(right: dsp.eqPx * 2),
    width: width == 0 ? dsp.eqPx * ft.xs : width,
    height: height == 0 ? dsp.eqPx * ft.xs : height,
    child: Image.asset("assets/images/uLIEGE_Gembloux_AgroBioTech_Logo_CMJN_pos.png", fit: BoxFit.fill),
  );
}

Future<String> loadDagnelieCoefficients1() async {
  return await rootBundle.loadString("assets/data/dagnelie1.csv");
}

Future<String> loadDagnelieCoefficients1E() async {
  return await rootBundle.loadString("assets/data/dagnelie1e.csv");
}

Future<String> loadBirchParameter() async {
  return await rootBundle.loadString("assets/data/table_Bouleau.csv");
}

Future<String> loadOakParameter() async {
  return await rootBundle.loadString("assets/data/table_Chene.csv");
}

Future<String> loadBeechParameter() async {
  return await rootBundle.loadString("assets/data/table_Hetre.csv");
}

Future<String> loadHeightParameters() async {
  return await rootBundle.loadString("assets/data/TableParamHaut.csv");
}