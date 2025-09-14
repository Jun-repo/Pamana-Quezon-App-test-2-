import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/form_model.dart';

class FormStorageService {
  static const String _formsKey = 'user_forms';

  static Future<List<FormModel>> getForms() async {
    final prefs = await SharedPreferences.getInstance();
    final String? formsJson = prefs.getString(_formsKey);

    if (formsJson == null || formsJson.isEmpty) return [];

    try {
      final List<FormModel> formsList = formsJson.split('|||').map((json) {
        final Map<String, dynamic> map = {};
        json.split('&&&').forEach((pair) {
          final parts = pair.split('::');
          if (parts.length == 2) {
            map[parts[0]] = parts[1];
          }
        });
        return FormModel.fromMap(map);
      }).toList();
      return formsList;
    } catch (e) {
      if (kDebugMode) {
        print('Error parsing forms: $e');
      } // Log error for debugging
      return [];
    }
  }

  static Future<void> saveForm(FormModel form) async {
    final prefs = await SharedPreferences.getInstance();
    final List<FormModel> existingForms = await getForms();
    existingForms.add(form);

    final String formsJson = existingForms
        .map(
          (form) => form
              .toMap()
              .entries
              .map((entry) => '${entry.key}::${entry.value}')
              .join('&&&'),
        )
        .join('|||');

    await prefs.setString(_formsKey, formsJson);
  }

  static Future<void> deleteForm(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final List<FormModel> existingForms = await getForms();
    existingForms.removeWhere((form) => form.id == id);

    final String formsJson = existingForms
        .map(
          (form) => form
              .toMap()
              .entries
              .map((entry) => '${entry.key}::${entry.value}')
              .join('&&&'),
        )
        .join('|||');

    await prefs.setString(_formsKey, formsJson);
  }
}
