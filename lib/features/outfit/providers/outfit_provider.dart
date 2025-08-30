import 'package:flutter/foundation.dart';

class OutfitProvider extends ChangeNotifier {
  List<Outfit> _outfits = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Outfit> get outfits => _outfits;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // 코디 목록 가져오기
  Future<void> loadOutfits() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // TODO: 데이터베이스에서 코디 목록 로드
      await Future.delayed(const Duration(milliseconds: 500)); // 임시 지연
      
      // 임시 데이터
      _outfits = [
        Outfit(
          id: '1',
          name: '캐주얼 데일리 룩',
          description: '편안하고 일상적인 캐주얼 룩',
          clothingItems: ['1', '2'], // 의류 ID 리스트
          season: Season.spring,
          style: OutfitStyle.casual,
          imagePath: null,
          createdAt: DateTime.now(),
        ),
      ];

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // 코디 추가
  Future<void> addOutfit(Outfit outfit) async {
    try {
      // TODO: 데이터베이스에 코디 저장
      await Future.delayed(const Duration(milliseconds: 300)); // 임시 지연
      
      _outfits.add(outfit);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // 코디 수정
  Future<void> updateOutfit(Outfit outfit) async {
    try {
      // TODO: 데이터베이스에서 코디 수정
      await Future.delayed(const Duration(milliseconds: 300)); // 임시 지연
      
      final index = _outfits.indexWhere((element) => element.id == outfit.id);
      if (index != -1) {
        _outfits[index] = outfit;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // 코디 삭제
  Future<void> deleteOutfit(String id) async {
    try {
      // TODO: 데이터베이스에서 코디 삭제
      await Future.delayed(const Duration(milliseconds: 300)); // 임시 지연
      
      _outfits.removeWhere((element) => element.id == id);
      notifyListeners();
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

// 코디 모델
class Outfit {
  final String id;
  final String name;
  final String description;
  final List<String> clothingItems; // 의류 ID 리스트
  final Season season;
  final OutfitStyle style;
  final String? imagePath;
  final DateTime createdAt;
  String? occasion;
  List<String> tags;
  bool isFavorite;

  Outfit({
    required this.id,
    required this.name,
    required this.description,
    required this.clothingItems,
    required this.season,
    required this.style,
    this.imagePath,
    required this.createdAt,
    this.occasion,
    this.tags = const [],
    this.isFavorite = false,
  });
}

// 계절
enum Season {
  spring,     // 봄
  summer,     // 여름
  autumn,     // 가을
  winter,     // 겨울
  all,        // 사계절
}

// 코디 스타일
enum OutfitStyle {
  basic,      // 베이직
  casual,     // 캐주얼
  formal,     // 포멀
  sporty,     // 스포티
  vintage,    // 빈티지
  street,     // 스트리트
  elegant,    // 엘레간트
  cute,       // 큐트
  business,   // 비즈니스
  party,      // 파티
}
