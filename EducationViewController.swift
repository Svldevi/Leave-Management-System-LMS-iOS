////
////  EducationViewController.swift
////  LMS_iOS
////
////  Created by SPSOFT on 24/09/25.


//import UIKit
//import MBProgressHUD
//import UniformTypeIdentifiers
// 
//class EducationViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UIDocumentPickerDelegate {
// 
//    // MARK: - IBOutlets
//    @IBOutlet weak var qualificationTxtField: UITextField!
//    @IBOutlet weak var specializationTxtField: UITextField!
//    @IBOutlet weak var boardNameTxtField: UITextField!
//    @IBOutlet weak var instituteNameTxtField: UITextField!
//    @IBOutlet weak var universityNameTxtField: UITextField!
//    @IBOutlet weak var enrolledYearTxtField: UITextField!
//    @IBOutlet weak var yearOfPassingTxtField: UITextField!
//    @IBOutlet weak var enterPercentageTxtField: UITextField!
//    @IBOutlet weak var qualificationTableView: UITableView!
//    @IBOutlet weak var enrolledYearTableView: UITableView!
//    @IBOutlet weak var yearOfPassingTableView: UITableView!
//    @IBOutlet weak var educationTableView: UITableView!
//    @IBOutlet weak var documentUpload: UIButton!
// 
//    // MARK: - Properties
//    private var educationList: [EducationDetailsModel.EducationDetails] = []
//    private var degreeList: [EducationModel.Degree] = []
//    private var selectedDocumentURL: [URL] = []
//    private var years: [String] = {
//        let currentYear = Calendar.current.component(.year, from: Date())
//        return (1980...currentYear).reversed().map { "\($0)" }
//    }()
// 
//    // MARK: - Lifecycle
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        configureTableViews()
//        fetchEducationList()
//        fetchDegreeList()
//    }
// 
//    // MARK: - UI Setup
//    private func configureTableViews() {
//        qualificationTableView.tag = 1
//        enrolledYearTableView.tag = 2
//        yearOfPassingTableView.tag = 3
//        educationTableView.tag = 4
// 
//        [qualificationTableView, enrolledYearTableView, yearOfPassingTableView].forEach {
//            $0?.delegate = self
//            $0?.dataSource = self
//            $0?.isHidden = true
//            $0?.layer.borderWidth = 1
//            $0?.layer.borderColor = UIColor.lightGray.cgColor
//            $0?.layer.cornerRadius = 8
//            $0?.register(UITableViewCell.self, forCellReuseIdentifier: "DropdownCell")
//        }
// 
//        educationTableView.delegate = self
//        educationTableView.dataSource = self
//        educationTableView.tableFooterView = UIView()
//    }
// 
//    // MARK: - Button Actions
//    @IBAction func qualificationDropDownTapped(_ sender: Any) {
//        qualificationTableView.isHidden.toggle()
//    }
// 
//    @IBAction func enrolledYearDropDownTapped(_ sender: Any) {
//        enrolledYearTableView.isHidden.toggle()
//    }
// 
//    @IBAction func yearOfPassingDropDownTapped(_ sender: Any) {
//        yearOfPassingTableView.isHidden.toggle()
//    }
// 
//    @IBAction func uploadDocumentTapped(_ sender: Any) {
//        let types: [UTType] = [.pdf, .image, .plainText, .data]
//        let picker = UIDocumentPickerViewController(forOpeningContentTypes: types, asCopy: true)
//        picker.delegate = self
//        picker.allowsMultipleSelection = true
//        present(picker, animated: true)
//    }
// 
//    @IBAction func createButtonTapped(_ sender: Any) {
//        createEducationRecord()
//    }
// 
//    @IBAction func backButton(_ sender: Any) {
//        navigationController?.popViewController(animated: true)
//    }
// 
//    // MARK: - API: Fetch Education Details
//    private func fetchEducationList() {
//        startProgressHUD()
//        NetworkManager.shared.load(
//            path: "associates/educationDetails/\(Appstorage.userID ?? "")",
//            method: .get,
//            params: [:]
//        ) { [weak self] data, error, success in
// 
//            guard let self = self else { return }
//            DispatchQueue.main.async {
//                self.stopProgressHUD()
//            }
// 
//            guard success == true, let data = data else {
//                self.showAlert(title: "Error", message: "Failed to load education details.")
//                return
//            }
// 
//            do {
//                let response = try JSONDecoder().decode(EducationDetailsModel.self, from: data)
//                if response.statusCode == 200 {
//                    self.educationList = response.result
//                    DispatchQueue.main.async {
//                        self.educationTableView.reloadData()
//                    }
//                }
//            } catch {
//                self.showAlert(title: "Error", message: "Parsing error: \(error.localizedDescription)")
//            }
//        }
//    }
// 
//    // MARK: - API: Fetch Degrees
//    private func fetchDegreeList() {
//        startProgressHUD()
//        NetworkManager.shared.load(
//            path: "associates/degrees",
//            method: .get,
//            params: [:]
//        ) { [weak self] data, error, success in
// 
//            guard let self = self else { return }
//            DispatchQueue.main.async { self.stopProgressHUD() }
// 
//            guard success == true, let data = data else {
//                self.showAlert(title: "Error", message: "Failed to load degrees.")
//                return
//            }
// 
//            do {
//                let response = try JSONDecoder().decode(EducationModel.self, from: data)
//                if response.statusCode == 200 {
//                    self.degreeList = response.result
//                    DispatchQueue.main.async {
//                        self.qualificationTableView.reloadData()
//                    }
//                }
//            } catch {
//                self.showAlert(title: "Error", message: "Parsing error: \(error.localizedDescription)")
//            }
//        }
//    }
// 
//    // MARK: - Create Qualification Record (Multipart)
//    private func createEducationRecord() {
// 
//        guard let qualification = qualificationTxtField.text, !qualification.isEmpty,
//              let specialization = specializationTxtField.text,
//              let board = boardNameTxtField.text, !board.isEmpty,
//              let institution = instituteNameTxtField.text, !institution.isEmpty,
//              let university = universityNameTxtField.text,
//              let enrollmentYear = enrolledYearTxtField.text, !enrollmentYear.isEmpty,
//              let yearOfPassing = yearOfPassingTxtField.text, !yearOfPassing.isEmpty,
//              let percentage = enterPercentageTxtField.text, !percentage.isEmpty else {
//            showAlert(title: "LMS", message: "Please fill all fields.")
//            return
//        }
// 
//        startProgressHUD()
// 
//        // JSON object backend expects
//        let qualificationData: [String: Any] = [
//            "university": university,
//            "institution": institution,
//            "board": board,
//            "specialization": specialization,
//            "qualification": qualification,
//            "enrollmentYear": enrollmentYear,
//            "yearOfPassing": yearOfPassing,
//            "percentage": percentage,
//            "associate": Appstorage.userID ?? ""
//        ]
// 
//        guard let jsonData = try? JSONSerialization.data(withJSONObject: qualificationData, options: []) else {
//            showAlert(title: "Error", message: "Invalid JSON.")
//            stopProgressHUD()
//            return
//        }
// 
//        guard let url = URL(string: "http://192.168.5.47:7070/lms/associates/addQualification") else {
//            stopProgressHUD()
//            return
//        }
// 
//  var request = URLRequest(url: url)
//        request.httpMethod = "POST"
// 
//        let boundary = "Boundary-\(UUID().uuidString)"
//        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
//        request.setValue("Bearer \(Appstorage.token ?? "")", forHTTPHeaderField: "Authorization")
// 
//        var body = Data()
// 
//        // JSON Part
//        body.appendString("--\(boundary)\r\n")
//        body.appendString("Content-Disposition: form-data; name=\"qualificationData\"\r\n")
//        body.appendString("Content-Type: application/json\r\n\r\n")
//        body.append(jsonData)
//        body.appendString("\r\n")
// 
//        // Multiple documents
//        for fileURL in selectedDocumentURL {
//            do {
//                let fileData = try Data(contentsOf: fileURL)
//                let fileName = fileURL.lastPathComponent
//                let mimeType = mimeTypeForPath(fileURL.path)
// 
//                body.appendString("--\(boundary)\r\n")
//                body.appendString("Content-Disposition: form-data; name=\"qualificationDocs\"; filename=\"\(fileName)\"\r\n")
//                body.appendString("Content-Type: \(mimeType)\r\n\r\n")
//                body.append(fileData)
//                body.appendString("\r\n")
// 
//            } catch {
//                print("❌ File read error: \(error)")
//            }
//        }
// 
//        body.appendString("--\(boundary)--\r\n")
//        request.httpBody = body
// 
//        URLSession.shared.dataTask(with: request) { data, response, error in
// 
//            DispatchQueue.main.async { self.stopProgressHUD() }
// 
//            if let error = error {
//                print("❌ Error: \(error.localizedDescription)")
//                return
//            }
// 
//            guard let data = data else { return }
// 
//            if let raw = String(data: data, encoding: .utf8) {
//                print("📌 Raw Response:\n\(raw)")
//            }
// 
//            do {
//                let decoded = try JSONDecoder().decode(AddQualificationModel.self, from: data)
// 
//                DispatchQueue.main.async {
//                    if decoded.statusCode == 200 {
//                        self.fetchEducationList()
//                        self.resetFields()
//                        self.showAlert(title: "Success", message: "Educational Details Added Successfully.")
//                    } else {
//                        self.showAlert(title: "Error", message: decoded.result?.message ?? "Failed.")
//                    }
//                }
//
//            } catch {
//                DispatchQueue.main.async {
//                    self.showAlert(title: "Error", message: "Parsing failed: \(error.localizedDescription)")
//                }
//            }
//            
// 
//        }.resume()
//    }
// 
//    // MARK: - Document Picker
//    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
//        selectedDocumentURL = urls
//        let fileNames = urls.map { $0.lastPathComponent }.joined(separator: ", ")
//        documentUpload.setTitle(fileNames, for: .normal)
//        documentUpload.setTitleColor(.black, for: .normal)
//        print("📄 Selected files: \(fileNames)")
//    }
// 
//    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
//        print("❌ Document picker cancelled")
//    }
// 
//    // MARK: - TableView
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        switch tableView.tag {
//        case 1: return degreeList.count
//        case 2, 3: return years.count
//        case 4: return educationList.count
//        default: return 0
//        }
//    }
// 
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
// 
//        switch tableView.tag {
// 
//        case 4:
//            guard let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as? EducationTableViewCell else {
//                return UITableViewCell()
//            }
//            cell.configure(with: educationList[indexPath.row])
//            return cell
// 
//        case 1:
//            let cell = tableView.dequeueReusableCell(withIdentifier: "DropdownCell", for: indexPath)
//            cell.textLabel?.text = degreeList[indexPath.row].name
//            return cell
// 
//        case 2, 3:
//            let cell = tableView.dequeueReusableCell(withIdentifier: "DropdownCell", for: indexPath)
//            cell.textLabel?.text = years[indexPath.row]
//            return cell
// 
//        default:
//            return UITableViewCell()
//        }
//    }
// 
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
// 
//        switch tableView.tag {
//        case 1:
//            qualificationTxtField.text = degreeList[indexPath.row].name
// 
//        case 2:
//            enrolledYearTxtField.text = years[indexPath.row]
// 
//        case 3:
//            yearOfPassingTxtField.text = years[indexPath.row]
// 
//        default:
//            break
//        }
// 
//        tableView.isHidden = true
//    }
// 
//    // MARK: - Helpers
//    private func resetFields() {
//        qualificationTxtField.text = ""
//        specializationTxtField.text = ""
//        boardNameTxtField.text = ""
//        instituteNameTxtField.text = ""
//        universityNameTxtField.text = ""
//        enrolledYearTxtField.text = ""
//        yearOfPassingTxtField.text = ""
//        enterPercentageTxtField.text = ""
//        documentUpload.setTitle("No file selected", for: .normal)
//        selectedDocumentURL.removeAll()
//    }
// 
//    func startProgressHUD() {
//        MBProgressHUD.showAdded(to: view, animated: true)
//    }
// 
//    func stopProgressHUD() {
//        MBProgressHUD.hide(for: view, animated: true)
//    }
// 
//    func showAlert(title: String, message: String) {
//        let alertVC = UIAlertController(title: title, message: message, preferredStyle: .alert)
//        alertVC.addAction(UIAlertAction(title: "OK", style: .default))
//        present(alertVC, animated: true)
//    }
//    
// 
//    private func mimeTypeForPath(_ path: String) -> String {
//        let ext = (path as NSString).pathExtension.lowercased()
//        switch ext {
//        case "jpg", "jpeg": return "image/jpeg"
//        case "png": return "image/png"
//        case "pdf": return "application/pdf"
//        case "doc": return "application/msword"
//        case "docx": return "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
//        case "xls": return "application/vnd.ms-excel"
//        case "xlsx": return "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
//        case "txt": return "text/plain"
//        default: return "application/octet-stream"
//        }
//    }
//}
// 
//// MARK: - Data Extension (Required)
//extension Data {
//    mutating func appendString(_ string: String) {
//        if let data = string.data(using: .utf8) {
//            append(data)
//        }
//    }
//}
// 
// ******* FULL FIXED VERSION — MAIN THREAD SAFE *******

import UIKit
import MBProgressHUD
import UniformTypeIdentifiers
 
class EducationViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UIDocumentPickerDelegate {
 
    // MARK: - IBOutlets
    @IBOutlet weak var qualificationTxtField: UITextField!
    @IBOutlet weak var specializationTxtField: UITextField!
    @IBOutlet weak var boardNameTxtField: UITextField!
    @IBOutlet weak var instituteNameTxtField: UITextField!
    @IBOutlet weak var universityNameTxtField: UITextField!
    @IBOutlet weak var enrolledYearTxtField: UITextField!
    @IBOutlet weak var yearOfPassingTxtField: UITextField!
    @IBOutlet weak var enterPercentageTxtField: UITextField!
    @IBOutlet weak var qualificationTableView: UITableView!
    @IBOutlet weak var enrolledYearTableView: UITableView!
    @IBOutlet weak var yearOfPassingTableView: UITableView!
    @IBOutlet weak var educationTableView: UITableView!
    @IBOutlet weak var documentUpload: UIButton!
 
    // MARK: - Properties
    private var educationList: [EducationDetailsModel.EducationDetails] = []
    private var degreeList: [EducationModel.Degree] = []
    private var selectedDocumentURL: [URL] = []
    private var years: [String] = {
        let currentYear = Calendar.current.component(.year, from: Date())
        return (1980...currentYear).reversed().map { "\($0)" }
    }()
 
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureTableViews()
        fetchEducationList()
        fetchDegreeList()
    }
 
    // MARK: - UI Setup
    private func configureTableViews() {
        qualificationTableView.tag = 1
        enrolledYearTableView.tag = 2
        yearOfPassingTableView.tag = 3
        educationTableView.tag = 4
 
        [qualificationTableView, enrolledYearTableView, yearOfPassingTableView].forEach {
            $0?.delegate = self
            $0?.dataSource = self
            $0?.isHidden = true
            $0?.layer.borderWidth = 1
            $0?.layer.borderColor = UIColor.lightGray.cgColor
            $0?.layer.cornerRadius = 8
            $0?.register(UITableViewCell.self, forCellReuseIdentifier: "DropdownCell")
        }
 
        // If your Education cell is registered via storyboard with identifier "Cell", this is fine.
        // Otherwise register a default cell to avoid crash:
//        educationTableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        
        educationTableView.delegate = self
        educationTableView.dataSource = self
        educationTableView.tableFooterView = UIView()
    }
 
    // MARK: - Button Actions
    @IBAction func qualificationDropDownTapped(_ sender: Any) {
        qualificationTableView.isHidden.toggle()
    }
 
    @IBAction func enrolledYearDropDownTapped(_ sender: Any) {
        enrolledYearTableView.isHidden.toggle()
    }
 
    @IBAction func yearOfPassingDropDownTapped(_ sender: Any) {
        yearOfPassingTableView.isHidden.toggle()
    }
 
    @IBAction func uploadDocumentTapped(_ sender: Any) {
        let types: [UTType] = [.pdf, .image, .plainText, .data]
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: types, asCopy: true)
        picker.delegate = self
        picker.allowsMultipleSelection = true
        
        DispatchQueue.main.async {
            self.present(picker, animated: true)
        }
    }
 
    @IBAction func createButtonTapped(_ sender: Any) {
        createEducationRecord()
    }
 
    @IBAction func backButton(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
 
    // MARK: - API: Fetch Education Details
    private func fetchEducationList() {
        startProgressHUD()
        
        NetworkManager.shared.load(
            path: "associates/educationDetails/\(Appstorage.userID ?? "")",
            method: .get,
            params: [:]
        ) { [weak self] data, error, success in
            
            guard let self = self else { return }
            
            DispatchQueue.main.async { self.stopProgressHUD() }
 
            guard success == true, let data = data else {
                DispatchQueue.main.async {
                    self.showAlert(title: "Error", message: "Failed to load education details.")
                }
                return
            }
 
            // Debug: show raw response (helps identify empty body or HTML errors)
            if let raw = String(data: data, encoding: .utf8) {
                print("📌 fetchEducationList Raw Response:\n\(raw)")
                if raw.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    DispatchQueue.main.async {
                        self.showAlert(title: "Error", message: "Empty response received from server.")
                    }
                    return
                }
            }
            
            do {
                let response = try JSONDecoder().decode(EducationDetailsModel.self, from: data)
                
                if response.statusCode == 200 {
                    self.educationList = response.result
                    
                    DispatchQueue.main.async {
                        self.educationTableView.reloadData()
                    }
                } else {
                    DispatchQueue.main.async {
                        self.showAlert(title: "Error", message: "Server returned status code \(response.statusCode).")
                    }
                }
            } catch {
                DispatchQueue.main.async {
                    self.showAlert(title: "Error", message: "Parsing error: \(error.localizedDescription)")
                }
                print("❌ fetchEducationList decoding error:", error)
            }
        }
    }
 
    // MARK: - API: Fetch Degrees
    private func fetchDegreeList() {
        startProgressHUD()
        
        NetworkManager.shared.load(
            path: "associates/degrees",
            method: .get,
            params: [:]
        ) { [weak self] data, error, success in
 
            guard let self = self else { return }
 
            DispatchQueue.main.async { self.stopProgressHUD() }
 
            guard success == true, let data = data else {
                DispatchQueue.main.async {
                    self.showAlert(title: "Error", message: "Failed to load degrees.")
                }
                return
            }
 
//            // Debug raw
//            if let raw = String(data: data, encoding: .utf8) {
//                print("📌 fetchDegreeList Raw Response:\n\(raw)")
//                if raw.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
//                    DispatchQueue.main.async {
//                        self.showAlert(title: "Error", message: "Empty response received from server.")
//                    }
//                    return
//                }
//            }
 
            do {
                let response = try JSONDecoder().decode(EducationModel.self, from: data)
 
                if response.statusCode == 200 {
                    self.degreeList = response.result
 
                    DispatchQueue.main.async {
                        self.qualificationTableView.reloadData()
                    }
                } else {
                    DispatchQueue.main.async {
                        self.showAlert(title: "Error", message: "Server returned status code \(response.statusCode).")
                    }
                }
            } catch {
                DispatchQueue.main.async {
                    self.showAlert(title: "Error", message: "Parsing error: \(error.localizedDescription)")
                }
                print("❌ fetchDegreeList decoding error:", error)
            }
        }
    }
 
    // MARK: - Create Qualification Record (Multipart)
    private func createEducationRecord() {
 
        guard let qualification = qualificationTxtField.text, !qualification.isEmpty,
              let specialization = specializationTxtField.text,
              let board = boardNameTxtField.text, !board.isEmpty,
              let institution = instituteNameTxtField.text, !institution.isEmpty,
              let university = universityNameTxtField.text,
              let enrollmentYear = enrolledYearTxtField.text, !enrollmentYear.isEmpty,
              let yearOfPassing = yearOfPassingTxtField.text, !yearOfPassing.isEmpty,
              let percentage = enterPercentageTxtField.text, !percentage.isEmpty else {
            
            showAlert(title: "LMS", message: "Please fill all fields.")
            return
        }
 
        startProgressHUD()
 
        let qualificationData: [String: Any] = [
            "university": university,
            "institution": institution,
            "board": board,
            "specialization": specialization,
            "qualification": qualification,
            "enrollmentYear": enrollmentYear,
            "yearOfPassing": yearOfPassing,
            "percentage": percentage,
            "associate": Appstorage.userID ?? ""
        ]
 
        guard let jsonData = try? JSONSerialization.data(withJSONObject: qualificationData) else {
            showAlert(title: "Error", message: "Invalid JSON.")
            stopProgressHUD()
            return
        }
 
        guard let url = URL(string: "http://192.168.5.47:7070/lms/associates/addQualification") else {
            stopProgressHUD()
            return
        }
 
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        let boundary = "Boundary-\(UUID().uuidString)"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(Appstorage.token ?? "")", forHTTPHeaderField: "Authorization")
 
        var body = Data()
 
        // JSON Part
        body.appendString("--\(boundary)\r\n")
        body.appendString("Content-Disposition: form-data; name=\"qualificationData\"\r\n")
        body.appendString("Content-Type: application/json\r\n\r\n")
        body.append(jsonData)
        body.appendString("\r\n")
 
        // Attach documents
        for fileURL in selectedDocumentURL {
            do {
                let fileData = try Data(contentsOf: fileURL)
                let fileName = fileURL.lastPathComponent
                let mime = mimeTypeForPath(fileURL.path)
 
                body.appendString("--\(boundary)\r\n")
                body.appendString("Content-Disposition: form-data; name=\"qualificationDocs\"; filename=\"\(fileName)\"\r\n")
                body.appendString("Content-Type: \(mime)\r\n\r\n")
                body.append(fileData)
                body.appendString("\r\n")
            } catch {
                print("File read error: \(error)")
            }
        }
 
        body.appendString("--\(boundary)--\r\n")
        request.httpBody = body
 
        URLSession.shared.dataTask(with: request) { data, response, error in
            
            DispatchQueue.main.async { self.stopProgressHUD() }
 
            if let error = error {
                DispatchQueue.main.async {
                    self.showAlert(title: "Error", message: error.localizedDescription)
                }
                return
            }
 
            guard let data = data else {
                DispatchQueue.main.async {
                    self.showAlert(title: "Error", message: "No response data received.")
                }
                return
            }
 
            if let raw = String(data: data, encoding: .utf8) {
                print("📌 createEducationRecord Raw Response:\n\(raw)")
                if raw.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    DispatchQueue.main.async {
                        self.showAlert(title: "Error", message: "Empty response received from server.")
                    }
                    return
                }
            }
 
            do {
                let decoded = try JSONDecoder().decode(AddQualificationModel.self, from: data)
                
                DispatchQueue.main.async {
                    if decoded.statusCode == 200 {
                        self.fetchEducationList()
                        self.resetFields()
                        self.showAlert(title: "Success", message: "Educational Details Added Successfully.")
                    } else {
                        self.showAlert(title: "Error", message: decoded.result?.message ?? "Failed.")
                    }
                }
 
            } catch {
                DispatchQueue.main.async {
                    self.showAlert(title: "Error", message: "Parsing failed: \(error.localizedDescription)")
                }
                print("❌ createEducationRecord decoding error:", error)
            }
 
        }.resume()
    }
 
    // MARK: - Document Picker
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        selectedDocumentURL = urls
        let fileNames = urls.map { $0.lastPathComponent }.joined(separator: ", ")
        
        DispatchQueue.main.async {
            self.documentUpload.setTitle(fileNames, for: .normal)
            self.documentUpload.setTitleColor(.black, for: .normal)
        }
        
        print("Selected files: \(fileNames)")
    }
 
    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
        print("Document picker cancelled")
    }
 
    // MARK: - TableView Methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch tableView.tag {
        case 1: return degreeList.count
        case 2, 3: return years.count
        case 4: return educationList.count
        default: return 0
        }
    }
 
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
 
        switch tableView.tag {
        case 4:
            // Try to dequeue custom EducationTableViewCell; fall back to default cell if not registered
            if let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as? EducationTableViewCell {
                cell.configure(with: educationList[indexPath.row])
                return cell
            } else {
                let fallback = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
                let item = educationList[indexPath.row]
                fallback.textLabel?.numberOfLines = 0
                fallback.textLabel?.text = "\(item.qualification) • \(item.institution) • \(item.enrollmentYear)"
                return fallback
            }
 
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: "DropdownCell", for: indexPath)
            cell.textLabel?.text = degreeList[indexPath.row].name
            return cell
 
        case 2, 3:
            let cell = tableView.dequeueReusableCell(withIdentifier: "DropdownCell", for: indexPath)
            cell.textLabel?.text = years[indexPath.row]
            return cell
 
        default:
            return UITableViewCell()
        }
    }
 
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        DispatchQueue.main.async {
            switch tableView.tag {
            case 1:
                self.qualificationTxtField.text = self.degreeList[indexPath.row].name
            case 2:
                self.enrolledYearTxtField.text = self.years[indexPath.row]
            case 3:
                self.yearOfPassingTxtField.text = self.years[indexPath.row]
            default:
                break
            }
            
            tableView.isHidden = false
        }
    }
 
    // MARK: - Helpers
    private func resetFields() {
        DispatchQueue.main.async {
            self.qualificationTxtField.text = ""
            self.specializationTxtField.text = ""
            self.boardNameTxtField.text = ""
            self.instituteNameTxtField.text = ""
            self.universityNameTxtField.text = ""
            self.enrolledYearTxtField.text = ""
            self.yearOfPassingTxtField.text = ""
            self.enterPercentageTxtField.text = ""
            self.documentUpload.setTitle("No file selected", for: .normal)
        }
        selectedDocumentURL.removeAll()
    }
 
    func startProgressHUD() {
        DispatchQueue.main.async {
            MBProgressHUD.showAdded(to: self.view, animated: true)
        }
    }
 
    func stopProgressHUD() {
        DispatchQueue.main.async {
            MBProgressHUD.hide(for: self.view, animated: true)
        }
    }
 
    func showAlert(title: String, message: String) {
        DispatchQueue.main.async {
            let alertVC = UIAlertController(title: title, message: message, preferredStyle: .alert)
            alertVC.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(alertVC, animated: true)
        }
    }
    
    private func mimeTypeForPath(_ path: String) -> String {
        let ext = (path as NSString).pathExtension.lowercased()
        switch ext {
        case "jpg", "jpeg": return "image/jpeg"
        case "png": return "image/png"
        case "pdf": return "application/pdf"
        case "doc": return "application/msword"
        case "docx": return "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
        case "xls": return "application/vnd.ms-excel"
        case "xlsx": return "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
        case "txt": return "text/plain"
        default: return "application/octet-stream"
        }
    }
}
 
// MARK: - Data Extension
extension Data {
    mutating func appendString(_ string: String) {
        if let data = string.data(using: .utf8) {
            append(data)
        }
    }
}
