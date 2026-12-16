import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_excel/excel.dart' as xls;
import 'package:gcube3/globals/classes_circonference.dart';
import 'package:gcube3/globals/colors.dart' as colors;
import 'package:gcube3/globals/essences.dart';
import 'package:gcube3/globals/font_sizes.dart' as ft;
import 'package:gcube3/globals/gcube_assets.dart';
import 'package:gcube3/globals/log.dart' as log;
import 'package:gcube3/popup_message.dart';
import 'package:gcube3/tools/encoder_row.dart';
import 'package:gcube3/tools/gcube_project.dart';
import 'package:gcube3/globals/state.dart' as state;
import 'package:gcube3/globals/display.dart' as dsp;
import 'package:gcube3/globals/mode.dart' as mode;
import 'package:gcube3/globals/colors.dart' as color;
import 'package:gcube3/tools/layout_tools.dart' as lt;
import 'package:gcube3/tools/stack_animated.dart' as stack;
import 'package:share_plus/share_plus.dart';
import 'package:xml/xml.dart' as xml;

class ExportWindow extends StatefulWidget {
  final String id;
  final String title;
  final Duration duration;

  const ExportWindow(this.id, this.title, this.duration, {super.key});

  @override
  State<StatefulWidget> createState() => _ExportWindow();
}

