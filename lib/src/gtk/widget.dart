import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:glaston/src/gtk.dart';

final class NativeGtkWidget extends Struct {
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

// gtk_widget_show_all
typedef gtk_widget_show_all_func = Void Function(Pointer<NativeGtkWidget>);
typedef GtkWidgetShowAll = void Function(Pointer<NativeGtkWidget>);

void gtkWidgetShowAll(Pointer<NativeGtkWidget> window) {
  final f = gtk.lookupFunction<gtk_widget_show_all_func, GtkWidgetShowAll>(
    'gtk_widget_show_all',
  );
  f(window);
}

// gtk_widget_add_css_class
typedef gtk_widget_add_css_class_func =
    Void Function(Pointer<NativeGtkWidget>, Pointer<Utf8>);
typedef GtkWidgetAddCssClass =
    void Function(Pointer<NativeGtkWidget>, Pointer<Utf8>);

class GtkWidget {
  final Pointer<NativeGtkWidget> nativePointer;

  GtkWidget.fromNative(this.nativePointer);

  void show() {
    gtkWidgetShowAll(nativePointer);
  }

  void addCssClass(String className) {
    final f = gtk
        .lookupFunction<gtk_widget_add_css_class_func, GtkWidgetAddCssClass>(
          'gtk_widget_add_css_class',
        );
    f(nativePointer, className.toNativeUtf8());
  }
}
