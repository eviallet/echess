class Move {
  static String encode(int r, int c) => String.fromCharCode('a'.codeUnits[0] + c) + r.toString();

  static List<int> decode(String s) => List.from([s[0].codeUnits[0] - 'a'.codeUnits[0], 8 - int.parse(s[1])]);

  int r;
  int c;
  String s;

  Move({int r, int c, String s}) {
    if (s == null) {
      this.r = r;
      this.c = c;
      this.s = Move.encode(r, c);
    } else {
      List<int> rc = Move.decode(s);
      this.c = rc[0];
      this.r = rc[1];
      this.s = s;
    }
  }
}
