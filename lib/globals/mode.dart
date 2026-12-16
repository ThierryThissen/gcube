import 'dart:io';
import 'package:gcube3/globals/log.dart' as log;
import 'package:gcube3/globals/mem.dart' as mem;
import 'package:gcube3/globals/tree_list.dart';
import 'package:gcube3/tools/gcube_project.dart';
import 'package:path_provider/path_provider.dart';

bool _init = false;
bool get init => _init;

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
bool exportWindowOpen = false;
bool equationWindowOpen = false;
bool createProject = false;

String equationType = "none";
String get equationOwner => GcubeProject.getEquationOwner(equationType);
bool get useDangelieEquations => equationOwner == 'dagnelie';
bool get useJustinEquations => equationOwner == 'justin';

String exportType = "csv";
bool addObservationNrToExport = true;
bool addUUIDToExport = false;

String dataFolder = "";
String pathExternalStorage = "";

UserTreeList userTree = UserTreeList();

bool otherWindowsOpen(GCubeWindows it) {
  List<GCubeWindows> windows = [];
  for (GCubeWindows window in GCubeWindows.values) {
    if (window != it) windows.add(window);
  }
  for (GCubeWindows window in windows) {
    switch (window) {
      case GCubeWindows.projectWindow:
        if (projectWindowOpen) {
          return true;
        }
        break;
      case GCubeWindows.encoderWindow:
        if (encoderWindowOpen) {
          return true;
        }
        break;
      case GCubeWindows.settingsWindow:
        if (settingsWindowOpen) {
          return true;
        }
        break;
      case GCubeWindows.gCubeSettingsWindow:
        if (gcubeSettingsWindowOpen) {
          return true;
        }
        break;
      case GCubeWindows.exportWindow:
        if (exportWindowOpen) {
          return true;
        }
        break;
      case GCubeWindows.equationWindow:
        if (equationWindowOpen) {
          return true;
        }
        break;
    }
  }
  return false;
}

enum GCubeWindows { projectWindow, encoderWindow, settingsWindow, gCubeSettingsWindow, exportWindow, equationWindow }

void serialize() {
  mem.setStr("${GcubeProject.selected.id}.exportType", exportType);
  mem.setBool("${GcubeProject.selected.id}.addObservationNrToExport", addObservationNrToExport);
  mem.setBool("${GcubeProject.selected.id}.addUUIDToExport", addUUIDToExport);
}

void deserialize() {
  exportType = mem.getStr('${GcubeProject.selected.id}.exportType') == "_empty_" ? "csv" : mem.getStr('${GcubeProject.selected.id}.exportType');
  addObservationNrToExport = mem.getBool('${GcubeProject.selected.id}.addObservationNrToExport');
  addUUIDToExport = mem.getBool('${GcubeProject.selected.id}.addUUIDToExport');
  userTree = UserTreeList.deserialize();
}

void initMode() async {
  Directory docDir = await getApplicationDocumentsDirectory();
  dataFolder = docDir.path;

  Directory? externalStorage = await getDownloadsDirectory();
  if (externalStorage != null && await externalStorage.exists()) {
    pathExternalStorage = externalStorage.path;
    log.print("external directory : $pathExternalStorage");
  } else {
    pathExternalStorage = dataFolder;
    log.print("get app document dir instead of download directory");
  }

  _init = true;
}
