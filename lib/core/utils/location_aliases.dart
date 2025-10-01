/// Canonical mapping for 台／臺 aliases used during location normalization.
const Map<String, String> kAliasToCanonical = <String, String>{
  '台北市': '臺北市',
  '台中市': '臺中市',
  '台南市': '臺南市',
  '台東縣': '臺東縣',
  '台東市': '臺東市',
  '台灣': '臺灣',
};

/// Returns the canonical (臺) value when the provided [value] is a known alias.
String canonicalizeTaiVariants(String value) {
  return kAliasToCanonical[value] ?? value;
}
