import Foundation
import Alamofire

final class APIManager {
    static let shared = APIManager()
    private init() {}

    /// One reusable request method for GET, POST, PUT, PATCH and DELETE.
    func request<T: Decodable>(
        _ url: String,
        method: HTTPMethod,
        parameters: Parameters? = nil,
        encoding: ParameterEncoding? = nil,
        headers: HTTPHeaders? = nil,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        let parameterEncoding: ParameterEncoding = encoding
            ?? (method == .get ? URLEncoding.default : JSONEncoding.default)

        AF.request(
            url,
            method: method,
            parameters: parameters,
            encoding: parameterEncoding,
            headers: headers
        )
        .validate(statusCode: 200..<300)
        .responseDecodable(of: T.self) { response in
            switch response.result {
            case .success(let value):
                completion(.success(value))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }

    /// Use when an endpoint returns no JSON body (for example DELETE).
    func request(
        _ url: String,
        method: HTTPMethod,
        parameters: Parameters? = nil,
        encoding: ParameterEncoding? = nil,
        headers: HTTPHeaders? = nil,
        completion: @escaping (Result<Data, Error>) -> Void
    ) {
        let parameterEncoding: ParameterEncoding = encoding
            ?? (method == .get ? URLEncoding.default : JSONEncoding.default)

        AF.request(
            url,
            method: method,
            parameters: parameters,
            encoding: parameterEncoding,
            headers: headers
        )
        .validate(statusCode: 200..<300)
        .responseData { response in
            switch response.result {
            case .success(let data):
                completion(.success(data))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
