import 'package:flutter/material.dart';
import 'package:gcube3/globals/essences.dart';
import 'package:gcube3/globals/font_sizes.dart' as ft;
import 'package:gcube3/globals/gcube_assets.dart';
import 'package:gcube3/tools/gcube_project.dart';
import 'package:gcube3/globals/state.dart' as state;
import 'package:gcube3/globals/display.dart' as dsp;
import 'package:gcube3/globals/mode.dart' as mode;
import 'package:gcube3/globals/colors.dart' as color;
import 'package:gcube3/tools/layout_tools.dart' as lt;

class SettingsWindow extends StatefulWidget {
  final String id;
  final String title;
  final Duration duration;

  const SettingsWindow(this.id, this.title, this.duration, {super.key});

  @override
  State<StatefulWidget> createState() => _SettingsWindow();
}

class _SettingsWindow extends State<SettingsWindow> {
  static bool inTransitionAnimation = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: widget.duration,
      alignment: mode.settingsWindowOpen
          ? AlignmentGeometry.xy(dsp.data.alignX(0), dsp.data.alignY(0))
          : mode.otherWindowsOpen(mode.GCubeWindows.settingsWindow)
          ? AlignmentGeometry.xy(dsp.data.alignX(dsp.data.eqAlignRight * 2.5), dsp.data.alignY(dsp.data.eqAlignTop))
          : AlignmentGeometry.xy(dsp.data.alignX(dsp.data.eqAlignRight), dsp.data.alignY(dsp.data.eqAlignTop)),
      child: OrientationBuilder(
        builder: (c, o) {
          double cWidth = mode.settingsWindowOpen ? dsp.data.eqMaxWindowWidth * dsp.eqPx : 80 * dsp.eqPx;
          double cHeight = mode.settingsWindowOpen ? dsp.data.eqMaxWindowHeight * dsp.eqPx : 80 * dsp.eqPx;
          cHeight -= mode.settingsWindowOpen ? dsp.data.insetBot : 0.0;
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
                side: BorderSide(color: mode.settingsWindowOpen || inTransitionAnimation ? color.gcube : color.blue, width: dsp.eqPx * 1),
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
                            child: (mode.settingsWindowOpen || GcubeProject.isNoneSelected) && !inTransitionAnimation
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
                                                Text("Paramètres projet", style: lt.titleL()),
                                                Container(
                                                  alignment: Alignment.topRight,
                                                  height: dsp.eqPx * 20,
                                                  width: dsp.eqPx * 20,
                                                  child: lt.gcubeButton(() {
                                                    state.rebuildMainStack(() {
                                                      if (!GcubeProject.isNoneSelected) {
                                                        mode.settingsWindowOpen = false;
                                                        inTransitionAnimation = true;
                                                      }
                                                    });
                                                  }, mode.settingsWindowOpen ? Icons.minimize_outlined : Icons.square_outlined),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, color.gcube),
                                        lt.GcubeScrollView(
                                          width: cWidth - dsp.eqPx * 10,
                                          height: cHeight - dsp.eqPx * 30,
                                          child: Column(
                                            children: [
                                              ExpansionTile(
                                                iconColor: color.white,
                                                collapsedIconColor: color.white,
                                                title: Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "Supprimer le projet",
                                                      style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                                    ),
                                                  ],
                                                ),
                                                children: [
                                                  _buildDeleteMenu(() {
                                                    state.rebuildMainStack(() {
                                                      mode.settingsWindowOpen = false;
                                                      inTransitionAnimation = false;
                                                      mode.projectWindowOpen = true;
                                                    });
                                                  }),
                                                ],
                                              ),
                                              ExpansionTile(
                                                iconColor: color.white,
                                                collapsedIconColor: color.white,
                                                title: Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "Liste des Arbres",
                                                      style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                                    ),
                                                  ],
                                                ),
                                                children: [_buildUserTreeMenu(() {})],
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
                                          mode.settingsWindowOpen = true;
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
                                                  Text("Paramètres", style: lt.M(color: color.blue)),
                                                  lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, color.blue),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            alignment: Alignment(-0, 0),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text("Equations: ", style: lt.M()),
                                                Container(
                                                  alignment: Alignment.center,
                                                  width: dsp.eqPx * 10,
                                                  height: dsp.eqPx * 12,
                                                  color: GcubeProject.selected.equationType == 'justin1'
                                                      ? const Color.fromARGB(255, 212, 50, 90)
                                                      : GcubeProject.selected.equationType == 'justin2'
                                                      ? color.blue
                                                      : GcubeProject.selected.equationType == 'dagnelie1'
                                                      ? color.gcube
                                                      : color.oak,
                                                  child: Text(GcubeProject.selected.equationType, style: lt.M()),
                                                ),
                                              ],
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

  Widget _buildDeleteMenu(void Function() onPressed) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                setState(() {
                  GcubeProject.selected.deleteProject();
                  GcubeProject.allProjects.isNotEmpty
                      ? GcubeProject.selected = GcubeProject.allProjects.last
                      : GcubeProject.selected = GcubeProject.selfEmptyType;
                  onPressed();
                });
              },
              icon: Icon(Icons.delete_forever),
            ),
          ],
        ),
        Row(),
      ],
    );
  }

  Widget _buildUserTreeMenu(void Function() onPressed) {
    return Container(
      color: color.black,
      width: dsp.eqPx * 150,
      height: dsp.eqPx * 200,
      child: ReorderableListView(
        key: Key("thisList"),
        buildDefaultDragHandles: false,
        onReorderItem: (int oldI, int newI) {
          setState(() {
            mode.userTree.list.insert(newI, mode.userTree.list.removeAt(oldI));
          });
          mode.userTree.serialize();
        },
        children: List<Widget>.generate(mode.userTree.list.length, (int i) {
          return Card(
            shape: lt.gcubeBrownBorder,
            key: Key("thisCard$i"),
            color: color.transparent,
            child: ListTile(
              trailing: ReorderableDragStartListener(
                index: i,
                child: Icon(Icons.drag_indicator, size: dsp.eqPx * 25, color: color.white),
              ),
              title: Text(essences[mode.userTree.list[i]]!.frenchName, style: lt.M()),
            ),
          );
        }),
      ),
    );
  }
}
