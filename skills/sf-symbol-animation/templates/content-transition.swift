// MARK: - Content Transition Effects (콘텐츠 전환)
// iOS 17+ required
// 심볼 변형 또는 다른 심볼로 교체 시 애니메이션

import SwiftUI

// MARK: - Symbol Variant Transition
// 같은 심볼의 variant 간 전환 (slash, fill 등)
struct SymbolVariantTransitionExample: View {
    @State private var isMuted = false

    var body: some View {
        Button {
            withAnimation {
                isMuted.toggle()
            }
        } label: {
            Image(systemName: "speaker.wave.3.fill")
                .font(.largeTitle)
                .symbolVariant(isMuted ? .slash : .none)
                .contentTransition(.symbolEffect(.replace))
        }
    }
}

// MARK: - Replace with Direction
// 방향을 지정한 교체 애니메이션
struct ReplaceWithDirectionExample: View {
    @State private var isEnabled = true

    var body: some View {
        Button {
            withAnimation {
                isEnabled.toggle()
            }
        } label: {
            Image(systemName: "bell.fill")
                .font(.largeTitle)
                .symbolVariant(isEnabled ? .none : .slash)
                .contentTransition(.symbolEffect(.replace.downUp))
        }
    }
}

// Replace 방향 옵션:
// .replace           - 기본 (시스템이 자동 선택)
// .replace.upUp      - 두 심볼 모두 위로
// .replace.downUp    - 나가는 건 아래로, 들어오는 건 위로
// .replace.offUp     - 나가는 건 사라지며, 들어오는 건 위로

// MARK: - Different Symbols Transition
// 완전히 다른 심볼 간 전환
struct DifferentSymbolsTransitionExample: View {
    @State private var isPlaying = false

    var body: some View {
        Button {
            withAnimation {
                isPlaying.toggle()
            }
        } label: {
            Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                .font(.largeTitle)
                .contentTransition(.symbolEffect(.replace))
        }
    }
}

// MARK: - Wifi Signal Strength
// Wi-Fi 신호 강도 표시
struct WifiSignalExample: View {
    @State private var signalLevel: Double = 3

    var body: some View {
        VStack {
            Image(systemName: wifiSymbol(for: Int(signalLevel)))
                .font(.largeTitle)
                .contentTransition(.symbolEffect(.replace.upUp))

            Slider(value: $signalLevel, in: 0...3, step: 1)
                .padding()
        }
    }

    private func wifiSymbol(for level: Int) -> String {
        switch level {
        case 0: return "wifi.slash"
        case 1: return "wifi"
        case 2: return "wifi"
        case 3: return "wifi"
        default: return "wifi"
        }
    }
}

// MARK: - Toggle with Variant
// 토글 스위치 패턴
struct ToggleWithVariantExample: View {
    @State private var notificationsEnabled = true

    var body: some View {
        Button {
            withAnimation {
                notificationsEnabled.toggle()
            }
        } label: {
            Label {
                Text(notificationsEnabled ? "Notifications On" : "Notifications Off")
            } icon: {
                Image(systemName: "bell.fill")
                    .symbolVariant(notificationsEnabled ? .none : .slash)
                    .contentTransition(.symbolEffect(.replace.offUp))
            }
        }
    }
}

// MARK: - Battery Level Indicator
// 배터리 레벨 표시
struct BatteryIndicatorExample: View {
    @State private var batteryLevel: Double = 100

    var body: some View {
        VStack {
            Image(systemName: batterySymbol(for: Int(batteryLevel)))
                .font(.largeTitle)
                .foregroundStyle(batteryColor(for: Int(batteryLevel)))
                .contentTransition(.symbolEffect(.replace))

            Slider(value: $batteryLevel, in: 0...100)
                .padding()
        }
    }

    private func batterySymbol(for level: Int) -> String {
        switch level {
        case 0..<25: return "battery.25percent"
        case 25..<50: return "battery.50percent"
        case 50..<75: return "battery.75percent"
        default: return "battery.100percent"
        }
    }

    private func batteryColor(for level: Int) -> Color {
        level < 20 ? .red : (level < 50 ? .orange : .green)
    }
}

// MARK: - Magic Replace (Automatic)
// 시스템이 자동으로 최적의 전환 선택
struct MagicReplaceExample: View {
    @State private var symbolName = "star"
    let symbols = ["star", "heart", "bell", "bookmark"]

    var body: some View {
        VStack {
            Image(systemName: "\(symbolName).fill")
                .font(.system(size: 60))
                .contentTransition(.symbolEffect(.replace))

            Button("Next Symbol") {
                withAnimation {
                    let currentIndex = symbols.firstIndex(of: symbolName) ?? 0
                    let nextIndex = (currentIndex + 1) % symbols.count
                    symbolName = symbols[nextIndex]
                }
            }
        }
    }
}
