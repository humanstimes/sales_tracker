import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CoinController extends GetxController {
  RxInt coins = 5.obs;

  @override
  void onInit() {
    super.onInit();
    loadCoins();
  }

  Future<void> loadCoins() async {
    final prefs = await SharedPreferences.getInstance();
    coins.value = prefs.getInt('coins') ?? 5;
  }

  Future<void> addCoins(int amount) async {
    coins.value += amount;
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('coins', coins.value);
  }

  Future<void> spendCoins(int amount) async {
    if (coins.value >= amount) {
      coins.value -= amount;
      final prefs = await SharedPreferences.getInstance();
      prefs.setInt('coins', coins.value);
      print("Success, You spent $amount coins 💰");
    } else {
      print("Not Enough Coins,+ You need more coins!");
    }
  }
}
