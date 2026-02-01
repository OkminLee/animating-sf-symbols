import SwiftUI
import PlaygroundSupport

// MARK: - SF Symbol Animation Demo
// iOS 17+ symbolEffect API 데모
// 이 플레이그라운드는 다양한 SF Symbol 애니메이션 효과를 보여줍니다.

// MARK: - 1. Indefinite Effects (무한 반복)

struct IndefiniteEffectsDemo: View {
    @State private var isBouncing = false
    @State private var isPulsing = false
    @State private var isScaling = false
    @State private var isRotating = false
    @State private var isBreathing = false
    @State private var isVariableColor = false

    var body: some View {
        VStack(spacing: 20) {
            Text("Indefinite Effects")
                .font(.headline)

            HStack(spacing: 30) {
                // Bounce
                VStack {
                    Image(systemName: "bell.fill")
                        .font(.largeTitle)
                        .symbolEffect(.bounce, isActive: isBouncing)
                    Text("Bounce")
                        .font(.caption)
                }
                .onTapGesture { isBouncing.toggle() }

                // Pulse
                VStack {
                    Image(systemName: "heart.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.red)
                        .symbolEffect(.pulse, isActive: isPulsing)
                    Text("Pulse")
                        .font(.caption)
                }
                .onTapGesture { isPulsing.toggle() }

                // Scale
                VStack {
                    Image(systemName: "star.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.yellow)
                        .symbolEffect(.scale.up, isActive: isScaling)
                    Text("Scale")
                        .font(.caption)
                }
                .onTapGesture { isScaling.toggle() }
            }

            HStack(spacing: 30) {
                // Rotate
                VStack {
                    Image(systemName: "arrow.trianglehead.2.clockwise")
                        .font(.largeTitle)
                        .symbolEffect(.rotate, isActive: isRotating)
                    Text("Rotate")
                        .font(.caption)
                }
                .onTapGesture { isRotating.toggle() }

                // Breathe
                VStack {
                    Image(systemName: "ellipsis")
                        .font(.largeTitle)
                        .symbolEffect(.breathe, isActive: isBreathing)
                    Text("Breathe")
                        .font(.caption)
                }
                .onTapGesture { isBreathing.toggle() }

                // Variable Color
                VStack {
                    Image(systemName: "wifi")
                        .font(.largeTitle)
                        .symbolEffect(.variableColor, isActive: isVariableColor)
                    Text("Variable")
                        .font(.caption)
                }
                .onTapGesture { isVariableColor.toggle() }
            }

            Text("탭하여 효과 토글")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

// MARK: - 2. Discrete Effects (일회성)

struct DiscreteEffectsDemo: View {
    @State private var likeCount = 0
    @State private var cartCount = 0
    @State private var notificationCount = 0

    var body: some View {
        VStack(spacing: 20) {
            Text("Discrete Effects")
                .font(.headline)

            HStack(spacing: 40) {
                // Like Button
                VStack {
                    Button {
                        likeCount += 1
                    } label: {
                        Image(systemName: likeCount > 0 ? "heart.fill" : "heart")
                            .font(.largeTitle)
                            .foregroundStyle(likeCount > 0 ? .red : .gray)
                            .symbolEffect(.bounce, value: likeCount)
                    }
                    Text("Like: \(likeCount)")
                        .font(.caption)
                }

                // Cart Button
                VStack {
                    Button {
                        cartCount += 1
                    } label: {
                        Image(systemName: "cart.fill")
                            .font(.largeTitle)
                            .symbolEffect(.bounce.up, value: cartCount)
                    }
                    Text("Cart: \(cartCount)")
                        .font(.caption)
                }

                // Notification
                VStack {
                    Button {
                        notificationCount += 1
                    } label: {
                        Image(systemName: "bell.fill")
                            .font(.largeTitle)
                            .symbolEffect(.bounce, options: .repeat(2), value: notificationCount)
                    }
                    Text("Alerts: \(notificationCount)")
                        .font(.caption)
                }
            }

            Text("탭할 때마다 한 번 애니메이션")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

// MARK: - 3. Content Transition (콘텐츠 전환)

struct ContentTransitionDemo: View {
    @State private var isMuted = false
    @State private var isPlaying = false
    @State private var notificationsEnabled = true

    var body: some View {
        VStack(spacing: 20) {
            Text("Content Transition")
                .font(.headline)

            HStack(spacing: 40) {
                // Mute Toggle
                VStack {
                    Button {
                        withAnimation {
                            isMuted.toggle()
                        }
                    } label: {
                        Image(systemName: "speaker.wave.3.fill")
                            .font(.largeTitle)
                            .symbolVariant(isMuted ? .slash : .none)
                            .contentTransition(.symbolEffect(.replace.downUp))
                    }
                    Text(isMuted ? "Muted" : "Sound On")
                        .font(.caption)
                }

                // Play/Pause
                VStack {
                    Button {
                        withAnimation {
                            isPlaying.toggle()
                        }
                    } label: {
                        Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                            .font(.largeTitle)
                            .contentTransition(.symbolEffect(.replace))
                    }
                    Text(isPlaying ? "Playing" : "Paused")
                        .font(.caption)
                }

                // Notifications
                VStack {
                    Button {
                        withAnimation {
                            notificationsEnabled.toggle()
                        }
                    } label: {
                        Image(systemName: "bell.fill")
                            .font(.largeTitle)
                            .symbolVariant(notificationsEnabled ? .none : .slash)
                            .contentTransition(.symbolEffect(.replace.offUp))
                    }
                    Text(notificationsEnabled ? "On" : "Off")
                        .font(.caption)
                }
            }

            Text("상태 토글 시 부드러운 전환")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

// MARK: - 4. Transition Effects (진입/퇴장)

struct TransitionEffectsDemo: View {
    @State private var showSuccess = false
    @State private var showWarning = false
    @State private var showError = false

    var body: some View {
        VStack(spacing: 20) {
            Text("Transition Effects")
                .font(.headline)

            HStack(spacing: 30) {
                // Success
                VStack {
                    ZStack {
                        if showSuccess {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.largeTitle)
                                .foregroundStyle(.green)
                                .transition(.symbolEffect(.appear.up))
                        }
                    }
                    .frame(height: 40)

                    Button(showSuccess ? "Hide" : "Success") {
                        withAnimation {
                            showSuccess.toggle()
                        }
                    }
                    .font(.caption)
                }

                // Warning
                VStack {
                    ZStack {
                        if showWarning {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .font(.largeTitle)
                                .foregroundStyle(.orange)
                                .transition(.symbolEffect(.appear))
                        }
                    }
                    .frame(height: 40)

                    Button(showWarning ? "Hide" : "Warning") {
                        withAnimation {
                            showWarning.toggle()
                        }
                    }
                    .font(.caption)
                }

                // Error
                VStack {
                    ZStack {
                        if showError {
                            Image(systemName: "xmark.circle.fill")
                                .font(.largeTitle)
                                .foregroundStyle(.red)
                                .transition(.symbolEffect(.appear.down))
                        }
                    }
                    .frame(height: 40)

                    Button(showError ? "Hide" : "Error") {
                        withAnimation {
                            showError.toggle()
                        }
                    }
                    .font(.caption)
                }
            }

            Text("조건부 표시 시 자동 애니메이션")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

// MARK: - 5. Practical Patterns (실용 패턴)

struct PracticalPatternsDemo: View {
    @State private var isLoading = false
    @State private var isFavorite = false
    @State private var favoriteCount = 0
    @State private var downloadState: DownloadState = .idle

    enum DownloadState {
        case idle, downloading, complete
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("Practical Patterns")
                .font(.headline)

            HStack(spacing: 30) {
                // Loading Indicator
                VStack {
                    Button {
                        isLoading.toggle()
                    } label: {
                        Image(systemName: "arrow.trianglehead.2.clockwise")
                            .font(.largeTitle)
                            .foregroundStyle(.blue)
                            .symbolEffect(.rotate, isActive: isLoading)
                    }
                    Text("Loading")
                        .font(.caption)
                }

                // Favorite Button
                VStack {
                    Button {
                        isFavorite.toggle()
                        favoriteCount += 1
                    } label: {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .font(.largeTitle)
                            .foregroundStyle(isFavorite ? .red : .gray)
                            .symbolEffect(.bounce, value: favoriteCount)
                    }
                    Text("Favorite")
                        .font(.caption)
                }

                // Download Button
                VStack {
                    Button {
                        switch downloadState {
                        case .idle:
                            withAnimation { downloadState = .downloading }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                withAnimation { downloadState = .complete }
                            }
                        case .complete:
                            withAnimation { downloadState = .idle }
                        default:
                            break
                        }
                    } label: {
                        ZStack {
                            switch downloadState {
                            case .idle:
                                Image(systemName: "arrow.down.circle")
                                    .transition(.symbolEffect(.appear))
                            case .downloading:
                                Image(systemName: "arrow.down.circle")
                                    .symbolEffect(.variableColor.iterative, isActive: true)
                            case .complete:
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(.green)
                                    .transition(.symbolEffect(.appear))
                            }
                        }
                        .font(.largeTitle)
                    }
                    .disabled(downloadState == .downloading)

                    Text(downloadState == .downloading ? "..." : downloadState == .complete ? "Done" : "Download")
                        .font(.caption)
                }
            }

            Text("실제 앱에서 자주 사용되는 패턴")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

// MARK: - Main Demo View

struct SFSymbolAnimationDemo: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                Text("SF Symbol Animation Demo")
                    .font(.title2)
                    .fontWeight(.bold)

                Text("iOS 17+ symbolEffect API")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Divider()

                IndefiniteEffectsDemo()

                Divider()

                DiscreteEffectsDemo()

                Divider()

                ContentTransitionDemo()

                Divider()

                TransitionEffectsDemo()

                Divider()

                PracticalPatternsDemo()

                Spacer(minLength: 50)
            }
            .padding()
        }
    }
}

// MARK: - Preview

PlaygroundPage.current.setLiveView(
    SFSymbolAnimationDemo()
        .frame(width: 400, height: 900)
)
