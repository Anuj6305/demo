import 'dart:io';

void main() {
  var files = [
    'assets/images/recipe_1.svg',
    'assets/images/recipe_2.svg',
    'assets/images/recipe_3.svg',
    'assets/images/recipe_4.svg',
    'assets/images/recipe_5.svg',
    'assets/json/recipes.json'
  ];

  for (var file in files) {
    var f = File(file);
    if (f.existsSync()) {
      print('✅ Found: $file (${f.lengthSync()} bytes)');
    } else {
      print('❌ Missing: $file');
    }
  }
}
