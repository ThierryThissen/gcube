Map<int, List<int>> classesDbh = {};

void initDbh(int n) {
  int min = 10;
  int intervall = 1;
  for (int i = 0; i < n; i += intervall) {
    classesDbh[i] = [min + i];
  }
}
