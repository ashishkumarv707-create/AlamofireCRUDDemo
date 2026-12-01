import UIKit
import Alamofire

class DeleteAPIViewController: BaseFormViewController {
    private let idField = UITextField()
    private let resultLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "DELETE User"
        view.backgroundColor = .systemBackground
        idField.placeholder = "User ID (e.g. 1)"
        idField.keyboardType = .numberPad
        idField.borderStyle = .roundedRect
        idField.translatesAutoresizingMaskIntoConstraints = false
        idField.heightAnchor.constraint(equalToConstant: 48).isActive = true
        let deleteButton = makeButton("Delete User", action: #selector(confirmDelete))
        deleteButton.configuration?.baseBackgroundColor = .systemRed
        resultLabel.numberOfLines = 0
        resultLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(idField)
        view.addSubview(deleteButton)
        view.addSubview(resultLabel)
        NSLayoutConstraint.activate([
            idField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 28),
            idField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            idField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            deleteButton.topAnchor.constraint(equalTo: idField.bottomAnchor, constant: 18),
            deleteButton.leadingAnchor.constraint(equalTo: idField.leadingAnchor),
            deleteButton.trailingAnchor.constraint(equalTo: idField.trailingAnchor),
            resultLabel.topAnchor.constraint(equalTo: deleteButton.bottomAnchor, constant: 20),
            resultLabel.leadingAnchor.constraint(equalTo: idField.leadingAnchor),
            resultLabel.trailingAnchor.constraint(equalTo: idField.trailingAnchor)
        ])
    }

    @objc private func confirmDelete() {
        guard let text = idField.text, let id = Int(text), id > 0 else {
            showMessage("Validation", "Enter a valid user ID.")
            return
        }
        let alert = UIAlertController(title: "Delete user?", message: "Are you sure you want to delete user \(id)?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { [weak self] _ in
            self?.deleteUser(id: id)
        })
        present(alert, animated: true)
    }

    private func deleteUser(id: Int) {
        showLoading(true)
        APIManager.shared.request("\(APIConstants.users)/\(id)", method: .delete) { [weak self] (result: Result<Data, Error>) in
            DispatchQueue.main.async {
                self?.showLoading(false)
                switch result {
                case .success:
                    self?.resultLabel.text = "DELETE request completed successfully for user ID \(id)."
                case .failure(let error):
                    self?.showMessage("DELETE failed", error.localizedDescription)
                }
            }
        }
    }
}
