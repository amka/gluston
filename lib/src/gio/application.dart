import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:glaston/src/gtk.dart';

typedef g_application_run_func =
    Int32 Function(Pointer<Void>, Int32, Pointer<Pointer<Utf8>>);
typedef GApplicatRun = int Function(Pointer<Void>, int, Pointer<Pointer<Utf8>>);

//  TODO: we should pass args here
int gApplicationRun(Pointer<Void> application, List<String> args) {
  final f = gtk.lookupFunction<g_application_run_func, GApplicatRun>(
    'g_application_run',
  );

  // Allocate memory for the array of pointers
  final Pointer<Pointer<Utf8>> cStringsArray = calloc<Pointer<Utf8>>(args.length);

  // Convert each Dart string to C string and populate the array
  for (int i = 0; i < args.length; i++) {
    cStringsArray[i] = args[i].toNativeUtf8();
  }

  // Now, you can pass cStringsArray to your C function
  // processStrings(cStringsArray, dartStrings.length);

  // Don't forget to free the allocated memory!
  for (int i = 0; i < args.length; i++) {
    calloc.free(cStringsArray[i]);
  }
  // calloc.free(cStringsArray);
  return f(application.cast<Void>(), args.length, cStringsArray);
}
