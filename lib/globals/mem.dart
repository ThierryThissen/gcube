import 'package:gcube3/globals/log.dart' as log;
import 'package:shared_preferences/shared_preferences.dart';

SharedPreferences? shared;

void initMem() async => shared = await SharedPreferences.getInstance();

void setBool(String key, bool value) => shared!.setBool(key, value);
void setInt(String key, int value) => shared!.setInt(key, value);
void setStr(String key, String value) => shared!.setString(key, value);
void setList(String key, List<String> value) => shared!.setStringList(key, value);
void setFloat(String key, double value) => shared!.setDouble(key, value);

bool getBool(String key) => shared!.getBool(key) ?? false;
int getInt(String key) => shared!.getInt(key) ?? -666;
String getStr(String key) => shared!.getString(key) ?? "_empty_";
List<String> getList(String key) => shared == null
    ? () {
        log.print("Warning! package shared_preferences was not initialized.");
        return <String>[];
      }()
    : shared!.getStringList(key) ?? <String>[];
double getFloat(String key) => shared!.getDouble(key) ?? double.nan;
void remove(String id) => shared!.containsKey(id) ? shared!.remove(id) : () => log.print("Error! Cannot remove object with id: $id. Id not found!");
