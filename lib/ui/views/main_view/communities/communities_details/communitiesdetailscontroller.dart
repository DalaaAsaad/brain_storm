import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/models/communityresponse.dart';
import 'package:brain_storm/core/data/models/followresponse.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/core/data/repository/shared_prefrence_repository.dart';
import 'package:get/get.dart';

class CommunitiesDetailsController extends GetxController {
  final Community community;
  CommunitiesDetailsController(this.community);

  RxBool isMember = false.obs;
  RxInt size = 0.obs;

  final _prefs = SharedPrfrenceRepository();
  final _repo = AuthRepository();

  @override
  void onInit() {
    super.onInit();
    size.value = community.size;
    _initMembership();
  }

  Future<void> _initMembership() async {
    try {
      final userId = await _prefs.getUserId();
      if (userId != null) {
        isMember.value = community.members.any((m) => m.id == userId);
      }
    } catch (e) {
      isMember.value = false;
    }
  }

  Future<void> deleteCommunity() async {
    final token = _prefs.getToken();
    final result = await _repo.deleteCommunity(
      communityId: community.id,
      token: token,
    );
    result.fold(
      (error) => BotToast.showText(text: "❌ $error"),
      (FollowResponse response) {
        BotToast.showText(text: response.message);
      },
    );
  }

  Future<void> toggleMembership() async {
    final token = _prefs.getToken();

    if (isMember.value) {
      // Leave community
      final result = await _repo.leaveCommunity(
        communityId: community.id,
        token: token,
      );

      result.fold(
        (error) => BotToast.showText(text: "❌ $error"),
        (FollowResponse response) {
          BotToast.showText(text: response.message);
          isMember.value = false;

          // Remove current user from members
          _removeCurrentUser();
          size.value = (size.value - 1).clamp(0, 1 << 30);
        },
      );
    } else {
      // Join community
      final result = await _repo.joinCommunity(
        communityId: community.id,
        token: token,
      );

      result.fold(
        (error) => BotToast.showText(text: "❌ $error"),
        (FollowResponse response) {
          BotToast.showText(text: response.message);
          isMember.value = true;

          size.value++;
        },
      );
    }
  }

  Future<void> _removeCurrentUser() async {
    final userId = await _prefs.getUserId();
    if (userId != null) {
      community.members.removeWhere((m) => m.id == userId);
    }
  }
}
