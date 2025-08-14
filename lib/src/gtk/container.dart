import 'dart:ffi';

import 'package:glaston/src/gtk.dart';
import 'package:glaston/src/gtk/widget.dart';

final class NativeGtkContainer extends Struct {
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

typedef gtk_container_add_func =
    Pointer<Void> Function(Pointer<NativeGtkWidget>, Pointer<NativeGtkWidget>);
typedef GtkContainerAdd =
    Pointer<Void> Function(Pointer<NativeGtkWidget>, Pointer<NativeGtkWidget>);

Pointer<Void> gtkContainerAdd(
  Pointer<NativeGtkWidget> window,
  Pointer<NativeGtkWidget> child,
) {
  final f = gtk.lookupFunction<gtk_container_add_func, GtkContainerAdd>(
    'gtk_container_add',
  );
  return f(window, child);
}

class GtkContainer extends GtkWidget {
  GtkContainer.fromNative(Pointer<NativeGtkContainer> nativePointer)
    : super.fromNative(nativePointer.cast());

  void add(GtkWidget widget) {
    gtkContainerAdd(nativePointer, widget.nativePointer);
  }
}
