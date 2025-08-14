import 'package:glaston/glaston.dart';

class MyApp extends GtkApplication {
  MyApp() : super('com.example.myapp') {
    onActivate.listen(_onActivate);
  }

  void _onActivate(GtkApplicationEvent event) {
    final window = MyWindow(this);
    window.present();
  }

  @override
  int run([List<String>? args]) {
    final status = super.run(args);
    destroy();
    return status;
  }
}

class MyWindow extends GtkApplicationWindow {
  late GtkLabel label;

  MyWindow(super.app) : super.fromGtkApplication() {
    title = 'My Window';
    defaultSize = Size(400, 300);

    label = GtkLabel('Hello, World!');
    label.addCssClass("title-1");

    setChild(label);
  }
}

void main() {
  initGtk();

  final app = MyApp();

  app.run();
}
