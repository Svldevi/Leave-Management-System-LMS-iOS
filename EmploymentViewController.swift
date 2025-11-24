//
//  EmploymentViewController.swift
//  LMS_iOS
//
//  Created by SPSOFT on 24/09/25.

//
//import UIKit
//import MBProgressHUD
//import UniformTypeIdentifiers
//
//class EmploymentViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UIDocumentPickerDelegate {
//
//    // MARK: - Outlets
//    @IBOutlet weak var employmentTableView: UITableView! {
//        didSet {
//            employmentTableView.delegate = self
//            employmentTableView.dataSource = self
//            employmentTableView.tableFooterView = UIView()
//        }
//    }
//
//    @IBOutlet weak var dateOfJoiningTxtField: UITextField!
//    @IBOutlet weak var lastWorkingDateTxtField: UITextField!
//    @IBOutlet weak var organizationNameTxtField: UITextField!
//    @IBOutlet weak var workLocationTxtField: UITextField!
//
//    // MARK: - Properties
//    private var employmentList: [EmploymentItem] = []
//    private var datePickerJoining: UIDatePicker!
//    private var datePickerLastWorking: UIDatePicker!
//
//    // MARK: - Lifecycle
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        
//        navigationController?.setNavigationBarHidden(false, animated: true)
//        setupTableViewAppearance()
//        setupDatePickers()
//        fetchEmploymentData()
//    }
//
//    // MARK: - UI Setup
//    private func setupTableViewAppearance() {
//        employmentTableView.layer.borderWidth = 1.0
//        employmentTableView.layer.borderColor = UIColor.lightGray.cgColor
//        employmentTableView.layer.cornerRadius = 10.0
//        employmentTableView.clipsToBounds = true
//    }
//
//    private func setupDatePickers() {
//        // Date Picker for Joining Date
//        datePickerJoining = UIDatePicker()
//        datePickerJoining.datePickerMode = .date
//        datePickerJoining.preferredDatePickerStyle = .wheels
//        datePickerJoining.maximumDate = Date()
//        datePickerJoining.addTarget(self, action: #selector(datePickerJoiningChanged(_:)), for: .valueChanged)
//        dateOfJoiningTxtField.inputView = datePickerJoining
//        dateOfJoiningTxtField.inputAccessoryView = createToolbar(selector: #selector(doneWithJoiningPicker))
//
//        // Date Picker for Last Working Date
//        datePickerLastWorking = UIDatePicker()
//        datePickerLastWorking.datePickerMode = .date
//        datePickerLastWorking.preferredDatePickerStyle = .wheels
//        datePickerLastWorking.maximumDate = Date()
//        datePickerLastWorking.addTarget(self, action: #selector(datePickerLastWorkingChanged(_:)), for: .valueChanged)
//        lastWorkingDateTxtField.inputView = datePickerLastWorking
//        lastWorkingDateTxtField.inputAccessoryView = createToolbar(selector: #selector(doneWithLastWorkingPicker))
//    }
//
//    private func createToolbar(selector: Selector) -> UIToolbar {
//        let toolbar = UIToolbar()
//        toolbar.sizeToFit()
//        let flexSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
//        let doneButton = UIBarButtonItem(title: "Done", style: .done, target: self, action: selector)
//        toolbar.setItems([flexSpace, doneButton], animated: false)
//        return toolbar
//    }
//
//    private func formatDate(_ date: Date) -> String {
//        let formatter = DateFormatter()
//        formatter.dateFormat = "MM-dd-yyyy"
//        formatter.locale = Locale(identifier: "en_US_POSIX")
//        return formatter.string(from: date)
//    }
//
//    // MARK: - Actions
//    @IBAction func dateOfJoiningButton(_ sender: Any) {
//        dateOfJoiningTxtField.becomeFirstResponder()
//    }
//
//    @IBAction func lastWorkingDateButton(_ sender: Any) {
//        lastWorkingDateTxtField.becomeFirstResponder()
//    }
//
//    @IBAction func documentsUploadButton(_ sender: Any) {
//        let supportedTypes: [UTType] = [.pdf, .plainText, .image, .item]
//        let documentPicker = UIDocumentPickerViewController(forOpeningContentTypes: supportedTypes, asCopy: true)
//        documentPicker.delegate = self
//        documentPicker.allowsMultipleSelection = false
//        present(documentPicker, animated: true, completion: nil)
//    }
//
//    @IBAction func createButton(_ sender: Any) {
//        // You can collect the form data here and call your API to save the employment record
//        print("📦 Create employment record")
//    }
//
//    // MARK: - Date Picker Handlers
//    @objc private func datePickerJoiningChanged(_ sender: UIDatePicker) {
//        dateOfJoiningTxtField.text = formatDate(sender.date)
//    }
//
//    @objc private func datePickerLastWorkingChanged(_ sender: UIDatePicker) {
//        lastWorkingDateTxtField.text = formatDate(sender.date)
//    }
//
//    @objc private func doneWithJoiningPicker() {
//        dateOfJoiningTxtField.text = formatDate(datePickerJoining.date)
//        dateOfJoiningTxtField.resignFirstResponder()
//    }
//
//    @objc private func doneWithLastWorkingPicker() {
//        lastWorkingDateTxtField.text = formatDate(datePickerLastWorking.date)
//        lastWorkingDateTxtField.resignFirstResponder()
//    }
//
//    // MARK: - Document Picker Delegate
//    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
//        guard let fileURL = urls.first else { return }
//        print("📄 Selected file: \(fileURL.lastPathComponent)")
//        // You can now upload this file or save the path for future upload
//    }
//
//    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
//        print("❌ Document picker was cancelled.")
//    }
//
//    // MARK: - Networking
//    private func fetchEmploymentData() {
//        view.endEditing(true)
//        startProgressHUD()
//
//        guard let token = Appstorage.token, !token.isEmpty else {
//            stopProgressHUD()
//            noActionAlertView(title: appTitle, message: "Session expired. Please log in again.")
//            return
//        }
//
//        print("🛡️ Using Token: \(token)")
//
//        NetworkManager.shared.load(path: "associates/professions/1149", method: .get, params: [:]) { data, error, success in
//            DispatchQueue.main.async {
//                self.stopProgressHUD()
//
//                if success != true {
//                    self.noActionAlertView(title: appTitle, message: "Request failed or unauthorized.")
//                    return
//                }
//
//                guard let responseData = data else {
//                    self.noActionAlertView(title: appTitle, message: "No data received from server.")
//                    return
//                }
//
//                do {
//                    let response = try JSONDecoder().decode(EmploymentModel.self, from: responseData)
//
//                    guard response.statusCode == 200 else {
//                        self.noActionAlertView(title: appTitle, message: "Error: \(response.statusCode)")
//                        return
//                    }
//
//                    self.employmentList = response.result
//                    self.employmentTableView.reloadData()
//
//                } catch {
//                    self.noActionAlertView(title: appTitle, message: "Parsing error: \(error.localizedDescription)")
//                }
//            }
//        }
//    }
//
//    // MARK: - TableView Data Source
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return employmentList.count
//    }
//
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        guard let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as? EmploymentTableViewCell else {
//            return UITableViewCell()
//        }
//
//        let item = employmentList[indexPath.row]
//        cell.configure(with: item)
//        return cell
//    }
//
//    // MARK: - TableView Delegate
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        tableView.deselectRow(at: indexPath, animated: true)
//    }
//}
//
//// MARK: - Progress HUD
//extension EmploymentViewController {
//    func startProgressHUD() {
//        let hud = MBProgressHUD.showAdded(to: self.view, animated: true)
//        hud.bezelView.style = .solidColor
//        hud.bezelView.color = UIColor(named: "ButtonBackgroundColor") ?? .systemGray5
//        hud.contentColor = UIColor(named: "ButtonTitleColor") ?? .label
//        hud.label.text = "Loading..."
//    }
//
//    func stopProgressHUD() {
//        MBProgressHUD.hide(for: self.view, animated: true)
//    }
//}

import UIKit
import MBProgressHUD
import UniformTypeIdentifiers

class EmploymentViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UIDocumentPickerDelegate {

    // MARK: - IBOutlets
    @IBOutlet weak var employmentTableView: UITableView!
    @IBOutlet weak var dateOfJoiningTxtField: UITextField!
    @IBOutlet weak var lastWorkingDateTxtField: UITextField!
    @IBOutlet weak var organizationNameTxtField: UITextField!
    @IBOutlet weak var workLocationTxtField: UITextField!

    // MARK: - Properties
    private var employmentList: [EmploymentItem] = []
    private var datePickerJoining: UIDatePicker!
    private var datePickerLastWorking: UIDatePicker!
    private var selectedDocumentURL: URL?

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureTableView()
        setupDatePickers()
        fetchEmploymentData()
        
    }

    // MARK: - UI Setup
    private func configureTableView() {
        employmentTableView.delegate = self
        employmentTableView.dataSource = self
//        employmentTableView.layer.borderWidth = 1
//        employmentTableView.layer.borderColor = UIColor.lightGray.cgColor
//        employmentTableView.layer.cornerRadius = 8
//        employmentTableView.clipsToBounds = true
//        employmentTableView.tableFooterView = UIView()
    }

    private func setupDatePickers() {
        datePickerJoining = UIDatePicker()
        datePickerJoining.datePickerMode = .date
        datePickerJoining.preferredDatePickerStyle = .wheels
        datePickerJoining.maximumDate = Date()
        datePickerJoining.addTarget(self, action: #selector(datePickerJoiningChanged(_:)), for: .valueChanged)
        dateOfJoiningTxtField.inputView = datePickerJoining
        dateOfJoiningTxtField.inputAccessoryView = createToolbar(selector: #selector(doneWithJoiningPicker))

        datePickerLastWorking = UIDatePicker()
        datePickerLastWorking.datePickerMode = .date
        datePickerLastWorking.preferredDatePickerStyle = .wheels
        datePickerLastWorking.maximumDate = Date()
        datePickerLastWorking.addTarget(self, action: #selector(datePickerLastWorkingChanged(_:)), for: .valueChanged)
        lastWorkingDateTxtField.inputView = datePickerLastWorking
        lastWorkingDateTxtField.inputAccessoryView = createToolbar(selector: #selector(doneWithLastWorkingPicker))
    }

    private func createToolbar(selector: Selector) -> UIToolbar {
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        let flex = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let done = UIBarButtonItem(title: "Done", style: .done, target: self, action: selector)
        toolbar.setItems([flex, done], animated: true)
        return toolbar
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }

    // MARK: - DatePicker Actions
    @objc private func datePickerJoiningChanged(_ sender: UIDatePicker) {
        dateOfJoiningTxtField.text = formatDate(sender.date)
    }

    @objc private func datePickerLastWorkingChanged(_ sender: UIDatePicker) {
        lastWorkingDateTxtField.text = formatDate(sender.date)
    }

    @objc private func doneWithJoiningPicker() {
        dateOfJoiningTxtField.text = formatDate(datePickerJoining.date)
        dateOfJoiningTxtField.resignFirstResponder()
    }

    @objc private func doneWithLastWorkingPicker() {
        lastWorkingDateTxtField.text = formatDate(datePickerLastWorking.date)
        lastWorkingDateTxtField.resignFirstResponder()
    }

    // MARK: - Button Actions
    @IBAction func dateOfJoiningButton(_ sender: Any) {
        dateOfJoiningTxtField.becomeFirstResponder()
    }

    @IBAction func lastWorkingDateButton(_ sender: Any) {
        lastWorkingDateTxtField.becomeFirstResponder()
    }

    @IBAction func documentUploadButton(_ sender: UIButton) {
        let supportedTypes: [UTType] = [.pdf, .image, .plainText]
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: supportedTypes, asCopy: true)
        picker.delegate = self
        picker.allowsMultipleSelection = false
        present(picker, animated: true)
    }

    @IBAction func createButtonTapped(_ sender: UIButton) {
        addEmploymentDetails()
    }

    @IBAction func backButtonTapped(_ sender: UIButton) {
        let profileVC = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "ProfileViewController") as? ProfileViewController
        self.navigationController?.pushViewController(profileVC!, animated: false)
    }

    // MARK: - Document Picker Delegate
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let fileURL = urls.first else { return }
        selectedDocumentURL = fileURL
        print("📄 Selected Document: \(fileURL.lastPathComponent)")
    }

    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
        print("❌ Document picker was cancelled")
    }

    // MARK: - Fetch Employment Data
    private func fetchEmploymentData() {
        startProgressHUD()
        NetworkManager.shared.load(path: "associates/professions/\(Appstorage.userID ?? "")",
                                   method: .get,
                                   params: [:]) { [weak self] data, error, success in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.stopProgressHUD()
                guard success == true, let data = data else {
                    self.showAlert(title: "Error", message: "Unable to fetch employment data.")
                    return
                }

                do {
                    let response = try JSONDecoder().decode(EmploymentModel.self, from: data)
                    if response.statusCode == 200 {
                        self.employmentList = response.result
                        self.employmentTableView.reloadData()
                    } else {
                        self.showAlert(title: "Error", message: "Invalid response code \(response.statusCode)")
                    }
                } catch {
                    self.showAlert(title: "Error", message: "Parsing error: \(error.localizedDescription)")
                }
            }
        }
    }

    // MARK: - Add Employment Details API
    private func addEmploymentDetails() {
        guard let joiningDate = dateOfJoiningTxtField.text, !joiningDate.isEmpty,
              let lastWorkingDate = lastWorkingDateTxtField.text, !lastWorkingDate.isEmpty,
              let organization = organizationNameTxtField.text, !organization.isEmpty,
              let workLocation = workLocationTxtField.text, !workLocation.isEmpty else {
            showAlert(title: "Missing Fields", message: "Please fill all required fields.")
            return
        }

        startProgressHUD()

        let parameters: [String: Any] = [
            "associate": Appstorage.userID ?? "",
            "joiningDate": joiningDate,
            "lastWorkingDate": lastWorkingDate,
            "organizationName": organization,
            "workLocation": workLocation
        ]
        print(parameters)
        guard let url = URL(string: "http://192.168.5.47:7070/lms/associates/addEmployment") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        let boundary = "Boundary-\(UUID().uuidString)"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(Appstorage.token ?? "")", forHTTPHeaderField: "Authorization")

        var body = Data()

        // ✅ Add JSON data
        if let jsonData = try? JSONSerialization.data(withJSONObject: parameters, options: []),
           let jsonString = String(data: jsonData, encoding: .utf8),
           let jsonDataFinal = jsonString.data(using: .utf8) {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"employmentData\"\r\n\r\n".data(using: .utf8)!)
            body.append(jsonDataFinal)
            body.append("\r\n".data(using: .utf8)!)
        }

        // ✅ Attach Document if available
        if let fileURL = selectedDocumentURL {
            let filename = fileURL.lastPathComponent
            if let fileData = try? Data(contentsOf: fileURL) {
                body.append("--\(boundary)\r\n".data(using: .utf8)!)
                body.append("Content-Disposition: form-data; name=\"employmentDocument\"; filename=\"\(filename)\"\r\n".data(using: .utf8)!)
                body.append("Content-Type: application/octet-stream\r\n\r\n".data(using: .utf8)!)
                body.append(fileData)
                body.append("\r\n".data(using: .utf8)!)
            }
        }

        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        request.httpBody = body

        // 🔥 Send Request
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                self.stopProgressHUD()
            }

            if let error = error {
                print("❌ Error:", error.localizedDescription)
                DispatchQueue.main.async {
                    self.showAlert(title: "Error", message: error.localizedDescription)
                }
                return
            }

            if let data = data {
                do {
                    let response = try JSONDecoder().decode(AddEmploymentModel.self, from: data)
                    print("📦 Response:", response)
                    DispatchQueue.main.async {
                        if response.statusCode == 200 {
                            self.showAlert(title: "Success", message: response.result.message)
                            self.fetchEmploymentData ()
                        } else {
                            self.showAlert(title: "Failed", message: response.result.message)
                        }
                    }
                } catch {
                    DispatchQueue.main.async {
                        self.showAlert(title: "Error", message: "Failed to parse response.")
                    }
                }
            }
        }
        task.resume()
    }

    // MARK: - TableView Data Source
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return employmentList.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: "Cell")
        let item = employmentList[indexPath.row]
        cell.textLabel?.text = item.organizationName
        cell.detailTextLabel?.text = "Joined: \(item.joiningDate) | Location: \(item.workLocation)"
        return cell
    }

    // MARK: - HUD & Alerts
    func startProgressHUD() {
        let hud = MBProgressHUD.showAdded(to: self.view, animated: true)
        hud.bezelView.style = .solidColor
        hud.bezelView.color = UIColor(named: "ButtonBackgroundColor") ?? .systemGray5
        hud.contentColor = UIColor(named: "ButtonTitleColor") ?? .label
        hud.label.text = "Loading..."
    }

    func stopProgressHUD() {
        MBProgressHUD.hide(for: self.view, animated: true)
    }

    func showAlert(title: String, message: String) {
        let alertVC = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alertVC.addAction(UIAlertAction(title: "OK", style: .default))
        present(alertVC, animated: true)
    }
}
