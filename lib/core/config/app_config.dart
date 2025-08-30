class AppConfig {
  static const String appName = 'In The Closet';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'AI 기반 옷장 관리 앱';
  
  // 앱 테마 색상
  static const int primaryColorValue = 0xFF1E3A8A; // #1E3A8A
  static const int secondaryColorValue = 0xFFE0E7FF; // #E0E7FF
  static const int accentColorValue = 0xFFF97316; // #F97316
  static const int infoColorValue = 0xFF06B6D4; // #06B6D4
  
  // 이미지 설정
  static const int maxImageSize = 1024 * 1024; // 1MB
  static const int thumbnailSize = 150;
  static const double imageQuality = 0.85; // JPEG 품질 85%
  
  // AI 모델 설정
  static const int maxModelSize = 50 * 1024 * 1024; // 50MB
  static const int maxProcessingTime = 3000; // 3초
  
  // 데이터베이스 설정
  static const String databaseName = 'in_the_closet.db';
  static const int databaseVersion = 1;
  
  // 캐시 설정
  static const int maxCacheSize = 100 * 1024 * 1024; // 100MB
  static const Duration cacheExpiration = Duration(days: 7);
}
