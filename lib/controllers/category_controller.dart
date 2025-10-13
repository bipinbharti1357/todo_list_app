import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/category.dart';

class CategoryController extends GetxController {
  var categories = <Category>[].obs;
  final storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    List? stored = storage.read<List>('categories');
    if (stored != null) {
      categories.value = stored.map((e) => Category.fromJson(e)).toList();
    } else {
      // Default categories
      categories.addAll([
        Category(name: 'Work', image: 'assets/icons/work.png'),
        Category(name: 'Personal', image: 'assets/icons/personal.png'),
        Category(name: 'Shopping', image: 'assets/icons/shopping.png'),
      ]);
      saveToStorage();
    }

    ever(categories, (_) => saveToStorage());
  }

  void addCategory(String name, String image) {
    categories.add(Category(name: name, image: image));
  }

  void deleteCategory(int index) {
    categories.removeAt(index);
  }

  void saveToStorage() {
    storage.write('categories', categories.map((e) => e.toJson()).toList());
  }
}
