//import UIKit
//
//class RegistrationViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
//
//    // MARK: - IBOutlets
//    @IBOutlet weak var associateNumber: UILabel!
//    @IBOutlet weak var emailId: UILabel!
//    @IBOutlet weak var bloodGroupTextField: UITextField!
//    @IBOutlet weak var bankAccountTextField: UITextField!
//    @IBOutlet weak var mobileNumberTextField: UITextField!
//    @IBOutlet weak var aadhaarNumber: UILabel!
//    @IBOutlet weak var panNumber: UILabel!
//    @IBOutlet weak var insuranceNumber: UITextField!
//    @IBOutlet weak var pfNumber: UITextField!
//    @IBOutlet weak var uanNumber: UITextField!
//    @IBOutlet weak var esicNumber: UITextField!
//    @IBOutlet weak var emergencyContactNumber: UITextField!
//    @IBOutlet weak var relationTextField: UITextField!
//    @IBOutlet weak var relationName: UITextField!
//    @IBOutlet weak var secondEmergencyContactNumber: UITextField!
//    @IBOutlet weak var secondRelationEmergencyName: UITextField!
//    @IBOutlet weak var presentAddress: UITextField!
//    @IBOutlet weak var permanentAddress: UITextField!
//    @IBOutlet weak var selectbloodgroupTableView: UITableView!
//
//    // MARK: - Properties
//    private var profile: EmployeeProfile?
//    private var selectedMaritalStatus = ""
//    private var bloodGroups = ["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"]
//
//    // MARK: - Lifecycle
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        configureTableViews()
//        setupGestureRecognizers()
//        fetchEmployeeProfile()
//    }
//
//    // MARK: - UI Setup
//    private func configureTableViews() {
//        selectbloodgroupTableView.delegate = self
//        selectbloodgroupTableView.dataSource = self
//        selectbloodgroupTableView.layer.borderWidth = 1
//        selectbloodgroupTableView.layer.borderColor = UIColor.lightGray.cgColor
//        selectbloodgroupTableView.isScrollEnabled = true
//        selectbloodgroupTableView.rowHeight = 44
//        selectbloodgroupTableView.isHidden = true
//    }
//
//    private func setupGestureRecognizers() {
//        let tap = UITapGestureRecognizer(target: self, action: #selector(hideDropdowns))
//        view.addGestureRecognizer(tap)
//    }
//
//    @objc private func hideDropdowns() {
//        selectbloodgroupTableView.isHidden = true
//        view.endEditing(true)
//    }
//
//    // MARK: - Networking
//    private func fetchEmployeeProfile() {
//        startProgressHUD()
//
//        let parameters: [String: Any] = [:]
//        NetworkManager.shared.load(path: "associates/registrationDetails/1149", method: .get, params: parameters) { [weak self] (data, error, success) in
//            guard let self = self else { return }
//
//            DispatchQueue.main.async {
//                self.stopProgressHUD()
//
//                guard success == true else {
//                    self.showAlert(title: "Error", message: "Network request failed.")
//                    return
//                }
//
//                guard let responseData = data else {
//                    self.showAlert(title: "Error", message: "No data received.")
//                    return
//                }
//
//                do {
//                    let apiResponse = try JSONDecoder().decode(ProfileResponse.self, from: responseData)
//                    guard apiResponse.statusCode == 200 else {
//                        self.showAlert(title: "Error", message: "Unexpected response code.")
//                        return
//                    }
//
//                    self.profile = apiResponse.result
//                    self.populateProfileUI()
//
//                } catch {
//                    self.showAlert(title: "Error", message: "Parsing error: \(error.localizedDescription)")
//                }
//            }
//        }
//    }
//
//    // MARK: - UI Population
//    private func populateProfileUI() {
//        guard let profile = profile else { return }
//
//        associateNumber.text = profile.associateId
//        emailId.text = profile.emailId
//        aadhaarNumber.text = profile.aadhaar
//        panNumber.text = profile.pan
//        bloodGroupTextField.text = profile.bloodGroup
//        bankAccountTextField.text = profile.bankAccountNumber
//        mobileNumberTextField.text = profile.contactNumber
//        insuranceNumber.text = profile.insuranceNumber
//        pfNumber.text = profile.providentFund
//        uanNumber.text = profile.uan
//        esicNumber.text = profile.employeesStateInsurance
//        emergencyContactNumber.text = profile.emergencyContactNumber
//        relationTextField.text = profile.emergencyContactRelation
//        relationName.text = profile.emergencyContactName
//
//        if let addresses = profile.address {
//            for address in addresses {
//                if address.addressType == "PRESENT" {
//                    presentAddress.text = address.address
//                } else if address.addressType == "PERMANENT" {
//                    permanentAddress.text = address.address
//                }
//            }
//        }
//
//        selectedMaritalStatus = profile.maritalStatus ?? ""
//    }
//
//    // MARK: - HUD
//    func startProgressHUD() {
//        let alert = UIAlertController(title: nil, message: "Loading...", preferredStyle: .alert)
//        let indicator = UIActivityIndicatorView(style: .medium)
//        indicator.translatesAutoresizingMaskIntoConstraints = false
//        alert.view.addSubview(indicator)
//
//        NSLayoutConstraint.activate([
//            indicator.centerXAnchor.constraint(equalTo: alert.view.centerXAnchor),
//            indicator.bottomAnchor.constraint(equalTo: alert.view.bottomAnchor, constant: -20)
//        ])
//
//        indicator.startAnimating()
//        present(alert, animated: true, completion: nil)
//    }
//
//    func stopProgressHUD() {
//        dismiss(animated: true, completion: nil)
//    }
//
//    // MARK: - Alerts
//    func showAlert(title: String, message: String) {
//        let alertVC = UIAlertController(title: title, message: message, preferredStyle: .alert)
//        alertVC.addAction(UIAlertAction(title: "OK", style: .default))
//        present(alertVC, animated: true)
//    }
//
//    // MARK: - Button Actions
//    @IBAction func singleMaritalStatus(_ sender: Any) {
//        selectedMaritalStatus = "SINGLE"
//    }
//
//    @IBAction func marriedMaritalStatus(_ sender: Any) {
//        selectedMaritalStatus = "MARRIED"
//    }
//
//    @IBAction func updateButton(_ sender: Any) {
//        // Implement update logic
//    }
//
//    @IBAction func toggleBloodGroupDropdown(_ sender: UIButton) {
//        selectbloodgroupTableView.isHidden.toggle()
//    }
//    @IBAction func backButton(_ sender: Any) {
//        navigationController?.popViewController(animated: true)
//                                                                                                                                                                      }
//    
//
//    // MARK: - TableView Delegate & DataSource
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return bloodGroups.count
//    }
//
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let cell = UITableViewCell()
//        cell.textLabel?.text = bloodGroups[indexPath.row]
//        return cell
//    }
//
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        bloodGroupTextField.text = bloodGroups[indexPath.row]
//        selectbloodgroupTableView.isHidden = true
//    }
//}
//import UIKit
//
//class RegistrationViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
//    
//    // MARK: - IBOutlets
//    @IBOutlet weak var associateNumber: UILabel!
//    @IBOutlet weak var emailId: UILabel!
//    @IBOutlet weak var bloodGroupTextField: UITextField!
//    @IBOutlet weak var bankAccountTextField: UITextField!
//    @IBOutlet weak var mobileNumberTextField: UITextField!
//    @IBOutlet weak var aadhaarNumber: UILabel!
//    @IBOutlet weak var panNumber: UILabel!
//    @IBOutlet weak var insuranceNumber: UITextField!
//    @IBOutlet weak var pfNumber: UITextField!
//    @IBOutlet weak var uanNumber: UITextField!
//    @IBOutlet weak var esicNumber: UITextField!
//    @IBOutlet weak var emergencyContactNumber: UITextField!
//    @IBOutlet weak var relationTextField: UITextField!
//    @IBOutlet weak var relationName: UITextField!
//    @IBOutlet weak var secondEmergencyContactNumber: UITextField!
//    @IBOutlet weak var secondRelationEmergencyName: UITextField!
//    @IBOutlet weak var presentAddress: UITextField!
//    @IBOutlet weak var permanentAddress: UITextField!
//    @IBOutlet weak var selectbloodgroupTableView: UITableView!
//    
//    // MARK: - Properties
//    private var profile: RegistrationModel.EmployeeProfile?
//    private var selectedMaritalStatus = ""
//    private var bloodGroups = ["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"]
//    
//    
//    // MARK: - Lifecycle
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        configureTableViews()
//        setupGestureRecognizers()
//        fetchEmployeeProfile()
//    }
//    
//    // MARK: - UI Setup
//    private func configureTableViews() {
//        selectbloodgroupTableView.delegate = self
//        selectbloodgroupTableView.dataSource = self
//        selectbloodgroupTableView.layer.borderWidth = 1
//        selectbloodgroupTableView.layer.borderColor = UIColor.lightGray.cgColor
//        selectbloodgroupTableView.isScrollEnabled = true
//        selectbloodgroupTableView.rowHeight = 44
//        selectbloodgroupTableView.isHidden = true
//    }
//    
//    private func setupGestureRecognizers() {
//        let tap = UITapGestureRecognizer(target: self, action: #selector(hideDropdowns))
//        view.addGestureRecognizer(tap)
//    }
//    
//    @objc private func hideDropdowns() {
//        selectbloodgroupTableView.isHidden = true
//        view.endEditing(true)
//    }
//    
//    // MARK: - Networking
//    private func fetchEmployeeProfile() {
//        startProgressHUD()
//        let parameters: [String: Any] = [:]
//        print(Appstorage.userID ?? "")
//        NetworkManager.shared.load(path: "associates/registrationDetails/\(Appstorage.userID ?? "")", method: .get, params: parameters) { [weak self] (data, error, success) in
//            guard let self = self else { return }
//            DispatchQueue.main.async {
//                self.stopProgressHUD()
//                
//                guard let success = success, success else {
//                    self.showAlert(title: "Error", message: "Network request failed.")
//                    return
//                }
//                
//                guard let responseData = data else {
//                    self.showAlert(title: "Error", message: "No data received.")
//                    return
//                }
//                
//                do {
//                    let apiResponse = try JSONDecoder().decode(RegistrationModel.RegistrationResponse.self, from: responseData)
//                    guard apiResponse.statusCode == 200 else {
//                        self.showAlert(title: "Error", message: "Unexpected response code.")
//                        return
//                    }
//                    
//                    self.profile = apiResponse.result
//                    self.populateProfileUI()
//                    
//                } catch {
//                    self.showAlert(title: "Error", message: "Parsing error: \(error.localizedDescription)")
//                }
//            }
//        }
//    }
//
//    
//    func updateAssociateDetails() {
//        guard let profile = profile else {
//            // Guard against nil profile
//            return
//        }
//        let addressArray: [[String: Any]] = [
//            [
//                "addrId": 0,
//                "addressType": "PERMANENT",
//                "address": "",
//                "associate": Appstorage.userID ?? ""
//            ],
//            [
//                "addrId": 0,
//                "addressType": "PRESENT",
//                "address": "",
//                "associate": Appstorage.userID ?? ""
//            ]
//        ]
//        
//        // Constructing the parameters for the request
//        let updateParameters: [String: Any] = [
//            "id": Appstorage.userID ?? "",  // User ID from AppStorage, or an empty string if nil
//            "associateId": Appstorage.userID ?? "",  // Same as above
//            "workEmailId": profile.emailId ?? "",  // Email from the profile
//            "bloodGroup": bloodGroupTextField.text ?? "",  // Blood group from text field
//            "bankAccountNumber": bankAccountTextField.text ?? "",  // Bank account from text field
//            "contactNumber": mobileNumberTextField.text ?? "",  // Contact number from text field
//            "aadhaar": aadhaarNumber.text ?? "",  // Aadhaar number from text field
//            "pan": panNumber.text ?? "",  // PAN number from text field
//            "insuranceNumber": insuranceNumber.text ?? "",  // Insurance number from text field
//            "providentFund": pfNumber.text ?? "",  // PF number from text field
//            "uan": uanNumber.text ?? "",  // UAN number from text field
//            "esicNumber": esicNumber.text ?? "",  // ESIC number from text field
//            "emergencyContactNumber": emergencyContactNumber.text ?? "",  // Emergency contact number
//            "relationTextField": relationTextField.text ?? "",  // Relation from text field
//            "relationName": relationName.text ?? "",  // Name of the relation
//            "presentAddress": presentAddress.text ?? "",  // Present address from text field
//            "permanentAddress": permanentAddress.text ?? "",  // Permanent address from text field
//            "secondemergencyContactNumber": secondEmergencyContactNumber.text ?? "",  // Second emergency contact number
//            "maritalStatus": selectedMaritalStatus ,  // Marital status, optional
//            "employeesStateInsurance": "",  // Empty for now
//            "presentCTC": "",  // Empty for now
//            "emergencyContactRelation": "",  // Empty for now
//            "emergencyContactName": "",  // Empty for now
//            "secondEmergencyContactNumber": "",  // Empty for now
//            "secondEmergencyContactName": "",  // Empty for now
//            "secondEmergencyContactRelation": "",  // Empty for now
//            "registration": true,  // Registration flag
//            "address": addressArray,
//        ]
//        let associateData: [String: Any] = [ "associateData": updateParameters]
//
//        // Print the parameters for debugging purposes
//        print(updateParameters)
//        print(associateData)
//        
//
//        startProgressHUD()
//        
//        // Network Request to Update Details
//        NetworkManager.shared.load(path: "associates/updateAssociate", method: .post, params: associateData) { [weak self] (data, error, success) in
//            guard let self = self else { return }
//            
//            DispatchQueue.main.async {
//                self.stopProgressHUD()
//                
//                guard success != nil else {
//                    self.showAlert(title: "Error", message: "Network request failed.")
//                    return
//                }
//                
//                guard let responseData = data else {
//                    self.showAlert(title: "Error", message: "No data received.")
//                    return
//                }
//                
//                do {
//                    let jsonData = try JSONSerialization.jsonObject(with: responseData, options: .mutableContainers)
//                    print(jsonData)
//                    let apiResponse = try JSONDecoder().decode(RegistrationModel.UpdateAssociateResponse.self, from: responseData)
//                    
//                    guard apiResponse.statusCode == 200 else {
//                        self.showAlert(title: "Error", message: apiResponse.result?.message ?? "An error occurred.")
//                        return
//                    }
//                    
//                    // Ensure MyProfileViewController exists and navigate after a delay
//                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
//                        if let myProfileVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "MyProfileViewController") as? MyProfileViewController {
//                            self.navigationController?.pushViewController(myProfileVC, animated: true)
//                        } else {
//                            self.showAlert(title: "Error", message: "Could not find MyProfileViewController.")
//                        }
//                    }
//                    
//                } catch {
//                    self.showAlert(title: "Error", message: "Parsing error: \(error.localizedDescription)")
//                }
//            }
//        }
//    }
//
//    
//    // MARK: - UI Population
//    private func populateProfileUI() {
//        guard let profile = profile else { return }
//        
//        associateNumber.text = profile.associateId
//        emailId.text = profile.emailId
//        aadhaarNumber.text = profile.aadhaar
//        panNumber.text = profile.pan
//        bloodGroupTextField.text = profile.bloodGroup
//        bankAccountTextField.text = profile.bankAccountNumber
//        mobileNumberTextField.text = profile.contactNumber
//        insuranceNumber.text = profile.insuranceNumber
//        pfNumber.text = profile.providentFund
//        uanNumber.text = profile.uan
//        esicNumber.text = profile.employeesStateInsurance
//        emergencyContactNumber.text = profile.emergencyContactNumber
//        relationTextField.text = profile.emergencyContactRelation
//        relationName.text = profile.emergencyContactName
//        
//        if let addresses = profile.address {
//            for address in addresses {
//                if address.addressType == "PRESENT" {
//                    presentAddress.text = address.address
//                } else if address.addressType == "PERMANENT" {
//                    permanentAddress.text = address.address
//                }
//            }
//        }
//        
//        selectedMaritalStatus = profile.maritalStatus ?? ""
//    }
//    
//    // MARK: - HUD
//    func startProgressHUD() {
//        let alert = UIAlertController(title: nil, message: "Loading...", preferredStyle: .alert)
//        let indicator = UIActivityIndicatorView(style: .medium)
//        indicator.translatesAutoresizingMaskIntoConstraints = false
//        alert.view.addSubview(indicator)
//        NSLayoutConstraint.activate([
//            indicator.centerXAnchor.constraint(equalTo: alert.view.centerXAnchor),
//            indicator.bottomAnchor.constraint(equalTo: alert.view.bottomAnchor, constant: -20)
//        ])
//        indicator.startAnimating()
//        present(alert, animated: true, completion: nil)
//    }
//    
//    func stopProgressHUD() {
//        dismiss(animated: true, completion: nil)
//    }
//    
//    // MARK: - Alerts
//    func showAlert(title: String, message: String) {
//        let alertVC = UIAlertController(title: title, message: message, preferredStyle: .alert)
//        alertVC.addAction(UIAlertAction(title: "OK", style: .default))
//        present(alertVC, animated: true)
//    }
//    
//    // MARK: - Button Actions
//    @IBAction func singleMaritalStatus(_ sender: Any) {
//        selectedMaritalStatus = "SINGLE"
//    }
//    
//    @IBAction func marriedButtonTapped(_ sender: Any) {
//        selectedMaritalStatus = "MARRIED"
//    }
//    
//    @IBAction func bloodGroupTapped(_ sender: UITextField) {
//        selectbloodgroupTableView.isHidden = !selectbloodgroupTableView.isHidden
//    }
//    
//    @IBAction func saveButtonTapped(_ sender: UIButton) {
////        let myProfileVC = .init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "MyProfileViewController") as? MyProfileViewController
////        self.navigationController?.pushViewController(myProfileVC!, animated: false)
//        updateAssociateDetails()
//    }
//    
//    // MARK: - TableView DataSource and Delegate
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return bloodGroups.count
//    }
//    
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        // Instead of using a reusable cell, create a new one directly
//        let cell = UITableViewCell(style: .default, reuseIdentifier: "Cell")
//        cell.textLabel?.text = bloodGroups[indexPath.row]
//        return cell
//    }
//    
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        bloodGroupTextField.text = bloodGroups[indexPath.row]
//        selectbloodgroupTableView.isHidden = true
//    }
//}
//import UIKit
//import Foundation
// 
//class RegistrationViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UITextFieldDelegate {
//    
//    // MARK: - IBOutlets
//    @IBOutlet weak var associateNumber: UITextField!
//    @IBOutlet weak var emailId: UITextField!
//    @IBOutlet weak var bloodGroupTextField: UITextField!
//    @IBOutlet weak var bankAccountTextField: UITextField!
//    @IBOutlet weak var mobileNumberTextField: UITextField!
//    @IBOutlet weak var aadhaarNumber: UITextField!
//    @IBOutlet weak var panNumber: UITextField!
//    @IBOutlet weak var insuranceNumber: UITextField!
//    @IBOutlet weak var pfNumber: UITextField!
//    @IBOutlet weak var uanNumber: UITextField!
//    @IBOutlet weak var esicNumber: UITextField!
//    @IBOutlet weak var emergencyContactNumber: UITextField!
//    @IBOutlet weak var relationTextField: UITextField!
//    @IBOutlet weak var relationName: UITextField!
//    @IBOutlet weak var secondEmergencyContactNumber: UITextField!
//    @IBOutlet weak var secondEmergencyRelation: UITextField!
//    @IBOutlet weak var secondRelationEmergencyName: UITextField!
//    @IBOutlet weak var presentAddress: UITextField!
//    @IBOutlet weak var permanentAddress: UITextField!
//    @IBOutlet weak var selectbloodgroupTableView: UITableView!
//    
//    // MARK: - Properties
//    private var profile: RegistrationModel.EmployeeProfile?
//    private var selectedMaritalStatus = "MARRIED"
//    private var bloodGroups = ["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"]
//    
//    let aadhaarImage = UIImage(named: "aadhaar_sample")
//    let panImage = UIImage(named: "pan_sample")
//    
//    // MARK: - Lifecycle
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        configureTableViews()
//        setupGestureRecognizers()
//        fetchEmployeeProfile()
////        associateNumber.delegate = self
////        emailId.delegate = self
////        esicNumber.delegate = self
////        secondEmergencyRelation.delegate = self
//    }
//    
//    // MARK: - UI Setup
//    private func configureTableViews() {
//        selectbloodgroupTableView.delegate = self
//        selectbloodgroupTableView.dataSource = self
//        selectbloodgroupTableView.layer.borderWidth = 1
//        selectbloodgroupTableView.layer.borderColor = UIColor.lightGray.cgColor
//        selectbloodgroupTableView.isScrollEnabled = true
//        selectbloodgroupTableView.rowHeight = 44
//        selectbloodgroupTableView.isHidden = true
//    }
//    
//    private func setupGestureRecognizers() {
//        let tap = UITapGestureRecognizer(target: self, action: #selector(hideDropdowns))
//        view.addGestureRecognizer(tap)
//    }
//    
//    @objc private func hideDropdowns() {
//        selectbloodgroupTableView.isHidden = true
//        view.endEditing(true)
//    }
////    @objc func textFieldDidChange(_ textField: UITextField) {
////            // Check if the text field is not empty
////            if let text = textField.text, !text.isEmpty {
////                // Disable further interaction once filled
////                textField.isUserInteractionEnabled = false
////                
////                // Optional: change appearance to indicate it's locked
////                textField.backgroundColor = UIColor.lightGray
////            }
////        }
//    
//    // MARK: - Fetch API
//    private func fetchEmployeeProfile() {
//        startProgressHUD()
//        let parameters: [String: Any] = [:]
//        NetworkManager.shared.load(path: "associates/registrationDetails/\(Appstorage.userID ?? "")",
//                                   method: .get, params: parameters) { [weak self] data, error, success in
//            guard let self = self else { return }
//            DispatchQueue.main.async {
//                self.stopProgressHUD()
//                
//                guard success == true else {
//                    self.showAlert(title: "Error", message: "Network request failed.")
//                    return
//                }
//                
//                guard let data = data else {
//                    self.showAlert(title: "Error", message: "No data received.")
//                    return
//                }
//                
//                do {
//                    let apiResponse = try JSONDecoder().decode(RegistrationModel.RegistrationResponse.self, from: data)
//                    guard apiResponse.statusCode == 200 else {
//                        self.showAlert(title: "Error", message: "Unexpected response code.")
//                        return
//                    }
//                    self.profile = apiResponse.result
//                    self.populateProfileUI()
//                } catch {
//                    self.showAlert(title: "Error", message: "Parsing error: \(error.localizedDescription)")
//                }
//            }
//        }
//    }
//    
//
//    func updateAssociateDetails() {
//        guard let profile = profile else { return }
//
//        let addressArray: [[String: Any]] = [
//            [
//                "addrId": 0,
//                "addressType": "PERMANENT",
//                "address": permanentAddress.text ?? "",
//                "associate": Appstorage.userID ?? ""
//            ],
//            [
//                "addrId": 0,
//                "addressType": "PRESENT",
//                "address": presentAddress.text ?? "",
//                "associate": Appstorage.userID ?? ""
//            ]
//        ]
//        
//        let updateParameters: [String: Any] = [
//            "id": Appstorage.userID ?? "",
//            "associateId": Appstorage.userID ?? "",
//            "workEmailId": profile.emailId ?? "",
//            "bloodGroup": bloodGroupTextField.text ?? "",
//            "bankAccountNumber": bankAccountTextField.text ?? "",
//            "contactNumber": mobileNumberTextField.text ?? "",
//            "aadhaar": aadhaarNumber.text ?? "",
//            "pan": panNumber.text ?? "",
//            "insuranceNumber": insuranceNumber.text ?? "",
//            "providentFund": pfNumber.text ?? "",
//            "uan": uanNumber.text ?? "",
//            "esicNumber": esicNumber.text ?? "",
//            "emergencyContactNumber": emergencyContactNumber.text ?? "",
//            "relation": relationTextField.text ?? "",
//            "relationName": relationName.text ?? "",
//            "presentAddress": presentAddress.text ?? "",
//            "permanentAddress": permanentAddress.text ?? "",
//            "secondEmergencyContactNumber": secondEmergencyContactNumber.text ?? "",
//            "secondEmergencyContactName": secondRelationEmergencyName.text ?? "",
//            "maritalStatus": selectedMaritalStatus,
//            "registration": true,
//            "address": addressArray
//        ]
//        print(updateParameters)
//        
////        startProgressHUD() // Show loading indicator
//        
//        guard let url = URL(string: "http://192.168.5.47:7070/lms/associates/updateAssociate") else { return }
//        
//        var request = URLRequest(url: url)
//        request.httpMethod = "POST"
//        
//        let boundary = "Boundary-\(UUID().uuidString)"
//        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
//        request.setValue("Bearer \(Appstorage.token ?? "")", forHTTPHeaderField: "Authorization")
//        
//        var body = Data()
//        
//        // ✅ 1. Add associateData (JSON string)
//        if let jsonData = try? JSONSerialization.data(withJSONObject: updateParameters, options: []),
//           let jsonString = String(data: jsonData, encoding: .utf8) {
//            // Convert string to Data and append
//            if let jsonData = jsonString.data(using: .utf8) {
//                body.append("--\(boundary)\r\n".data(using: .utf8)!)
//                body.append("Content-Disposition: form-data; name=\"associateData\"\r\n\r\n".data(using: .utf8)!)
//                body.append(jsonData)
//                body.append("\r\n".data(using: .utf8)!)
//            }
//        }
//        
//        // ✅ 2. Add Aadhaar document (optional)
//        if let aadhaar = aadhaarImage, let imageData = aadhaar.jpegData(compressionQuality: 0.8) {
//            body.append("--\(boundary)\r\n".data(using: .utf8)!)
//            body.append("Content-Disposition: form-data; name=\"docAadhaar\"; filename=\"aadhaar.jpg\"\r\n".data(using: .utf8)!)
//            body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
//            body.append(imageData)
//            body.append("\r\n".data(using: .utf8)!)
//        }
//        
//        // ✅ 3. Add PAN document (optional)
//        if let pan = panImage, let panData = pan.jpegData(compressionQuality: 0.8) {
//            body.append("--\(boundary)\r\n".data(using: .utf8)!)
//            body.append("Content-Disposition: form-data; name=\"docPan\"; filename=\"pan.jpg\"\r\n".data(using: .utf8)!)
//            body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
//            body.append(panData)
//            body.append("\r\n".data(using: .utf8)!)
//        }
//        
//        // ✅ 4. End of body
//        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
//        request.httpBody = body
//        
//        // 🔥 5. Send request
//        let task = URLSession.shared.dataTask(with: request) { data, response, error in
//            DispatchQueue.main.async {
//                self.stopProgressHUD() // Hide loading indicator after response
//            }
//            
//            if let error = error {
//                print("❌ Error:", error.localizedDescription)
//                return
//            }
//            
//            if let httpResponse = response as? HTTPURLResponse {
//                print("✅ Status Code:", httpResponse.statusCode)
//                DispatchQueue.main.async {
//                       let myprofileViewController = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "MyProfileViewController") as? MyProfileViewController
//                       self.navigationController?.pushViewController(myprofileViewController!, animated: false)
//                   }
//            }
//            
//            if let data = data, let responseString = String(data: data, encoding: .utf8) {
//                print("📦 Response:", responseString)
//            }
//            
//        }
//        
//        task.resume()
//    }
//
//        
//
//    
//    // MARK: - Populate Data
//    private func populateProfileUI() {
//        guard let profile = profile else { return }
//        associateNumber.text = profile.associateId
//        emailId.text = profile.emailId
//        aadhaarNumber.text = profile.aadhaar
//        panNumber.text = profile.pan
//        bloodGroupTextField.text = profile.bloodGroup
//        bankAccountTextField.text = profile.bankAccountNumber
//        mobileNumberTextField.text = profile.contactNumber
//        insuranceNumber.text = profile.insuranceNumber
//        pfNumber.text = profile.providentFund
//        uanNumber.text = profile.uan
//        esicNumber.text = profile.employeesStateInsurance
//        emergencyContactNumber.text = profile.emergencyContactNumber
//        relationTextField.text = profile.emergencyContactRelation
//        relationName.text = profile.emergencyContactName
//    }
//    
//    // MARK: - HUD & Alerts
//    func startProgressHUD() {
//        let alert = UIAlertController(title: nil, message: "Loading...", preferredStyle: .alert)
//        let indicator = UIActivityIndicatorView(style: .medium)
//        indicator.translatesAutoresizingMaskIntoConstraints = false
//        alert.view.addSubview(indicator)
//        NSLayoutConstraint.activate([
//            indicator.centerXAnchor.constraint(equalTo: alert.view.centerXAnchor),
//            indicator.bottomAnchor.constraint(equalTo: alert.view.bottomAnchor, constant: -20)
//        ])
//        indicator.startAnimating()
//        present(alert, animated: true, completion: nil)
//    }
//    
//    func stopProgressHUD() {
//        dismiss(animated: true, completion: nil)
//    }
//    
//    func showAlert(title: String, message: String) {
//        let alertVC = UIAlertController(title: title, message: message, preferredStyle: .alert)
//        alertVC.addAction(UIAlertAction(title: "OK", style: .default))
//        present(alertVC, animated: true)
//    }
//    
//    // MARK: - Button Actions
//    @IBAction func singleMaritalStatus(_ sender: Any) {
//        selectedMaritalStatus = "SINGLE"
//    }
//    
//    @IBAction func marriedButtonTapped(_ sender: Any) {
//        selectedMaritalStatus = "MARRIED"
//    }
//    
//    @IBAction func bloodGroupTapped(_ sender: UITextField) {
//        selectbloodgroupTableView.isHidden.toggle()
//    }
//    
//    @IBAction func saveButtonTapped(_ sender: UIButton) {
//        updateAssociateDetails()
//    }
//    
//    @IBAction func backbutton(_ sender: Any) {
//        navigationController?.popViewController(animated: true)
//    }
//    
//    // MARK: - TableView DataSource
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return bloodGroups.count
//    }
//    
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let cell = UITableViewCell(style: .default, reuseIdentifier: "Cell")
//        cell.textLabel?.text = bloodGroups[indexPath.row]
//        return cell
//    }
//    
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        bloodGroupTextField.text = bloodGroups[indexPath.row]
//        selectbloodgroupTableView.isHidden = true
//    }
//}
// 
import UIKit
import Foundation
 
class RegistrationViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UITextFieldDelegate {
    
    // MARK: - IBOutlets
    @IBOutlet weak var associateNumber: UITextField!
    @IBOutlet weak var emailId: UITextField!
    @IBOutlet weak var bloodGroupTextField: UITextField!
    @IBOutlet weak var bankAccountTextField: UITextField!
    @IBOutlet weak var mobileNumberTextField: UITextField!
    @IBOutlet weak var aadhaarNumber: UITextField!
    @IBOutlet weak var panNumber: UITextField!
    @IBOutlet weak var insuranceNumber: UITextField!
    @IBOutlet weak var pfNumber: UITextField!
    @IBOutlet weak var uanNumber: UITextField!
    @IBOutlet weak var esicNumber: UITextField!
    @IBOutlet weak var emergencyContactNumber: UITextField!
    @IBOutlet weak var relationTextField: UITextField!
    @IBOutlet weak var relationName: UITextField!
    @IBOutlet weak var secondEmergencyContactNumber: UITextField!
    @IBOutlet weak var secondEmergencyRelation: UITextField!
    @IBOutlet weak var secondRelationEmergencyName: UITextField!
    @IBOutlet weak var presentAddress: UITextField!
    @IBOutlet weak var permanentAddress: UITextField!
    @IBOutlet weak var selectbloodgroupTableView: UITableView!
    @IBOutlet weak var singleButton: UIButton!
    @IBOutlet weak var marriedButton: UIButton!

    
    // MARK: - Properties
    private var profile: RegistrationModel.EmployeeProfile?
    private var selectedMaritalStatus = ""
    private var bloodGroups = ["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"]
    
