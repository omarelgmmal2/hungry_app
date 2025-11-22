import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/login/models/login_model.dart';
import 'cache_constants.dart';

class CacheHelper {

  static late SharedPreferences _prefs;

  // FlutterSecureStorage بتستخدم في تخزين ال String بس

  final _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true
    ),
  );

  static Future<void> init()async{
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> set({required String key,required dynamic value})async{
    if(value is String){
      await _prefs.setString(key, value);
    }else if(value is int){
      await _prefs.setInt(key, value);
    }else if(value is double){
      await _prefs.setDouble(key, value);
    }else if(value is bool){
      await _prefs.setBool(key, value);
    }else{
      throw UnsupportedError("Unsupported type");
    }
  }

  static String? getString({required String key}){
    return _prefs.getString(key);
  }

  static bool? getBool({required String key}){
    return _prefs.getBool(key);
  }

  static int? getInt({required String key}){
    return _prefs.getInt(key);
  }

  static double? getDouble({required String key}){
    return _prefs.getDouble(key);
  }

  static Future<bool> remove({required String key})async{
    return await _prefs.remove(key);
  }

  static Future<bool> clearAllData()async{
    return await _prefs.clear();
  }

  Future<bool> isAuth() async {
    String? token = await _storage.read(key: "token");
    return token != null || (token ?? "").isNotEmpty;
  }

  static String? getUserToken() {
    return _prefs.getString('token');
  }

  static Future<void> saveUserData(UserModel model) async {
    await _prefs.setString("name", model.name);
    await _prefs.setString('token',model.token);
    await _prefs.setString("email", model.email);
    await _prefs.setString("image", model.image);
  }


  // Flutter Secure Storage Data

  Future<void> setSecureData({required String key,required String value})async{
    debugPrint("FlutterSecureStorage: setSecureData with key : $key and value : $value");
    await _storage.write(key: key, value: value);
  }

  Future<String?> getSecureData({required String key})async{
    await _storage.read(key: key);
    return null;
  }

  Future<String?> getSecureUserToken() async{
    return await _storage.read(key: CacheConstants.token) ?? "";
  }

  Future<void> deleteSecureData({required String key})async{
    await _storage.delete(key: key);
  }

  Future<void> deleteAllSecureData()async{
    await _storage.deleteAll();
  }


// Is First Time

 static bool isFirstTime(){
    bool isFirstTime = _prefs.getBool("isFirstTime") ?? true;
    return isFirstTime;
 }

 static setFirstTimeWithFalse(){
   _prefs.setBool("isFirstTime",false);
 }

}