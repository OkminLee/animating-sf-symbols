// MARK: - Indefinite Symbol Effects (무한 반복)
// iOS 17+ required
// isActive 파라미터로 활성화/비활성화 제어

import SwiftUI

// MARK: - Bounce Effect
// 튕기는 효과 - 주의 끌기, 알림에 적합
struct BounceExample: View {
    @State private var isAnimating = false

    var body: some View {
        Image(systemName: "bell.fill")
            .font(.largeTitle)
            .symbolEffect(.bounce, isActive: isAnimating)
            .onTapGesture {
                isAnimating.toggle()
            }
    }
}

// MARK: - Pulse Effect
// 맥박처럼 깜빡임 - 상태 표시, 활성화 상태에 적합
struct PulseExample: View {
    @State private var isActive = false

    var body: some View {
        Image(systemName: "heart.fill")
            .font(.largeTitle)
            .foregroundStyle(.red)
            .symbolEffect(.pulse, isActive: isActive)
            .onTapGesture {
                isActive.toggle()
            }
    }
}

// MARK: - Scale Effect
// 크기 변화 - 호버, 선택 상태에 적합
struct ScaleExample: View {
    @State private var isHovering = false

    var body: some View {
        Image(systemName: "star.fill")
            .font(.largeTitle)
            .foregroundStyle(.yellow)
            .symbolEffect(.scale.up, isActive: isHovering)
            .onHover { hovering in
                isHovering = hovering
            }
    }
}

// Scale 방향 옵션:
// .scale.up   - 커지는 효과
// .scale.down - 작아지는 효과

// MARK: - Rotate Effect
// 회전 효과 - 로딩, 새로고침에 적합
struct RotateExample: View {
    @State private var isLoading = false

    var body: some View {
        Image(systemName: "arrow.trianglehead.2.clockwise")
            .font(.largeTitle)
            .symbolEffect(.rotate, isActive: isLoading)
            .onTapGesture {
                isLoading.toggle()
            }
    }
}

// MARK: - Breathe Effect
// 숨쉬듯 부드러운 페이드 - 대기 상태에 적합
struct BreatheExample: View {
    @State private var isWaiting = true

    var body: some View {
        Image(systemName: "ellipsis")
            .font(.largeTitle)
            .symbolEffect(.breathe, isActive: isWaiting)
    }
}

// MARK: - Variable Color Effect
// 색상 변화 - 진행률, 상태 변화에 적합
struct VariableColorExample: View {
    @State private var isDownloading = false

    var body: some View {
        Image(systemName: "wifi")
            .font(.largeTitle)
            .symbolEffect(.variableColor, isActive: isDownloading)
            .onTapGesture {
                isDownloading.toggle()
            }
    }
}

// Variable Color 옵션:
// .variableColor.iterative          - 순차적 색상 변화
// .variableColor.iterative.reversing - 순차적 + 역방향
// .variableColor.cumulative         - 누적 색상 변화

// MARK: - Options
// 모든 Indefinite 효과에 options 적용 가능
struct OptionsExample: View {
    @State private var isAnimating = false

    var body: some View {
        Image(systemName: "sparkles")
            .font(.largeTitle)
            .symbolEffect(
                .bounce,
                options: .repeat(.continuous).speed(1.5),
                isActive: isAnimating
            )
    }
}

// Options:
// .repeat(count)     - 반복 횟수 (Int)
// .repeat(.continuous) - 무한 반복
// .speed(multiplier) - 속도 배율 (Double)
// .nonRepeating      - 반복 없음
