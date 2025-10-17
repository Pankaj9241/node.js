import 'dart:convert';

import 'package:api_calling_new/model_screen.dart';
import 'package:http/http.dart' as http;

class ApiHelper {
  static Future<List<ModelScreen>?> getApi() async {
    var response = await http.get(Uri.parse("https://fakestoreapi.com/users"),
    );
    if (response.statusCode==200) {
      var resBody = response.body;
      List<dynamic> json = jsonDecode(resBody);
      var convertToModel = json.map((e) => ModelScreen.getToModel(e)).toList();
      return convertToModel;
    }
    return null;
  }
 static Future<ModelScreen?> postApi(Map<String,dynamic>data) async {
    var response=await http.post(Uri.parse("https://fakestoreapi.com/users"),body:data );
    if(response.statusCode==201){
      var resBody=response.body;
    dynamic json=jsonDecode(resBody);
    var convertToModel=json.map((e) => ModelScreen.getToModel(e),);
    return convertToModel;
    }
    return null;
  }
 static Future<ModelScreen?> putApi(Map<String,dynamic>data) async {
    var response=await http.put(Uri.parse("https://fakestoreapi.com/users/${data['id']}"));
    if(response.statusCode==200){
      var resBody=response.body;
      dynamic json=jsonDecode(resBody);
      return json;
    }
    return null;
  }
  static deleteApi(int id) async {
    var response=await http.delete(Uri.parse("https://fakestoreapi.com/users/$id"));
    if(response.statusCode==200){
      return "successfully";
    }
    return null;
  }
}
