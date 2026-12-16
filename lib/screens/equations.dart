import 'package:flutter/material.dart';
import 'package:gcube3/globals/colors.dart' as colors;
import 'package:gcube3/globals/equations_and_stuff.dart';
import 'package:gcube3/globals/gcube_assets.dart';
import 'package:gcube3/tools/gcube_project.dart';
import 'package:gcube3/globals/state.dart' as state;
import 'package:gcube3/globals/display.dart' as dsp;
import 'package:gcube3/globals/mode.dart' as mode;
import 'package:gcube3/globals/colors.dart' as color;
import 'package:gcube3/tools/layout_tools.dart' as lt;

class EquationWindow extends StatefulWidget {
  final String id;
  final String title;
  final Duration duration;

  const EquationWindow(this.id, this.title, this.duration, {super.key});

  @override
  State<StatefulWidget> createState() => _EquationWindow();
}

class _EquationWindow extends State<EquationWindow> {
  static bool inTransitionAnimation = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: widget.duration,
      alignment: mode.equationWindowOpen
          ? AlignmentGeometry.xy(dsp.data.alignX(0), dsp.data.alignY(0))
          : mode.otherWindowsOpen(mode.GCubeWindows.equationWindow)
          ? AlignmentGeometry.xy(dsp.data.alignX(dsp.data.eqAlignRight * 2.5), dsp.data.alignY(0 * dsp.eqPx))
          : AlignmentGeometry.xy(dsp.data.alignX(dsp.data.eqAlignRight), dsp.data.alignY(0 * dsp.eqPx)),
      child: OrientationBuilder(
        builder: (c, o) {
          double cWidth = mode.equationWindowOpen ? dsp.data.eqMaxWindowWidth * dsp.eqPx : 80 * dsp.eqPx;
          double cHeight = mode.equationWindowOpen ? dsp.data.eqMaxWindowHeight * dsp.eqPx : 80 * dsp.eqPx;
          cHeight -= mode.equationWindowOpen ? dsp.data.insetBot : 0.0;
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
                side: BorderSide(color: mode.equationWindowOpen || inTransitionAnimation ? color.white : color.uliege, width: dsp.eqPx * 1),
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
                            child: (mode.equationWindowOpen || GcubeProject.isNoneSelected) && !inTransitionAnimation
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
                                                Text("Equations de cubage", style: lt.titleM()),
                                                Container(
                                                  alignment: Alignment.topRight,
                                                  height: dsp.eqPx * 20,
                                                  width: dsp.eqPx * 20,
                                                  child: lt.gcubeButton(() {
                                                    state.rebuildMainStack(() {
                                                      setState(() {
                                                        mode.equationWindowOpen = false;
                                                        inTransitionAnimation = true;
                                                      });
                                                    });
                                                  }, mode.equationWindowOpen ? Icons.minimize_outlined : Icons.square_outlined),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, colors.white),
                                        Text(Equationdescripitons.equationDescription(GcubeProject.selected.equationType), style: lt.M()),
                                      ],
                                    ),
                                  )
                                : SizedBox(
                                    height: cHeight,
                                    width: cWidth,
                                    child: TextButton(
                                      onPressed: () {
                                        state.rebuildMainStack(() {
                                          mode.equationWindowOpen = true;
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
                                                  Text("Equations", style: lt.M(color: color.uliege)),
                                                  lt.stroke(dsp.eqPx * 1, dsp.eqPx * 1, color.uliege),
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
                                                  Text("Entrées: ", style: lt.S()),
                                                  Text(GcubeProject.selected.nInputs.toString(), style: lt.S()),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            alignment: Alignment(0, .5),
                                            child: Container(
                                              alignment: Alignment(0, .15),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [Text(GcubeProject.getEquationOwner(GcubeProject.selected.equationType), style: lt.S())],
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
}
