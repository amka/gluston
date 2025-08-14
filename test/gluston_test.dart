import 'package:glaston/glaston.dart';
import 'package:test/test.dart';

void main() {
  setUp(() {
    initGtk();
  });

  test('init Application', () {
    final app = GtkApplication('com.example.myapp');
    expect(app, isNotNull);
  });

}
