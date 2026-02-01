// MARK: - SF Symbol Animation Common Patterns
// 실제 앱에서 자주 사용되는 SF Symbol 애니메이션 패턴 모음
// iOS 17+ required

import SwiftUI

// MARK: - 1. Like/Favorite Button
// 좋아요/즐겨찾기 버튼
struct LikeButton: View {
    @Binding var isFavorite: Bool
    @State private var animationTrigger = 0

    var body: some View {
        Button {
            isFavorite.toggle()
            animationTrigger += 1
        } label: {
            Image(systemName: isFavorite ? "heart.fill" : "heart")
                .font(.title)
                .foregroundStyle(isFavorite ? .red : .gray)
                .symbolEffect(.bounce, value: animationTrigger)
        }
    }
}

// MARK: - 2. Loading Indicator
// 로딩 인디케이터
struct LoadingIndicator: View {
    var isLoading: Bool

    var body: some View {
        Image(systemName: "arrow.trianglehead.2.clockwise")
            .font(.title)
            .symbolEffect(.rotate, isActive: isLoading)
    }
}

// MARK: - 3. Mute Toggle
// 음소거 토글
struct MuteToggle: View {
    @Binding var isMuted: Bool

    var body: some View {
        Button {
            withAnimation {
                isMuted.toggle()
            }
        } label: {
            Image(systemName: "speaker.wave.3.fill")
                .font(.title)
                .symbolVariant(isMuted ? .slash : .none)
                .contentTransition(.symbolEffect(.replace.downUp))
        }
    }
}

// MARK: - 4. Notification Bell
// 알림 벨
struct NotificationBell: View {
    @Binding var hasNotification: Bool
    @State private var triggerValue = 0

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Image(systemName: "bell.fill")
                .font(.title)
                .symbolEffect(.bounce, value: triggerValue)

            if hasNotification {
                Circle()
                    .fill(.red)
                    .frame(width: 10, height: 10)
                    .transition(.symbolEffect(.appear))
            }
        }
        .onChange(of: hasNotification) { _, newValue in
            if newValue {
                triggerValue += 1
            }
        }
    }
}

// MARK: - 5. Play/Pause Button
// 재생/일시정지 버튼
struct PlayPauseButton: View {
    @Binding var isPlaying: Bool

    var body: some View {
        Button {
            withAnimation {
                isPlaying.toggle()
            }
        } label: {
            Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                .font(.title)
                .contentTransition(.symbolEffect(.replace))
        }
    }
}

// MARK: - 6. Download Button
// 다운로드 버튼
enum DownloadState {
    case idle, downloading, complete, failed
}

struct DownloadButton: View {
    @Binding var state: DownloadState
    @State private var triggerValue = 0

    var body: some View {
        Button {
            handleTap()
        } label: {
            ZStack {
                switch state {
                case .idle:
                    Image(systemName: "arrow.down.circle")
                        .transition(.symbolEffect(.appear))

                case .downloading:
                    Image(systemName: "arrow.down.circle")
                        .symbolEffect(.variableColor.iterative, isActive: true)
                        .transition(.symbolEffect)

                case .complete:
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                        .symbolEffect(.bounce, value: triggerValue)
                        .transition(.symbolEffect(.appear))

                case .failed:
                    Image(systemName: "exclamationmark.circle.fill")
                        .foregroundStyle(.red)
                        .symbolEffect(.bounce, value: triggerValue)
                        .transition(.symbolEffect(.appear))
                }
            }
            .font(.title)
        }
    }

    private func handleTap() {
        switch state {
        case .idle:
            withAnimation { state = .downloading }
        case .complete, .failed:
            withAnimation { state = .idle }
        default:
            break
        }
    }
}

// MARK: - 7. Wi-Fi Signal
// Wi-Fi 신호 강도
struct WifiSignal: View {
    var signalStrength: Int // 0-3

    var body: some View {
        Image(systemName: symbolName)
            .font(.title)
            .contentTransition(.symbolEffect(.replace.upUp))
    }

    private var symbolName: String {
        switch signalStrength {
        case 0: return "wifi.slash"
        case 1: return "wifi"
        case 2: return "wifi"
        default: return "wifi"
        }
    }
}

// MARK: - 8. Bookmark Toggle
// 북마크 토글
struct BookmarkToggle: View {
    @Binding var isBookmarked: Bool
    @State private var animationTrigger = 0

    var body: some View {
        Button {
            isBookmarked.toggle()
            animationTrigger += 1
        } label: {
            Image(systemName: isBookmarked ? "bookmark.fill" : "bookmark")
                .font(.title)
                .foregroundStyle(isBookmarked ? .yellow : .gray)
                .symbolEffect(.bounce, value: animationTrigger)
        }
    }
}

// MARK: - 9. Cart Add Animation
// 장바구니 추가 애니메이션
struct CartButton: View {
    @Binding var itemCount: Int

    var body: some View {
        Button {
            itemCount += 1
        } label: {
            ZStack(alignment: .topTrailing) {
                Image(systemName: "cart.fill")
                    .font(.title)
                    .symbolEffect(.bounce, value: itemCount)

                if itemCount > 0 {
                    Text("\(itemCount)")
                        .font(.caption2)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                        .padding(4)
                        .background(.red, in: Circle())
                        .transition(.symbolEffect(.appear))
                }
            }
        }
    }
}

// MARK: - 10. Settings Gear
// 설정 기어 (호버/탭 시 회전)
struct SettingsGear: View {
    @State private var isActive = false

    var body: some View {
        Button {
            isActive.toggle()
        } label: {
            Image(systemName: "gearshape.fill")
                .font(.title)
                .symbolEffect(.rotate, isActive: isActive)
        }
    }
}

// MARK: - 11. Status Indicator
// 상태 표시기
enum StatusType {
    case success, warning, error, info
}

struct StatusIndicator: View {
    var status: StatusType
    @State private var triggerValue = 0

    var body: some View {
        Image(systemName: symbolName)
            .font(.title)
            .foregroundStyle(color)
            .symbolEffect(.bounce, value: triggerValue)
            .onAppear { triggerValue += 1 }
    }

    private var symbolName: String {
        switch status {
        case .success: return "checkmark.circle.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .error: return "xmark.circle.fill"
        case .info: return "info.circle.fill"
        }
    }

    private var color: Color {
        switch status {
        case .success: return .green
        case .warning: return .orange
        case .error: return .red
        case .info: return .blue
        }
    }
}

// MARK: - 12. Sync Button
// 동기화 버튼
struct SyncButton: View {
    @Binding var isSyncing: Bool

    var body: some View {
        Button {
            isSyncing.toggle()
        } label: {
            Image(systemName: "arrow.triangle.2.circlepath")
                .font(.title)
                .symbolEffect(.rotate, isActive: isSyncing)
        }
        .disabled(isSyncing)
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: 30) {
        LikeButton(isFavorite: .constant(false))
        LoadingIndicator(isLoading: true)
        MuteToggle(isMuted: .constant(false))
        PlayPauseButton(isPlaying: .constant(false))
        SettingsGear()
    }
    .padding()
}
