import 'dart:convert';

import 'package:http/http.dart' as http;
class ApiServices{
  final String apiKey="e3ed6f1cbbe54d5798a472166d32db66";
  Future<dynamic> getNews() async{
    final url=Uri.parse("https://newsapi.org/v2/everything?q=tesla&from=2025-08-24&sortBy=publishedAt&apiKey=e3ed6f1cbbe54d5798a472166d32db66");
    final response=await http.get(url);
    if(response.statusCode==200){
      return jsonDecode(response.body);
    }else{
      throw Exception("failed to load data");
    }
  }
}