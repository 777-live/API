import 'package:app/model/amazon_model.dart';
import 'package:app/service/api_service.dart';
import 'package:flutter/material.dart';

class AmazonProvider extends ChangeNotifier {
  Future<dynamic> fetchAmazonData() async {
    try {
      final result = await ApiService.fetchAmazonData();
      if (result.runtimeType == AmazonModel) {
        return result;
      }
    } catch (e) {
      return 'Error occurred';
    }
  }
}
