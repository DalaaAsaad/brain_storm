import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/models/communityresponse.dart';
import 'package:brain_storm/core/data/models/puzzlecommunity.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/ui/views/optionalpuzzle/OptionsPuzzleView.dart';
import 'package:get/get.dart';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';

class PuzzleCommunityController extends GetxController {
  var puzzleCommunity = <PuzzleCommunity>[].obs;
  var isLoading = false.obs;
  var star = false.obs;

  final AuthRepository _communityRepo = AuthRepository();
  final SharedPrfrenceRepository _prefs = SharedPrfrenceRepository();

  final Community community;

  PuzzleCommunityController({required this.community});

  @override
  void onInit() {
    super.onInit();
    fetchPuzzles();
  }

  void fetchPuzzles() async {
    isLoading.value = true;
    final token = _prefs.getToken();

    final result = await _communityRepo.getCommunityPuzzles(
      communityId: community.id,
      token: token,
    );

    result.fold(
      (error) {
        isLoading.value = false;
        Get.snackbar("Error", error);
      },
      (data) {
        puzzleCommunity.value = data;
        isLoading.value = false;
      },
    );
  }

  void openPuzzle(int puzzleId) async {
    final token = SharedPrfrenceRepository().getToken();
    BotToast.showLoading();

    final result = await AuthRepository().getPuzzleById(puzzleId, token);

    BotToast.closeAllLoading();

    result.fold(
      (error) => BotToast.showText(text: "❌ Error: $error"),
      (puzzleDetail) {
        Get.to(() => OptionPuzzleView(puzzleDetail: puzzleDetail));
      },
    );
  }
}
