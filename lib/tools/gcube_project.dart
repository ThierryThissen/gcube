import 'package:gcube3/globals/mem.dart' as mem;
import 'package:gcube3/globals/mode.dart' as mode;
import 'package:gcube3/tools/encoder_row.dart';
import 'package:uuid/uuid.dart';

class GcubeProject {
  bool? empty;

  GcubeProject() {
    empty = false;
    //id = Uuid.v4().toString();
  }
  GcubeProject.empty() {
    empty = true;
    name = "Empty Type";
    id = "0000-0000-0000-0000";
  }

  String name = "";
  String id = "";
  int equationType = 1;
  List<EncoderRow> trees = [];

  static GcubeProject? _selected;
  static bool get isNoneSelected => _selected == null;
  static bool get existsAtLeastOne => _projects.isNotEmpty;
  static int get nProjects => _projects.length;
  static List<GcubeProject> get allProjects => _projects.values.toList();

  static String addProject(String name, int equationType) {
    String id = Uuid().v4().toString();
    GcubeProject it = GcubeProject();
    it.name = name;
    it.id = id;
    it.equationType = equationType;
    it.serialize();
    return id;
  }

  static GcubeProject get selected => _selected ?? GcubeProject.empty();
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
      project.equationType = mem.getInt("$key.equationType");
      List<String> treeIds = mem.getList("$key.trees");
      for (String id in treeIds) {
        project.trees.add(EncoderRow.deserialize(key, id));
      }
      that[key] = project;
    }
    return that;
  }();

  void serialize() {
    mem.setBool("$id.empty", empty ?? true);
    mem.setStr("$id.id", id);
    mem.setStr("$id.name", name);
    mem.setInt("$id.equationType", equationType);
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
