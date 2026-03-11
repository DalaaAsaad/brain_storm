import 'package:brain_storm/core/data/models/followresponse.dart';
import 'package:brain_storm/core/data/models/communityresponse.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:get/get.dart';

class CommunitiesController extends GetxController {
  var communities = <Community>[].obs;
  var followList = <RxBool>[].obs;
  var isLoading = false.obs;

  final AuthRepository _authRepo = AuthRepository();
  final SharedPrfrenceRepository _prefs = SharedPrfrenceRepository();

  void fetchCommunities() async {
    isLoading.value = true;
    final token = _prefs.getToken();

    final result = await _authRepo.getMyCommunities(token);

    result.fold(
      (error) {
        isLoading.value = false;
        Get.snackbar("Error", error);
      },
      (data) {
        communities.value = data;
        followList.value = List.generate(data.length, (_) => true.obs);
        isLoading.value = false;
      },
    );
  }

  void toggleFollow(int index) async {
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
          Get.snackbar("Success", response.message);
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
          Get.snackbar("Success", response.message);
          followList[index].value = true;
        },
      );
    }
  }
}
