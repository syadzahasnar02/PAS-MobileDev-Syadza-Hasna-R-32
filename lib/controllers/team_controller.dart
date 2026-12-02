import 'package:pas_flutter/models/team_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class TeamController extends GetxController {
  var listTeam = Rxn<PremierLeagueModel>();
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getData();
  }

  void getData() async {
    try {
      isLoading.value = true;
      final url = Uri.parse("https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League");
      final response = await http.get(url);

      isLoading.value = false;

      if (response.statusCode == 200) {
        listTeam.value = premierLeagueModelFromJson(response.body);
      } else {
        Get.snackbar("Gagal", "Cek internet connection");
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("gagal", e.toString());
      print("error " + e.toString());
    }
  }
}
