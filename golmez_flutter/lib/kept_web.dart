import 'dart:js_interop';

import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

@JS('isSecureContext')
external bool get _secure;

@JS('localStorage')
external _Box get _box;

extension type _Box(JSObject _) implements JSObject {
  external String? getItem(String key);
  external void setItem(String key, String value);
  external void removeItem(String key);
}

/// Browsers lock their safe on a plain http page, which is how a phone opens
/// the app from the computer it is built on. Online the page is https and
/// this is null.
KeyValueStorage? plainStorage() => _secure ? null : _Plain();

class _Plain implements KeyValueStorage {
  @override
  Future<String?> get(String key) async => _box.getItem(key);
  @override
  Future<void> set(String key, String? value) async =>
      value == null ? _box.removeItem(key) : _box.setItem(key, value);
}
