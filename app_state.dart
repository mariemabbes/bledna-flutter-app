import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  bool _searchmodeDonation = false;
  bool get searchmodeDonation => _searchmodeDonation;
  set searchmodeDonation(bool value) {
    _searchmodeDonation = value;
  }

  double _selectedLat = 0.0;
  double get selectedLat => _selectedLat;
  set selectedLat(double value) {
    _selectedLat = value;
  }

  double _selectedLng = 0.0;
  double get selectedLng => _selectedLng;
  set selectedLng(double value) {
    _selectedLng = value;
  }

  List<String> _bannedWords = ['violence', 'kill', 'hate', 'stupid', 'knife'];
  List<String> get bannedWords => _bannedWords;
  set bannedWords(List<String> value) {
    _bannedWords = value;
  }

  void addToBannedWords(String value) {
    bannedWords.add(value);
  }

  void removeFromBannedWords(String value) {
    bannedWords.remove(value);
  }

  void removeAtIndexFromBannedWords(int index) {
    bannedWords.removeAt(index);
  }

  void updateBannedWordsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    bannedWords[index] = updateFn(_bannedWords[index]);
  }

  void insertAtIndexInBannedWords(int index, String value) {
    bannedWords.insert(index, value);
  }

  double _selectedAmount = 0.0;
  double get selectedAmount => _selectedAmount;
  set selectedAmount(double value) {
    _selectedAmount = value;
  }

  bool _search = false;
  bool get search => _search;
  set search(bool value) {
    _search = value;
  }
}
