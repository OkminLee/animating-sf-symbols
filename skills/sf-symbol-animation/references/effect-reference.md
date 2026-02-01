# SF Symbol Effect Reference

iOS 17+에서 사용 가능한 모든 SF Symbol 효과 레퍼런스

---

## 효과 분류

| 카테고리 | 설명 | 트리거 방식 |
|----------|------|-------------|
| Indefinite | 무한 반복 | `isActive: Bool` |
| Discrete | 일회성 | `value: Equatable` |
| Content Transition | 콘텐츠 전환 | `withAnimation` + 상태 변경 |
| Transition | 진입/퇴장 | `if` 조건 + `withAnimation` |

---

## Indefinite Effects (무한 반복)

### `.bounce`
| 속성 | 값 |
|------|-----|
| 설명 | 튕기는 효과 |
| iOS 버전 | 17+ |
| 방향 옵션 | `.up`, `.down` |
| 용도 | 주의 끌기, 알림, 강조 |

```swift
.symbolEffect(.bounce, isActive: isAnimating)
.symbolEffect(.bounce.up, isActive: isAnimating)
.symbolEffect(.bounce.down, isActive: isAnimating)
```

### `.pulse`
| 속성 | 값 |
|------|-----|
| 설명 | 맥박처럼 깜빡임 |
| iOS 버전 | 17+ |
| 방향 옵션 | 없음 |
| 용도 | 상태 표시, 활성화 표시 |

```swift
.symbolEffect(.pulse, isActive: isActive)
```

### `.scale`
| 속성 | 값 |
|------|-----|
| 설명 | 크기 변화 |
| iOS 버전 | 17+ |
| 방향 옵션 | `.up`, `.down` |
| 용도 | 호버 상태, 선택 상태 |

```swift
.symbolEffect(.scale.up, isActive: isHovering)
.symbolEffect(.scale.down, isActive: isPressed)
```

### `.rotate`
| 속성 | 값 |
|------|-----|
| 설명 | 회전 효과 |
| iOS 버전 | 17+ |
| 방향 옵션 | 없음 |
| 용도 | 로딩, 새로고침, 동기화 |

```swift
.symbolEffect(.rotate, isActive: isLoading)
```

### `.breathe`
| 속성 | 값 |
|------|-----|
| 설명 | 숨쉬듯 부드러운 페이드 |
| iOS 버전 | 17+ |
| 방향 옵션 | 없음 |
| 용도 | 대기 상태, 백그라운드 활동 |

```swift
.symbolEffect(.breathe, isActive: isWaiting)
```

### `.variableColor`
| 속성 | 값 |
|------|-----|
| 설명 | 색상 변화 |
| iOS 버전 | 17+ |
| 스타일 옵션 | `.iterative`, `.cumulative` |
| 방향 옵션 | `.reversing` |
| 용도 | 진행률, 신호 강도, 상태 변화 |

```swift
.symbolEffect(.variableColor, isActive: isActive)
.symbolEffect(.variableColor.iterative, isActive: isActive)
.symbolEffect(.variableColor.cumulative, isActive: isActive)
.symbolEffect(.variableColor.iterative.reversing, isActive: isActive)
```

---

## Discrete Effects (일회성)

### `.bounce` (Discrete)
| 속성 | 값 |
|------|-----|
| 설명 | 값 변경 시 한 번 튕김 |
| iOS 버전 | 17+ |
| 방향 옵션 | `.up`, `.down` |
| 용도 | 버튼 탭 피드백, 카운트 변경 |

```swift
.symbolEffect(.bounce, value: count)
.symbolEffect(.bounce.up, value: count)
.symbolEffect(.bounce, options: .repeat(2), value: count)
```

---

## Content Transition Effects (콘텐츠 전환)

### `.replace`
| 속성 | 값 |
|------|-----|
| 설명 | 심볼 교체 애니메이션 |
| iOS 버전 | 17+ |
| 방향 옵션 | `.upUp`, `.downUp`, `.offUp` |
| 용도 | 상태 토글, 심볼 변경 |

