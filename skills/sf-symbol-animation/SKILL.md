---
name: sf-symbol-animation
description: |
  SF Symbol 애니메이션 코드 생성 및 가이드 스킬.

  **트리거 조건**:
  - `/sf-animate` - SF Symbol 애니메이션 코드 생성
  - `/sf-symbol` - SF Symbol 전반 도움 (검색, 선택, 애니메이션)
  - "SF Symbol animation", "symbolEffect", "심볼 애니메이션" 관련 질문
  - SwiftUI에서 아이콘 애니메이션 구현 요청

  **기능**:
  - 프로젝트 iOS 버전 자동 감지 후 호환 코드 생성
  - 인터랙티브 가이드로 적절한 효과 타입 선택 도움
  - 코드 + 작동 원리 설명 제공
  - 모든 symbolEffect 타입 지원 (bounce, pulse, scale, rotate, breathe, variableColor, replace, transition)

  **iOS 버전 요구사항**:
  - iOS 17+: 모든 symbolEffect 사용 가능
  - iOS 26+: .drawOn 등 최신 효과 추가
  - iOS 16-: 대안 애니메이션 제시

allowed-tools:
  - Read
  - Write
  - Edit
  - Glob
  - Grep
  - WebFetch
  - AskUserQuestion
---

# SF Symbol Animation Skill

SwiftUI에서 SF Symbol 애니메이션을 쉽게 구현할 수 있도록 도와주는 스킬입니다.

## Commands

### `/sf-animate`
SF Symbol 애니메이션 코드를 생성합니다.

**사용법**:
```
/sf-animate
/sf-animate bounce effect for heart icon
/sf-animate 로딩 인디케이터
```

### `/sf-symbol`
SF Symbol 전반에 대한 도움을 제공합니다.

**사용법**:
```
/sf-symbol
/sf-symbol search wifi icons
/sf-symbol 적절한 아이콘 추천
```

---

## 애니메이션 효과 타입

### 1. Indefinite Effects (무한 반복)
`isActive` 파라미터로 활성화/비활성화

| 효과 | 설명 | 용도 |
|------|------|------|
| `.bounce` | 튕기는 효과 | 주의 끌기, 알림 |
| `.pulse` | 맥박처럼 깜빡임 | 상태 표시, 활성화 |
| `.scale` | 크기 변화 (.up/.down) | 호버, 선택 상태 |
| `.rotate` | 회전 | 로딩, 새로고침 |
| `.breathe` | 부드러운 페이드 | 대기 상태 |
| `.variableColor` | 색상 변화 | 진행률, 상태 변화 |

```swift
Image(systemName: "heart.fill")
    .symbolEffect(.bounce, isActive: isAnimating)
```

### 2. Discrete Effects (일회성)
`value` 파라미터 변경 시 트리거

```swift
Image(systemName: "bell.fill")
    .symbolEffect(.bounce, options: .repeat(2).speed(2), value: notificationCount)
```

### 3. Content Transition (콘텐츠 전환)
심볼 변형 또는 교체 시 애니메이션

```swift
Image(systemName: "speaker.wave.3.fill")
    .symbolVariant(isMuted ? .slash : .none)
    .contentTransition(.symbolEffect(.replace))
```

**Replace 방향 옵션**:
- `.replace.upUp` - 위로 올라가며 교체
- `.replace.downUp` - 아래에서 위로
- `.replace.offUp` - 사라지며 위로

### 4. Transition Effects (진입/퇴장)
조건부 표시 시 자동 애니메이션

```swift
if showIcon {
    Image(systemName: "checkmark.circle.fill")
        .transition(.symbolEffect(.appear))
}
```

**iOS 26+ 추가 효과**:
```swift
.transition(.symbolEffect(.drawOn))  // 그려지는 효과
```

---

## iOS 버전 감지

프로젝트의 iOS deployment target을 자동으로 감지합니다:

```bash
# Xcode 프로젝트에서 감지
grep -r "IPHONEOS_DEPLOYMENT_TARGET" *.xcodeproj/project.pbxproj
```

**버전별 대응**:
- **iOS 17+**: 모든 symbolEffect 사용
- **iOS 16-**: 대안 제시 (withAnimation + opacity/scale 등)

---

## 워크플로우

### `/sf-animate` 플로우

1. **목적 파악**: 어떤 상황에서 애니메이션이 필요한지 질문
   - 로딩/대기 상태
   - 사용자 액션 피드백
   - 상태 토글
   - 조건부 표시

2. **효과 추천**: 상황에 맞는 효과 타입 제안

3. **코드 생성**: 복사 가능한 SwiftUI 코드 제공

4. **설명 추가**: 작동 원리 및 커스터마이징 옵션 설명

### `/sf-symbol` 플로우

1. **요청 파악**:
   - 아이콘 검색/추천
   - 애니메이션 추가 → `/sf-animate` 연계
   - 렌더링 모드/색상 설정

2. **가이드 제공**: Apple SF Symbols 앱 참조 권장

---

## 일반적인 패턴

### 로딩 인디케이터
```swift
Image(systemName: "arrow.trianglehead.2.clockwise")
    .symbolEffect(.rotate, isActive: isLoading)
    .foregroundStyle(.blue)
```

### 좋아요 버튼
```swift
Image(systemName: isFavorite ? "heart.fill" : "heart")
    .symbolEffect(.bounce, value: isFavorite)
    .foregroundStyle(isFavorite ? .red : .gray)
```

### 알림 뱃지
```swift
Image(systemName: "bell.fill")
    .symbolEffect(.bounce, options: .repeat(3), value: unreadCount)
```

### 음소거 토글
```swift
Image(systemName: "speaker.wave.3.fill")
    .symbolVariant(isMuted ? .slash : .none)
    .contentTransition(.symbolEffect(.replace.downUp))
```

### 체크마크 표시
```swift
if isComplete {
    Image(systemName: "checkmark.circle.fill")
        .transition(.symbolEffect(.appear.down))
        .foregroundStyle(.green)
}
```

### 다운로드 진행률
```swift
Image(systemName: "arrow.down.circle.fill")
    .symbolEffect(.variableColor.iterative, isActive: isDownloading)
```

---

## 접근성 고려사항

SF Symbol 애니메이션 사용 시 접근성을 고려해야 합니다:

```swift
Image(systemName: "heart.fill")
    .symbolEffect(.bounce, value: likeCount)
    .accessibilityLabel("좋아요")
    .accessibilityValue(isFavorite ? "선택됨" : "선택 안됨")
```

**Reduce Motion 대응**:
```swift
@Environment(\.accessibilityReduceMotion) var reduceMotion

Image(systemName: "bell.fill")
    .symbolEffect(.bounce, isActive: !reduceMotion && hasNotification)
```

---

## 참고 자료

- [Animating SF Symbols in SwiftUI](https://nilcoalescing.com/blog/AnimatingSFSymbolsInSwiftUI/)
- [Apple SF Symbols Documentation](https://developer.apple.com/sf-symbols/)
- [Human Interface Guidelines - SF Symbols](https://developer.apple.com/design/human-interface-guidelines/sf-symbols)

---

## 언어 정책

사용자의 언어 선호도를 따릅니다:
- 한국어 요청 → 한국어로 설명
- 영어 요청 → 영어로 설명
- 코드 주석 → 사용자 선호도 따름
