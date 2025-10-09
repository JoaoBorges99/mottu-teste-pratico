import 'dart:convert';

import 'package:http/http.dart' as http;

class Request {

  static String baseUrl = "https://pokeapi.co/api/v2/";

  static Future<Map<String,dynamic>> getRequest({required String url, String? novaUrlCompleta}) async {
    try{
      Uri response = Uri();

      if(novaUrlCompleta != null){
        response = Uri.parse(novaUrlCompleta);  
      }else{
        response = Uri.parse(baseUrl + url);
      }
      
      final result = await http.get(response);
      if (result.statusCode == 200) {
        return json.decode(result.body);
      } else {
        throw Exception('Falha ao executar requisição get');
      }
    }
    catch(e){
      return {};
    } 
  }

}