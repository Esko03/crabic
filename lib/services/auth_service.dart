import 'package:flutter/foundation.dart';
import '../models/user.dart';

class AuthService extends ChangeNotifier {
  User? _currentUser;
  
  User? get currentUser => _currentUser;
  
  bool get isAuthenticated => _currentUser != null;
  
  Future<bool> signIn(String email, String password) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    _currentUser = User(
      id: '1',
      name: 'IELTS Student',
      email: email,
    );
    
    notifyListeners();
    return true;
  }
  
  Future<bool> signUp(String name, String email, String password) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    _currentUser = User(
      id: '1',
      name: name,
      email: email,
    );
    
    notifyListeners();
    return true;
  }
  
  void signOut() {
    _currentUser = null;
    notifyListeners();
  }
}
