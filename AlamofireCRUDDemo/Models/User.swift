import Foundation

struct User: Decodable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String?
    let website: String?
}

struct UserMutationResponse: Decodable {
    let id: Int?
    let name: String?
    let job: String?
    let username: String?
    let email: String?
    let title: String?
    let body: String?
    let userId: Int?
}
