int _sumArray(List<int> l) => l.length == 1 ? l.removeLast() : l.removeLast() + _sumArray(l);
double _sumArrayD(List<double> l) => l.length == 1 ? l.removeLast() : l.removeLast() + _sumArrayD(l);
dynamic sumArray(List<dynamic> l) {
  if (l.isEmpty){return 0.0;}
  switch (l[0].runtimeType) {
    case (int):
      return _sumArray(l.cast<int>().toList());
    case (double):
      return _sumArrayD(l.cast<double>().toList());
    default:
      return 0.0;
  }
}
