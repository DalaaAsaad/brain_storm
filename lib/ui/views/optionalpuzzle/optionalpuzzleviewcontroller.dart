import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/models/puzzledetailresponse.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:brain_storm/ui/shared/shared_widget/bottoastdesign.dart';
import 'package:brain_storm/ui/views/main_view/main_view.dart';
import 'package:get/get.dart';

class OptionalPuzzleViewController extends GetxController {
  Rxn<PuzzleWithSolutions> puzzleDetail = Rxn<PuzzleWithSolutions>();
  var selectedAnswer = Rxn<String>();
  var selectedSolutionId = Rxn<int>();
  var number1 = 0.obs;
  var number2 = 0.obs;
  var level;
  var result = Rxn<String>();

  void increaseVote(int puzzleId) async {
    final repo = SharedPrfrenceRepository();
    String key = "vote_puzzle_$puzzleId";

    if (repo.pref.containsKey(key)) {
      BotToast.showText(text: "⚠️ You have already voted on this puzzle");
      return;
    }
    number1++;
    final token = repo.getToken();
    final result = await AuthRepository().sendVote(
      puzzleId: puzzleId,
      vote: true,
      token: token,
    );

    result.fold(
      (error) => BotToast.showText(text: "❌ error: $error"),
      (message) {
        BotToast.showText(text: "👍 Voted successfully");
        repo.setPrefrence(key: key, type: dataType.STRING, value: "up");
      },
    );
  }

  void decreaseVote(int puzzleId) async {
    final repo = SharedPrfrenceRepository();
    String key = "vote_puzzle_$puzzleId";

    if (repo.pref.containsKey(key)) {
      BotToast.showText(text: "⚠️ You have already voted on this puzzle");
      return;
    }
    number2++;
    final token = repo.getToken();
    final result = await AuthRepository().sendVote(
      puzzleId: puzzleId,
      vote: false,
      token: token,
    );

    result.fold(
      (error) => BotToast.showText(text: "❌ error: $error"),
      (message) {
        BotToast.showText(text: "👍 Voted successfully");
        repo.setPrefrence(key: key, type: dataType.STRING, value: "down");
      },
    );
  }

  void setPuzzleDetail(PuzzleWithSolutions detail) {
    puzzleDetail.value = detail;
    selectedAnswer.value = null;
    result.value = null;
  }

  void selectAnswer(String answer, int solutionId) {
    selectedAnswer.value = answer;
    selectedSolutionId.value = solutionId;
    result.value = null;
  }

  String levelGame(int level) {
    if (level == 1) {
      return "low";
    } else if (level == 2) {
      return "meduim";
    } else {
      return "high";
    }
  }

  Future<void> checkAnswer(int puzzleId) async {
    final token = SharedPrfrenceRepository().getToken();

    final Response = await AuthRepository().submitAnswer(
      token: token,
      puzzleId: "${puzzleId}",
      answer: "",
      solutionId: "${selectedSolutionId.value}",
    );

    Response.fold(
      (error) {
        result.value = "error";
        BotToast.showText(text: "error: $error");
      },
      (answers) {
        if (answers.isNotEmpty) {
          result.value = answers[0].isCorrect ? "win" : "lose";
          if (answers[0].isCorrect) {
            showSuccessToast("correct answer 🎉");
          } else {
            showErrorToast("wrong answer ❌");
          }

          if (Get.isRegistered<OptionalPuzzleViewController>()) {
            Get.offAll(() => MainView());
          }
        } else {
          BotToast.showText(text: "No answers found");
        }
      },
    );
  }

  void reset() {
    selectedAnswer.value = null;
    selectedSolutionId.value = null;
    result.value = null;
  }
}
