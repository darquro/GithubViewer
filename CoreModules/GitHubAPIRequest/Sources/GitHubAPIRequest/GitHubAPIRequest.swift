import APIClient
import Foundation

public protocol GitHubAPIRequest: APIRequest {
}

extension GitHubAPIRequest {
    public var baseURL: URL { URL(string: "https://api.github.com")! }
}
