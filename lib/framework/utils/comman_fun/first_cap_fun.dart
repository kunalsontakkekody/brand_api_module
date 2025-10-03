String capFirstLetter({required String str}) {
  if (str.isEmpty) {
    return str;
  } else if (str.length == 1) {
    return str.toUpperCase();
  }
  return "${str[0].toUpperCase()}${str.substring(1)}";
}
