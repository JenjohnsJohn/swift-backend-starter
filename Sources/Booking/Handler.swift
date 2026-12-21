import Foundation

private struct Request: Decodable { let guests: Int }

public struct Reply: Encodable, Equatable {
    public let status: Int
    public let code: String
}

public func handle(_ data: Data) -> Reply {
    guard let request = try? JSONDecoder().decode(Request.self, from: data) else {
        return Reply(status: 400, code: "invalid_json")
    }
    guard (1...8).contains(request.guests) else {
        return Reply(status: 422, code: "invalid_party_size")
    }
    return Reply(status: 200, code: "accepted")
}
