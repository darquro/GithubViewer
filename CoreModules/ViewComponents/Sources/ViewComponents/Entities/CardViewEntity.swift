import Foundation

public struct CardViewEntity: Identifiable, Equatable {

    // MARK: Data
    public let id: UUID
    public let imageURL: URL
    public let title: String
    public let subTitle: String
    public let language: String?
    public let star: Int
    public let description: String?
    public let url: URL

    // MARK: User Action
    public var isNavigationPushing: Bool = false

    public init(
        id: UUID = .init(),
        imageURL: URL,
        title: String,
        subTitle: String,
        language: String?,
        star: Int,
        description: String?,
        url: URL
    ) {
        self.id = id
        self.imageURL = imageURL
        self.title = title
        self.subTitle = subTitle
        self.language = language
        self.star = star
        self.description = description
        self.url = url
    }
}
