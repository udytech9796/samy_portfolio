import 'package:web/web.dart' as web;

String? readLocal(String key) => web.window.localStorage.getItem(key);
void writeLocal(String key, String value) =>
    web.window.localStorage.setItem(key, value);
