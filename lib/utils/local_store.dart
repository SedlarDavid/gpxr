import 'local_store_stub.dart'
    if (dart.library.js_interop) 'local_store_web.dart'
    as impl;

/// Minimal key-value persistence seam over the browser's localStorage.
///
/// The conditional import resolves to the real localStorage on web and
/// to an in-memory map on the Dart VM, so consumers like [AppLocale]
/// stay unit-testable without a browser runtime.
abstract interface class LocalStore {
  String? get(String key);
  void set(String key, String value);
}

LocalStore createLocalStore() => impl.createLocalStore();
