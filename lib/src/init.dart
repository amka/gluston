import 'dart:ffi';

import 'package:glaston/src/gtk.dart';

void initGtk({String path = '/usr/lib64/libgtk-4.so'}) {
  gtk = DynamicLibrary.open(path);
}
