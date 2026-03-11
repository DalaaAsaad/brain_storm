import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/models/answer_repository.dart';
import 'package:brain_storm/core/data/models/puzzle_response.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/ui/shared/shared_widget/bottoastdesign.dart';
import 'package:brain_storm/ui/views/main_view/communities/communities_details/communities_details.dart';
import 'package:brain_storm/ui/views/optionalpuzzle/OptionsPuzzleView.dart';
import 'package:brain_storm/ui/views/Fillpuzzleview.dart/FillPuzzleView.dart';
import 'package:get/get.dart';

import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';

class HomeViewController extends GetxController {
  var puzzles = <AllPuzzle>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var star = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPuzzles();
  }

  void fetchPuzzles() async {
    isLoading.value = true;
    errorMessage.value = '';
    String token = SharedPrfrenceRepository().getToken();

    final result = await AuthRepository().getPuzzles(token);
    result.fold(
      (error) {
        errorMessage.value = error;
        isLoading.value = false;
      },
      (data) {
        puzzles.value = data;
        isLoading.value = false;
      },
    );
  }

  void openPuzzle(int puzzleId) async {
    isLoading.value = true;
    String token = SharedPrfrenceRepository().getToken();
    print(token);

    final result = await AuthRepository().getPuzzleById(puzzleId, token);
    result.fold(
      (error) {
        errorMessage.value = error;
        isLoading.value = false;
      },
      (data) {
        print("Puzzle: ${data.puzzle.votesDown}");
        print("Puzzle: ${data.puzzle.votesUp}");
        isLoading.value = false;

        if (data.puzzle.isOptions) {
          Get.to(() => OptionPuzzleView(puzzleDetail: data));
        } else {
          Get.to(() => FillPuzzleView(puzzleDetail: data));
        }
      },
    );
  }
}
