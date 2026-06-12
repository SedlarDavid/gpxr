import 'package:web/web.dart' as web;

import 'local_store.dart';

LocalStore createLocalStore() => _WebLocalStore();

class _WebLocalStore implements LocalStore {
  @override
  String? get(String key) => web.window.localStorage.getItem(key);

  @override
  void set(String key, String value) =>
      web.window.localStorage.setItem(key, value);
}
