import 'package:brain_storm/core/data/models/answer_repository.dart';
import 'package:brain_storm/core/data/models/api_response_message.dart';
import 'package:brain_storm/core/data/models/commun_respnse.dart';
import 'package:brain_storm/core/data/models/createcommunityresponse.dart';
import 'package:brain_storm/core/data/models/createpuzzleresponse.dart';
import 'package:brain_storm/core/data/models/followresponse.dart';
import 'package:brain_storm/core/data/models/login_response.dart';
import 'package:brain_storm/core/data/models/communityresponse.dart';
import 'package:brain_storm/core/data/models/puzzle_response.dart';
import 'package:brain_storm/core/data/models/puzzlecommunity.dart';
import 'package:brain_storm/core/data/models/puzzledetailresponse.dart';
import 'package:brain_storm/core/data/models/resetpasswordresponse.dart';
import 'package:brain_storm/core/data/models/searchresponse.dart';
import 'package:brain_storm/core/data/models/sendrequestemailpassword.dart';
import 'package:brain_storm/core/data/models/user_info.dart';
import 'package:brain_storm/core/data/models/userstatsresponse.dart';
import 'package:brain_storm/core/data/models/verification_respons.dart';
import 'package:brain_storm/core/data/models/voteresponse.dart';
// import 'package:brain_storm/core/data/models/taken_info.dart';
import 'package:brain_storm/core/enums/request_type.dart';
import 'package:brain_storm/core/utils/network_util.dart';
import 'package:dartz/dartz.dart';

