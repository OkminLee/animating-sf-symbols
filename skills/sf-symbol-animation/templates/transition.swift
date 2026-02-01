// MARK: - Transition Effects (진입/퇴장)
// iOS 17+ required
// 조건부로 심볼이 나타나거나 사라질 때 애니메이션

import SwiftUI

// MARK: - Basic Appear/Disappear
// 기본 진입/퇴장 효과
struct BasicTransitionExample: View {
    @State private var showCheckmark = false

    var body: some View {
        VStack {
            if showCheckmark {
                Image(systemName: "checkmark.circle.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.green)
                    .transition(.symbolEffect(.appear))
            }

            Button(showCheckmark ? "Hide" : "Show") {
                withAnimation {
                    showCheckmark.toggle()
                }
            }
        }
    }
}

// MARK: - Appear with Direction
// 방향이 있는 진입 효과
struct AppearWithDirectionExample: View {
    @State private var showIcon = false

    var body: some View {
        VStack {
            if showIcon {
                Image(systemName: "arrow.up.circle.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.blue)
                    .transition(.symbolEffect(.appear.up))
            }

            Button(showIcon ? "Hide" : "Show") {
                withAnimation {
                    showIcon.toggle()
                }
            }
        }
    }
}

// Appear 방향 옵션:
// .appear      - 기본 (페이드)
// .appear.up   - 아래에서 위로
// .appear.down - 위에서 아래로

// MARK: - Disappear Effect
// 사라지는 효과 (appear의 반대)
struct DisappearExample: View {
    @State private var showWarning = true

    var body: some View {
        VStack {
            if showWarning {
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.orange)
                    .transition(.symbolEffect(.disappear.down))
            }

            Button("Dismiss Warning") {
                withAnimation {
                    showWarning = false
                }
            }
        }
    }
}

// MARK: - Automatic Transition
// 시스템이 자동으로 최적의 전환 선택
struct AutomaticTransitionExample: View {
    @State private var isComplete = false

    var body: some View {
        VStack {
            if isComplete {
                Image(systemName: "checkmark.seal.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.green)
                    .transition(.symbolEffect)  // 자동 선택
            }

            Button("Complete") {
                withAnimation {
                    isComplete = true
                }
            }
        }
    }
}

// MARK: - Notification Badge Pattern
// 알림 뱃지 패턴
struct NotificationBadgeExample: View {
    @State private var hasNotification = false

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Image(systemName: "bell.fill")
                .font(.largeTitle)

            if hasNotification {
                Circle()
                    .fill(.red)
                    .frame(width: 12, height: 12)
                    .transition(.symbolEffect(.appear))
            }
        }
        .onTapGesture {
            withAnimation {
                hasNotification.toggle()
            }
        }
    }
}

// MARK: - Loading to Complete Pattern
// 로딩 → 완료 전환 패턴
enum LoadingState {
    case idle, loading, complete
}

struct LoadingToCompleteExample: View {
    @State private var loadingState: LoadingState = .idle

    var body: some View {
        VStack {
            ZStack {
                if loadingState == .loading {
                    Image(systemName: "arrow.trianglehead.2.clockwise")
                        .font(.largeTitle)
                        .symbolEffect(.rotate, isActive: true)
                        .transition(.symbolEffect(.disappear))
                }

                if loadingState == .complete {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.green)
                        .transition(.symbolEffect(.appear))
                }
            }
            .frame(height: 50)

            Button("Start") {
                withAnimation {
                    loadingState = .loading
                }

                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    withAnimation {
                        loadingState = .complete
                    }
                }
            }
            .disabled(loadingState != .idle)
        }
    }
}

// MARK: - Conditional Icons Pattern
// 상태에 따른 조건부 아이콘
enum IconStatus {
    case none, success, warning, error
}

struct ConditionalIconsExample: View {
    @State private var status: IconStatus = .none

    var body: some View {
        VStack {
            ZStack {
                if status == .success {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                        .transition(.symbolEffect(.appear.up))
                }
                if status == .warning {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundStyle(.orange)
                        .transition(.symbolEffect(.appear))
                }
                if status == .error {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.red)
                        .transition(.symbolEffect(.appear.down))
                }
            }
            .font(.largeTitle)
            .frame(height: 50)

            HStack {
                Button("Success") {
                    withAnimation { status = .success }
                }
                Button("Warning") {
                    withAnimation { status = .warning }
                }
                Button("Error") {
                    withAnimation { status = .error }
                }
                Button("Clear") {
                    withAnimation { status = .none }
                }
            }
        }
    }
}

// MARK: - Draw On Effect (iOS 26+)
// 그려지는 효과 (iOS 26 이상)
#if swift(>=6.0)
@available(iOS 26.0, *)
struct DrawOnExample: View {
    @State private var showIcon = false

    var body: some View {
        VStack {
            if showIcon {
                Image(systemName: "signature")
                    .font(.largeTitle)
                    .transition(.symbolEffect(.drawOn))
            }

            Button(showIcon ? "Hide" : "Draw") {
                withAnimation {
                    showIcon.toggle()
                }
            }
        }
    }
}
#endif
