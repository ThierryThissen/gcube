import 'package:flutter/material.dart';
import 'package:gcube3/globals/colors.dart' as color;
import 'package:gcube3/globals/display.dart' as dsp;
import 'package:gcube3/globals/font_sizes.dart' as ft;
import 'package:gcube3/tools/gcube_project.dart';

class ChooseNVariables extends StatefulWidget {
  const ChooseNVariables({super.key, this.newProject});

  final void Function(int)? newProject;

  @override
  State<StatefulWidget> createState() => _ChooseNVariables();
}

class _ChooseNVariables extends State<ChooseNVariables> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: dsp.eqPx * 120,
              child: Text(
                "1 entrée: (circonférence)",
                style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.xs),
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  GcubeProject.selected.equationType = 1;
                  widget.newProject == null ? GcubeProject.selected.serialize() : widget.newProject!(1);
                });
              },
              icon: Icon(GcubeProject.selected.equationType == 1 ? Icons.square : Icons.square_outlined, color: color.white, size: dsp.eqPx * ft.l),
            ),
          ],
        ),
        Row(
          children: [
            SizedBox(
              width: dsp.eqPx * 120,
              child: Text(
                "2 entrées: (circonfŕence, hauteur)",
                style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.xs),
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  GcubeProject.selected.equationType = 2;
                  widget.newProject == null ? GcubeProject.selected.serialize() : widget.newProject!(2);
                });
              },
              icon: Icon(GcubeProject.selected.equationType == 2 ? Icons.square : Icons.square_outlined, color: color.white, size: dsp.eqPx * ft.l),
            ),
          ],
        ),
        Row(
          children: [
            SizedBox(
              width: dsp.eqPx * 120,
              child: Text(
                "3 entrées: (circonférence, hauteur, conique)",
                style: TextStyle(color: color.white, fontSize: dsp.eqPx * ft.xs),
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  GcubeProject.selected.equationType = 3;
                  widget.newProject == null ? GcubeProject.selected.serialize() : widget.newProject!(3);
                });
              },
              icon: Icon(GcubeProject.selected.equationType == 3 ? Icons.square : Icons.square_outlined, color: color.white, size: dsp.eqPx * ft.l),
            ),
          ],
        ),
      ],
    );
  }
}
