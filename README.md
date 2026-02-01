# SF Symbol Animation Plugin for Claude Code

SF Symbol 애니메이션 코드 생성을 위한 Claude Code 플러그인입니다. iOS 17+ `symbolEffect` API를 활용하여 최적의 애니메이션을 쉽게 구현할 수 있습니다.

## 설치

```bash
claude plugins install github:OkminLee/animating-sf-symbols
```

## Commands

### `/sf-animate`
SF Symbol 애니메이션 코드를 생성합니다.

```
/sf-animate
/sf-animate bounce effect for heart icon
/sf-animate 로딩 인디케이터
```

### `/sf-symbol`
SF Symbol 전반에 대한 도움을 제공합니다.

```
/sf-symbol
/sf-symbol search wifi icons
/sf-symbol rendering mode 설명
```

## 지원 효과

### Indefinite Effects (무한 반복)
`isActive` 파라미터로 제어

| 효과 | 용도 |
|------|------|
| `.bounce` | 주의 끌기, 알림 강조 |
| `.pulse` | 상태 표시, 활성화 |
| `.scale` | 호버, 선택 상태 |
| `.rotate` | 로딩, 새로고침 |
| `.breathe` | 대기 상태 |
| `.variableColor` | 진행률, 신호 강도 |

### Discrete Effects (일회성)
`value` 파라미터 변경 시 트리거

```swift
Image(systemName: "heart.fill")
    .symbolEffect(.bounce, value: likeCount)
```

### Content Transition (콘텐츠 전환)
```swift
Image(systemName: "speaker.wave.3.fill")
    .symbolVariant(isMuted ? .slash : .none)
    .contentTransition(.symbolEffect(.replace))
```

### Transition Effects (진입/퇴장)
```swift
if showIcon {
    Image(systemName: "checkmark.circle.fill")
        .transition(.symbolEffect(.appear))
}
```

## iOS 버전 요구사항

- **iOS 17+**: 모든 symbolEffect 사용 가능
- **iOS 16-**: 대안 애니메이션 제시
- **iOS 26+**: `.drawOn` 등 최신 효과

## 일반 패턴 예제

```swift
// 로딩 인디케이터
Image(systemName: "arrow.trianglehead.2.clockwise")
    .symbolEffect(.rotate, isActive: isLoading)

// 좋아요 버튼
Image(systemName: isFavorite ? "heart.fill" : "heart")
    .symbolEffect(.bounce, value: likeCount)
    .foregroundStyle(isFavorite ? .red : .gray)

// 알림 벨
Image(systemName: "bell.fill")
    .symbolEffect(.bounce, options: .repeat(3), value: unreadCount)

// 음소거 토글
Image(systemName: "speaker.wave.3.fill")
    .symbolVariant(isMuted ? .slash : .none)
    .contentTransition(.symbolEffect(.replace.downUp))
```

## 참고 자료

- [Animating SF Symbols in SwiftUI](https://nilcoalescing.com/blog/AnimatingSFSymbolsInSwiftUI/)
- [Apple SF Symbols Documentation](https://developer.apple.com/sf-symbols/)
- [Human Interface Guidelines - SF Symbols](https://developer.apple.com/design/human-interface-guidelines/sf-symbols)

## 라이선스

MIT License
