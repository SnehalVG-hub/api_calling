import 'dart:convert';

import 'package:api_calling/models/post_model.dart';
import 'package:api_calling/utils/constant.dart';
import 'package:http/http.dart' as http;

// class ApiCalling {
//   Future<List<PostModel>> get(String endpoint) async {
//     final response = await http.get((Uri.parse(Constant.baseUrl + endpoint)));
//     final resp = jsonDecode(response.body);
//
//     final postData = (resp as List)
//         .map((post) => PostModel.fromJson(post))
//         .toList();
//
//     return postData;
//   }
// }

class ApiCalling {
  Future<UserResponse> get(String endpoint) async {
    final response = await http.get(Uri.parse(Constant.url + endpoint));

    final resp = jsonDecode(response.body);

    print('API RESPONSE: $resp');
    print('NAME: ${resp['name']}');
    print('DOB: ${resp['dob']}');

    final userData = UserResponse.fromJson(resp);
    return userData;
  }
}
