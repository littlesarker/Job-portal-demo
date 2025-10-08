import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/job.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;


class ApiService {
  static const String baseUrl = 'https://jsonfakery.com/jobs/paginated';

  static Future<List<Job>> fetchJobs({int page = 1}) async {
    final url = Uri.parse('$baseUrl?page=$page');
    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final items = data['data'] as List<dynamic>;
      return items.map((e) => Job.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load jobs: ${res.statusCode}');
    }
  }
}