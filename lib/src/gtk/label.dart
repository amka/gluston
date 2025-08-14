import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:glaston/src/gtk.dart';
import 'package:glaston/src/gtk/widget.dart';

final class NativeGtkLabel extends Struct {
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

typedef gtk_label_new_with_label_func =
    Pointer<NativeGtkLabel> Function(Pointer<Utf8>);
typedef GtkLabelNewWithLabel = Pointer<NativeGtkLabel> Function(Pointer<Utf8>);

Pointer<NativeGtkLabel> gtkLabelNewWithLabel(String label) {
  final f = gtk
      .lookupFunction<gtk_label_new_with_label_func, GtkLabelNewWithLabel>(
        'gtk_label_new',
      );
  return f(label.toNativeUtf8());
}

typedef gtk_label_set_label_func =
    Pointer<NativeGtkLabel> Function(Pointer<Utf8>);
typedef GtkLabelSetLabel = Pointer<NativeGtkLabel> Function(Pointer<Utf8>);

Pointer<NativeGtkLabel> gtkLabelSetLabel(String label) {
  final f = gtk.lookupFunction<gtk_label_set_label_func, GtkLabelSetLabel>(
    'gtk_label_set_label',
  );
  return f(label.toNativeUtf8());
}

class GtkLabel extends GtkWidget {
  GtkLabel.fromNative(super.nativePointer) : super.fromNative();

  GtkLabel(String label) : super.fromNative(gtkLabelNewWithLabel(label).cast());

  void setLabel(String label) {
    gtkLabelSetLabel(label);
  }

  String get label => nativePointer.cast<Utf8>().toDartString();

  set label(String newLabel) {
    setLabel(newLabel);
  }
}
