import 'dart:convert';

import 'package:voca_voca/core/constants/app_images.dart';
import 'package:voca_voca/core/models/translation/country_code_lang.dart';
import 'package:voca_voca/core/models/translation/new_translation_model.dart';
import 'package:voca_voca/core/models/user/user_model.dart';
import 'package:voca_voca/core/preference/preference.dart';

class PreferenceHelper {
  static const userEmail = "user_email";
  static const accessToken = "access_token";
  static const refreshToken = "refresh_token";
  static const isLogin = "is_login";
  static const userData = "user_data";
  static const firstLoginData = "first_login_data";
  static const loginData = "login_data";
  static const loginDateTime = "login_time";
  static const toCountry = "to-country";
  static const fromCountry = "from-country";
  static const savedWordData = "saved_word_data";

  // Access token methods

  static Future<String?> getAccessToken() async {
    return await Preferences().getToken(accessToken);
  }

  static Future<void> setAccessToken(String token) async {
    await Preferences().setToken(accessToken, token);
  }

  static Future<void> deleteAccessToken() async {
    await Preferences().deleteToken(accessToken);
  }

  static Future<String?> getRefreshToken() async {
    return await Preferences().getToken(refreshToken);
  }

  static Future<void> setRefreshToken(String token) async {
    await Preferences().setToken(refreshToken, token);
  }

  static Future<void> deleteRefreshToken() async {
    await Preferences().deleteToken(refreshToken);
  }

  // Login status methods
  static Future<bool> getIsLogin() async {
    return await Preferences().getBool(isLogin, false);
  }

  static Future<CountryCodeLang> getFromCountry() async {
    try {
      return await Preferences().getfromCountry(fromCountry);
    } catch (e) {
      return CountryCodeLang(
        country: 'English',
        code: 'en',
        countryImage: AppImages.countryerror,
      );
    }
  }

  static Future<CountryCodeLang> getToCountry() async {
    try {
      return await Preferences().getfToCountry(toCountry);
    } catch (e) {
      return CountryCodeLang(
        country: 'French',
        code: 'fr',
        countryImage: AppImages.countryerror2,
      );
    }
  }

  static Future<NewTranslationData> getSavedWordData() async {
    try {
      return await Preferences().getSavedWordData(savedWordData);
    } catch (e) {
      return NewTranslationData(
        originalText: '',
        translatedText: '',
        examples: [],
        saved: false,
      );
    }
  }

  static Future<void> setIsLogin(bool value) async {
    await Preferences().setBool(isLogin, value);
  }

  // User email methods
  static Future<void> setUserEmail(String email) async {
    await Preferences().setString(userEmail, email);
  }

  static Future<String?> getUserEmail() async {
    return Preferences().getString(userEmail, null);
  }

  // Login time methods
  static Future<void> setLoginTime(String time) async {
    await Preferences().setString(loginDateTime, time);
  }

  static Future<void> setfromCountry(
    CountryCodeLang fromSelectedCountry,
  ) async {
    await Preferences().setfromCountry(fromCountry, fromSelectedCountry);
  }

  static Future<void> setToCountry(CountryCodeLang setToCountry) async {
    await Preferences().setToCountry(toCountry, setToCountry);
  }

  static Future<void> setSavedWordData(NewTranslationData setToCountry) async {
    await Preferences().setSavedWordData(toCountry, setToCountry);
  }

  // Login time methods

  static Future<String?> getLoginTime() async {
    return Preferences().getString(loginDateTime, null);
  }

  // Data clearing methods
  static Future<void> clearFirstLogin() async {
    await Preferences().remove(firstLoginData);
  }

  //User data methods
  static setUserData(UserModel? model) async {
    final data = jsonEncode(model?.toJson());
    await Preferences().setString(userData, data);
  }

  static Future<UserModel?> getUserData() async {
    final data = await Preferences().getString(userData, null);
    if (data != null) {
      final model = UserModel.fromJson(jsonDecode(data));
      return model;
    }
    return null;
  }

  static Future<void> clearAllPreferences() async {
    await Preferences().remove(accessToken);
    await Preferences().remove(isLogin);
    await Preferences().remove(userEmail);
    await Preferences().remove(userData);
    await Preferences().remove(firstLoginData);
    await Preferences().remove(loginData);
    await Preferences().remove(loginDateTime);
    await Preferences().remove(toCountry);
    await Preferences().remove(fromCountry);
    await Preferences().remove(savedWordData);
    await Preferences().remove(refreshToken);
  }
}
