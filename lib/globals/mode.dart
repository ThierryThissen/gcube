import 'package:gcube3/globals/mem.dart' as mem;
import 'package:gcube3/tools/gcube_project.dart';

bool debugScanlines = false;
bool debugInfo = false;
bool keyboardExpanded = false;
bool web = false;
bool mobile = false;
bool square = false;
bool tablet = false;
bool projectWindowOpen = true;
bool encoderWindowOpen = false;
bool settingsWindowOpen = false;
bool gcubeSettingsWindowOpen = false;
bool createProject = false;

String exportType = "csv";
bool addObservationNrToExport = true;
bool addUUIDToExport = false;

void serialize() {
  mem.setStr("${GcubeProject.selected.id}.exportType", exportType);
  mem.setBool("${GcubeProject.selected.id}.addObservationNrToExport", addObservationNrToExport);
  mem.setBool("${GcubeProject.selected.id}.addUUIDToExport", addUUIDToExport);
}

void deserialize() {
  exportType = mem.getStr('${GcubeProject.selected.id}.exportType') == "_empty_" ? "csv" : mem.getStr('${GcubeProject.selected.id}.exportType');
  addObservationNrToExport = mem.getBool('${GcubeProject.selected.id}.addObservationNrToExport');
  addUUIDToExport = mem.getBool('${GcubeProject.selected.id}.addUUIDToExport');
}