```swift
.contentTransition(.symbolEffect(.replace))
.contentTransition(.symbolEffect(.replace.upUp))
.contentTransition(.symbolEffect(.replace.downUp))
.contentTransition(.symbolEffect(.replace.offUp))
```

**방향 설명**:
- `.upUp` - 나가는 심볼과 들어오는 심볼 모두 위로 이동
- `.downUp` - 나가는 심볼은 아래로, 들어오는 심볼은 위로
- `.offUp` - 나가는 심볼은 페이드아웃, 들어오는 심볼은 위로

---

## Transition Effects (진입/퇴장)

### `.appear`
| 속성 | 값 |
|------|-----|
| 설명 | 심볼 진입 효과 |
| iOS 버전 | 17+ |
| 방향 옵션 | `.up`, `.down` |
| 용도 | 조건부 표시 |

```swift
.transition(.symbolEffect(.appear))
.transition(.symbolEffect(.appear.up))
.transition(.symbolEffect(.appear.down))
```

### `.disappear`
| 속성 | 값 |
|------|-----|
| 설명 | 심볼 퇴장 효과 |
| iOS 버전 | 17+ |
| 방향 옵션 | `.up`, `.down` |
| 용도 | 조건부 숨김 |

```swift
.transition(.symbolEffect(.disappear))
.transition(.symbolEffect(.disappear.down))
```

### `.drawOn` (iOS 26+)
| 속성 | 값 |
|------|-----|
| 설명 | 그려지는 효과 |
| iOS 버전 | 26+ |
| 방향 옵션 | 없음 |
| 용도 | 특별한 진입 효과 |

```swift
.transition(.symbolEffect(.drawOn))
```

---

## Options (공통 옵션)

모든 효과에 적용 가능한 옵션:

```swift
.symbolEffect(.bounce, options: .repeat(3), value: count)
.symbolEffect(.bounce, options: .repeat(.continuous), isActive: isAnimating)
.symbolEffect(.bounce, options: .speed(2), value: count)
.symbolEffect(.bounce, options: .repeat(2).speed(1.5), value: count)
```

| 옵션 | 설명 |
|------|------|
| `.repeat(Int)` | 지정 횟수만큼 반복 |
| `.repeat(.continuous)` | 무한 반복 |
| `.speed(Double)` | 속도 배율 (1.0 = 기본) |
| `.nonRepeating` | 반복 없음 |

---

## 추천 심볼 조합

| 용도 | 심볼 | 효과 |
|------|------|------|
| 로딩 | `arrow.trianglehead.2.clockwise` | `.rotate` |
| 새로고침 | `arrow.clockwise` | `.rotate` |
| 좋아요 | `heart.fill` | `.bounce` (discrete) |
| 알림 | `bell.fill` | `.bounce` |
| 음소거 | `speaker.wave.3.fill` + `.slash` | `.replace` |
| 다운로드 | `arrow.down.circle` | `.bounce` or `.variableColor` |
| Wi-Fi | `wifi` | `.variableColor` |
| 완료 | `checkmark.circle.fill` | `.appear` |
| 경고 | `exclamationmark.triangle.fill` | `.bounce` |
| 동기화 | `arrow.triangle.2.circlepath` | `.rotate` |

---

## iOS 버전별 가용성

| 효과 | iOS 17 | iOS 18 | iOS 26 |
|------|--------|--------|--------|
| `.bounce` | O | O | O |
| `.pulse` | O | O | O |
| `.scale` | O | O | O |
| `.rotate` | O | O | O |
| `.breathe` | O | O | O |
| `.variableColor` | O | O | O |
| `.replace` | O | O | O |
| `.appear` | O | O | O |
| `.disappear` | O | O | O |
| `.drawOn` | X | X | O |

---

## 접근성 고려사항

### Reduce Motion 대응
```swift
@Environment(\.accessibilityReduceMotion) var reduceMotion

Image(systemName: "bell.fill")
    .symbolEffect(.bounce, isActive: !reduceMotion && hasNotification)
```

### Accessibility Label
```swift
Image(systemName: "heart.fill")
    .symbolEffect(.bounce, value: likeCount)
    .accessibilityLabel("좋아요")
    .accessibilityValue(isFavorite ? "선택됨" : "선택 안됨")
```
