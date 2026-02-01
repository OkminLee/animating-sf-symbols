import SwiftUI
import PlaygroundSupport

// MARK: - SF Symbol Animation Examples
// From: https://nilcoalescing.com/blog/AnimatingSFSymbolsInSwiftUI/
// iOS 17+ required

// MARK: - 1. Hover Scaling Symbol (Indefinite Effect)
// 호버 시 스케일 업 효과

struct HoverScalingSymbol: View {
    let systemName: String

    @State private var isHovering = false

    var body: some View {
        Image(systemName: systemName)
            .font(.system(size: 50))
            .symbolEffect(.scale.up, isActive: isHovering)
            .onHover { hovering in
                isHovering = hovering
            }
            // iOS에서는 탭으로 토글
            .onTapGesture {
                isHovering.toggle()
            }
    }
}

// MARK: - 2. Recording Symbol with Breathe Effect (Indefinite Effect)
// 녹음 중 숨쉬는 효과

struct RecordingSymbol: View {
    @State private var isRecording = false

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "record")
                .font(.system(size: 50))
                .symbolVariant(.circle)
                .foregroundStyle(isRecording ? .red : .gray)
                .symbolEffect(.breathe, isActive: isRecording)

            Button(isRecording ? "Stop" : "Record") {
                isRecording.toggle()
            }
        }
    }
}

// MARK: - 3. Variable Color with Options (Indefinite Effect)
// 파형 색상 변화 효과

struct WaveformSymbol: View {
    @State private var isAnimating = false

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "waveform")
                .font(.system(size: 50))
                .symbolEffect(
                    .variableColor.iterative.reversing,
                    isActive: isAnimating
                )

            Button(isAnimating ? "Stop" : "Start") {
                isAnimating.toggle()
            }
        }
    }
}

// MARK: - 4. Basket with Discrete Bounce (Discrete Effect)
// 장바구니 추가 시 튕기는 효과

struct BasketView: View {
    @State private var numOfItems = 0

    var body: some View {
        VStack(spacing: 30) {
            ZStack(alignment: .topTrailing) {
                Image(systemName: "basket")
                    .font(.system(size: 50))
                    .symbolEffect(.bounce, value: numOfItems)

                if numOfItems > 0 {
                    Text("\(numOfItems)")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                        .padding(6)
                        .background(.red, in: Circle())
                        .offset(x: 10, y: -10)
                }
            }

            Button("Add to basket") {
                numOfItems += 1
            }
        }
    }
}

// MARK: - 5. Basket with Bounce Options (Discrete Effect with Options)
// 반복 및 속도 옵션 적용

struct BasketWithOptionsView: View {
    @State private var numOfItems = 0

    var body: some View {
        VStack(spacing: 30) {
            ZStack(alignment: .topTrailing) {
                Image(systemName: "basket.fill")
                    .font(.system(size: 50))
                    .foregroundStyle(.orange)
                    .symbolEffect(
                        .bounce,
                        options: .repeat(2).speed(2),
                        value: numOfItems
                    )

                if numOfItems > 0 {
                    Text("\(numOfItems)")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                        .padding(6)
                        .background(.orange, in: Circle())
                        .offset(x: 10, y: -10)
                }
            }

            Button("Add (2x bounce, 2x speed)") {
                numOfItems += 1
            }
        }
    }
}

// MARK: - 6. Notification Button with Content Transition
// 알림 토글 (슬래시 변형)

struct NotificationButton: View {
    @State private var notificationsEnabled = true

    var body: some View {
        VStack(spacing: 20) {
            Button {
                notificationsEnabled.toggle()
            } label: {
                Image(systemName: "bell")
                    .font(.system(size: 50))
            }
            .buttonStyle(.borderless)
            .symbolVariant(notificationsEnabled ? .none : .slash)
            .contentTransition(.symbolEffect)

            Text(notificationsEnabled ? "Enabled" : "Disabled")
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - 7. Weather Symbol Transition (Content Transition between different symbols)
// 다른 심볼 간 전환

struct WeatherSymbol: View {
    @State private var isSunny = true

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: isSunny ? "sun.max.fill" : "cloud.fill")
                .font(.system(size: 50))
                .foregroundStyle(isSunny ? .yellow : .gray)
                .contentTransition(.symbolEffect)

            Button("Toggle Weather") {
                withAnimation {
                    isSunny.toggle()
                }
            }

            Text(isSunny ? "Sunny" : "Cloudy")
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - 8. Snowflake Transition (Symbol Effect Transition)
// 조건부 표시 시 전환 효과

struct SnowflakeTransition: View {
    @State private var isSnowing = false

    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                if isSnowing {
                    Image(systemName: "snowflake")
                        .font(.system(size: 50))
                        .foregroundStyle(.cyan)
                        .transition(.symbolEffect)
                }
            }
            .frame(height: 60)

            Button(isSnowing ? "Stop Snow" : "Let it Snow") {
                withAnimation {
                    isSnowing.toggle()
                }
            }
        }
    }
}

