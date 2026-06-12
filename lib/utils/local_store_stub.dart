import 'local_store.dart';

LocalStore createLocalStore() => InMemoryLocalStore();

/// VM-side stand-in for localStorage; also used directly by unit tests
/// to seed and inspect persisted values.
class InMemoryLocalStore implements LocalStore {
  final Map<String, String> values = {};

  @override
  String? get(String key) => values[key];

  @override
  void set(String key, String value) => values[key] = value;
}
