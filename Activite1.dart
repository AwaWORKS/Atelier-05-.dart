void main() {
  try {
    var res = 12 / 0;
    print(res);
  } catch (e) {
    print('division impossible');
  } finally {
    print('le programme est terminer');
  }
}
