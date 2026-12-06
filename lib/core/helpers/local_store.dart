// Tiny key/value store: browser localStorage on web, memory elsewhere.
export 'local_store_stub.dart'
    if (dart.library.js_interop) 'local_store_web.dart';
