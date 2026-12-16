import 'package:gcube3/globals/classes_circonference.dart';
import 'package:gcube3/globals/classes_dbh.dart';
import 'package:gcube3/globals/mem.dart' as mem;
import 'package:gcube3/globals/mode.dart' as mode;
import 'package:gcube3/tools/encoder_row.dart';
import 'package:uuid/uuid.dart';

class GcubeProject {
  bool? empty;

  static final GcubeProject selfEmptyType = GcubeProject.empty();

  GcubeProject() {
    empty = false;
  }
  GcubeProject.empty() {
    empty = true;
    name = "Empty Type";
    id = "0000-0000-0000-0000";
  }

  String name = "";
  String id = "";
  int nInputs = 1;
  List<EncoderRow> trees = [];

  String _equationType = "none";
  String get equationType => _equationType;
  set equationType(String type) => mode.equationType = _equationType = type;
  
  static GcubeProject? _selected;
  static bool get isNoneSelected => _selected == null;
  static bool get existsAtLeastOne => _projects.isNotEmpty;
  static int get nProjects => _projects.length;
  static List<GcubeProject> get allProjects => _projects.values.toList();

  static String addProject(String name, String equationType) {
    String id = Uuid().v4().toString();
    GcubeProject it = GcubeProject();
    it.name = name;
    it.id = id;
    it.equationType = equationType;
    it.nInputs = getNInputs(equationType);
    it.serialize();
    return id;
  }

  static GcubeProject get selected => _selected ?? selfEmptyType;
  static set selected(GcubeProject it) => {_selected = it, mode.deserialize()};
  static bool validId(String it) => _projects.keys.contains(it);

  static Map<String, GcubeProject> get _projects => () {
    List<String> it = mem.getList("projects");
    Map<String, GcubeProject> that = {};
    for (String key in it) {
      GcubeProject project = GcubeProject();
      project.empty = mem.getBool("$key.empty");
      project.name = mem.getStr("$key.name");
      project.id = mem.getStr("$key.id");
      project.equationType = mem.getStr("$key.equationType");
      project.nInputs = getNInputs(project.equationType);
      List<String> treeIds = mem.getList("$key.trees");
      for (String id in treeIds) {
        project.trees.add(EncoderRow.deserialize(key, id));
      }
      that[key] = project;
    }
    return that;
  }();

  static int getNInputs(String type) {
    switch (type) {
      case 'dagnelie1':
      case 'justin1':
        return 1;
      case 'dagnelie2':
      case 'justin2':
        return 2;
      case 'dagnelie3':
        return 3;
      default:
        return 2;
    }
  }

  static String getEquationOwner(String type) {
    switch (type) {
      case 'justin1':
      case 'justin2':
        return "justin";
      case 'dagnelie1':
      case 'dagnelie2':
      case 'dagnelie3':
      default:
        return "dagnelie";
    }
  }

  Map<int, List<int>> get widthMeasure => getEquationOwner(equationType) == "justin" ? classesDbh : classesPerimeter;

  void serialize() {
    mem.setBool("$id.empty", empty ?? true);
    mem.setStr("$id.id", id);
    mem.setStr("$id.name", name);
    mem.setStr("$id.equationType", equationType);
    mem.setList("projects", () {
      return (validId(id) ? mem.getList("projects") : mem.getList("projects") + [id]);
    }());
    mem.setList("$id.trees", () {
      List<String> allTrees = [];
      for (EncoderRow it in trees) {
        allTrees.add(it.id);
      }
      return allTrees;
    }());
    mode.serialize();
  }

  void serializeTrees() {
    mem.setList("$id.trees", () {
      List<String> it = [];
      for (EncoderRow row in trees) {
        it.add(row.id);
        row.serialize(id);
      }
      return it;
    }());
  }

  void deleteProject() {
    mem.setList("projects", () {
      return (validId(id)
          ? mem.getList("projects").where((String it) {
              return it != id;
            }).toList()
          : mem.getList("projects"));
    }());
    mem.remove("$id.empty");
    mem.remove("$id.id");
    mem.remove("$id.name");
    mem.remove("$id.equationType");
    mem.remove("$id.trees");

    _selected = null;
  }
}
