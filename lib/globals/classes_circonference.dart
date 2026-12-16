Map<int, List<int>> classesPerimeter = {};

void initCirc(int n) {
  int min = 20;
  for (int i = 0; i < n; i++) {
    classesPerimeter[i] = [min + i * 10, min + i * 10 + 9];
  }
}
