// MARK: - Discrete Symbol Effects (일회성)
// iOS 17+ required
// value 파라미터 변경 시 한 번 트리거

import SwiftUI

// MARK: - Basic Discrete Bounce
// 값이 변경될 때마다 한 번 튕김
struct DiscreteBounceExample: View {
    @State private var count = 0

    var body: some View {
        VStack {
            Image(systemName: "basket.fill")
                .font(.largeTitle)
                .symbolEffect(.bounce, value: count)

            Button("Add to Cart") {
                count += 1
            }
        }
    }
}

// MARK: - Discrete with Options
// 옵션을 조합하여 커스터마이징
struct DiscreteWithOptionsExample: View {
    @State private var notificationCount = 0

    var body: some View {
        VStack {
            Image(systemName: "bell.fill")
                .font(.largeTitle)
                .symbolEffect(
                    .bounce,
                    options: .repeat(2).speed(2),
                    value: notificationCount
                )

            Button("New Notification") {
                notificationCount += 1
            }
        }
    }
}

// MARK: - Like Button Pattern
// 좋아요 버튼의 일반적인 패턴
struct LikeButtonExample: View {
    @State private var isFavorite = false
    @State private var likeCount = 0

    var body: some View {
        Button {
            isFavorite.toggle()
            likeCount += 1
        } label: {
            Image(systemName: isFavorite ? "heart.fill" : "heart")
                .font(.largeTitle)
                .foregroundStyle(isFavorite ? .red : .gray)
                .symbolEffect(.bounce, value: likeCount)
        }
    }
}

// MARK: - Download Complete Pattern
// 다운로드 완료 피드백
struct DownloadCompleteExample: View {
    @State private var downloadComplete = false
    @State private var triggerValue = 0

    var body: some View {
        VStack {
            Image(systemName: downloadComplete ? "checkmark.circle.fill" : "arrow.down.circle")
                .font(.largeTitle)
                .foregroundStyle(downloadComplete ? .green : .blue)
                .symbolEffect(.bounce, options: .speed(1.5), value: triggerValue)

            Button("Complete Download") {
                downloadComplete = true
                triggerValue += 1
            }
        }
    }
}

// MARK: - Error Feedback Pattern
// 에러 발생 시 피드백
struct ErrorFeedbackExample: View {
    @State private var errorCount = 0

    var body: some View {
        VStack {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.largeTitle)
                .foregroundStyle(.orange)
                .symbolEffect(.bounce, options: .repeat(3), value: errorCount)

            Button("Trigger Error") {
                errorCount += 1
            }
        }
    }
}

// MARK: - Multiple Effects Pattern
// 여러 값에 따른 다른 효과
struct MultipleEffectsExample: View {
    @State private var addCount = 0
    @State private var removeCount = 0

    var body: some View {
        HStack(spacing: 40) {
            Button {
                addCount += 1
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.green)
                    .symbolEffect(.bounce.up, value: addCount)
            }

            Button {
                removeCount += 1
            } label: {
                Image(systemName: "minus.circle.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.red)
                    .symbolEffect(.bounce.down, value: removeCount)
            }
        }
    }
}

// Discrete Bounce 방향:
// .bounce.up       - 위로 튕김
// .bounce.down     - 아래로 튕김
// .bounce          - 기본 (위로)
