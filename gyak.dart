void main() {
  print(headTail("alma"));
  print(headTail("ablak"));
  print(evenFizz(4));
  print(evenFizz(15));
  print(evenFizz(20));
  print(evenFizz(23));

  print(likeFibo(0));
  print(likeFibo(1));
  print(likeFibo(2));
  print(likeFibo(3));
  print(likeFibo(10));

  print(vowelsLower("alma"));
  print(vowelsLower("ablak"));
}

String headTail(String txt) {
  if (txt.length <= 1) return txt;
  String first = txt[0];
  String last = txt[txt.length - 1];
  String middle = txt.substring(1, txt.length - 1);
  return last + middle + first;
}

String evenFizz(int number) {
  bool ketto = number % 2 == 0;
  bool ot = number % 5 == 0;

  if (ketto && ot) {
    return "EvenFizz";
  } else if (ketto) {
    return "Even";
  } else if (ot) {
    return "Fizz";
  } else {
    return number.toString();
  }
}

List<int> likeFibo(int number) {
  List<int> result = [];
  for (int i = 0; i < number; i++) {
    if (i < 3) {
      result.add(1);
    } else {
      result.add(result[i - 1] + result[i - 3]);
    }
  }
  return result;
}

String vowelsLower(String txt) {
  String szoveg = "aáeéiíoóuúüűöőAÁEÉÍIOÓUÚÜŰÖŐ";
  String result = "";

  for (int i = 0; i < txt.length; i++) {
    String ch = txt[i];
    if (szoveg.contains(ch)) {
      result += ch.toLowerCase();
    } else {
      result += ch.toUpperCase();
    }
  }
  return result;
}