// MARK: - 9. Wind Symbol with Draw On Effect (iOS 26+)
// 그려지는 효과 (iOS 26 이상)

struct WindTransition: View {
    @State private var isWindy = false

    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                if isWindy {
                    Image(systemName: "wind")
                        .font(.system(size: 50))
                        .foregroundStyle(.mint)
                        .transition(.symbolEffect(.drawOn))
                }
            }
            .frame(height: 60)

            Button(isWindy ? "Calm" : "Windy") {
                withAnimation {
                    isWindy.toggle()
                }
            }

            Text("(drawOn: iOS 26+)")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - Additional Examples

// MARK: - 10. Replace Direction Options
// 방향 차이를 명확히 보기 위해 큰 아이콘 + 두 심볼 간 토글

struct ReplaceDirectionDemo: View {
    @State private var isFirst1 = true
    @State private var isFirst2 = true
    @State private var isFirst3 = true
    @State private var isFirst4 = true

    var body: some View {
        VStack(spacing: 15) {
            Text("방향 차이 비교 (큰 아이콘)")
                .font(.headline)

            Text("나가는 심볼↔들어오는 심볼 이동 방향 관찰")
                .font(.caption)
                .foregroundStyle(.secondary)

            // 2x2 그리드로 크게 표시
            VStack(spacing: 25) {
                HStack(spacing: 50) {
                    // 기본 (byLayer)
                    VStack {
                        Image(systemName: isFirst1 ? "arrow.up.circle.fill" : "arrow.down.circle.fill")
                            .font(.system(size: 70))
                            .foregroundStyle(isFirst1 ? .blue : .orange)
                            .frame(width: 80, height: 80)
                            .contentTransition(.symbolEffect(.replace.byLayer))
                            .onTapGesture {
                                withAnimation(.easeInOut(duration: 0.5)) {
                                    isFirst1.toggle()
                                }
                            }
                        Text(".byLayer")
                            .font(.caption)
                        Text("기본")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }

                    // upUp - 둘 다 위로
                    VStack {
                        Image(systemName: isFirst2 ? "arrow.up.circle.fill" : "arrow.down.circle.fill")
                            .font(.system(size: 70))
                            .foregroundStyle(isFirst2 ? .blue : .orange)
                            .frame(width: 80, height: 80)
                            .contentTransition(.symbolEffect(.replace.upUp))
                            .onTapGesture {
                                withAnimation(.easeInOut(duration: 0.5)) {
                                    isFirst2.toggle()
                                }
                            }
                        Text(".upUp")
                            .font(.caption)
                        Text("둘 다 ↑")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }

                HStack(spacing: 50) {
                    // downUp - 나가는 건 아래, 들어오는 건 위
                    VStack {
                        Image(systemName: isFirst3 ? "arrow.up.circle.fill" : "arrow.down.circle.fill")
                            .font(.system(size: 70))
                            .foregroundStyle(isFirst3 ? .blue : .orange)
                            .frame(width: 80, height: 80)
                            .contentTransition(.symbolEffect(.replace.downUp))
                            .onTapGesture {
                                withAnimation(.easeInOut(duration: 0.5)) {
                                    isFirst3.toggle()
                                }
                            }
                        Text(".downUp")
                            .font(.caption)
                        Text("나감↓ 들어옴↑")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }

                    // offUp - 나가는 건 페이드, 들어오는 건 위로
                    VStack {
                        Image(systemName: isFirst4 ? "arrow.up.circle.fill" : "arrow.down.circle.fill")
                            .font(.system(size: 70))
                            .foregroundStyle(isFirst4 ? .blue : .orange)
                            .frame(width: 80, height: 80)
                            .contentTransition(.symbolEffect(.replace.offUp))
                            .onTapGesture {
                                withAnimation(.easeInOut(duration: 0.5)) {
                                    isFirst4.toggle()
                                }
                            }
                        Text(".offUp")
                            .font(.caption)
                        Text("나감: fade, 들어옴↑")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
    }
}

// MARK: - 11. All Indefinite Effects Comparison
// 모든 Indefinite 효과 비교

struct AllIndefiniteEffects: View {
    @State private var isActive = true

    var body: some View {
        VStack(spacing: 15) {
            Toggle("Active", isOn: $isActive)
                .padding(.horizontal)

            HStack(spacing: 25) {
                VStack {
                    Image(systemName: "bell.fill")
                        .symbolEffect(.bounce, isActive: isActive)
                    Text("bounce")
                        .font(.caption2)
                }

                VStack {
                    Image(systemName: "heart.fill")
                        .foregroundStyle(.red)
                        .symbolEffect(.pulse, isActive: isActive)
                    Text("pulse")
                        .font(.caption2)
                }

                VStack {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .symbolEffect(.scale.up, isActive: isActive)
                    Text("scale")
                        .font(.caption2)
                }
            }
            .font(.title)

            HStack(spacing: 25) {
                VStack {
                    Image(systemName: "arrow.clockwise")
                        .symbolEffect(.rotate, isActive: isActive)
                    Text("rotate")
                        .font(.caption2)
                }

                VStack {
                    Image(systemName: "ellipsis")
                        .symbolEffect(.breathe, isActive: isActive)
                    Text("breathe")
                        .font(.caption2)
                }

                VStack {
                    Image(systemName: "wifi")
                        .symbolEffect(.variableColor, isActive: isActive)
                    Text("variable")
                        .font(.caption2)
                }
            }
            .font(.title)
        }
    }
}

// MARK: - Main Demo View

struct SFSymbolAnimationDemo: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                Text("SF Symbol Animation")
                    .font(.title2)
                    .fontWeight(.bold)

                Link("nilcoalescing.com/blog", destination: URL(string: "https://nilcoalescing.com/blog/AnimatingSFSymbolsInSwiftUI/")!)
                    .font(.caption)

                Divider()

                // 1. Hover Scaling
                Group {
                    Text("1. Hover Scaling (tap to toggle)")
                        .font(.headline)
                    HoverScalingSymbol(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                }

                Divider()

                // 2. Recording Breathe
                Group {
                    Text("2. Recording Breathe Effect")
                        .font(.headline)
                    RecordingSymbol()
                }

                Divider()

                // 3. Variable Color
                Group {
                    Text("3. Variable Color (iterative.reversing)")
                        .font(.headline)
                    WaveformSymbol()
                }

                Divider()

                // 4. Basket Bounce
                Group {
                    Text("4. Basket Discrete Bounce")
                        .font(.headline)
                    BasketView()
                }

                Divider()

                // 5. Basket with Options
                Group {
                    Text("5. Basket with Options")
                        .font(.headline)
                    BasketWithOptionsView()
                }

                Divider()

                // 6. Notification Toggle
                Group {
                    Text("6. Notification Content Transition")
                        .font(.headline)
                    NotificationButton()
                }

                Divider()

                // 7. Weather Symbol
                Group {
                    Text("7. Weather Symbol Transition")
                        .font(.headline)
                    WeatherSymbol()
                }

                Divider()

                // 8. Snowflake Transition
                Group {
                    Text("8. Snowflake Transition")
                        .font(.headline)
                    SnowflakeTransition()
                }

                Divider()

                // 9. Wind Draw On
                Group {
                    Text("9. Wind Transition (drawOn)")
                        .font(.headline)
                    WindTransition()
                }

                Divider()

                // 10. Replace Directions
                Group {
                    Text("10. Replace Direction Options")
                        .font(.headline)
                    ReplaceDirectionDemo()
                }

                Divider()

                // 11. All Indefinite Effects
                Group {
                    Text("11. All Indefinite Effects")
                        .font(.headline)
                    AllIndefiniteEffects()
                }

                Spacer(minLength: 50)
            }
            .padding()
        }
    }
}

// MARK: - Live View

PlaygroundPage.current.setLiveView(
    SFSymbolAnimationDemo()
        .frame(width: 400, height: 1200)
)
