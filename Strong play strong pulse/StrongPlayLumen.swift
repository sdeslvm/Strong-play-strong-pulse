import Foundation
import SwiftUI

struct StrongPlayEntryScreen: View {
    @StateObject private var loader: StrongPlayWebLoader

    init(loader: StrongPlayWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            StrongPlayWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                StrongPlayProgressIndicator(value: percent)
            case .failure(let err):
                StrongPlayErrorIndicator(err: err)  // err теперь String
            case .noConnection:
                StrongPlayOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct StrongPlayProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            StrongPlayLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct StrongPlayErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct StrongPlayOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
