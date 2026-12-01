import UIKit
import Alamofire

class PostAPIViewController: BaseFormViewController {
    private let nameField = UITextField()
    private let jobField = UITextField()
    private let resultLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "POST User"
        view.backgroundColor = .systemBackground
        nameField.placeholder = "Name"
        jobField.placeholder = "Job"
        [nameField, jobField].forEach {
            $0.borderStyle = .roundedRect
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.heightAnchor.constraint(equalToConstant: 48).isActive = true
            view.addSubview($0)
        }
        let submit = makeButton("Create User", action: #selector(createUser))
        resultLabel.numberOfLines = 0
        resultLabel.font = .systemFont(ofSize: 14)
        resultLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(submit)
        view.addSubview(resultLabel)
        NSLayoutConstraint.activate([
            nameField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 28),
            nameField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            nameField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            jobField.topAnchor.constraint(equalTo: nameField.bottomAnchor, constant: 14),
            jobField.leadingAnchor.constraint(equalTo: nameField.leadingAnchor),
            jobField.trailingAnchor.constraint(equalTo: nameField.trailingAnchor),
            submit.topAnchor.constraint(equalTo: jobField.bottomAnchor, constant: 18),
            submit.leadingAnchor.constraint(equalTo: nameField.leadingAnchor),
            submit.trailingAnchor.constraint(equalTo: nameField.trailingAnchor),
            resultLabel.topAnchor.constraint(equalTo: submit.bottomAnchor, constant: 20),
            resultLabel.leadingAnchor.constraint(equalTo: nameField.leadingAnchor),
            resultLabel.trailingAnchor.constraint(equalTo: nameField.trailingAnchor)
        ])
    }

    @objc private func createUser() {
        guard let name = nameField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !name.isEmpty,
              let job = jobField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !job.isEmpty else {
            showMessage("Validation", "Please enter both name and job.")
            return
        }
        showLoading(true)
        APIManager.shared.request(APIConstants.users, method: .post, parameters: ["name": name, "job": job]) { [weak self] (result: Result<UserMutationResponse, Error>) in
            DispatchQueue.main.async {
                self?.showLoading(false)
                switch result {
                case .success(let response):
                    self?.resultLabel.text = "Created successfully\nID: \(response.id ?? 0)\nName: \(response.name ?? name)\nJob: \(response.job ?? job)"
                case .failure(let error):
                    self?.showMessage("POST failed", error.localizedDescription)
                }
            }
        }
    }
}
