import 'package:flutter/material.dart';
import 'package:gcube3/globals/font_sizes.dart' as ft;
import 'package:gcube3/globals/gcube_assets.dart';
import 'package:gcube3/globals/log.dart' as log;
import 'package:gcube3/tools/gcube_project.dart';
import 'package:gcube3/globals/state.dart' as state;
import 'package:gcube3/globals/display.dart' as dsp;
import 'package:gcube3/globals/mode.dart' as mode;
import 'package:gcube3/globals/colors.dart' as color;
import 'package:gcube3/tools/layout_tools.dart' as lt;
import 'package:gcube3/tools/url_launcher.dart';

class GCubeSettingsWindow extends StatefulWidget {
  final String id;
  final String title;
  final Duration duration;

  const GCubeSettingsWindow(this.id, this.title, this.duration, {super.key});

  @override
  State<StatefulWidget> createState() => _GCubeSettingsWindow();
}

class _GCubeSettingsWindow extends State<GCubeSettingsWindow> {
  static bool inTransitionAnimation = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: widget.duration,
      alignment: mode.gcubeSettingsWindowOpen
          ? AlignmentGeometry.xy(dsp.data.alignX(0), dsp.data.alignY(0))
          : mode.otherWindowsOpen(mode.GCubeWindows.gCubeSettingsWindow)
          ? AlignmentGeometry.xy(dsp.data.alignX(dsp.data.eqAlignRight * 2.5), dsp.data.alignY(dsp.data.eqAlignBottom))
          : AlignmentGeometry.xy(dsp.data.alignX(dsp.data.eqAlignRight), dsp.data.alignY(dsp.data.eqAlignBottom)),
      child: OrientationBuilder(
        builder: (c, o) {
          double cWidth = mode.gcubeSettingsWindowOpen ? dsp.data.eqMaxWindowWidth * dsp.eqPx : 80 * dsp.eqPx;
          double cHeight = mode.gcubeSettingsWindowOpen ? dsp.data.eqMaxWindowHeight * dsp.eqPx : 80 * dsp.eqPx;
          cHeight -= mode.gcubeSettingsWindowOpen ? dsp.data.insetBot : 0.0;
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
                side: BorderSide(color: mode.gcubeSettingsWindowOpen || inTransitionAnimation ? color.gcube : color.transparent, width: dsp.eqPx * 1),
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
                            child: (mode.gcubeSettingsWindowOpen || GcubeProject.isNoneSelected) && !inTransitionAnimation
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
                                                Text("Paramètres GCube", style: lt.titleL()),
                                                Container(
                                                  alignment: Alignment.topRight,
                                                  height: dsp.eqPx * 20,
                                                  width: dsp.eqPx * 20,
                                                  child: lt.gcubeButton(() {
                                                    state.rebuildMainStack(() {
                                                      if (!GcubeProject.isNoneSelected) {
                                                        mode.gcubeSettingsWindowOpen = false;
                                                        inTransitionAnimation = true;
                                                      }
                                                    });
                                                  }, mode.gcubeSettingsWindowOpen ? Icons.minimize_outlined : Icons.square_outlined),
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
                                                      "À propos de GCube",
                                                      style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                                    ),
                                                  ],
                                                ),
                                                children: [_buildAproposGcube()],
                                              ),
                                              ExpansionTile(
                                                iconColor: color.white,
                                                collapsedIconColor: color.white,
                                                title: Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "Contact",
                                                      style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                                    ),
                                                  ],
                                                ),
                                                children: [_buildContactGcube()],
                                              ),
                                              ExpansionTile(
                                                iconColor: color.white,
                                                collapsedIconColor: color.white,
                                                title: Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "Confidentialité",
                                                      style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.m),
                                                    ),
                                                  ],
                                                ),
                                                children: [_buildConfidentialityMenu()],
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
                                          mode.gcubeSettingsWindowOpen = true;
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
                                                children: [Text("GCube", style: lt.M(color: color.gcube))],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            alignment: Alignment(-.5, .5),
                                            child: gcubeIcon(width: cWidth * .8, height: cHeight * .75),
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

  Widget _buildAproposGcube() {
    return Column(
      children: [
        Row(children: [Text("GCube Mobile", style: lt.titleL())]),
        Row(children: [Text(log.gCubeVersion, style: lt.S())]),
        Row(
          children: [gcubeIcon(width: dsp.eqPx * 100, height: dsp.eqPx * 100)],
        ),
        Row(children: [Text("Programmé et soigné par: ", style: lt.S())]),
        Row(children: [Text("Thierry Thissen", style: lt.S())]),
        lt.stroke(dsp.eqPx * .5, dsp.eqPx * .5, color.gcube),
        Row(children: [Text("Financement", style: lt.L())]),
        Row(children: [Text(".....................", style: lt.S())]),
      ],
    );
  }

  Widget _buildContactGcube() {
    return Column(
      children: [
        lt.stroke(dsp.eqPx * .5, dsp.eqPx * .5, color.gcube),
        Row(
          children: [uliegeGrfIcon(width: dsp.eqPx * 100, height: dsp.eqPx * 40)],
        ),
        Row(children: [Text("Notre site web: ", style: lt.M())]),
        Row(
          children: [
            TextButton(
              onPressed: () => getURL("https://www.grf.uliege.be"),
              child: Text("https://www.grf.uliege.be", style: lt.S()),
            ),
          ],
        ),
        lt.stroke(dsp.eqPx * .5, dsp.eqPx * .5, color.gcube),
        Row(children: [Text("ou par mail:", style: lt.M())]),
        Row(
          children: [
            TextButton(
              onPressed: () => getURL("p.lejeune@uliege.be"),
              child: Text("p.lejeune@uliege.be", style: lt.S()),
            ),
          ],
        ),
        Row(
          children: [
            TextButton(
              onPressed: () => getURL("tthissen@uliege.be"),
              child: Text("tthissen@uliege.be", style: lt.S()),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildConfidentialityMenu() {
    return Column(
      children: [
        lt.stroke(dsp.eqPx * .5, dsp.eqPx * .5, color.gcube),

        Row(
          children: [
            SizedBox(
              width: (dsp.eqPxW - 20) * dsp.eqPx,
              child: Text("GCube mobile ne collecte acune donnée. Notre politique de confidentialité peut être consulté au:", style: lt.M()),
            ),
          ],
        ),
        Row(
          children: [
            TextButton(
              onPressed: () => getURL("https://XXXXXXXXXXXXX.uliege.be"),
              child: Text("https://XXXXXXXXXXXXX.uliege.be", style: lt.S()),
            ),
          ],
        ),
      ],
    );
  }
}
