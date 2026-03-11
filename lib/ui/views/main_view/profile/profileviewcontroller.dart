import 'package:bot_toast/bot_toast.dart';
import 'package:brain_storm/core/data/models/commun_respnse.dart';
import 'package:brain_storm/core/data/models/followresponse.dart';
import 'package:brain_storm/core/data/models/userstatsresponse.dart';
import 'package:brain_storm/core/data/repository/auth_repository.dart';
import 'package:brain_storm/core/utils/network_util.dart';
import 'package:get/get.dart';

import 'package:brain_storm/core/enums/request_type.dart';

import 'package:dartz/dartz.dart';

class ProfileController extends GetxController {
  var isLoading = false.obs;
  var errorMessage = "".obs;
  var userStats = Rxn<UserStatsResponse>();

  Future<void> fetchUserStats(String token) async {
    isLoading.value = true;
    errorMessage.value = "";

    final result = await getMe(token);

    result.fold(
      (error) => errorMessage.value = error,
      (data) => userStats.value = data,
    );

    isLoading.value = false;
  }

  Future<void> logout(String token) async {
    isLoading.value = true;
    errorMessage.value = "";

    final result = await AuthRepository().logout(token: token);

    result.fold(
      (error) => BotToast.showText(text: "❌ $error"),
      (FollowResponse response) {
        BotToast.showText(text: response.message);
      },
    );

    isLoading.value = false;
  }

  Future<Either<String, UserStatsResponse>> getMe(String token) async {
    try {
      final result = await NetworkUtil.sendRequest(
        type: RequestType.GET,
        route: '/api/getme',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      final response = CommunResponse<Map<String, dynamic>>.fromjson(result);

      if (response.getstatuscode) {
        return Right(UserStatsResponse.fromJson(response.data!));
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}
