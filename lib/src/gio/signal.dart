import 'dart:ffi';
import 'package:ffi/ffi.dart';

import 'package:glaston/src/gtk.dart';

typedef g_signal_connect_data_func = Void Function(
  Pointer<Void>,
  Pointer<Utf8>,
  Pointer<Void>,
  Pointer<Void>,
  Pointer<Void> destroyData,
  Int32 flags,
);
typedef GSignalConnectData = void Function(
  Pointer<Void>,
  Pointer<Utf8>,
  Pointer<Void>,
  Pointer<Void>,
  Pointer<Void> destroyData,
  int flags,
);

void _gSignalConnectData(
  Pointer<Void> application,
  String name,
  Pointer<NativeFunction> callback,
  Pointer<Void> data,
  Pointer<NativeFunction> destroyData,
  int flags,
) {
  final f = gtk.lookupFunction<g_signal_connect_data_func, GSignalConnectData>(
    'g_signal_connect_data',
  );
  f(application, name.toNativeUtf8(), callback as Pointer<Void>, data, destroyData as Pointer<Void>, flags);
}

typedef GCallback = Void Function();
typedef GSignalCallback = Void Function(Pointer<Void>, Pointer<Void>);

void gSignalConnect(
  Pointer<Void> application,
  String name,
  Pointer<NativeFunction> callback,
  Pointer<Void> data,
) {
  _gSignalConnectData(application, name, callback, data, nullptr, 0);
}

void gSignalConnectSwapped(
  Pointer<Void> application,
  String name,
  Pointer<NativeFunction> callback,
  Pointer<Void> data,
) {
  _gSignalConnectData(application, name, callback, data, nullptr, 2);
}
