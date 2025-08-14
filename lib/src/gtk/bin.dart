import 'dart:ffi';

import 'package:glaston/src/gtk/container.dart';

final class NativeGtkBin extends Struct {
  @Int64()
  external int gType;

  @Int64()
  external int gFlags;

  @Int64()
  external int gRefCount;

  @Int64()
  external int gWeakRefCount;

  @Int64()
  external int gUserData;
}

class GtkBin extends GtkContainer {
  GtkBin.fromNative(Pointer<NativeGtkBin> nativePointer) : super.fromNative(nativePointer.cast());
}