---
description: SF Symbol 전반에 대한 도움을 제공합니다. 아이콘 검색, 선택, 커스터마이징, 애니메이션 추가 등을 지원합니다.
---

# SF Symbol Command

SF Symbol 관련 전반적인 도움을 제공합니다.

## 사용법

```
/sf-symbol
/sf-symbol search wifi icons
/sf-symbol 적절한 아이콘 추천
/sf-symbol rendering mode 설명
```

## 지원 기능

### 1. 심볼 검색/추천
- 상황에 맞는 SF Symbol 이름 추천
- 카테고리별 심볼 안내
- SF Symbols 앱 참조 가이드

### 2. 렌더링 모드
```swift
// Monochrome (기본)
Image(systemName: "heart.fill")
    .foregroundStyle(.red)

// Hierarchical
Image(systemName: "square.stack.3d.up.fill")
    .symbolRenderingMode(.hierarchical)
    .foregroundStyle(.blue)

// Palette
Image(systemName: "person.crop.circle.badge.plus")
    .symbolRenderingMode(.palette)
    .foregroundStyle(.blue, .green)

// Multicolor
Image(systemName: "cloud.sun.rain.fill")
    .symbolRenderingMode(.multicolor)
```

### 3. 심볼 변형 (Variants)
```swift
// Fill
Image(systemName: "heart")
    .symbolVariant(.fill)

// Slash
Image(systemName: "speaker.wave.3.fill")
    .symbolVariant(.slash)

// Circle
Image(systemName: "plus")
    .symbolVariant(.circle)
```

### 4. 크기 조절
```swift
// Font 크기
Image(systemName: "star.fill")
    .font(.largeTitle)

// Image Scale
Image(systemName: "star.fill")
    .imageScale(.large)

// 정확한 크기
Image(systemName: "star.fill")
    .font(.system(size: 24))
```

### 5. 애니메이션 (→ /sf-animate)
애니메이션이 필요하면 `/sf-animate` 명령어로 연계합니다.

## 심볼 카테고리

| 카테고리 | 예시 |
|----------|------|
| Communication | `message`, `phone`, `envelope` |
| Weather | `sun.max`, `cloud`, `wind` |
| Objects | `folder`, `doc`, `book` |
| Devices | `iphone`, `desktopcomputer`, `applewatch` |
| Connectivity | `wifi`, `antenna.radiowaves.left.and.right` |
| Transportation | `car`, `airplane`, `bicycle` |
| Human | `person`, `figure.walk`, `hand.raised` |
| Nature | `leaf`, `flame`, `drop` |
| Health | `heart`, `cross`, `pills` |
| Fitness | `figure.run`, `dumbbell`, `sportscourt` |

## 버전별 심볼 가용성

일부 심볼은 특정 iOS 버전에서만 사용 가능합니다. SF Symbols 앱에서 확인하거나 `#available` 체크를 사용하세요:

```swift
if #available(iOS 17, *) {
    Image(systemName: "apple.intelligence")
} else {
    Image(systemName: "brain")
}
```

## 관련 리소스

- `/sf-animate` - 애니메이션 효과 추가
- [SF Symbols 앱](https://developer.apple.com/sf-symbols/) - Apple 공식 앱
- [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/sf-symbols)
