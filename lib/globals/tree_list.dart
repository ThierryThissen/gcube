import 'package:gcube3/globals/essences.dart';
import 'package:gcube3/globals/mem.dart' as mem;
import 'package:gcube3/tools/gcube_project.dart';

class UserTreeList {
  List<String> list = [];

  UserTreeList() {
    for (String it in essences.keys) {
      list.add(it);
    }
  }

  UserTreeList.deserialize() {
    list = mem.getList('${GcubeProject.selected.id}.userTreeList');
    if (list.isEmpty) {
      for (String it in essences.keys) {
        list.add(it);
      }
    }
  }

  void serialize() {
    mem.setList("${GcubeProject.selected.id}.userTreeList", list);
  }
}
