/// 台／臺別名的對照表，供地名正規化使用。
const Map<String, String> kAliasToCanonical = <String, String>{
  '台北市': '臺北市',
  '台中市': '臺中市',
  '台南市': '臺南市',
  '台東縣': '臺東縣',
  '台東市': '臺東市',
  '台灣': '臺灣',
};

/// 若輸入命中別名，回傳對應的正體（臺）。
String canonicalizeTaiVariants(String value) {
  return kAliasToCanonical[value] ?? value;
}