class AuthRepository {
  Future<Either<String, LoginResponse>> login({
    required String email,
    required String password,
  }) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/login',
        body: {"email": email, "password": password},
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> communResponse =
            CommunResponse.fromjson(value);
        if (communResponse.getstatuscode) {
          return Right(LoginResponse.fromJson(communResponse.data ?? {}));
        } else {
          return left(communResponse.message);
        }
      });
    } catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, UserResponse>> signup({
    required String email,
    required String password,
    required String passwordConfirmation,
    required String name,
  }) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/register',
        body: {
          "email": email,
          "password": password,
          "password_confirmation": passwordConfirmation,
          "name": name
        },
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> communUserInfo =
            CommunResponse.fromjson(value);
        if (communUserInfo.getstatuscode) {
          return Right(UserResponse.fromJson(communUserInfo.data ?? {}));
        } else {
          return left(communUserInfo.message);
        }
      });
    } catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, VerificationResponse>> sendVerificationCode(
      {required String email, required String name}) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/sendverificationemail',
        body: {"email": email, "name": name},
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> response =
            CommunResponse.fromjson(value);
        if (response.getstatuscode) {
          return Right(VerificationResponse.fromJson(response.data ?? {}));
        } else {
          return left(response.message);
        }
      });
    } catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, VerificationResponse>> sendverificationEmail(
      {required String email}) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/sendresetemail',
        body: {"email": email},
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> response =
            CommunResponse.fromjson(value);
        if (response.getstatuscode) {
          return Right(VerificationResponse.fromJson(response.data ?? {}));
        } else {
          return left(response.message);
        }
      });
    } catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, ApiResponse>> sureCode(
      {required String route,
      required String email,
      required String token}) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/${route}',
        body: {"email": email, "token": token},
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> response =
            CommunResponse.fromjson(value);
        if (response.getstatuscode) {
          return Right(ApiResponse.fromJson(response.data ?? {}));
        } else {
          return left(response.message);
        }
      });
    } catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, VerificationResponse>> sendNewPassword(
      {required String email,
      required String password,
      required String password_confirmation}) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/setnewpassword',
        body: {
          "email": email,
          "password": password,
          "password_confirmation": password_confirmation
        },
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> response =
            CommunResponse.fromjson(value);
        if (response.getstatuscode) {
          return Right(VerificationResponse.fromJson(response.data ?? {}));
        } else {
          return left(response.message);
        }
      });
    } catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, List<AllPuzzle>>> getPuzzles(String token) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.GET,
        route: 'api/puzzle',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> response =
            CommunResponse.fromjson(value);

        if (response.getstatuscode) {
          final puzzlesJson = response.data?["data"] as List<dynamic>;
          List<AllPuzzle> allPuzzle =
              puzzlesJson.map((e) => AllPuzzle.fromJson(e)).toList();

          return Right(allPuzzle);
        } else {
          return Left(response.message);
        }
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, PuzzleWithSolutions>> getPuzzleById(
      int puzzleId, String token) async {
    try {
      if (puzzleId == 0) {
        return Left("Puzzle id is required");
      }

      return NetworkUtil.sendRequest(
        type: RequestType.GET,
        route: 'api/puzzle/$puzzleId',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> response =
            CommunResponse.fromjson(value);

        if (response.getstatuscode) {
          final json = response.data!;
          final puzzleWithSolutions = PuzzleWithSolutions.fromJson(json);
          return Right(puzzleWithSolutions);
        } else {
          return Left(response.message);
        }
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<Answer>>> submitAnswer({
    required String token,
    required String puzzleId,
    required String answer,
    required String solutionId,
  }) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: 'api/answer',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: {
          'puzzle_id': puzzleId,
          'answer': answer,
          'solution_id': solutionId,
        },
      ).then((value) {
        CommunResponse<List<dynamic>> response = CommunResponse.fromjson(value);

        if (response.getstatuscode) {
          final jsonList = response.data!;
          final answers = jsonList.map((e) => Answer.fromJson(e)).toList();
          return Right(answers);
        } else {
          return Left(response.message);
        }
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, VoteResponse>> sendVote({
    required int puzzleId,
    required bool vote,
    required String token,
  }) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: "api/vote",
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: {
          "puzzle_id": puzzleId,
          "vote": vote,
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> response =
            CommunResponse.fromjson(value);

        if (response.getstatuscode) {
          final data = response.data!;
          final voteResponse = VoteResponse.fromJson(data);
          return Right(voteResponse);
        } else {
          return Left(response.message);
        }
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, CreatePuzzleRespnse>> createPuzzle({
    required String token,
    required String title,
    required String question,
    required int level,
    required List<String> values,
    required List<bool> isCorrect,
    String? imagePath,
  }) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: "api/puzzle",
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: {
          "question": question,
          "title": title,
          "level": 1,
          "values": values,
          "iscorrect": isCorrect,
          "image": imagePath ?? "",
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> response =
            CommunResponse.fromjson(value);

        if (response.getstatuscode) {
          final data = response.data!;
          final createPuzzleRespnse = CreatePuzzleRespnse.fromJson(data);
          return Right(createPuzzleRespnse);
        } else {
          return Left(response.message);
        }
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, CreatePuzzleRespnse>> createPuzzleInCommunity({
    required String token,
    required String title,
    required String question,
    required int level,
    required List<String> values,
    required List<bool> isCorrect,
    String? imagePath,
    required int community_id,
  }) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: "api/communitypuzzle",
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: {
          "question": question,
          "title": title,
          "level": 1,
          "values": values,
          "iscorrect": isCorrect,
          "image": imagePath ?? "",
          "community_id": community_id
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> response =
            CommunResponse.fromjson(value);

        if (response.getstatuscode) {
          final data = response.data!;
          final createPuzzleRespnse = CreatePuzzleRespnse.fromJson(data);
          return Right(createPuzzleRespnse);
        } else {
          return Left(response.message);
        }
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<Community>>> getMyCommunities(String token) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.GET,
        route: '/api/mycommunities',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      ).then((value) {
        CommunResponse<Map<String, dynamic>> response =
            CommunResponse.fromjson(value);

        if (response.getstatuscode) {
          final communitiesJson =
              response.data?["communities"] as List<dynamic>;
          List<Community> communities =
              communitiesJson.map((e) => Community.fromJson(e)).toList();

          return Right(communities);
        } else {
          return Left(response.message);
        }
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, FollowResponse>> joinCommunity({
    required int communityId,
    required String token,
  }) async {
    try {
      final result = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/joinrequest/$communityId',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      final response = CommunResponse<Map<String, dynamic>>.fromjson(result);

      if (response.getstatuscode) {
        return Right(FollowResponse.fromJson(response.data ?? {}));
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, FollowResponse>> leaveCommunity({
    required int communityId,
    required String token,
  }) async {
    try {
      final result = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/leave/${communityId}',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      final response = CommunResponse<Map<String, dynamic>>.fromjson(result);

      if (response.getstatuscode) {
        return Right(FollowResponse.fromJson(response.data ?? {}));
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, FollowResponse>> deleteCommunity({
    required int communityId,
    required String token,
  }) async {
    try {
      final result = await NetworkUtil.sendRequest(
        type: RequestType.DELETE,
        route: '/api/community/${communityId}',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      final response = CommunResponse<Map<String, dynamic>>.fromjson(result);

      if (response.getstatuscode) {
        return Right(FollowResponse.fromJson(response.data ?? {}));
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
  Future<Either<String, FollowResponse>> logout({
    required String token,
  }) async {
    try {
      final result = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/logout',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      final response = CommunResponse<Map<String, dynamic>>.fromjson(result);

      if (response.getstatuscode) {
        return Right(FollowResponse.fromJson(response.data ?? {}));
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<PuzzleCommunity>>> getCommunityPuzzles({
    required int communityId,
    required String token,
  }) async {
    try {
      final result = await NetworkUtil.sendRequest(
        type: RequestType.GET,
        route: '/api/communitypuzzles/$communityId',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      final response = CommunResponse<Map<String, dynamic>>.fromjson(result);

      if (response.getstatuscode) {
        final List<dynamic> puzzlesJson = response.data?['data'] ?? [];
        final puzzles =
            puzzlesJson.map((e) => PuzzleCommunity.fromJson(e)).toList();
        return Right(puzzles);
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, CreateCommunityResponse>> createCommunity({
    required String token,
    required String name,
    required String description,
    required bool isPrivate,
    required bool joiningRequiresAdminApproval,
    required bool puzzlesRequireAdminApproval,
    required bool onlyAdminCanPost,
    required List<int> categoryIds,
  }) async {
    try {
      final result = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/community',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: {
          "name": name,
          "description": description,
          "private": isPrivate,
          "joining_requires_admin_approval": joiningRequiresAdminApproval,
          "puzzles_require_admin_approval": puzzlesRequireAdminApproval,
          "only_admin_can_post": onlyAdminCanPost,
          "category_ids": categoryIds,
        },
      );

      final response = CommunResponse<Map<String, dynamic>>.fromjson(result);

      if (response.getstatuscode) {
        return Right(CreateCommunityResponse.fromJson(response.data!));
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<Category>>> getCategories(String token) async {
    try {
      final result = await NetworkUtil.sendRequest(
        type: RequestType.GET,
        route: '/api/categories',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      final response = CommunResponse<Map<String, dynamic>>.fromjson(result);

      if (response.getstatuscode) {
        final List<dynamic> jsonList = response.data?["data"] ?? [];
        final categories = jsonList.map((e) => Category.fromJson(e)).toList();
        return Right(categories);
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, SearchResponse>> search(
      String token, String query) async {
    try {
      final result = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/search',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: {
          "data": query,
        },
      );
      final response = CommunResponse<Map<String, dynamic>>.fromjson(result);

      if (response.getstatuscode) {
        final searchResponse = SearchResponse.fromJson(response.data ?? {});
        return Right(searchResponse);
      } else {
        return Left(response.getMessage);
      }
    } catch (e) {
      return Left(e.toString());
    }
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

  Future<Either<String, ResetPasswordResponse>> resetPassword(String token,
      String current, String password, String passwordConfirmation) async {
    try {
      final result = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/resetpasswordviacurrent',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: {
          "current": current,
          "password": password,
          "password_confirmation": passwordConfirmation,
        },
      );

      final response = CommunResponse<Map<String, dynamic>>.fromjson(result);

      if (response.getstatuscode) {
        return Right(ResetPasswordResponse.fromJson(response.data!));
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, SendResetEmailResponse>> sendResetEmail({
    required String token,
    required String email,
  }) async {
    try {
      final result = await NetworkUtil.sendRequest(
        type: RequestType.POST,
        route: '/api/resetpasswordviacurrent',
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: {
          "email": email,
        },
      );

      final response = CommunResponse<Map<String, dynamic>>.fromjson(result);

      if (response.getstatuscode) {
        return Right(SendResetEmailResponse.fromJson(response.data!));
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}
