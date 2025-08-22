import ComposableArchitecture
import SwiftUI
import ViewComponents

@Reducer
public struct HomeFeature {
    @ObservableState
    public struct State: Equatable {
        public static func == (lhs: HomeFeature.State, rhs: HomeFeature.State) -> Bool {
            lhs.isAlertShowing == rhs.isAlertShowing && lhs.items.map(\.id) == rhs.items.map(\.id)
        }

        var isAlertShowing: Bool = false
        var items: [CardViewEntity] = []

        public init(
            isAlertShowing: Bool = false,
            items: [CardViewEntity] = []
        ) {
            self.isAlertShowing = isAlertShowing
            self.items = items
        }
    }

    public enum Action {
        case onLoad
        case onTappedCardView
        case onRefresh
    }

    public var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .onLoad:
                return .run { send in

                }
            case .onTappedCardView:
                return .none
            case .onRefresh:
                return .none
            }
        }
    }

    public init() {}
}

public struct HomeView2: View {
    public let store: StoreOf<HomeFeature>

    public init(store: StoreOf<HomeFeature>) {
        self.store = store
    }

    public var body: some View {
        Text("Hello, World!")
    }
}
