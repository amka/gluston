import 'package:glaston/glaston.dart';
import 'package:glaston/src/gtk/application_window.dart';
import 'package:glaston/src/gtk/label.dart';
import 'package:glaston/src/gtk/window.dart';

void main(List<String> args) {
  initGtk();

  // Initialize Glaston
  final app = GtkApplication('com.example.myapp');

  app.onActivate.listen((event) {
    // Handle application activation
    print('Application activated: ${event.application.nativePointer}');
    final window = GtkApplicationWindow.fromGtkApplication(event.application);

    window.title = 'Glaston';
    window.defaultSize = Size(800, 600);

    final label = GtkLabel('Hello, World!');
    label.addCssClass("title-1");
    window.setChild(label);

    window.present();
  });

  app.run(args: args);
}
