import 'package:flutter/material.dart';
import 'package:gcube3/globals/classes_circonference.dart' as circ;
import 'package:gcube3/globals/classes_dbh.dart' as dbh;
import 'package:gcube3/globals/colors.dart' as color;
import 'package:gcube3/globals/equations_and_stuff.dart';
import 'package:gcube3/globals/log.dart' as log;
import 'package:gcube3/globals/mem.dart' as mem;
import 'package:gcube3/globals/state.dart' as state;
import 'package:gcube3/screens/encoder.dart';
import 'package:gcube3/screens/equations.dart';
import 'package:gcube3/screens/export.dart';
import 'package:gcube3/screens/gcube_settings.dart';
import 'package:gcube3/screens/project.dart';
import 'package:gcube3/screens/project_settings.dart';
import 'package:gcube3/tools/stack_animated.dart' as stack;
import 'package:gcube3/globals/display.dart' as dsp;

import 'globals/mode.dart' as mode;

class Gcube extends StatefulWidget {
  const Gcube({super.key});

  @override
  State<StatefulWidget> createState() => _Gcube();
}

class _Gcube extends State<Gcube> {
  int frameCount = 0;

  @override
  void initState() {
    super.initState();
    state.mainState = (void Function() it) {
      mounted
          ? setState(() {
              ++frameCount;
              it();
            })
          : it();
    };
    mem.initMem();
  }

  void initApp() async {
    mode.initMode();
    circ.initCirc(28);
    dbh.initDbh(50);
    dsp.init(context);
    Dagnelie.initEquationsData();
    Justin.initEquationsData();
    Jerome.initEquationsData();
    log.print("finished initializing, running app.");
  }

  @override
  Widget build(BuildContext context) {
    initApp();
    return MaterialApp(
      title: 'G-Cube',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: color.agroBioTech),
        fontFamily: "Calibri",
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.transparent,
      ),
      home: Scaffold(
        resizeToAvoidBottomInset: true,
        extendBody: false,
        body: Stack(
          children:
              <Widget>[
                ProjectWindow("", "", Duration(milliseconds: 500)),
                EncoderWindow("", "", Duration(milliseconds: 500)),
                SettingsWindow("", "", Duration(milliseconds: 500)),
                GCubeSettingsWindow("", "", Duration(milliseconds: 500)),
                ExportWindow("", "", Duration(milliseconds: 500)),
                EquationWindow("", "", Duration(milliseconds: 500)),
              ].reversed.toList() +
              stack.data.widgets,
        ),
        backgroundColor: Colors.transparent,
      ),
    );
  }
}
