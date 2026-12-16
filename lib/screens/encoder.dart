import 'package:flutter/material.dart';
import 'package:gcube3/globals/classes_circonference.dart';
import 'package:gcube3/globals/classes_dbh.dart';
import 'package:gcube3/globals/colors.dart' as colors;
import 'package:gcube3/globals/essences.dart';
import 'package:gcube3/globals/gcube_assets.dart';
import 'package:gcube3/popup_message.dart';
import 'package:gcube3/tools/cmp_string.dart';
import 'package:gcube3/tools/encoder_row.dart';
import 'package:gcube3/tools/gcube_project.dart';
import 'package:gcube3/tools/stack_animated.dart' as stack;
import 'package:gcube3/globals/state.dart' as state;
import 'package:gcube3/globals/display.dart' as dsp;
import 'package:gcube3/globals/mode.dart' as mode;
import 'package:gcube3/globals/colors.dart' as color;
import 'package:gcube3/globals/font_sizes.dart' as ft;
import 'package:gcube3/tools/layout_tools.dart' as lt;
import 'package:gcube3/tools/sum_array.dart';
import 'package:linked_scroll_controller/linked_scroll_controller.dart';

class EncoderWindow extends StatefulWidget implements stack.AnimatedWindowGCube {
  final String id;
  final String title;
  final Duration duration;

  const EncoderWindow(this.id, this.title, this.duration, {super.key});

  @override
  Offset get position => mode.encoderWindowOpen
      ? Offset(dsp.data.alignX(0), dsp.data.alignY(0))
      : Offset(dsp.data.alignX(dsp.data.eqAlignLeft), dsp.data.alignY(dsp.data.eqAlignBottom));

  @override
  Offset get size => Offset(
    mode.encoderWindowOpen ? dsp.data.eqMaxWindowWidth * dsp.eqPx : 150 * dsp.eqPx,
    (mode.encoderWindowOpen ? dsp.data.eqMaxWindowHeight * dsp.eqPx - dsp.data.insetBot : 30 * dsp.eqPx),
  );

  @override
  State<StatefulWidget> createState() => _EncoderWindow();
}

class _EncoderWindow extends State<EncoderWindow> {
  static bool inTransitionAnimation = false;
  int _selectedWidthClass = -1;
  String _selectedEssence = "";
  int _selectedRow = -1;
  double _selectedHeight = -1.0;
  double _selectedCone = -1.0;
  int _nTrees = 1;

  static String _sortBy = "default";
  final LinkedScrollControllerGroup _scroller = LinkedScrollControllerGroup();

