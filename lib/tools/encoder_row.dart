import 'package:gcube3/globals/classes_circonference.dart';
import 'package:gcube3/globals/mem.dart' as mem;
import 'package:gcube3/tools/gcube_project.dart';
import 'package:uuid/v4.dart';

class EncoderRow {
  bool? empty;
  int perimeterclass;
  int observationNr;
  String essenceId = "";
  String id = "";
  double volume = 0;
  double height;
  double cone;

  EncoderRow(this.essenceId, this.perimeterclass, this.observationNr, this.height, this.cone) {
    empty = false;
    id = UuidV4().generate();
    volume = computeVolume();
  }

  EncoderRow.empty({this.perimeterclass = -1, this.observationNr = -1, this.height = -1, this.cone = -1}) {
    empty = true;
    essenceId = "Empty Type";
    id = "0000-0000-0000-0000";
    observationNr = -1;
    volume = -1;
  }

  EncoderRow.fromMem(this.id, this.empty, this.essenceId, this.perimeterclass, this.observationNr, this.height, this.cone);

  double computeVolume() {
    switch (GcubeProject.selected.equationType) {
      case 1:
        switch (essenceId) {
          case "oak":
            return magikOak1(classesCirconference[perimeterclass]![0], classesCirconference[perimeterclass]![1]);
          default:
            return magikDefault1(classesCirconference[perimeterclass]![0], classesCirconference[perimeterclass]![1]);
        }
      case 2:
        switch (essenceId) {
          case "oak":
            return magikOak2(classesCirconference[perimeterclass]![0], classesCirconference[perimeterclass]![1], height);
          default:
            return magikDefault2(classesCirconference[perimeterclass]![0], classesCirconference[perimeterclass]![1], height);
        }
      case 3:
        switch (essenceId) {
          case "oak":
            return magikOak3(classesCirconference[perimeterclass]![0], classesCirconference[perimeterclass]![1], height, cone);
          default:
            return magikDefault3(classesCirconference[perimeterclass]![0], classesCirconference[perimeterclass]![1], height, cone);
        }
      default:
        return -1;
    }
  }

  void serialize(String idProject) {
    mem.setBool("$idProject.$id.empty", empty ?? true);
    mem.setInt("$idProject.$id.perimeterClass", perimeterclass);
    mem.setInt("$idProject.$id.observationNr", observationNr);
    mem.setStr("$idProject.$id.id", id);
    mem.setStr("$idProject.$id.essenceId", essenceId);
    mem.setFloat("$idProject.$id.height", height);
    mem.setFloat("$idProject.$id.cone", cone);
  }

  static EncoderRow deserialize(String idProject, String id) {
    return EncoderRow.fromMem(
      mem.getStr("$idProject.$id.id"),
      mem.getBool("$idProject.$id.empty"),
      mem.getStr("$idProject.$id.essenceId"),
      mem.getInt("$idProject.$id.perimeterClass"),
      mem.getInt("$idProject.$id.observationNr"),
      mem.getFloat("$idProject.$id.height"),
      mem.getFloat("$idProject.$id.cone"),
    );
  }
}

double magikOak1(int min, int max) {
  return (min + max).toDouble() * .5;
}

double magikOak2(int min, int max, double height) {
  return (min + max).toDouble() * height * .03;
}

double magikOak3(int min, int max, double height, double cone) {
  return (min + max).toDouble() * height * .02 * 1 / cone;
}

double magikDefault1(int min, int max) {
  return (min + max).toDouble() * .5;
}

double magikDefault2(int min, int max, double height) {
  return (min + max).toDouble() * height * .03;
}

double magikDefault3(int min, int max, double height, double cone) {
  return (min + max).toDouble() * height * .02 * 1 / cone;
}
