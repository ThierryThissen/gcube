import 'package:gcube3/globals/classes_circonference.dart';
import 'package:gcube3/globals/classes_dbh.dart';
import 'package:gcube3/globals/equations_and_stuff.dart';
import 'package:gcube3/globals/log.dart' as log;
import 'package:gcube3/globals/mem.dart' as mem;
import 'package:gcube3/tools/gcube_project.dart';
import 'package:uuid/v4.dart';
import 'package:gcube3/globals/equations_and_stuff.dart' as eq;

class EncoderRow {
  bool? empty;
  int perimeterclass;
  int observationNr;
  String essenceId = "";
  String id = "";
  double volume = 0;
  double height = 0;
  double angle = 0;
  double dbh = 0;
  String equationType = "justin1";

  EncoderRow(
    this.essenceId,
    this.perimeterclass,
    this.observationNr, {
    this.height = 0,
    this.angle = 0,
    this.dbh = 0,
    this.equationType = "justin1",
  }) {
    empty = false;
    id = UuidV4().generate();
    volume = computeVolume();
  }

  EncoderRow.empty({this.perimeterclass = -1, this.observationNr = -1, this.height = -1, this.angle = -1}) {
    empty = true;
    essenceId = "Empty Type";
    id = "0000-0000-0000-0000";
    observationNr = -1;
    volume = -1;
  }

  EncoderRow.fromMem(
    this.id,
    this.empty,
    this.essenceId,
    this.perimeterclass,
    this.observationNr,
    this.height,
    this.angle,
    this.volume,
    this.equationType,
  );

  double computeVolume() {
    double measure = GcubeProject.getEquationOwner(equationType) == 'justin'
        ? (classesDbh[perimeterclass]![0]) * 1.0
        : (classesPerimeter[perimeterclass]![0] + classesPerimeter[perimeterclass]![1]) / 2.0;
    switch (equationType) {
      case 'dagnelie1':
        return eq.Dagnelie.computeDagnelie1(essenceId, measure);
      case 'dagnelie2':
        return eq.Dagnelie.computeDagnelie1E(essenceId, measure, height);
      case 'dagnelie3':
        return eq.Dagnelie.computeDagnelie2E(essenceId, measure, height);
      case 'justin1':
        return eq.Justin.computeTotalVolume(essenceId, measure, Jerome.calculateTotalHeight(essenceId, measure));
      case 'justin2':
        return eq.Justin.computeTotalVolume(essenceId, measure, height);
      default:
        log.print("Error: Cant find equation for type: $equationType");
        return eq.Dagnelie.computeDagnelie1(essenceId, measure);
    }
  }

  void serialize(String idProject) {
    mem.setBool("$idProject.$id.empty", empty ?? true);
    mem.setInt("$idProject.$id.perimeterClass", perimeterclass);
    mem.setInt("$idProject.$id.observationNr", observationNr);
    mem.setStr("$idProject.$id.id", id);
    mem.setStr("$idProject.$id.essenceId", essenceId);
    mem.setFloat("$idProject.$id.height", height);
    mem.setFloat("$idProject.$id.cone", angle);
    mem.setFloat("$idProject.$id.volume", volume);
    mem.setStr("$idProject.$id.equationType", equationType);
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
      mem.getFloat("$idProject.$id.volume"),
      mem.getStr("$idProject.$id.equationType"),
    );
  }
}