  @override
  Widget build(BuildContext context) {
    _sortEssencesList();
    return AnimatedContainer(
      duration: widget.duration,
      alignment: mode.encoderWindowOpen
          ? AlignmentGeometry.xy(dsp.data.alignX(0), dsp.data.alignY(0))
          : mode.otherWindowsOpen(mode.GCubeWindows.encoderWindow)
          ? AlignmentGeometry.xy(dsp.data.alignX(dsp.data.eqAlignLeft * 2.5), dsp.data.alignY(-50 * dsp.eqPx))
          : AlignmentGeometry.xy(dsp.data.alignX(dsp.data.eqAlignLeft), dsp.data.alignY(-50 * dsp.eqPx)),
      child: OrientationBuilder(
        builder: (c, o) {
          double cWidth = mode.encoderWindowOpen ? dsp.data.eqMaxWindowWidth * dsp.eqPx : 80 * dsp.eqPx;
          double cHeight = mode.encoderWindowOpen ? dsp.data.eqMaxWindowHeight * dsp.eqPx : 80 * dsp.eqPx;
          cHeight -= mode.encoderWindowOpen ? dsp.data.insetBot : 0.0;
          int cAxisCount = (dsp.eqPx * dsp.data.eqMaxWindowWidth / 150).round();
          if (cAxisCount < 2) {
            cAxisCount = 2;
          }
          return AnimatedContainer(
            onEnd: () {
              setState(() {
                inTransitionAnimation = false;
              });
            },
            height: cHeight,
            width: cWidth,
            duration: widget.duration,
            color: color.black,
            child: Card(
              margin: EdgeInsetsGeometry.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(dsp.eqPx * 0),
                side: BorderSide(color: color.gcube, width: dsp.eqPx * 1),
              ),
              color: color.background,
              child: AnimatedContainer(
                alignment: Alignment.topCenter,
                duration: widget.duration,
                height: cHeight,
                width: cWidth,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (!inTransitionAnimation)
                      Stack(
                        children: [
                          SizedBox(
                            height: cHeight,
                            width: cWidth,
                            child: mode.encoderWindowOpen && !inTransitionAnimation
                                ? Column(
                                    children: [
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
                                              Text("Encodeur", style: lt.titleL()),
                                              Container(
                                                alignment: Alignment.topRight,
                                                height: dsp.eqPx * 20,
                                                width: dsp.eqPx * 20,
                                                child: lt.gcubeButton(() {
                                                  state.rebuildMainStack(() {
                                                    setState(() {
                                                      mode.encoderWindowOpen = false;
                                                      inTransitionAnimation = true;
                                                    });
                                                  });
                                                }, mode.encoderWindowOpen ? Icons.minimize_outlined : Icons.square_outlined),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, colors.gcube),
                                      Container(
                                        alignment: Alignment.topCenter,
                                        color: Colors.black,
                                        width: cWidth,
                                        height: cHeight - dsp.eqPx * 23,
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                                              children: [
                                                Container(
                                                  alignment: Alignment.center,
                                                  height: dsp.eqPx * 30,
                                                  width: dsp.eqPx * 30,
                                                  child: AnimatedContainer(
                                                    alignment: Alignment.center,
                                                    duration: widget.duration * .5,
                                                    height: _selectedRow > -1 ? dsp.eqPx * 30 : 0,
                                                    width: _selectedRow > -1 ? dsp.eqPx * 30 : 0,
                                                    child: _selectedRow > -1
                                                        ? FloatingActionButton(
                                                            onPressed: () {
                                                              state.rebuildMainStack(() {
                                                                popupMessage(
                                                                  width: dsp.eqPx * 150,
                                                                  height: dsp.eqPx * 100,
                                                                  id: "Delete Tree Row",
                                                                  title: "Attention",
                                                                  messageAccept: "Supprimer",
                                                                  messageDecline: "Anuller",
                                                                  onAccept: () {
                                                                    state.rebuildMainStack(() {
                                                                      setState(() {
                                                                        stack.data.pop("Delete Tree Row");
                                                                        GcubeProject.selected.trees.removeAt(_selectedRow);
                                                                        _selectedRow = -1;
                                                                      });
                                                                    });
                                                                  },
                                                                  onDecline: () {
                                                                    state.rebuildMainStack(() {
                                                                      setState(() {
                                                                        stack.data.pop("Delete Tree Row");
                                                                      });
                                                                    });
                                                                  },
                                                                  onDiscard: () {
                                                                    state.rebuildMainStack(() {
                                                                      setState(() {
                                                                        stack.data.pop("Delete Tree Row");
                                                                      });
                                                                    });
                                                                  },
                                                                  message:
                                                                      "Êtes-vous sûr de vouloir supprimer l'encodage de l'arbre ${GcubeProject.selected.trees[_selectedRow].essenceId} ?",
                                                                );
                                                              });
                                                            },
                                                            child: Stack(
                                                              children: [
                                                                Container(
                                                                  alignment: Alignment(0, 0),
                                                                  child: Icon(Icons.delete_forever, size: dsp.eqPx * ft.l, color: color.black),
                                                                ),
                                                                Container(
                                                                  alignment: Alignment(.5, .5),
                                                                  child: Icon(Icons.warning, size: dsp.eqPx * ft.s, color: color.red),
                                                                ),
                                                              ],
                                                            ),
                                                          )
                                                        : Container(color: color.agroBioTech),
                                                  ),
                                                ),
                                                Container(
                                                  alignment: Alignment.center,
                                                  height: dsp.eqPx * 30,
                                                  width: dsp.eqPx * 30,
                                                  child: AnimatedContainer(
                                                    duration: widget.duration * .5,
                                                    height: dsp.eqPx * 30,
                                                    width: dsp.eqPx * 30,
                                                    child: _selectedRow == -1
                                                        ? FloatingActionButton(
                                                            onPressed: () {
                                                              state.rebuildMainStack(() {
                                                                popupMessage(
                                                                  width: dsp.eqPx * 150,
                                                                  height: dsp.eqPx * 300,
                                                                  id: "New Tree Row",
                                                                  title: "Encodez un Arbre",
                                                                  messageAccept: "Ajouter",
                                                                  messageDecline: "Anuller",
                                                                  onAccept: () {
                                                                    state.rebuildMainStack(() {
                                                                      setState(() {
                                                                        if (_selectedWidthClass == -1) return;
                                                                        if (_selectedEssence == "") return;
                                                                        if (GcubeProject.selected.nInputs > 1 && _selectedHeight == -1) return;
                                                                        if (GcubeProject.selected.nInputs > 2 && _selectedCone < 0) return;
                                                                        EncoderRow it = EncoderRow(
                                                                          _selectedEssence,
                                                                          _selectedWidthClass,
                                                                          GcubeProject.selected.trees.length + 1,
                                                                          height: _selectedHeight,
                                                                          angle: _selectedCone,
                                                                          equationType: GcubeProject.selected.equationType,
                                                                        );
                                                                        GcubeProject.selected.trees.add(it);
                                                                        it.serialize(GcubeProject.selected.id);
                                                                        GcubeProject.selected.serializeTrees();
                                                                        stack.data.pop("New Tree Row");
                                                                        _selectedWidthClass = -1;
                                                                        _selectedEssence = "";
                                                                        _selectedHeight = -1;
                                                                        _selectedCone = -1.0;
                                                                      });
                                                                    });
                                                                  },
                                                                  onDecline: () {
                                                                    state.rebuildMainStack(() {
                                                                      setState(() {
                                                                        stack.data.pop("New Tree Row");
                                                                        _selectedWidthClass = -1;
                                                                        _selectedEssence = "";
                                                                        _selectedHeight = -1;
                                                                        _selectedCone = -1.0;
                                                                      });
                                                                    });
                                                                  },
                                                                  onDiscard: () {
                                                                    state.rebuildMainStack(() {
                                                                      setState(() {
                                                                        stack.data.pop("New Tree Row");
                                                                        _selectedWidthClass = -1;
                                                                        _selectedEssence = "";
                                                                        _selectedHeight = -1;
                                                                        _selectedCone = -1.0;
                                                                      });
                                                                    });
                                                                  },
                                                                  child: NewTreeEntry(
                                                                    (String essence, int widthClass, double height, double angle) {
                                                                      _selectedEssence = essence;
                                                                      _selectedWidthClass = widthClass;
                                                                      _selectedHeight = height;
                                                                      _selectedCone = angle;
                                                                    },
                                                                    cHeight / 2,
                                                                    (String essence, int widthClass, double height, double angle) {
                                                                      state.rebuildMainStack(() {
                                                                        setState(() {
                                                                          if (_selectedWidthClass == -1) return;
                                                                          if (_selectedEssence == "") return;
                                                                          if (GcubeProject.selected.nInputs > 1 && _selectedHeight == -1) return;
                                                                          if (GcubeProject.selected.nInputs > 2 && _selectedCone < 0) return;
                                                                          EncoderRow it = EncoderRow(
                                                                            _selectedEssence,
                                                                            _selectedWidthClass,
                                                                            GcubeProject.selected.trees.length + 1,
                                                                            height: _selectedHeight,
                                                                            angle: _selectedCone,
                                                                            equationType: GcubeProject.selected.equationType,
                                                                          );
                                                                          GcubeProject.selected.trees.add(it);
                                                                          it.serialize(GcubeProject.selected.id);
                                                                          GcubeProject.selected.serializeTrees();
                                                                          stack.data.pop("New Tree Row");
                                                                          _selectedWidthClass = -1;
                                                                          _selectedEssence = "";
                                                                          _selectedHeight = -1;
                                                                          _selectedCone = -1.0;
                                                                        });
                                                                      });
                                                                    },
                                                                  ),
                                                                );
                                                              });
                                                            },
                                                            child: Stack(
                                                              children: [
                                                                Container(
                                                                  alignment: Alignment(0, 0),
                                                                  child: Icon(Icons.forest, size: dsp.eqPx * ft.l, color: color.black),
                                                                ),
                                                                Container(
                                                                  alignment: Alignment(.5, .5),
                                                                  child: Icon(Icons.add, size: dsp.eqPx * ft.s, color: color.red),
                                                                ),
                                                              ],
                                                            ),
                                                          )
                                                        : AnimatedContainer(
                                                            duration: widget.duration * .5,
                                                            height: _selectedRow > -1 ? dsp.eqPx * 30 : 0,
                                                            width: _selectedRow > -1 ? dsp.eqPx * 30 : 0,
                                                            child: _selectedRow > -1
                                                                ? FloatingActionButton(
                                                                    onPressed: () {
                                                                      setState(() {
                                                                        _selectedRow = -1;
                                                                      });
                                                                    },
                                                                    child: Stack(
                                                                      children: [
                                                                        Container(
                                                                          alignment: Alignment(0, 0),
                                                                          child: Icon(Icons.deselect, size: dsp.eqPx * ft.l, color: color.black),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )
                                                                : Container(color: color.agroBioTech),
                                                          ),
                                                  ),
                                                ),
                                                Container(
                                                  alignment: Alignment.center,
                                                  height: dsp.eqPx * 30,
                                                  width: dsp.eqPx * 30,
                                                  child: AnimatedContainer(
                                                    duration: widget.duration * .5,
                                                    height: dsp.eqPx * 30,
                                                    width: dsp.eqPx * 30,
                                                    child: _selectedRow == -1
                                                        ? FloatingActionButton(
                                                            onPressed: () {
                                                              state.rebuildMainStack(() {
                                                                popupMessage(
                                                                  width: dsp.eqPx * 150,
                                                                  height: dsp.eqPx * 300,
                                                                  id: "Many Tree Row",
                                                                  title: "Encodez plusieurs Arbres",
                                                                  messageAccept: "Ajouter",
                                                                  messageDecline: "Anuller",
                                                                  onAccept: () {
                                                                    state.rebuildMainStack(() {
                                                                      setState(() {
                                                                        if (_selectedWidthClass == -1) return;
                                                                        if (_selectedEssence == "") return;
                                                                        if (GcubeProject.selected.nInputs > 1 && _selectedHeight == -1) return;
                                                                        if (GcubeProject.selected.nInputs > 2 && _selectedCone < 0) return;
                                                                        for (int i = 0; i < _nTrees; i++) {
                                                                          EncoderRow it = EncoderRow(
                                                                            _selectedEssence,
                                                                            _selectedWidthClass,
                                                                            GcubeProject.selected.trees.length + 1,
                                                                            height: _selectedHeight,
                                                                            angle: _selectedCone,
                                                                            equationType: GcubeProject.selected.equationType,
                                                                          );
                                                                          GcubeProject.selected.trees.add(it);
                                                                          it.serialize(GcubeProject.selected.id);
                                                                          GcubeProject.selected.serializeTrees();
                                                                        }
                                                                        stack.data.pop("Many Tree Row");
                                                                        _nTrees = 1;
                                                                        _selectedWidthClass = -1;
                                                                        _selectedEssence = "";
                                                                        _selectedHeight = -1;
                                                                        _selectedCone = -1.0;
                                                                      });
                                                                    });
                                                                  },
                                                                  onDecline: () {
                                                                    state.rebuildMainStack(() {
                                                                      setState(() {
                                                                        stack.data.pop("Many Tree Row");
                                                                        _selectedWidthClass = -1;
                                                                        _selectedEssence = "";
                                                                        _selectedHeight = -1;
                                                                        _selectedCone = -1.0;
                                                                        _nTrees = 1;
                                                                      });
                                                                    });
                                                                  },
                                                                  onDiscard: () {
                                                                    state.rebuildMainStack(() {
                                                                      setState(() {
                                                                        stack.data.pop("Many Tree Row");
                                                                        _selectedWidthClass = -1;
                                                                        _selectedEssence = "";
                                                                        _selectedHeight = -1;
                                                                        _selectedCone = -1.0;
                                                                        _nTrees = 1;
                                                                      });
                                                                    });
                                                                  },
                                                                  child: ManyNewTreeEntry(
                                                                    (String essence, int widthClass, double height, double angle, int nTrees) {
                                                                      _selectedEssence = essence;
                                                                      _selectedWidthClass = widthClass;
                                                                      _selectedHeight = height;
                                                                      _selectedCone = angle;
                                                                      _nTrees = nTrees;
                                                                    },
                                                                    cHeight / 2,
                                                                    (String essence, int widthClass, double height, double angle, int nTrees) {
                                                                      state.rebuildMainStack(() {
                                                                        setState(() {
                                                                          if (_selectedWidthClass == -1) return;
                                                                          if (_selectedEssence == "") return;
                                                                          if (GcubeProject.selected.nInputs > 1 && _selectedHeight == -1) return;
                                                                          if (GcubeProject.selected.nInputs > 2 && _selectedCone < 0) return;
                                                                          for (int i = 0; i < nTrees; i++) {
                                                                            EncoderRow it = EncoderRow(
                                                                              _selectedEssence,
                                                                              _selectedWidthClass,
                                                                              GcubeProject.selected.trees.length + 1,
                                                                              height: _selectedHeight,
                                                                              angle: _selectedCone,
                                                                              equationType: GcubeProject.selected.equationType,
                                                                            );
                                                                            GcubeProject.selected.trees.add(it);
                                                                            it.serialize(GcubeProject.selected.id);
                                                                            GcubeProject.selected.serializeTrees();
                                                                          }
                                                                          stack.data.pop("Many Tree Row");
                                                                          _selectedWidthClass = -1;
                                                                          _selectedEssence = "";
                                                                          _selectedHeight = -1;
                                                                          _selectedCone = -1.0;
                                                                          _nTrees = 1;
                                                                        });
                                                                      });
                                                                    },
                                                                  ),
                                                                );
                                                              });
                                                            },
                                                            child: Stack(
                                                              children: [
                                                                Container(
                                                                  alignment: Alignment(0, 0),
                                                                  child: Icon(Icons.forest, size: dsp.eqPx * ft.l, color: color.black),
                                                                ),
                                                                Container(
                                                                  alignment: Alignment(.5, .5),
                                                                  child: Icon(Icons.add, size: dsp.eqPx * ft.s, color: color.red),
                                                                ),
                                                              ],
                                                            ),
                                                          )
                                                        : AnimatedContainer(
                                                            duration: widget.duration * .5,
                                                            height: _selectedRow > -1 ? dsp.eqPx * 30 : 0,
                                                            width: _selectedRow > -1 ? dsp.eqPx * 30 : 0,
                                                            child: _selectedRow > -1
                                                                ? FloatingActionButton(
                                                                    onPressed: () {
                                                                      setState(() {
                                                                        _selectedRow = -1;
                                                                      });
                                                                    },
                                                                    child: Stack(
                                                                      children: [
                                                                        Container(
                                                                          alignment: Alignment(0, 0),
                                                                          child: Icon(Icons.deselect, size: dsp.eqPx * ft.l, color: color.black),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )
                                                                : Container(color: color.agroBioTech),
                                                          ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Container(
                                              alignment: Alignment.center,
                                              height: cHeight - dsp.eqPx * 23 - dsp.eqPx * 30,
                                              width: cWidth,
                                              color: color.black,
                                              child: Container(
                                                alignment: Alignment.center,
                                                child: lt.GcubeScrollView(
                                                  height: cHeight,
                                                  width: cWidth - dsp.eqPx * 10,
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    children:
                                                        [_buildRow(null, -1)] +
                                                        List<Widget>.generate(GcubeProject.selected.trees.length, (int index) {
                                                          return _buildRow(GcubeProject.selected.trees[index], index);
                                                        }),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  )
                                : SizedBox(
                                    height: cHeight,
                                    width: cWidth,
                                    child: TextButton(
                                      onPressed: () {
                                        state.rebuildMainStack(() {
                                          setState(() {
                                            mode.encoderWindowOpen = true;
                                            inTransitionAnimation = true;
                                          });
                                        });
                                      },
                                      child: Stack(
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
                                                  Text("Encodeur", style: lt.M(color: color.gcube)),
                                                  lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, colors.gcube),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            alignment: Alignment(-1, -.3),
                                            child: Container(
                                              alignment: Alignment.center,
                                              width: dsp.eqPx * 48,
                                              height: dsp.eqPx * 12,
                                              color: color.transparent,
                                              child: Row(
                                                children: [
                                                  Icon(Icons.forest_outlined),
                                                  Text(GcubeProject.selected.trees.length.toString(), style: lt.M()),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            alignment: Alignment(-1, 0.1),
                                            child: Container(
                                              alignment: Alignment.center,
                                              width: dsp.eqPx * 75,
                                              height: dsp.eqPx * 12,
                                              color: color.transparent,
                                              child: Row(
                                                children: [
                                                  Icon(Icons.summarize),
                                                  Text(
                                                    "${(sumArray(() {
                                                          List<double> volumes = [];
                                                          for (EncoderRow tree in GcubeProject.selected.trees) {
                                                            volumes.add(tree.volume);
                                                          }
                                                          return volumes;
                                                        }()) as double).toStringAsFixed(3)}[m³]",
                                                    style: lt.M(),
                                                  ),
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

  void _sortEssencesList() {
    switch (_sortBy) {
      case "order":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return a.observationNr > b.observationNr ? 1 : 0;
        });
        break;
      case "orderInverse":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return a.observationNr < b.observationNr ? 1 : 0;
        });
        break;
      case "name":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return greater(essences[a.essenceId]!.name, essences[b.essenceId]!.name) ? 1 : 0;
        });
        break;
      case "nameInverse":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return greater(essences[a.essenceId]!.name, essences[b.essenceId]!.name) ? 0 : 1;
        });
        break;
      case "volume":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return a.volume > b.volume ? 1 : 0;
        });
        break;
      case "volumeInverse":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return a.volume < b.volume ? 1 : 0;
        });
        break;
      case "height":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return a.height > b.height ? 1 : 0;
        });
        break;
      case "heightInverse":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return a.height < b.height ? 1 : 0;
        });
        break;
      case "perimeter":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return a.perimeterclass > b.perimeterclass ? 1 : 0;
        });
        break;
      case "perimeterInverse":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return a.perimeterclass < b.perimeterclass ? 1 : 0;
        });
        break;
      case "angle":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return a.angle > b.angle ? 1 : 0;
        });
        break;
      case "coneInverse":
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return a.angle < b.angle ? 1 : 0;
        });
        break;
      default:
        GcubeProject.selected.trees.sort((EncoderRow a, EncoderRow b) {
          return a.observationNr > b.observationNr ? 1 : 0;
        });
    }
  }

  Widget _buildRow(EncoderRow? row, int index) {
    int space = 6 - (GcubeProject.selected.nInputs - 1) * 3;
    List<int> widthCol = [15, space, 45, space, 55, space, 45];
    if (GcubeProject.selected.nInputs > 1) widthCol.insertAll(5, ([space, 35]));
    if (GcubeProject.selected.nInputs > 2) widthCol.insertAll(7, ([space, 35]));
    int count = 0;
    return row != null
        ? TextButton(
            onPressed: () {
              state.rebuildMainStack(() {
                setState(() {
                  _selectedRow == index ? _selectedRow = -1 : _selectedRow = index;
                });
              });
            },
            style: lt.borderlessButton,
            child: Card(
              margin: EdgeInsetsGeometry.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(dsp.eqPx * 0),
                side: BorderSide(color: color.gcube, width: dsp.eqPx * 1),
              ),
              color: _selectedRow == index ? color.agroBioTech : color.transparent,
              child: lt.GcubeScrollView(
                controller: _scroller.addAndGet(),
                horizontal: true,
                height: dsp.eqPx * 30,
                width: dsp.eqPx * sumArray(widthCol),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      alignment: Alignment.center,
                      width: dsp.eqPx * widthCol[count++],
                      height: dsp.eqPx * 30,
                      child: Text(
                        row.observationNr.toString(),
                        style: TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(width: dsp.eqPx * widthCol[count++]),
                    Container(
                      alignment: Alignment.center,
                      width: dsp.eqPx * widthCol[count++],
                      height: dsp.eqPx * 30,
                      child: Text(
                        row.essenceId != "" ? codeToFrenchNames[row.essenceId] ?? "wrong list ?" : "no essence ?",
                        style: TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(width: dsp.eqPx * widthCol[count++]),
                    Container(
                      alignment: Alignment.center,
                      width: dsp.eqPx * widthCol[count++],
                      height: dsp.eqPx * 30,
                      child: Text(
                        GcubeProject.getEquationOwner(row.equationType) == 'justin'
                            ? classesDbh[row.perimeterclass]![0].toString()
                            : row.perimeterclass > -1
                            ? "${classesPerimeter[row.perimeterclass]![0]} - ${classesPerimeter[row.perimeterclass]![1]}"
                            : row.perimeterclass.toString(),
                        style: TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    if (GcubeProject.selected.nInputs > 1) SizedBox(width: dsp.eqPx * widthCol[count++]),
                    if (GcubeProject.selected.nInputs > 1)
                      Container(
                        alignment: Alignment.center,
                        width: dsp.eqPx * widthCol[count++],
                        height: dsp.eqPx * 30,
                        child: Text(
                          row.height.toString(),
                          style: TextStyle(color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    if (GcubeProject.selected.nInputs > 2) SizedBox(width: dsp.eqPx * widthCol[count++]),
                    if (GcubeProject.selected.nInputs > 2)
                      Container(
                        alignment: Alignment.center,
                        width: dsp.eqPx * widthCol[count++],
                        height: dsp.eqPx * 30,
                        child: Text(
                          row.angle.toString(),
                          style: TextStyle(color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    SizedBox(width: dsp.eqPx * widthCol[count++]),
                    Container(
                      alignment: Alignment.center,
                      width: dsp.eqPx * widthCol[count++],
                      height: dsp.eqPx * 30,
                      child: Text(
                        row.volume.toStringAsFixed(3),
                        style: TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        : Card(
            margin: EdgeInsetsGeometry.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(dsp.eqPx * 0),
              side: BorderSide(color: color.gcube, width: dsp.eqPx * 1),
            ),
            color: color.black,
            child: lt.GcubeScrollView(
              controller: _scroller.addAndGet(),
              horizontal: true,
              height: dsp.eqPx * 30,
              width: dsp.eqPx * sumArray(widthCol),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    alignment: Alignment.center,
                    width: dsp.eqPx * widthCol[count++],
                    height: dsp.eqPx * 30,
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          _sortBy = _sortBy == "order" ? "orderInverse" : "order";
                        });
                      },
                      child: Stack(
                        children: [
                          if (_sortBy == "order" || _sortBy == "orderInverse")
                            Container(
                              color: Colors.transparent,
                              alignment: Alignment.centerRight,
                              child: Icon(_sortBy == "order" ? Icons.arrow_drop_down : Icons.arrow_drop_up, color: Colors.red, size: dsp.eqPx * ft.s),
                            ),
                          Container(
                            color: Colors.transparent,
                            alignment: Alignment.center,
                            child: Text(
                              "#",
                              style: TextStyle(color: Colors.white, fontSize: ft.s * dsp.eqPx),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: dsp.eqPx * widthCol[count++]),
                  Container(
                    alignment: Alignment.center,
                    width: dsp.eqPx * widthCol[count++],
                    height: dsp.eqPx * 30,
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          _sortBy = _sortBy == "name" ? "nameInverse" : "name";
                        });
                      },
                      child: Stack(
                        children: [
                          if (_sortBy == "name" || _sortBy == "nameInverse")
                            Container(
                              color: Colors.transparent,
                              alignment: Alignment.centerRight,
                              child: Icon(_sortBy == "name" ? Icons.arrow_drop_down : Icons.arrow_drop_up, color: Colors.red, size: dsp.eqPx * ft.s),
                            ),
                          Container(
                            color: Colors.transparent,
                            alignment: Alignment.center,
                            child: Text(
                              "Essence",
                              style: TextStyle(color: Colors.white, fontSize: ft.xs * dsp.eqPx),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: dsp.eqPx * widthCol[count++]),
                  Container(
                    alignment: Alignment.center,
                    width: dsp.eqPx * widthCol[count++],
                    height: dsp.eqPx * 30,
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          _sortBy = _sortBy == "perimeter" ? "perimeterInverse" : "perimeter";
                        });
                      },
                      child: Stack(
                        children: [
                          if (_sortBy == "perimeter" || _sortBy == "perimeterInverse")
                            Container(
                              color: Colors.transparent,
                              alignment: Alignment.centerRight,
                              child: Icon(
                                _sortBy == "perimeter" ? Icons.arrow_drop_down : Icons.arrow_drop_up,
                                color: Colors.red,
                                size: dsp.eqPx * ft.s,
                              ),
                            ),
                          Container(
                            color: Colors.transparent,
                            alignment: Alignment.center,
                            child: Text(
                              mode.useJustinEquations ? "dbh [cm]" : "Classe de circonférence [cm]",
                              style: TextStyle(color: Colors.white, fontSize: ft.xxs * dsp.eqPx),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (GcubeProject.selected.nInputs > 1) SizedBox(width: dsp.eqPx * widthCol[count++]),
                  if (GcubeProject.selected.nInputs > 1)
                    Container(
                      alignment: Alignment.center,
                      width: dsp.eqPx * widthCol[count++],
                      height: dsp.eqPx * 30,
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            _sortBy = _sortBy == "height" ? "heightInverse" : "height";
                          });
                        },
                        child: Stack(
                          children: [
                            if (_sortBy == "height" || _sortBy == "heightInverse")
                              Container(
                                color: Colors.transparent,
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  _sortBy == "height" ? Icons.arrow_drop_down : Icons.arrow_drop_up,
                                  color: Colors.red,
                                  size: dsp.eqPx * ft.s,
                                ),
                              ),
                            Container(
                              color: Colors.transparent,
                              alignment: Alignment.center,
                              child: Text(
                                "Hauteur[m]",
                                style: TextStyle(color: Colors.white, fontSize: ft.xxs * dsp.eqPx),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (GcubeProject.selected.nInputs > 2) SizedBox(width: dsp.eqPx * widthCol[count++]),
                  if (GcubeProject.selected.nInputs > 2)
                    Container(
                      alignment: Alignment.center,
                      width: dsp.eqPx * widthCol[count++],
                      height: dsp.eqPx * 30,
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            _sortBy = _sortBy == "angle" ? "coneInverse" : "angle";
                          });
                        },
                        child: Stack(
                          children: [
                            if (_sortBy == "angle" || _sortBy == "coneInverse")
                              Container(
                                color: Colors.transparent,
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  _sortBy == "angle" ? Icons.arrow_drop_down : Icons.arrow_drop_up,
                                  color: Colors.red,
                                  size: dsp.eqPx * ft.s,
                                ),
                              ),
                            Container(
                              color: Colors.transparent,
                              alignment: Alignment.center,
                              child: Text(
                                "angle[°?^]",
                                style: TextStyle(color: Colors.white, fontSize: ft.xxs * dsp.eqPx),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  SizedBox(width: dsp.eqPx * widthCol[count++]),
                  Container(
                    alignment: Alignment.center,
                    width: dsp.eqPx * widthCol[count++],
                    height: dsp.eqPx * 30,
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          _sortBy = _sortBy == "volume" ? "volumeInverse" : "volume";
                        });
                      },
                      child: Stack(
                        children: [
                          if (_sortBy == "volume" || _sortBy == "volumeInverse")
                            Container(
                              color: Colors.transparent,
                              alignment: Alignment.centerRight,
                              child: Icon(
                                _sortBy == "volume" ? Icons.arrow_drop_down : Icons.arrow_drop_up,
                                color: Colors.red,
                                size: dsp.eqPx * ft.s,
                              ),
                            ),
                          Container(
                            color: Colors.transparent,
                            alignment: Alignment.center,
                            child: Text(
                              "Volume [m³]",
                              style: TextStyle(color: Colors.white, fontSize: ft.xs * dsp.eqPx),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
  }
}

class NewTreeEntry extends StatefulWidget {
  const NewTreeEntry(this.onValueChanged, this.height, this.onDoubleClick, {super.key});

  final double height;

  final void Function(String, int, double, double) onValueChanged;
  final void Function(String, int, double, double) onDoubleClick;

  @override
  State<StatefulWidget> createState() => _NewTreeEntry();
}

class _NewTreeEntry extends State<NewTreeEntry> {
  static String _selectedEssence = "";
  int _selectedClass = -1;
  double _selectedHeight = -1.0;
  double _selectedCone = -1.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                Text(
                  "Essence",
                  style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                ),
                Text(
                  "Classe de circonférence",
                  style: TextStyle(color: color.white, fontSize: ft.xxs * dsp.eqPx),
                ),
              ],
            ),
            lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, colors.gcube),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                lt.GcubeScrollView(
                  height: GcubeProject.selected.nInputs > 1 ? widget.height * .5 : widget.height,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: List<Widget>.generate(mode.userTree.list.length, (i) {
                      return Container(
                        color: _selectedEssence == mode.userTree.list.elementAt(i) ? color.agroBioTech : color.black,
                        child: TextButton(
                          onPressed: () {
                            setState(() {
                              _selectedEssence = mode.userTree.list.elementAt(i);
                              widget.onValueChanged(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone);
                            });
                          },
                          child: Text(
                            essences[mode.userTree.list.elementAt(i)]!.name,
                            style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                GcubeProject.getEquationOwner(GcubeProject.selected.equationType) == 'justin'
                    ? lt.GcubeScrollView(
                        height: GcubeProject.selected.nInputs > 1 ? widget.height * .5 : widget.height,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: List<Widget>.generate(classesDbh.length, (i) {
                            return Container(
                              color: _selectedClass == classesDbh.keys.elementAt(i) ? color.agroBioTech : color.black,
                              child: TextButton(
                                onPressed: () {
                                  setState(() {
                                    if (_selectedClass == classesDbh.keys.elementAt(i)) {
                                      {
                                        widget.onDoubleClick(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone);
                                      }
                                    } else {
                                      _selectedClass = classesDbh.keys.elementAt(i);
                                      widget.onValueChanged(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone);
                                    }
                                  });
                                },
                                child: Text(
                                  "${classesDbh[i]} cm",
                                  style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                                ),
                              ),
                            );
                          }),
                        ),
                      )
                    : lt.GcubeScrollView(
                        height: GcubeProject.selected.nInputs > 1 ? widget.height * .5 : widget.height,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: List<Widget>.generate(classesPerimeter.length, (i) {
                            return Container(
                              color: _selectedClass == classesPerimeter.keys.elementAt(i) ? color.agroBioTech : color.black,
                              child: TextButton(
                                onPressed: () {
                                  setState(() {
                                    if (_selectedClass == classesPerimeter.keys.elementAt(i)) {
                                      {
                                        widget.onDoubleClick(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone);
                                      }
                                    } else {
                                      _selectedClass = classesPerimeter.keys.elementAt(i);
                                      widget.onValueChanged(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone);
                                    }
                                  });
                                },
                                child: Text(
                                  "${classesPerimeter[i]![0]} - ${classesPerimeter[i]![1]}",
                                  style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
              ],
            ),
          ],
        ),
        if (GcubeProject.selected.nInputs > 1)
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  Text(
                    "Hauteur",
                    style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                  ),
                  if (GcubeProject.selected.nInputs > 2)
                    Text(
                      "Angle",
                      style: TextStyle(color: color.white, fontSize: ft.xxs * dsp.eqPx),
                    ),
                ],
              ),
              lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, colors.gcube),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  lt.GcubeScrollView(
                    height: widget.height * .5,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: List<Widget>.generate(40, (i) {
                        double height = (i.toDouble() * .5) + 10.0;
                        return Container(
                          color: _selectedHeight == height ? color.agroBioTech : color.black,
                          child: TextButton(
                            onPressed: () {
                              setState(() {
                                if (_selectedHeight == height) {
                                  {
                                    widget.onDoubleClick(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone);
                                  }
                                } else {
                                  _selectedHeight = height;
                                  widget.onValueChanged(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone);
                                }
                              });
                            },
                            child: Text(
                              height.toString(),
                              style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  if (GcubeProject.selected.nInputs > 2)
                    lt.GcubeScrollView(
                      height: widget.height * .5,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: List<Widget>.generate(20, (i) {
                          double angle = 0.1 * i;
                          return Container(
                            color: _selectedCone == angle ? color.agroBioTech : color.black,
                            child: TextButton(
                              onPressed: () {
                                setState(() {
                                  if (_selectedCone == angle) {
                                    {
                                      widget.onDoubleClick(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone);
                                    }
                                  } else {
                                    _selectedCone = angle;
                                    widget.onValueChanged(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone);
                                  }
                                });
                              },
                              child: Text(
                                angle.toString(),
                                style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                ],
              ),
            ],
          ),
      ],
    );
  }
}

class ManyNewTreeEntry extends StatefulWidget {
  const ManyNewTreeEntry(this.onValueChanged, this.height, this.onDoubleClick, {super.key});

  final double height;

  final void Function(String, int, double, double, int) onValueChanged;
  final void Function(String, int, double, double, int) onDoubleClick;

  @override
  State<StatefulWidget> createState() => _ManyNewTreeEntry();
}

class _ManyNewTreeEntry extends State<ManyNewTreeEntry> {
  static String _selectedEssence = "";
  int _nTrees = 1;
  int _selectedClass = -1;
  double _selectedHeight = -1.0;
  double _selectedCone = -1.0;
  static TextEditingController controller = TextEditingController(text: "1");

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  alignment: Alignment.center,
                  width: dsp.eqPx * 50,
                  child: TextFormField(
                    key: Key("value"),
                    controller: controller,
                    style: lt.M(),
                    onChanged: (String it) {
                      if (it == "") return;
                      try {
                        _nTrees = double.tryParse(it)!.round();
                        if (_nTrees < 1) _nTrees = 1;
                      } catch (e) {
                        controller.text = _nTrees.toString();
                      }
                    },
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                Text(
                  "Essence",
                  style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                ),
                Text(
                  "Classe de circonférence",
                  style: TextStyle(color: color.white, fontSize: ft.xxs * dsp.eqPx),
                ),
              ],
            ),
            lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, colors.gcube),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                lt.GcubeScrollView(
                  height: GcubeProject.selected.nInputs > 1 ? widget.height * .5 : widget.height,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: List<Widget>.generate(essences.length, (i) {
                      return Container(
                        color: _selectedEssence == essences.keys.elementAt(i) ? color.agroBioTech : color.black,
                        child: TextButton(
                          onPressed: () {
                            setState(() {
                              _selectedEssence = essences.keys.elementAt(i);
                              widget.onValueChanged(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone, _nTrees);
                            });
                          },
                          child: Text(
                            essences[essences.keys.elementAt(i)]!.name,
                            style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                GcubeProject.getEquationOwner(GcubeProject.selected.equationType) == 'justin'
                    ? lt.GcubeScrollView(
                        height: GcubeProject.selected.nInputs > 1 ? widget.height * .5 : widget.height,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: List<Widget>.generate(classesDbh.length, (i) {
                            return Container(
                              color: _selectedClass == classesDbh.keys.elementAt(i) ? color.agroBioTech : color.black,
                              child: TextButton(
                                onPressed: () {
                                  setState(() {
                                    if (_selectedClass == classesDbh.keys.elementAt(i)) {
                                      {
                                        widget.onDoubleClick(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone, _nTrees);
                                      }
                                    } else {
                                      _selectedClass = classesDbh.keys.elementAt(i);
                                      widget.onValueChanged(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone, _nTrees);
                                    }
                                  });
                                },
                                child: Text(
                                  "${classesDbh[i]} cm",
                                  style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                                ),
                              ),
                            );
                          }),
                        ),
                      )
                    : lt.GcubeScrollView(
                        height: GcubeProject.selected.nInputs > 1 ? widget.height * .5 : widget.height,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: List<Widget>.generate(classesPerimeter.length, (i) {
                            return Container(
                              color: _selectedClass == classesPerimeter.keys.elementAt(i) ? color.agroBioTech : color.black,
                              child: TextButton(
                                onPressed: () {
                                  setState(() {
                                    if (_selectedClass == classesPerimeter.keys.elementAt(i)) {
                                      {
                                        widget.onDoubleClick(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone, _nTrees);
                                      }
                                    } else {
                                      _selectedClass = classesPerimeter.keys.elementAt(i);
                                      widget.onValueChanged(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone, _nTrees);
                                    }
                                  });
                                },
                                child: Text(
                                  "${classesPerimeter[i]![0]} - ${classesPerimeter[i]![1]}",
                                  style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
              ],
            ),
          ],
        ),
        if (GcubeProject.selected.nInputs > 1)
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  Text(
                    "Hauteur",
                    style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                  ),
                  if (GcubeProject.selected.nInputs > 2)
                    Text(
                      "Conique",
                      style: TextStyle(color: color.white, fontSize: ft.xxs * dsp.eqPx),
                    ),
                ],
              ),
              lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, colors.gcube),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  lt.GcubeScrollView(
                    height: widget.height * .5,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: List<Widget>.generate(40, (i) {
                        double height = (i.toDouble() * .5) + 10.0;
                        return Container(
                          color: _selectedHeight == height ? color.agroBioTech : color.black,
                          child: TextButton(
                            onPressed: () {
                              setState(() {
                                if (_selectedHeight == height) {
                                  {
                                    widget.onDoubleClick(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone, _nTrees);
                                  }
                                } else {
                                  _selectedHeight = height;
                                  widget.onValueChanged(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone, _nTrees);
                                }
                              });
                            },
                            child: Text(
                              height.toString(),
                              style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  if (GcubeProject.selected.nInputs > 2)
                    lt.GcubeScrollView(
                      height: widget.height * .5,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: List<Widget>.generate(20, (i) {
                          double angle = 0.1 * i;
                          return Container(
                            color: _selectedCone == angle ? color.agroBioTech : color.black,
                            child: TextButton(
                              onPressed: () {
                                setState(() {
                                  if (_selectedCone == angle) {
                                    {
                                      widget.onDoubleClick(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone, _nTrees);
                                    }
                                  } else {
                                    _selectedCone = angle;
                                    widget.onValueChanged(_selectedEssence, _selectedClass, _selectedHeight, _selectedCone, _nTrees);
                                  }
                                });
                              },
                              child: Text(
                                angle.toString(),
                                style: TextStyle(color: color.white, fontSize: ft.s * dsp.eqPx),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                ],
              ),
            ],
          ),
      ],
    );
  }
}
