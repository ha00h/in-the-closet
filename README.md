# In The Closet

AI 기반 옷장 관리 앱

## 📱 프로젝트 소개

In The Closet는 TensorFlow Lite를 활용한 On-Device AI 기술로 의류를 자동으로 분류하고, 개인화된 코디 추천을 제공하는 Flutter 앱입니다.

## ✨ 주요 기능

- **AI 의류 인식**: 사진 촬영으로 의류 자동 분류
- **스마트 태그**: AI 기반 자동 태그 생성
- **개인화 추천**: 사용자 선호도 기반 코디 추천
- **옷장 관리**: 체계적인 의류 및 코디 관리
- **스타일 분석**: 색상 및 스타일 호환성 분석

## 🛠 기술 스택

- **Frontend**: Flutter 3.32.8+
- **AI/ML**: TensorFlow Lite
- **Database**: SQLite (로컬)
- **State Management**: Provider
- **Architecture**: Clean Architecture

## 🚀 시작하기

### 필수 요구사항

- Flutter 3.32.8+
- Dart 3.8.1+
- Android Studio / VS Code
- Xcode (iOS 개발용)

### 설치 및 실행

1. **저장소 클론**
   ```bash
   git clone https://github.com/ha00h/in-the-closet.git
   cd in-the-closet
   ```

2. **의존성 설치**
   ```bash
   flutter pub get
   ```

3. **앱 실행**
   ```bash
   # Android
   flutter run
   
   # iOS
   flutter run -d ios
   ```

## 📁 프로젝트 구조

```
lib/
├── main.dart                 # 앱 진입점
├── app.dart                  # 앱 설정 및 초기화
├── core/                     # 핵심 공통 기능
│   ├── config/              # 앱 설정
│   ├── errors/              # 에러 처리
│   ├── network/             # 네트워크 관련
│   ├── storage/             # 로컬 저장소
│   └── utils/               # 핵심 유틸리티
├── features/                 # 기능별 모듈
│   ├── auth/                # 인증 기능
│   ├── clothing/            # 의류 관리
│   ├── outfit/              # 코디 관리
│   ├── ai/                  # AI 기능
│   └── profile/             # 프로필 관리
├── shared/                   # 공유 컴포넌트
│   ├── widgets/             # 공통 위젯
│   ├── constants/           # 상수
│   └── themes/              # 테마
├── models/                   # 데이터 모델
├── services/                 # 비즈니스 로직
├── repositories/             # 데이터 접근
└── utils/                    # 유틸리티
```

## 🎨 디자인 시스템

### 색상 팔레트
- **Primary**: #1E3A8A (진한 파랑)
- **Secondary**: #E0E7FF (연한 파랑)
- **Accent**: #F97316 (주황)
- **Info**: #06B6D4 (청록)

### 테마
- Material Design 3 기반
- 라이트/다크 모드 지원
- 반응형 디자인

## 🔧 개발 가이드

### 코딩 표준
- **클래스**: PascalCase (`ClothingItem`)
- **변수/함수**: camelCase (`clothingName`)
- **상수**: SCREAMING_SNAKE_CASE (`MAX_IMAGE_SIZE`)
- **파일명**: snake_case (`clothing_item.dart`)

### 상태 관리
- Provider 패턴 사용
- 상태 최소화 원칙
- 불변성 유지

## 📊 성공 지표

- **AI 모델 정확도**: 90% 이상
- **앱 시작 시간**: 2초 이내
- **메모리 사용량**: 300MB 이하
- **추천 시스템 정확도**: 85% 이상

## 🤝 기여하기

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 라이선스

이 프로젝트는 MIT 라이선스 하에 배포됩니다. 자세한 내용은 `LICENSE` 파일을 참조하세요.

## 📞 연락처

프로젝트 관련 문의사항이 있으시면 이슈를 생성해 주세요.

---

**In The Closet** - AI로 더 스마트한 옷장 관리 🧥✨
