# Glaston

Glaston is a sample command-line application demonstrating FFI bindings for GTK4 in Dart.

## Features

- GTK4 window creation and management
- GIO application lifecycle integration
- FFI-based bindings for GTK4 widgets (Window, Label, Container, etc.)

## Getting Started

### Prerequisites

- Dart SDK >= 3.8
- GTK4 development libraries installed (e.g., `libgtk-4.so`)

### Installation

Clone the repository and run:

```sh
dart pub get
```

## Usage

To run the sample application:

```sh
dart run
```

This will launch a GTK4 window with a label.

## Project Structure

- `bin/`: Entry point for the application
- `lib/`: FFI bindings and widget abstractions
- `test/`: Unit tests
- `ffigen.yaml`: Configuration for generating FFI bindings

## Example

```dart
import 'package:glaston/glaston.dart';
import 'package:glaston/src/gtk/application_window.dart';
import 'package:glaston/src/gtk/label.dart';

void main(List<String> args) {
  initGtk();

  final app = GtkApplication('com.example.myapp');
  
  app.onActivate.listen((event) {
    final window = GtkApplicationWindow.fromGtkApplication(event.application);
    window.title = 'Glaston';
    window.defaultSize = Size(800, 600);
    final label = GtkLabel('Hello, Glaston!');
    label.addCssClass("title-1");
    window.setChild(label);
    window.present();
  });
  
  app.run(args: args);
}
```

## License

MIT

## See Also

- [ffi](https://pub.dev/packages/ffi)
- [GTK4](https://gtk.org/)
