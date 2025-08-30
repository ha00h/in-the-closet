import 'package:flutter/foundation.dart';

class ClothingProvider extends ChangeNotifier {
  List<ClothingItem> _clothingItems = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  List<ClothingItem> get clothingItems => _clothingItems;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // 의류 목록 가져오기
  Future<void> loadClothingItems() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // TODO: 데이터베이스에서 의류 목록 로드
      await Future.delayed(const Duration(milliseconds: 500)); // 임시 지연
      
      // 임시 데이터
      _clothingItems = [
        ClothingItem(
          id: '1',
          name: '블루 데님 자켓',
          category: ClothingCategory.jacket,
          color: ClothingColor.blue,
          style: ClothingStyle.casual,
          imagePath: null,
          createdAt: DateTime.now(),
        ),
        ClothingItem(
          id: '2',
          name: '화이트 티셔츠',
          category: ClothingCategory.top,
          color: ClothingColor.white,
          style: ClothingStyle.basic,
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

  // 의류 추가
  Future<void> addClothingItem(ClothingItem item) async {
    try {
      // TODO: 데이터베이스에 의류 저장
      await Future.delayed(const Duration(milliseconds: 300)); // 임시 지연
      
      _clothingItems.add(item);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // 의류 수정
  Future<void> updateClothingItem(ClothingItem item) async {
    try {
      // TODO: 데이터베이스에서 의류 수정
      await Future.delayed(const Duration(milliseconds: 300)); // 임시 지연
      
      final index = _clothingItems.indexWhere((element) => element.id == item.id);
      if (index != -1) {
        _clothingItems[index] = item;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // 의류 삭제
  Future<void> deleteClothingItem(String id) async {
    try {
      // TODO: 데이터베이스에서 의류 삭제
      await Future.delayed(const Duration(milliseconds: 300)); // 임시 지연
      
      _clothingItems.removeWhere((element) => element.id == id);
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

// 의류 아이템 모델
class ClothingItem {
  final String id;
  final String name;
  final ClothingCategory category;
  final ClothingColor color;
  final ClothingStyle style;
  final String? imagePath;
  final DateTime createdAt;
  String? brand;
  double? price;
  DateTime? purchaseDate;
  String? memo;

  ClothingItem({
    required this.id,
    required this.name,
    required this.category,
    required this.color,
    required this.style,
    this.imagePath,
    required this.createdAt,
    this.brand,
    this.price,
    this.purchaseDate,
    this.memo,
  });
}

// 의류 카테고리
enum ClothingCategory {
  top,        // 상의
  bottom,     // 하의
  outer,      // 아우터
  jacket,     // 자켓
  dress,      // 원피스
  shoes,      // 신발
  bag,        // 가방
  accessory,  // 액세서리
  underwear,  // 속옷
}

// 의류 색상
enum ClothingColor {
  black,      // 검정
  white,      // 흰색
  red,        // 빨강
  blue,       // 파랑
  green,      // 초록
  yellow,     // 노랑
  purple,     // 보라
  pink,       // 분홍
  brown,      // 갈색
  gray,       // 회색
  beige,      // 베이지
  navy,       // 네이비
}

// 의류 스타일
enum ClothingStyle {
  basic,      // 베이직
  casual,     // 캐주얼
  formal,     // 포멀
  sporty,     // 스포티
  vintage,    // 빈티지
  street,     // 스트리트
  elegant,    // 엘레간트
  cute,       // 큐트
}
