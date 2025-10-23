extension GetItemOrNull on Map {
  dynamic get(String key, {dynamic defaultValue}) {
    return containsKey(key) ? this[key] ?? defaultValue : defaultValue;
  }
}