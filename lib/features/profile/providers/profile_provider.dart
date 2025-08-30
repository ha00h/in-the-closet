import 'package:flutter/foundation.dart';
import '../../clothing/providers/clothing_provider.dart';

class ProfileProvider extends ChangeNotifier {
  UserProfile? _userProfile;
  bool _isLoading = false;
  String? _error;

  // Getters
  UserProfile? get userProfile => _userProfile;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // 사용자 프로필 로드
  Future<void> loadUserProfile() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // TODO: 데이터베이스에서 사용자 프로필 로드
      await Future.delayed(const Duration(milliseconds: 500)); // 임시 지연
      
      // 임시 데이터
      _userProfile = UserProfile(
        id: '1',
        name: '사용자',
        email: 'user@example.com',
        profileImagePath: null,
        preferences: UserPreferences(
          favoriteColors: [ClothingColor.blue, ClothingColor.black],
          favoriteStyles: [ClothingStyle.casual, ClothingStyle.basic],
          size: ClothingSize.medium,
          height: 165,
          weight: 55,
        ),
        createdAt: DateTime.now(),
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // 사용자 프로필 업데이트
  Future<void> updateUserProfile(UserProfile profile) async {
    try {
      // TODO: 데이터베이스에서 사용자 프로필 수정
      await Future.delayed(const Duration(milliseconds: 300)); // 임시 지연
      
      _userProfile = profile;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // 사용자 선호도 업데이트
  Future<void> updateUserPreferences(UserPreferences preferences) async {
    try {
      if (_userProfile != null) {
        // TODO: 데이터베이스에서 사용자 선호도 수정
        await Future.delayed(const Duration(milliseconds: 300)); // 임시 지연
        
        _userProfile = _userProfile!.copyWith(preferences: preferences);
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // 에러 초기화
  void clearError() {
    _error = null;
    notifyListeners();
  }
}

// 사용자 프로필 모델
class UserProfile {
  final String id;
  final String name;
  final String email;
  final String? profileImagePath;
  final UserPreferences preferences;
  final DateTime createdAt;
  String? phoneNumber;
  DateTime? birthDate;
  String? bio;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    this.profileImagePath,
    required this.preferences,
    required this.createdAt,
    this.phoneNumber,
    this.birthDate,
    this.bio,
  });

  UserProfile copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImagePath,
    UserPreferences? preferences,
    DateTime? createdAt,
    String? phoneNumber,
    DateTime? birthDate,
    String? bio,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImagePath: profileImagePath ?? this.profileImagePath,
      preferences: preferences ?? this.preferences,
      createdAt: createdAt ?? this.createdAt,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      birthDate: birthDate ?? this.birthDate,
      bio: bio ?? this.bio,
    );
  }
}

// 사용자 선호도 모델
class UserPreferences {
  final List<ClothingColor> favoriteColors;
  final List<ClothingStyle> favoriteStyles;
  final ClothingSize size;
  final double height;
  final double weight;
  List<String> tags;
  bool notificationsEnabled;

  UserPreferences({
    required this.favoriteColors,
    required this.favoriteStyles,
    required this.size,
    required this.height,
    required this.weight,
    this.tags = const [],
    this.notificationsEnabled = true,
  });
}

// 의류 사이즈
enum ClothingSize {
  xs,         // XS
  small,      // S
  medium,     // M
  large,      // L
  xl,         // XL
  xxl,        // XXL
}
