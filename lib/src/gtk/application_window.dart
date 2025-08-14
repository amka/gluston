import 'dart:ffi';

import 'package:glaston/src/gtk.dart';
import 'package:glaston/src/gtk/application.dart';
import 'package:glaston/src/gtk/window.dart';

final class NativeGtkApplicationWindow extends Struct {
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

typedef gtk_application_window_new_func =
    Pointer<NativeGtkApplicationWindow> Function(Pointer<NativeGtkApplication>);
typedef GtkApplicationWindowNew =
    Pointer<NativeGtkApplicationWindow> Function(Pointer<NativeGtkApplication>);

typedef gtk_window_present_func = Void Function(Pointer<Void>);
typedef GtkWindowPresent = void Function(Pointer<Void>);

Pointer<NativeGtkApplicationWindow> gtkApplicationWindowNew(
  Pointer<NativeGtkApplication> application,
) {
  final f = gtk
      .lookupFunction<gtk_application_window_new_func, GtkApplicationWindowNew>(
        'gtk_application_window_new',
      );
  return f(application);
}

class GtkApplicationWindow extends GtkWindow {
  GtkApplicationWindow.fromNative(
    Pointer<NativeGtkApplicationWindow> nativePointer,
  ) : super.fromNative(nativePointer.cast());

  GtkApplicationWindow.fromGtkApplication(GtkApplication application)
    : super.fromNative(
        gtkApplicationWindowNew(application.nativePointer.cast()).cast(),
      );

  void present() {
    final f = gtk.lookupFunction<gtk_window_present_func, GtkWindowPresent>(
      'gtk_window_present',
    );
    f(nativePointer.cast());
  }
}
