import 'package:api_calling_new/api_helper.dart';
import 'package:api_calling_new/model_screen.dart';
import 'package:api_calling_new/show_data.dart';
import 'package:flutter/material.dart';

class ProviderScreen with ChangeNotifier {
  TextEditingController userNAmeController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  List<ModelScreen> add = [];
  getToApi() async {
    var response = await ApiHelper.getApi();
    if (response != null) {
      add.clear();
      add.addAll(response);
      notifyListeners();
    }
  }

  postToApi(BuildContext context) async {
   if(userNAmeController.text.isNotEmpty && emailController.text.isNotEmpty && passwordController.text.isNotEmpty){
     var data = {
       "userName": userNAmeController.text.trim(),
       "email": emailController.text.trim(),
       "password": passwordController.text.trim(),
     };
     var response=await ApiHelper.postApi(data);
     if(response!=null){
       getToApi();
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("data added")));
       Navigator.push(
         context,
         MaterialPageRoute(builder: (context) => ShowData()),
       );
     }else{
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("data is null")));
     }
     userNAmeController.clear();
     emailController.clear();
     passwordController.clear();

   }else{
     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("data added fail")));
   }
  }
}
