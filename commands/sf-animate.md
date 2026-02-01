---
description: SF Symbol 애니메이션 코드 생성. 인터랙티브 가이드로 적절한 효과 타입을 선택하고 바로 사용 가능한 SwiftUI 코드를 생성합니다.
---

# SF Animate Command

SF Symbol에 애니메이션 효과를 추가하는 코드를 생성합니다.

## 사용법

```
/sf-animate
/sf-animate bounce effect for heart icon
/sf-animate 로딩 인디케이터
```

## 동작 방식

1. **목적 파악**: 어떤 상황에서 애니메이션이 필요한지 확인
   - 로딩/대기 상태
   - 사용자 액션 피드백
   - 상태 토글
   - 조건부 표시

2. **효과 추천**: 상황에 맞는 효과 타입 제안
   - Indefinite (무한 반복): bounce, pulse, scale, rotate, breathe, variableColor
   - Discrete (일회성): bounce with value trigger
   - Content Transition: replace for toggles
   - Transition: appear/disappear

3. **코드 생성**: 바로 복사해서 사용 가능한 SwiftUI 코드

4. **설명 추가**: 효과 작동 원리 및 커스터마이징 옵션

## 예제

### 로딩 인디케이터
```swift
Image(systemName: "arrow.trianglehead.2.clockwise")
    .symbolEffect(.rotate, isActive: isLoading)
```

### 좋아요 버튼
```swift
Image(systemName: isFavorite ? "heart.fill" : "heart")
    .symbolEffect(.bounce, value: likeCount)
    .foregroundStyle(isFavorite ? .red : .gray)
```

### 음소거 토글
```swift
Image(systemName: "speaker.wave.3.fill")
    .symbolVariant(isMuted ? .slash : .none)
    .contentTransition(.symbolEffect(.replace))
```

## iOS 버전 요구사항

- **iOS 17+**: 모든 symbolEffect 사용 가능
- **iOS 16-**: 대안 애니메이션 제시 (withAnimation + scale/opacity)
- **iOS 26+**: .drawOn 등 최신 효과 추가

## 접근성 고려

자동으로 Reduce Motion 설정을 고려한 코드를 제안합니다:

```swift
@Environment(\.accessibilityReduceMotion) var reduceMotion

Image(systemName: "bell.fill")
    .symbolEffect(.bounce, isActive: !reduceMotion && hasNotification)
```

## 관련 리소스

- `/sf-symbol` - SF Symbol 전반 도움
- `sf-symbol-animator` agent - 복잡한 조합 구현
