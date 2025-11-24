//
//  FamilyViewController.swift
//  LMS_iOS
//
//  Created by SPSOFT on 26/09/25.
//

import UIKit
import UniformTypeIdentifiers

class FamilyViewController: UIViewController, UIDocumentPickerDelegate {

    // MARK: - IBOutlets
    @IBOutlet weak var fatherNameTxtField: UITextField!
    @IBOutlet weak var fatherDateOfBirthTxtField: UITextField!
    @IBOutlet weak var fatherAadharNumberTxtField: UITextField!
    @IBOutlet weak var fatherMobileNumberTxtField: UITextField!

    @IBOutlet weak var motherNameTxtField: UITextField!
    @IBOutlet weak var motherDateOfBirthTxtField: UITextField!
    @IBOutlet weak var motherAadharNumberTxtField: UITextField!
    @IBOutlet weak var motherMobileNumberTxtField: UITextField!

    @IBOutlet weak var spouseNameTxtField: UITextField!
    @IBOutlet weak var spouseDateOfBirthTxtField: UITextField!
    @IBOutlet weak var spouseAadharNumberTxtField: UITextField!
    @IBOutlet weak var spouseMobileNumberTxtField: UITextField!

    // MARK: - Properties
    private var familyProfile: FamilyDetails?
    private var selectedRelationForUpload: String?

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        fetchFamilyProfile()
    }

    // MARK: - Networking
    private func fetchFamilyProfile() {
        startProgressHUD()

        let parameters: [String: Any] = [:]
        NetworkManager.shared.load(path: "associates/familyDetails/1149", method: .get, params: parameters) { [weak self] (data, error, success) in
            guard let self = self else { return }

            DispatchQueue.main.async {
                self.stopProgressHUD()

                guard success == true else {
                    self.showAlert(title: "Error", message: "Network request failed.")
                    return
                }

                guard let responseData = data else {
                    self.showAlert(title: "Error", message: "No data received.")
                    return
                }

                do {
                    let decoder = JSONDecoder()
                    decoder.keyDecodingStrategy = .convertFromSnakeCase
                    let apiResponse = try decoder.decode(FamilyModel.self, from: responseData)

                    guard apiResponse.statusCode == 200 else {
                        self.showAlert(title: "Error", message: "Unexpected response code.")
                        return
                    }

                    self.familyProfile = apiResponse.result
                    self.populateFamilyUI()

                } catch {
                    self.showAlert(title: "Error", message: "Parsing error: \(error.localizedDescription)")
                }
            }
        }
    }

    // MARK: - UI Population
    private func populateFamilyUI() {
        guard let profile = familyProfile, let familyList = profile.family else { return }

        // Father
        if let father = familyList.first(where: { $0.relation.uppercased() == "FATHER" }) {
            fatherNameTxtField.text = father.name
            fatherDateOfBirthTxtField.text = father.dateOfBirth
            fatherAadharNumberTxtField.text = father.aadhaar
            fatherMobileNumberTxtField.text = father.contactNumber
        }

        // Mother
        if let mother = familyList.first(where: { $0.relation.uppercased() == "MOTHER" }) {
            motherNameTxtField.text = mother.name
            motherDateOfBirthTxtField.text = mother.dateOfBirth
            motherAadharNumberTxtField.text = mother.aadhaar
            motherMobileNumberTxtField.text = mother.contactNumber
        }

        // Spouse
        if let spouse = familyList.first(where: { $0.relation.uppercased() == "SPOUSE" }) {
            spouseNameTxtField.text = spouse.name
            spouseDateOfBirthTxtField.text = spouse.dateOfBirth
            spouseAadharNumberTxtField.text = spouse.aadhaar
            spouseMobileNumberTxtField.text = spouse.contactNumber
        }
    }

    // MARK: - HUD
    func startProgressHUD() {
        let alert = UIAlertController(title: nil, message: "Loading...", preferredStyle: .alert)
        let indicator = UIActivityIndicatorView(style: .medium)
        indicator.translatesAutoresizingMaskIntoConstraints = false
        alert.view.addSubview(indicator)

        NSLayoutConstraint.activate([
            indicator.centerXAnchor.constraint(equalTo: alert.view.centerXAnchor),
            indicator.bottomAnchor.constraint(equalTo: alert.view.bottomAnchor, constant: -20)
        ])

        indicator.startAnimating()
        present(alert, animated: true)
    }

    func stopProgressHUD() {
        dismiss(animated: true, completion: nil)
    }

    // MARK: - Alerts
    func showAlert(title: String, message: String) {
        let alertVC = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alertVC.addAction(UIAlertAction(title: "OK", style: .default))
        present(alertVC, animated: true)
    }

    // MARK: - Button Actions
    @IBAction func fatherDateOfBirthButton(_ sender: Any) {}
    @IBAction func motherDateOfBirthButton(_ sender: Any) {}
    @IBAction func spouseDateOfBirthButton(_ sender: Any) {}

    @IBAction func fatherUploadAadharButton(_ sender: Any) {
        selectedRelationForUpload = "FATHER"
        documentsUploadButton()
    }

    @IBAction func motherUploadAadharButton(_ sender: Any) {
        selectedRelationForUpload = "MOTHER"
        documentsUploadButton()
    }

    @IBAction func spouseUploadAadharButton(_ sender: Any) {
        selectedRelationForUpload = "SPOUSE"
        documentsUploadButton()
    }

    @IBAction func checkMarkChildren(_ sender: Any) {}

    @IBAction func createButton(_ sender: Any) {
        // Implement create/update logic
    }

    @IBAction func backButton(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }

    // MARK: - Document Upload
    func documentsUploadButton() {
        let supportedTypes: [UTType] = [.pdf, .plainText, .image, .item]
        let documentPicker = UIDocumentPickerViewController(forOpeningContentTypes: supportedTypes, asCopy: true)
        documentPicker.delegate = self
        documentPicker.allowsMultipleSelection = false
        present(documentPicker, animated: true)
    }

    // MARK: - Document Picker Delegate
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let fileURL = urls.first, let relation = selectedRelationForUpload else { return }
        print("Selected file for \(relation): \(fileURL)")
        // TODO: Upload logic per relation
    }
}