    let aadhaarImage = UIImage(named: "aadhaar_sample")
    let panImage = UIImage(named: "pan_sample")
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configureTableViews()
        setupGestureRecognizers()
        fetchEmployeeProfile()
        
        // Set the delegate for all text fields
        associateNumber.delegate = self
        emailId.delegate = self
        bloodGroupTextField.delegate = self
        bankAccountTextField.delegate = self
        mobileNumberTextField.delegate = self
        aadhaarNumber.delegate = self
        panNumber.delegate = self
        insuranceNumber.delegate = self
        pfNumber.delegate = self
        uanNumber.delegate = self
        esicNumber.delegate = self
        emergencyContactNumber.delegate = self
        relationTextField.delegate = self
        relationName.delegate = self
        secondEmergencyContactNumber.delegate = self
        secondEmergencyRelation.delegate = self
        secondRelationEmergencyName.delegate = self
        presentAddress.delegate = self
        permanentAddress.delegate = self
               
    }
    
    // MARK: - UI Setup
    private func configureTableViews() {
        selectbloodgroupTableView.delegate = self
        selectbloodgroupTableView.dataSource = self
        selectbloodgroupTableView.layer.borderWidth = 1
        selectbloodgroupTableView.layer.borderColor = UIColor.lightGray.cgColor
        selectbloodgroupTableView.isScrollEnabled = true
        selectbloodgroupTableView.rowHeight = 44
        selectbloodgroupTableView.isHidden = true
    }
    
    private func setupGestureRecognizers() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(hideDropdowns))
        view.addGestureRecognizer(tap)
    }
    
    @objc private func hideDropdowns() {
        selectbloodgroupTableView.isHidden = true
        view.endEditing(true)
    }
    
    // MARK: - UITextFieldDelegate
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Detect if the text field is being filled
        
        return true
    }
    
    // MARK: - Fetch API
    private func fetchEmployeeProfile() {
        startProgressHUD()
        let parameters: [String: Any] = [:]
        NetworkManager.shared.load(path: "associates/registrationDetails/\(Appstorage.userID ?? "")",
                                   method: .get, params: parameters) { [weak self] data, error, success in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.stopProgressHUD()
                
                guard success == true else {
                    self.showAlert(title: "Error", message: "Network request failed.")
                    return
                }
                
                guard let data = data else {
                    self.showAlert(title: "Error", message: "No data received.")
                    return
                }
                
                do {
                    let apiResponse = try JSONDecoder().decode(RegistrationModel.RegistrationResponse.self, from: data)
                    guard apiResponse.statusCode == 200 else {
                        self.showAlert(title: "Error", message: "Unexpected response code.")
                        return
                    }
                    self.profile = apiResponse.result
                    self.populateProfileUI()
                } catch {
                    self.showAlert(title: "Error", message: "Parsing error: \(error.localizedDescription)")
                }
            }
        }
    }
    func updateAssociateDetails() {
            guard let profile = profile else { return }
    
            let addressArray: [[String: Any]] = [
                [
                    "addrId": 0,
                    "addressType": "PERMANENT",
                    "address": permanentAddress.text ?? "",
                    "associate": Appstorage.userID ?? ""
                ],
                [
                    "addrId": 0,
                    "addressType": "PRESENT",
                    "address": presentAddress.text ?? "",
                    "associate": Appstorage.userID ?? ""
                ]
            ]
    
            let updateParameters: [String: Any] = [
                "id": Appstorage.userID ?? "",
                "associateId": Appstorage.userID ?? "",
                "workEmailId": profile.emailId ?? "",
                "bloodGroup": bloodGroupTextField.text ?? "",
                "bankAccountNumber": bankAccountTextField.text ?? "",
                "contactNumber": mobileNumberTextField.text ?? "",
                "aadhaar": aadhaarNumber.text ?? "",
                "pan": panNumber.text ?? "",
                "insuranceNumber": insuranceNumber.text ?? "",
                "providentFund": pfNumber.text ?? "",
                "uan": uanNumber.text ?? "",
                "esicNumber": esicNumber.text ?? "",
                "emergencyContactNumber": emergencyContactNumber.text ?? "",
                "relation": relationTextField.text ?? "",
                "relationName": relationName.text ?? "",
                "presentAddress": presentAddress.text ?? "",
                "permanentAddress": permanentAddress.text ?? "",
                "secondEmergencyContactNumber": secondEmergencyContactNumber.text ?? "",
                "secondEmergencyContactName": secondRelationEmergencyName.text ?? "",
                "maritalStatus": selectedMaritalStatus,
                "registration": true,
                "address": addressArray
            ]
            print(updateParameters)
    
    //        startProgressHUD() // Show loading indicator
    
            guard let url = URL(string: "http://192.168.5.47:7070/lms/associates/updateAssociate") else { return }
    
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
    
            let boundary = "Boundary-\(UUID().uuidString)"
            request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
            request.setValue("Bearer \(Appstorage.token ?? "")", forHTTPHeaderField: "Authorization")
    
            var body = Data()
    
            // ✅ 1. Add associateData (JSON string)
            if let jsonData = try? JSONSerialization.data(withJSONObject: updateParameters, options: []),
               let jsonString = String(data: jsonData, encoding: .utf8) {
                // Convert string to Data and append
                if let jsonData = jsonString.data(using: .utf8) {
                    body.append("--\(boundary)\r\n".data(using: .utf8)!)
                    body.append("Content-Disposition: form-data; name=\"associateData\"\r\n\r\n".data(using: .utf8)!)
                    body.append(jsonData)
                    body.append("\r\n".data(using: .utf8)!)
                }
            }
    
            // ✅ 2. Add Aadhaar document (optional)
            if let aadhaar = aadhaarImage, let imageData = aadhaar.jpegData(compressionQuality: 0.8) {
                body.append("--\(boundary)\r\n".data(using: .utf8)!)
                body.append("Content-Disposition: form-data; name=\"docAadhaar\"; filename=\"aadhaar.jpg\"\r\n".data(using: .utf8)!)
                body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
                body.append(imageData)
                body.append("\r\n".data(using: .utf8)!)
            }
    
            // ✅ 3. Add PAN document (optional)
            if let pan = panImage, let panData = pan.jpegData(compressionQuality: 0.8) {
                body.append("--\(boundary)\r\n".data(using: .utf8)!)
                body.append("Content-Disposition: form-data; name=\"docPan\"; filename=\"pan.jpg\"\r\n".data(using: .utf8)!)
                body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
                body.append(panData)
                body.append("\r\n".data(using: .utf8)!)
            }
    
            // ✅ 4. End of body
            body.append("--\(boundary)--\r\n".data(using: .utf8)!)
            request.httpBody = body
    
            // 🔥 5. Send request
            let task = URLSession.shared.dataTask(with: request) { data, response, error in
                DispatchQueue.main.async {
                    self.stopProgressHUD() // Hide loading indicator after response
                }
    
                if let error = error {
                    print("❌ Error:", error.localizedDescription)
                    return
                }
    
                if let httpResponse = response as? HTTPURLResponse {
                    print("✅ Status Code:", httpResponse.statusCode)
                    DispatchQueue.main.async {
                           let myprofileViewController = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "MyProfileViewController") as? MyProfileViewController
                           self.navigationController?.pushViewController(myprofileViewController!, animated: false)
                       }
                }
    
                if let data = data, let responseString = String(data: data, encoding: .utf8) {
                    print("📦 Response:", responseString)
                }
    
            }
    
            task.resume()
        }
    
    
    private func populateProfileUI() {
        guard let profile = profile else { return }
        
        // Set text fields based on API data
        associateNumber.text = profile.associateId
        emailId.text = profile.emailId
        aadhaarNumber.text = profile.aadhaar
        panNumber.text = profile.pan
        bloodGroupTextField.text = profile.bloodGroup
        bankAccountTextField.text = profile.bankAccountNumber
        mobileNumberTextField.text = profile.contactNumber
        insuranceNumber.text = profile.insuranceNumber
        pfNumber.text = profile.providentFund
        uanNumber.text = profile.uan
        esicNumber.text = profile.employeesStateInsurance
        emergencyContactNumber.text = profile.emergencyContactNumber
        relationTextField.text = profile.emergencyContactRelation
        relationName.text = profile.emergencyContactName
        
        // Set marital status
        selectedMaritalStatus = profile.maritalStatus!
        updateMaritalStatusUI()
        
        // Determine which fields should be editable and which should not
        setEditableFields()
    }


    private func setEditableFields() {
        let filledColor = UIColor(red: 233/255, green: 236/255, blue: 239/255, alpha: 1) // same as in image
        let editableColor = UIColor.white
     
        let fields: [UITextField: String] = [
            associateNumber: profile?.associateId ?? "",
            emailId: profile?.emailId ?? "",
            bloodGroupTextField: profile?.bloodGroup ?? "",
            bankAccountTextField: profile?.bankAccountNumber ?? "",
            mobileNumberTextField: profile?.contactNumber ?? "",
            aadhaarNumber: profile?.aadhaar ?? "",
            panNumber: profile?.pan ?? "",
            insuranceNumber: profile?.insuranceNumber ?? "",
            pfNumber: profile?.providentFund ?? "",
            uanNumber: profile?.uan ?? "",
            esicNumber: profile?.employeesStateInsurance ?? "",
            emergencyContactNumber: profile?.emergencyContactNumber ?? "",
            relationTextField: profile?.emergencyContactRelation ?? "",
            relationName: profile?.emergencyContactName ?? ""
        ]
        
        for (textField, initialValue) in fields {
            if let currentText = textField.text {
                if currentText.isEmpty {
                    textField.isUserInteractionEnabled = true
                    textField.backgroundColor = editableColor
                } else if currentText == initialValue {
                    textField.isUserInteractionEnabled = false
                    textField.backgroundColor = filledColor // same as screenshot
                } else {
                    textField.isUserInteractionEnabled = true
                    textField.backgroundColor = editableColor
                }
            }
        }
    }
    private func updateMaritalStatusUI() {
        // Disable both buttons initially
        singleButton.isUserInteractionEnabled = false
        marriedButton.isUserInteractionEnabled = false

        // Define the system images
        let filledCircle = UIImage(systemName: "circle.inset.filled")
        let outlinedCircle = UIImage(systemName: "circle")

        if selectedMaritalStatus == "SINGLE" {
            // Highlight Single
            singleButton.setImage(filledCircle, for: .normal)
            singleButton.setTitle(" Single", for: .normal)
            singleButton.isSelected = true
            
            marriedButton.setImage(outlinedCircle, for: .normal)
            marriedButton.setTitle(" Married", for: .normal)
            marriedButton.isSelected = false

        } else if selectedMaritalStatus == "MARRIED" {
            // Highlight Married
            marriedButton.setImage(filledCircle, for: .normal)
            marriedButton.setTitle(" Married", for: .normal)
            marriedButton.isSelected = true
            
            singleButton.setImage(outlinedCircle, for: .normal)
            singleButton.setTitle(" Single", for: .normal)
            singleButton.isSelected = false
        }

        // Keep proper image and text alignment
        singleButton.semanticContentAttribute = .forceLeftToRight
        marriedButton.semanticContentAttribute = .forceLeftToRight

        // Optional: Match your app color
        singleButton.tintColor = .gray
        marriedButton.tintColor = .gray
    }

    // MARK: - HUD & Alerts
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
        present(alert, animated: true, completion: nil)
    }
    
    func stopProgressHUD() {
        dismiss(animated: true, completion: nil)
    }
    
    func showAlert(title: String, message: String) {
        let alertVC = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alertVC.addAction(UIAlertAction(title: "OK", style: .default))
        present(alertVC, animated: true)
    }
    
    // MARK: - Button Actions
    @IBAction func singleMaritalStatus(_ sender: Any) {
        selectedMaritalStatus = "SINGLE"
                updateMaritalStatusUI()
    }
    
    @IBAction func marriedButtonTapped(_ sender: Any) {
        selectedMaritalStatus = "MARRIED"
                updateMaritalStatusUI()
    }
    
    @IBAction func bloodGroupTapped(_ sender: UITextField) {
        selectbloodgroupTableView.isHidden.toggle()
    }
    
    @IBAction func saveButtonTapped(_ sender: UIButton) {
        updateAssociateDetails()
    }
    
    @IBAction func backbutton(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
    // MARK: - TableView DataSource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return bloodGroups.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .default, reuseIdentifier: "Cell")
        cell.textLabel?.text = bloodGroups[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        bloodGroupTextField.text = bloodGroups[indexPath.row]
        selectbloodgroupTableView.isHidden = true
    }
}
