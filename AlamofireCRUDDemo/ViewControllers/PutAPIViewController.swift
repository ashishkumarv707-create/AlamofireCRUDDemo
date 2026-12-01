import UIKit
import Alamofire

class PutAPIViewController: BaseFormViewController {
    private let idField = UITextField()
    private let nameField = UITextField()
    private let jobField = UITextField()
    private let resultLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "PUT User"
        view.backgroundColor = .systemBackground
        idField.placeholder = "User ID (e.g. 1)"
        nameField.placeholder = "Updated name"
        jobField.placeholder = "Updated job"
        idField.keyboardType = .numberPad
        [idField, nameField, jobField].forEach {
            $0.borderStyle = .roundedRect
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.heightAnchor.constraint(equalToConstant: 48).isActive = true
            view.addSubview($0)
        }
        let submit = makeButton("Update User", action: #selector(updateUser))
        resultLabel.numberOfLines = 0
        resultLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(submit)
        view.addSubview(resultLabel)
        NSLayoutConstraint.activate([
            idField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 28),
            idField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            idField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            nameField.topAnchor.constraint(equalTo: idField.bottomAnchor, constant: 14),
            nameField.leadingAnchor.constraint(equalTo: idField.leadingAnchor),
            nameField.trailingAnchor.constraint(equalTo: idField.trailingAnchor),
            jobField.topAnchor.constraint(equalTo: nameField.bottomAnchor, constant: 14),
            jobField.leadingAnchor.constraint(equalTo: idField.leadingAnchor),
            jobField.trailingAnchor.constraint(equalTo: idField.trailingAnchor),
            submit.topAnchor.constraint(equalTo: jobField.bottomAnchor, constant: 18),
            submit.leadingAnchor.constraint(equalTo: idField.leadingAnchor),
            submit.trailingAnchor.constraint(equalTo: idField.trailingAnchor),
            resultLabel.topAnchor.constraint(equalTo: submit.bottomAnchor, constant: 20),
            resultLabel.leadingAnchor.constraint(equalTo: idField.leadingAnchor),
            resultLabel.trailingAnchor.constraint(equalTo: idField.trailingAnchor)
        ])
    }

    @objc private func updateUser() {
        guard let idText = idField.text, let id = Int(idText), id > 0,
              let name = nameField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !name.isEmpty,
              let job = jobField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !job.isEmpty else {
            showMessage("Validation", "Enter a valid user ID, name and job.")
            return
        }
        showLoading(true)
        APIManager.shared.request("\(APIConstants.users)/\(id)", method: .put, parameters: ["name": name, "job": job]) { [weak self] (result: Result<UserMutationResponse, Error>) in
            DispatchQueue.main.async {
                self?.showLoading(false)
                switch result {
                case .success(let response):
                    self?.resultLabel.text = "Updated successfully\nID: \(response.id ?? id)\nName: \(response.name ?? name)\nJob: \(response.job ?? job)"
                case .failure(let error):
                    self?.showMessage("PUT failed", error.localizedDescription)
                }
            }
        }
    }
}
