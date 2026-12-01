# Alamofire CRUD Demo (UIKit + Storyboard)

A four-tab iOS demo using one reusable Alamofire request layer:

- GET: fetch and display users
- POST: create a mock user
- PUT: update a mock user
- DELETE: delete a mock user

## Requirements
- Xcode 15 or later (tested project settings target iOS 15.6)
- Swift 5
- Internet connection

## Open and run
1. Unzip the project.
2. Open `AlamofireCRUDDemo.xcodeproj` in Xcode.
3. Select the `AlamofireCRUDDemo` project, then the app target.
4. Under **Signing & Capabilities**, select your Apple development team. Change the bundle identifier if needed.
5. Xcode should resolve the Alamofire Swift Package automatically. If not, choose **File → Packages → Resolve Package Versions**.
6. Select an iPhone simulator or device and press **Run**.

## Alamofire package
The project uses the official Swift Package:
`https://github.com/Alamofire/Alamofire`
Version rule: up to the next major version from 5.9.1.

## API endpoints
Base URL: `https://jsonplaceholder.typicode.com`

| Screen | Method | URL |
|---|---|---|
| GET | GET | `/users` |
| POST | POST | `/users` |
| PUT | PUT | `/users/{id}` |
| DELETE | DELETE | `/users/{id}` |

## Important note about the dummy API
JSONPlaceholder is a fake REST API. POST and PUT return simulated response objects, and DELETE returns a successful response, but changes are not persisted on the server. Refreshing GET will therefore still show the original sample users.

## Reusable API method
All calls go through `APIManager.shared.request(...)`. It selects URL encoding for GET and JSON encoding for POST/PUT by default. DELETE uses the `Data` response overload because a delete endpoint may return an empty body.

## Add another API
```swift
APIManager.shared.request(
    "https://jsonplaceholder.typicode.com/users/1",
    method: .get
) { (result: Result<User, Error>) in
    switch result {
    case .success(let user):
        print(user.name)
    case .failure(let error):
        print(error.localizedDescription)
    }
}
```

## Project structure
```text
AlamofireCRUDDemo/
├── AppDelegate.swift
├── SceneDelegate.swift
├── Info.plist
├── Network/
│   ├── APIConstants.swift
│   └── APIManager.swift
├── Models/
│   └── User.swift
├── ViewControllers/
│   ├── BaseFormViewController.swift
│   ├── GetAPIViewController.swift
│   ├── PostAPIViewController.swift
│   ├── PutAPIViewController.swift
│   └── DeleteAPIViewController.swift
└── Resources/
    └── Main.storyboard
```
