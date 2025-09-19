import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:http_parser/http_parser.dart';
import 'package:injectable/injectable.dart';
import 'package:mime/mime.dart';

import 'package:voca_voca/core/constants/api_url.dart';
import 'package:voca_voca/core/models/response_helper_model.dart';
import 'package:voca_voca/core/models/user/user_model.dart';
import 'package:voca_voca/core/preference/preference_helper.dart';

import '../../network/dio/dio_api_client.dart';

@LazySingleton()
class AuthRepository {
  static final dio = DioUtil();

  Future<ResponseModel> login({
    required String email,
    required String password,
  }) async {
    final payload = {"email": email, "password": password};
    final response = await dio.post(ApiConstants.loginUrl, body: payload);
    return ResponseModel.fromJson(response);
  }

  static Future<ResponseModel> deleteUser() async {
    final response = await dio.get(ApiConstants.deleteUserUrl);
    return ResponseModel.fromJson(response);
  }

  Future<ResponseModel> signWithGmail({
    required String email,
    required bool verified,
    required String name,
    required String profileImage,
    required String id,
  }) async {
    final payload = {
      "socialId": id,
      "email": email,
      "verified": verified,
      "name": name,
      "profileImage": profileImage,
    };
    final response = await dio.post(
      ApiConstants.googleSigninUrl,
      body: payload,
    );
    return ResponseModel.fromJson(response);
  }

  Future<ResponseModel> appleSignIn({
    required String email,
    required bool verified,
    required String name,
    required String id,
  }) async {
    final payload = {
      "socialId": id,
      "email": email,
      "verified": verified,
      "name": name,
    };
    final response = await dio.post(ApiConstants.appleSigninUrl, body: payload);
    return ResponseModel.fromJson(response);
  }

  Future<ResponseModel> createUser({
    required String name,
    required String email,
    required String password,
  }) async {
    final payload = {"name": name, "email": email, "password": password};
    final response = await dio.post(ApiConstants.registerUrl, body: payload);
    return ResponseModel.fromJson(response);
  }

  Future<ResponseModel> forgotPassword({required String email}) async {
    final payload = {"email": email};
    final response = await dio.post(
      ApiConstants.forgotpasswordUrl,
      body: payload,
    );
    return ResponseModel.fromJson(response);
  }

  Future<ResponseModel> resetPassword({
    required String newPassword,
    required String userId,
  }) async {
    final body = {'userId': userId, 'newPassword': newPassword};
    final response = await dio.post(ApiConstants.resetPassword, body: body);
    return ResponseModel.fromJson(response);
  }

  Future<UserModel> getUserProfile() async {
    final response = await dio.get(ApiConstants.currentUser);
    final model = ResponseModel.fromJson(response);
    final userData = UserModel.fromJson(model.data);
    await PreferenceHelper.setUserData(userData);
    return userData;
  }

  Future<ResponseModel> logout() async {
    final response = await dio.get(ApiConstants.logoutUrl);
    await PreferenceHelper.clearAllPreferences();
    return ResponseModel.fromJson(response);
  }

  static Future<ResponseModel> uploadProfilePhoto({
    required String? filePath,
    required Uint8List? fileBytes,
    required String fileName,
  }) async {
    try {
      MultipartFile photo;

      if (kIsWeb) {
        if (fileBytes == null) throw Exception("No file bytes found for web.");
        photo = MultipartFile.fromBytes(
          fileBytes,
          filename: fileName,
          contentType: MediaType("image", "jpeg"),
        );
      } else {
        if (filePath == null) throw Exception("No file path found for mobile.");

        final mimeType = lookupMimeType(filePath) ?? 'image/jpeg';
        final mimeParts = mimeType.split('/');

        photo = await MultipartFile.fromFile(
          filePath,
          filename: fileName,
          contentType: MediaType(mimeParts[0], mimeParts[1]),
        );
      }

      final formData = FormData.fromMap({'photo': photo});

      final response = await dio.put(
        ApiConstants.updateProfilePhotoUrl,
        formData: formData,
      );

      return ResponseModel.fromJson(response);
    } catch (e) {
      debugPrint("Upload profile photo error: $e");
      rethrow;
    }
  }

  Future<ResponseModel> updateUserName({required String newName}) async {
    final payload = {"newName": newName};
    final response = await dio.put(
      ApiConstants.updateUserNameUrl,
      body: payload,
    );
    return ResponseModel.fromJson(response);
  }

  Future<ResponseModel> updateUserEmail({
    required String oldEmail,
    required String newEmail,
  }) async {
    final payload = {"oldEmail": oldEmail, "newEmail": newEmail};

    final response = await dio.put(ApiConstants.updateEmailUrl, body: payload);

    return ResponseModel.fromJson(response);
  }

  Future<ResponseModel> updatePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    final payload = {"oldPassword": oldPassword, "newPassword": newPassword};

    final response = await dio.put(
      ApiConstants.updatePasswordUrl,
      body: payload,
    );

    return ResponseModel.fromJson(response);
  }
}
