import 'package:flutter/material.dart';
import 'package:gcube3/globals/colors.dart' as color;
import 'package:gcube3/globals/colors.dart' as colors;
import 'package:gcube3/globals/display.dart' as dsp;
import 'package:gcube3/globals/equations_and_stuff.dart';
import 'package:gcube3/globals/font_sizes.dart' as ft;
import 'package:gcube3/tools/gcube_project.dart';
import 'package:gcube3/tools/layout_tools.dart' as lt;

class ChooseNVariables extends StatefulWidget {
  const ChooseNVariables({super.key, this.newProject});

  final void Function(String)? newProject;

  @override
  State<StatefulWidget> createState() => _ChooseNVariables();
}

class _ChooseNVariables extends State<ChooseNVariables> {
  static String state = "unDecided";
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Choisisez les formules de cubage selon auteur et entrée:",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: dsp.eqPx * ft.xs, color: color.white),
        ),
        lt.stroke(dsp.eqPx * 1, dsp.eqPx * .5, colors.agroBioTech),
        (state == "unDecided")
            ? Column(
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        state = "justin";
                      });
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
                        WidgetState.any: state == "justin" ? color.transparent : color.agroBioTech,
                      }),
                    ),
                    child: Text(
                      Equationdescripitons.justinTitle,
                      style: TextStyle(fontSize: dsp.eqPx * ft.xs, color: color.black),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        state = "dagnelie";
                      });
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
                        WidgetState.any: state == "dagnelie" ? color.transparent : color.agroBioTech,
                      }),
                    ),
                    child: Text(
                      Equationdescripitons.dagnelieTitle,
                      style: TextStyle(fontSize: dsp.eqPx * ft.xs, color: color.black),
                    ),
                  ),
                ],
              )
            : TextButton(
                onPressed: () {
                  setState(() {
                    state = "unDecided";
                  });
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
                    WidgetState.any: state == "unDecided" ? color.transparent : color.agroBioTech,
                  }),
                ),
                child: Text(
                  "Retour",
                  style: TextStyle(fontSize: dsp.eqPx * ft.xs, color: color.black),
                ),
              ),
        if (state == "justin")
          Column(
            children: [
              SizedBox(
                width: dsp.eqPx * 140,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      GcubeProject.selected.equationType = 'justin1';
                      widget.newProject == null ? GcubeProject.selected.serialize() : widget.newProject!('justin1');
                    });
                  },
                  child: SizedBox(
                    width: dsp.eqPx * 130,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: dsp.eqPx * 100,
                          child: Text(
                            Equationdescripitons.justinEntry1,
                            style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.xs),
                          ),
                        ),
                        SizedBox(
                          width: dsp.eqPx * 20,
                          child: Icon(
                            GcubeProject.selected.equationType == 'justin1' ? Icons.square : Icons.square_outlined,
                            color: color.white,
                            size: dsp.eqPx * ft.l,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: dsp.eqPx * 140,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      GcubeProject.selected.equationType = 'justin2';
                      widget.newProject == null ? GcubeProject.selected.serialize() : widget.newProject!('justin2');
                    });
                  },
                  child: SizedBox(
                    width: dsp.eqPx * 130,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: dsp.eqPx * 100,
                          child: Text(
                            Equationdescripitons.justinEntry2,
                            style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.xs),
                          ),
                        ),
                        SizedBox(
                          width: dsp.eqPx * 20,
                          child: Icon(
                            GcubeProject.selected.equationType == 'justin2' ? Icons.square : Icons.square_outlined,
                            color: color.white,
                            size: dsp.eqPx * ft.l,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        if (state == "dagnelie")
          Column(
            children: [
              SizedBox(
                width: dsp.eqPx * 140,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      GcubeProject.selected.equationType = 'dagnelie1';
                      widget.newProject == null ? GcubeProject.selected.serialize() : widget.newProject!('dagnelie1');
                    });
                  },
                  child: SizedBox(
                    width: dsp.eqPx * 130,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: dsp.eqPx * 100,
                          child: Text(
                            Equationdescripitons.dagnelieEntry1,
                            style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.xs),
                          ),
                        ),
                        SizedBox(
                          width: dsp.eqPx * 20,
                          child: Icon(
                            GcubeProject.selected.equationType == 'dagnelie1' ? Icons.square : Icons.square_outlined,
                            color: color.white,
                            size: dsp.eqPx * ft.l,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: dsp.eqPx * 140,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      GcubeProject.selected.equationType = 'dagnelie2';
                      widget.newProject == null ? GcubeProject.selected.serialize() : widget.newProject!('dagnelie2');
                    });
                  },
                  child: SizedBox(
                    width: dsp.eqPx * 130,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: dsp.eqPx * 100,
                          child: Text(
                            Equationdescripitons.dagnelieEntry2,
                            style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.xs),
                          ),
                        ),
                        SizedBox(
                          width: dsp.eqPx * 20,
                          child: Icon(
                            GcubeProject.selected.equationType == 'dagnelie2' ? Icons.square : Icons.square_outlined,
                            color: color.white,
                            size: dsp.eqPx * ft.l,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: dsp.eqPx * 140,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      GcubeProject.selected.equationType = 'dagnelie3';
                      widget.newProject == null ? GcubeProject.selected.serialize() : widget.newProject!('dagnelie3');
                    });
                  },
                  child: SizedBox(
                    width: dsp.eqPx * 130,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: dsp.eqPx * 100,
                          child: Text(
                            Equationdescripitons.dagnelieEntry3,
                            style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.xs),
                          ),
                        ),
                        SizedBox(
                          width: dsp.eqPx * 20,
                          child: Icon(
                            GcubeProject.selected.equationType == 'dagnelie3' ? Icons.square : Icons.square_outlined,
                            color: color.white,
                            size: dsp.eqPx * ft.l,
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
    );
  }
}