class _ExportWindow extends State<ExportWindow> {
  static bool inTransitionAnimation = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: widget.duration,
      alignment: mode.exportWindowOpen
          ? AlignmentGeometry.xy(dsp.data.alignX(0), dsp.data.alignY(0))
          : mode.otherWindowsOpen(mode.GCubeWindows.exportWindow)
          ? AlignmentGeometry.xy(dsp.data.alignX(dsp.data.eqAlignRight * 2.5), dsp.data.alignY(-50 * dsp.eqPx))
          : AlignmentGeometry.xy(dsp.data.alignX(dsp.data.eqAlignRight), dsp.data.alignY(-50 * dsp.eqPx)),
      child: OrientationBuilder(
        builder: (c, o) {
          double cWidth = mode.exportWindowOpen ? dsp.data.eqMaxWindowWidth * dsp.eqPx : 80 * dsp.eqPx;
          double cHeight = mode.exportWindowOpen ? dsp.data.eqMaxWindowHeight * dsp.eqPx : 80 * dsp.eqPx;
          cHeight -= mode.exportWindowOpen ? dsp.data.insetBot : 0.0;
          return AnimatedContainer(
            onEnd: () {
              setState(() {
                inTransitionAnimation = false;
              });
            },
            curve: Curves.slowMiddle,
            height: cHeight,
            width: cWidth,
            duration: widget.duration,
            color: color.transparent,
            child: Card(
              margin: EdgeInsetsGeometry.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(dsp.eqPx * 0),
                side: BorderSide(color: mode.exportWindowOpen || inTransitionAnimation ? color.gcube : color.back, width: dsp.eqPx * 1),
              ),
              color: color.background,
              child: AnimatedContainer(
                duration: widget.duration,
                height: cHeight,
                width: cWidth,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (!inTransitionAnimation)
                      Stack(
                        alignment: AlignmentGeometry.xy(0, 0),
                        children: [
                          SizedBox(
                            height: cHeight,
                            width: cWidth,
                            child: (mode.exportWindowOpen || GcubeProject.isNoneSelected) && !inTransitionAnimation
                                ? SizedBox(
                                    height: cHeight,
                                    width: cWidth,
                                    child: Column(
                                      children: <Widget>[
                                        Container(
                                          alignment: Alignment.topCenter,
                                          height: dsp.eqPx * 20,
                                          width: dsp.eqPx * dsp.data.eqMaxWindowWidth,
                                          child: Container(
                                            alignment: Alignment.center,
                                            height: dsp.eqPx * 20,
                                            width: dsp.eqPx * dsp.data.eqMaxWindowWidth,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                SizedBox(height: dsp.eqPx * 20, width: dsp.eqPx * 20, child: gcubeIcon(height: 40, width: 40)),
                                                Text("Exportez la liste d'arbres", style: lt.titleM()),
                                                Container(
                                                  alignment: Alignment.topRight,
                                                  height: dsp.eqPx * 20,
                                                  width: dsp.eqPx * 20,
                                                  child: lt.gcubeButton(() {
                                                    state.rebuildMainStack(() {
                                                      setState(() {
                                                        mode.exportWindowOpen = false;
                                                        inTransitionAnimation = true;
                                                      });
                                                    });
                                                  }, mode.exportWindowOpen ? Icons.minimize_outlined : Icons.square_outlined),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, colors.gcube),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Format",
                                              style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.s),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            TextButton(
                                              onPressed: () {
                                                setState(() {
                                                  mode.exportType = "xml";
                                                });
                                              },
                                              style: ButtonStyle(
                                                backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
                                                  WidgetState.any: mode.exportType == "xml" ? color.agroBioTech : color.transparent,
                                                }),
                                              ),
                                              child: Text(
                                                "xml",
                                                style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                              ),
                                            ),
                                            TextButton(
                                              style: ButtonStyle(
                                                backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
                                                  WidgetState.any: mode.exportType == "csv" ? color.agroBioTech : color.transparent,
                                                }),
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  mode.exportType = "csv";
                                                });
                                              },
                                              child: Text(
                                                "csv",
                                                style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                              ),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                setState(() {
                                                  mode.exportType = "xls";
                                                });
                                              },
                                              style: ButtonStyle(
                                                backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
                                                  WidgetState.any: mode.exportType == "xls" ? color.agroBioTech : color.transparent,
                                                }),
                                              ),
                                              child: Text(
                                                "xls",
                                                style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                              ),
                                            ),
                                          ],
                                        ),
                                        lt.stroke(dsp.eqPx * .5, dsp.eqPx * .5, color.gcube),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Ajouter le numéro d'observation #",
                                              style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.s),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            TextButton(
                                              onPressed: () {
                                                setState(() {
                                                  mode.addObservationNrToExport = true;
                                                });
                                              },
                                              style: ButtonStyle(
                                                backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
                                                  WidgetState.any: mode.addObservationNrToExport ? color.agroBioTech : color.transparent,
                                                }),
                                              ),
                                              child: Text(
                                                "Oui",
                                                style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                              ),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                setState(() {
                                                  mode.addObservationNrToExport = false;
                                                });
                                              },
                                              style: ButtonStyle(
                                                backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
                                                  WidgetState.any: !mode.addObservationNrToExport ? color.agroBioTech : color.transparent,
                                                }),
                                              ),
                                              child: Text(
                                                "Non",
                                                style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                              ),
                                            ),
                                          ],
                                        ),
                                        lt.stroke(dsp.eqPx * .5, dsp.eqPx * .5, color.gcube),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Ajouter un UUID v.4 par arbre",
                                              style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.s),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            TextButton(
                                              onPressed: () {
                                                setState(() {
                                                  mode.addUUIDToExport = true;
                                                });
                                              },
                                              style: ButtonStyle(
                                                backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
                                                  WidgetState.any: mode.addUUIDToExport ? color.agroBioTech : color.transparent,
                                                }),
                                              ),
                                              child: Text(
                                                "Oui",
                                                style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                              ),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                setState(() {
                                                  mode.addUUIDToExport = false;
                                                });
                                              },
                                              style: ButtonStyle(
                                                backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
                                                  WidgetState.any: !mode.addUUIDToExport ? color.agroBioTech : color.transparent,
                                                }),
                                              ),
                                              child: Text(
                                                "Non",
                                                style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TextButton(
                                          style: lt.agroGreen,
                                          onPressed: () {
                                            Platform.isIOS || Platform.isAndroid
                                                ? state.rebuildMainStack(() async {
                                                    String dir = "/storage/emulated/0/Download";
                                                    /*if (Platform.isIOS) {
                                                                          dir = (await getApplicationDocumentsDirectory()).path;
                                                                        }*/
                                                    if (mode.exportType == "csv") {
                                                      try {
                                                        File tmp = File("$dir/liste.csv");
                                                        await tmp.writeAsString(_getListAsCSV(), flush: true);
                                                        await SharePlus.instance.share(ShareParams(text: "Liste d'Arbres", files: [XFile(tmp.path)]));
                                                        await tmp.delete();
                                                      } catch (e) {
                                                        log.print("Error: Sharing of CSV failed: ${e.toString()})");
                                                      }
                                                    } else if (mode.exportType == "xls") {
                                                      try {
                                                        File tmp = File("$dir/liste.xls");
                                                        await tmp.writeAsBytes(_getListAsXLS().save()!, flush: true);
                                                        await SharePlus.instance.share(ShareParams(text: "Liste d'Arbres", files: [XFile(tmp.path)]));
                                                        await tmp.delete();
                                                      } catch (e) {
                                                        log.print("Error: Sharing of XLS failed: ${e.toString()})");
                                                      }
                                                    } else if (mode.exportType == "xml") {
                                                      try {
                                                        File tmp = File("$dir/liste.xml");
                                                        await tmp.writeAsString(_getListAsXML(), flush: true);
                                                        await SharePlus.instance.share(ShareParams(text: "Liste d'Arbres", files: [XFile(tmp.path)]));
                                                        await tmp.delete();
                                                      } catch (e) {
                                                        log.print("Error: Sharing of XML failed: ${e.toString()})");
                                                      }
                                                    }
                                                    setState(() {
                                                      stack.data.pop("export Tree Row");
                                                    });
                                                  })
                                                : state.rebuildMainStack(() async {
                                                    String dir = "./";
                                                    if (mode.exportType == "csv") {
                                                      try {
                                                        File file = File("$dir/liste.csv");
                                                        await file.writeAsString(_getListAsCSV(), flush: true);
                                                        popupMessage(
                                                          width: dsp.eqPx * 100,
                                                          height: dsp.eqPx * 100,
                                                          id: "export finished",
                                                          title: "Export",
                                                          messageAccept: "Ok",
                                                          onAccept: () {},
                                                          message: "L'export à réussi. Le fichier est enregistré.",
                                                        );
                                                      } catch (e) {
                                                        log.print("Error: Writing of CSV failed: ${e.toString()})");
                                                        popupMessage(
                                                          width: dsp.eqPx * 100,
                                                          height: dsp.eqPx * 100,
                                                          id: "export finished",
                                                          title: "Export",
                                                          messageAccept: "Ok",
                                                          onAccept: () {},
                                                          message: "L'export à échoué.",
                                                        );
                                                      }
                                                    } else if (mode.exportType == "xml") {
                                                      try {
                                                        File file = File("$dir/liste.xml");
                                                        await file.writeAsString(_getListAsXML(), flush: true);
                                                        popupMessage(
                                                          width: dsp.eqPx * 100,
                                                          height: dsp.eqPx * 100,
                                                          id: "export finished",
                                                          title: "Export",
                                                          messageAccept: "Ok",
                                                          onAccept: () {},
                                                          message: "L'export à réussi. Le fichier est enregistré.",
                                                        );
                                                      } catch (e) {
                                                        log.print("Error: Writing of XML failed: ${e.toString()})");
                                                        popupMessage(
                                                          width: dsp.eqPx * 100,
                                                          height: dsp.eqPx * 100,
                                                          id: "export finished",
                                                          title: "Export",
                                                          messageAccept: "Ok",
                                                          onAccept: () {},
                                                          message: "L'export à échoué.",
                                                        );
                                                      }
                                                    } else if (mode.exportType == "xls") {
                                                      try {
                                                        File file = File("$dir/liste.xls");
                                                        await file.writeAsBytes(_getListAsXLS().save()!, flush: true);
                                                        popupMessage(
                                                          width: dsp.eqPx * 100,
                                                          height: dsp.eqPx * 100,
                                                          id: "export finished",
                                                          title: "Export",
                                                          messageAccept: "Ok",
                                                          onAccept: () {},
                                                          message: "L'export à réussi. Le fichier est enregistré.",
                                                        );
                                                      } catch (e) {
                                                        log.print("Error: Writing of XLS failed: ${e.toString()})");
                                                        popupMessage(
                                                          width: dsp.eqPx * 100,
                                                          height: dsp.eqPx * 100,
                                                          id: "export finished",
                                                          title: "Export",
                                                          messageAccept: "Ok",
                                                          onAccept: () {},
                                                          message: "L'export à échoué.",
                                                        );
                                                      }
                                                    }
                                                    setState(() {
                                                      stack.data.pop("export Tree Row");
                                                    });
                                                  });
                                          },
                                          child: Stack(
                                            children: [
                                              Container(
                                                width: dsp.eqPx * 100,
                                                alignment: Alignment(0, 0),
                                                child: Platform.isIOS || Platform.isAndroid
                                                    ? Text("Partager", style: lt.M(color: color.black))
                                                    : Text("Sauvegarder", style: lt.M(color: color.black))
                                              ),
                                              Container(
                                                width: dsp.eqPx * 20,
                                                alignment: Alignment(0, 0),
                                                child: Icon(
                                                  Platform.isIOS || Platform.isAndroid ? Icons.share : Icons.save,
                                                  size: dsp.eqPx * ft.l,
                                                  color: color.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : SizedBox(
                                    height: cHeight,
                                    width: cWidth,
                                    child: TextButton(
                                      onPressed: () {
                                        state.rebuildMainStack(() {
                                          mode.exportWindowOpen = true;
                                          inTransitionAnimation = true;
                                        });
                                      },
                                      child: Stack(
                                        alignment: AlignmentGeometry.center,
                                        children: [
                                          Container(
                                            alignment: Alignment(-1, -.9),
                                            child: Container(
                                              alignment: Alignment.center,
                                              width: cWidth,
                                              height: dsp.eqPx * 24,
                                              color: color.transparent,
                                              child: Column(
                                                children: [
                                                  Text("Exporter", style: lt.M(color: color.back)),
                                                  lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, color.back),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            alignment: Alignment(-.5, .5),
                                            child: Container(
                                              alignment: Alignment(-.5, .5),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text("format: ", style: lt.S()),
                                                  Text(mode.exportType, style: lt.S()),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _getListAsXML() {
    xml.XmlBuilder it = xml.XmlBuilder();
    for (EncoderRow row in GcubeProject.selected.trees) {
      if (mode.addObservationNrToExport) it.element("#", nest: row.observationNr);
      if (mode.addUUIDToExport) it.element("uuid", nest: row.id);
      it.element("essence", nest: essences[row.essenceId]!.name);
      it.element("circonference[cm]", nest: "${classesPerimeter[row.perimeterclass]![0]}-${classesPerimeter[row.perimeterclass]![1]}");
      if (GcubeProject.selected.nInputs > 1) it.element("hauteur", nest: row.height);
      if (GcubeProject.selected.nInputs > 2) it.element("cone", nest: row.angle);
      it.element("volume[m³]", nest: row.volume);
    }
    return it.buildDocument().toXmlString(pretty: true);
  }

  xls.Excel _getListAsXLS() {
    xls.Excel excel = xls.Excel.createExcel();
    xls.Sheet sheet = excel[excel.getDefaultSheet()!];
    excel.appendRow(sheet.sheetName, [
      if (mode.addObservationNrToExport) "#",
      if (mode.addUUIDToExport) "uuid",
      "essence",
      "circonference[cm]",
      if (GcubeProject.selected.nInputs > 1) "hauteur",
      if (GcubeProject.selected.nInputs > 2) "conique",
      "volume[m³]",
    ]);
    for (EncoderRow row in GcubeProject.selected.trees) {
      excel.appendRow(sheet.sheetName, [
        if (mode.addObservationNrToExport) row.observationNr,
        if (mode.addUUIDToExport) row.id,
        essences[row.essenceId]!.name,
        "${classesPerimeter[row.perimeterclass]![0]}-${classesPerimeter[row.perimeterclass]![1]}",
        if (GcubeProject.selected.nInputs > 1) row.height,
        if (GcubeProject.selected.nInputs > 2) row.angle,
        row.volume,
      ]);
    }
    return excel;
  }

  String _getListAsCSV() {
    return "${(mode.addObservationNrToExport) ? "#, " : ""}${(mode.addUUIDToExport) ? "uuid, " : ""}essence, circonference[cm], ${(GcubeProject.selected.nInputs > 1) ? "hauteur, " : ""}${(GcubeProject.selected.nInputs > 2) ? "cone, " : ""}volume[m³]\n${GcubeProject.selected.trees.map((e) => "${(mode.addObservationNrToExport) ? "${e.observationNr}," : ""}${(mode.addUUIDToExport) ? "${e.id}," : ""}${essences[e.essenceId]!.name},${classesPerimeter[e.perimeterclass]![0]}-${classesPerimeter[e.perimeterclass]![1]},${(GcubeProject.selected.nInputs > 1) ? "${e.height}," : ""}${(GcubeProject.selected.nInputs > 1) ? "${e.angle}," : ""}${e.volume}").join("\n")}";
  }
}
