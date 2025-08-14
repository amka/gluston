import 'dart:async';
import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:glaston/glaston.dart';
import 'package:glaston/src/gtk.dart';

final class NativeGtkApplication extends Struct {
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

typedef gtk_application_new_func =
    Pointer<NativeGtkApplication> Function(Pointer<Utf8>, Int32);
typedef GtkApplicatNew =
    Pointer<NativeGtkApplication> Function(Pointer<Utf8>, int);

Pointer<NativeGtkApplication> gtkApplicationNew(
  String applicationId,
  GApplicationFlags flags,
) {
  final f = gtk.lookupFunction<gtk_application_new_func, GtkApplicatNew>(
    'gtk_application_new',
  );
  return f(applicationId.toNativeUtf8(), flags.value);
}

class GtkApplicationEvent {
  final GtkApplication application;
  final Pointer<Void> userData;

  const GtkApplicationEvent(this.application, this.userData);
}

final _gtkApplicationOnActivateController =
    StreamController<GtkApplicationEvent>(sync: true);

void _onGtkApplicationActivate(
  Pointer<NativeGtkApplication> application,
  Pointer<Void> userData,
) {
  _gtkApplicationOnActivateController.add(
    GtkApplicationEvent(GtkApplication.fromNative(application), userData),
  );
}

class GtkApplication {
  final Pointer<NativeGtkApplication> nativePointer;

  GtkApplication.fromNative(this.nativePointer);

  GtkApplication(
    String applicationId, {
    GApplicationFlags flags = GApplicationFlags.flagsNone,
  }) : nativePointer = gtkApplicationNew(applicationId, flags).cast() {
    gSignalConnect(
      nativePointer.cast(),
      'activate',
      Pointer.fromFunction<
        Void Function(Pointer<NativeGtkApplication>, Pointer<Void>)
      >(_onGtkApplicationActivate),
      nullptr,
    );
  }

  Stream<GtkApplicationEvent> get onActivate =>
      _gtkApplicationOnActivateController.stream.where(
        (event) =>
            event.application.nativePointer.address == nativePointer.address,
      );

  int run({List<String> args = const []}) =>
      gApplicationRun(nativePointer.cast(), args);

  void destroy() => gObjectUnref(nativePointer.cast());
}
