import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/models/communityresponse.dart';
import 'package:brain_storm/core/data/models/followresponse.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:get/get.dart';

class SearchViewController extends GetxController {
  final AuthRepository _authRepo = AuthRepository();
  final SharedPrfrenceRepository _prefs = SharedPrfrenceRepository();

  final isLoading = false.obs;
  final communities = <Community>[].obs;
  final errorMessage = ''.obs;

  final followList = <RxBool>[].obs;

  Future<void> searchCommunities(String token, String query) async {
    if (query.trim().isEmpty) return;

    try {
      isLoading.value = true;
      errorMessage.value = '';
      communities.clear();
      followList.clear();

      final result = await _authRepo.search(token, query);
      result.fold(
        (err) => errorMessage.value = err,
        (searchResponse) {
          communities.assignAll(searchResponse.communities);

          followList.assignAll(
            List.generate(searchResponse.communities.length, (_) => false.obs),
          );
        },
      );
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleFollow(int index) async {
    final token = _prefs.getToken();
    final community = communities[index];

    if (followList[index].value) {
      final result = await _authRepo.leaveCommunity(
        communityId: community.id,
        token: token,
      );

      result.fold(
        (error) => Get.snackbar("Error", error),
        (FollowResponse response) {
          BotToast.showText(text: "Success");
          followList[index].value = false;
        },
      );
    } else {
      final result = await _authRepo.joinCommunity(
        communityId: community.id,
        token: token,
      );

      result.fold(
        (error) => Get.snackbar("Error", error),
        (FollowResponse response) {
          BotToast.showText(text: "Success");
          followList[index].value = true;
        },
      );
    }
  }
}
