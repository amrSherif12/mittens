String camelToSnake(String input) {
  final regex = RegExp(r'(?<!^)([A-Z])');
  return input.replaceAllMapped(
    regex,
    (match) => '_${match.group(1)!.toLowerCase()}',
  );
}

String snakeToCamel(String input) {
  final parts = input.split('_');
  return parts.first +
      parts.skip(1).map((w) => w[0].toUpperCase() + w.substring(1)).join();
}

dynamic convertKeysToSnake(dynamic data) {
  if (data is List) {
    return data.map(convertKeysToSnake).toList();
  }

  if (data is Map<String, dynamic>) {
    return data.map(
      (key, value) => MapEntry(camelToSnake(key), convertKeysToSnake(value)),
    );
  }

  return data;
}

dynamic convertKeysToCamel(dynamic data) {
  if (data is List) {
    return data.map(convertKeysToCamel).toList();
  }

  if (data is Map<String, dynamic>) {
    return data.map(
      (key, value) => MapEntry(snakeToCamel(key), convertKeysToCamel(value)),
    );
  }

  return data;
}
