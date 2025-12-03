import 'dart:convert';

import 'package:app/model/amazon_model.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

class ApiService {
  static Future<AmazonModel> fetchAmazonData() async {
    try {
      final Response response = await http.get(
        Uri.parse(
          'https://real-time-amazon-data.p.rapidapi.com/products-by-category?category_id=281407&page=1&country=US&sort_by=RELEVANCE&product_condition=ALL&is_prime=false&deals_and_discounts=NONE',
           
        ),
        headers: {"x-rapidapi-key": 'f16f5efe21mshd457a4a43f2a600p1ea465jsn4f21c5baac1a'},
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return AmazonModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load Amazon data');
      }
    } catch (e) {
      print(e);
      throw Exception('Failed to load Amazon data');
    }
  }
}
