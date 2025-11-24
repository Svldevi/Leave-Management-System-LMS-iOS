//
//  MyProfileViewController.swift
//  LMS_iOS
//

import UIKit
import MBProgressHUD

class MyProfileViewController: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var associateIdLabel: UILabel!
    @IBOutlet weak var emailLabel: UILabel!
    @IBOutlet weak var dobLabel: UILabel!
    @IBOutlet weak var maritalStatusLabel: UILabel!
    @IBOutlet weak var panLabel: UILabel!
    @IBOutlet weak var aadhaarLabel: UILabel!
    @IBOutlet weak var departmentLabel: UILabel!
    @IBOutlet weak var designationLabel: UILabel!
    @IBOutlet weak var joiningDateLabel: UILabel!
    @IBOutlet weak var reportingManagerLabel: UILabel!
    @IBOutlet weak var employment: UILabel!
    @IBOutlet weak var probation: UILabel!
    @IBOutlet weak var contactNumber: UILabel!
    @IBOutlet weak var bloodGroup: UILabel!
    @IBOutlet weak var insuranceNumberLabel: UILabel!
    @IBOutlet weak var pfNumberLabel: UILabel!
    @IBOutlet weak var bankAccountNumberLabel: UILabel!
    @IBOutlet weak var uanNumber: UILabel!
    @IBOutlet weak var esicNumber: UILabel!
    @IBOutlet weak var presentAddress: UILabel!
    @IBOutlet weak var permanentAddress: UILabel!
    @IBOutlet weak var qualification: UILabel!
    @IBOutlet weak var institution: UILabel!
    @IBOutlet weak var board: UILabel!
    @IBOutlet weak var yearOfPassing: UILabel!
    @IBOutlet weak var specialization: UILabel!
    @IBOutlet weak var university: UILabel!
    @IBOutlet weak var percentage: UILabel!
    @IBOutlet weak var enrolledYear: UILabel!
    @IBOutlet weak var organizationName: UILabel!
    @IBOutlet weak var workLocation: UILabel!
    @IBOutlet weak var lastWorkingDate: UILabel!
    @IBOutlet weak var joiningDate: UILabel!
    @IBOutlet weak var fatherName: UILabel!
    @IBOutlet weak var fatherDateOfBirth: UILabel!
    @IBOutlet weak var fatherAadharNumber: UILabel!
    @IBOutlet weak var fatherMobileNumber: UILabel!
    @IBOutlet weak var motherName: UILabel!
    @IBOutlet weak var motherDateOfBirth: UILabel!
    @IBOutlet weak var motherAadharNumber: UILabel!
    @IBOutlet weak var motherMobileNumber: UILabel!
    @IBOutlet weak var spouseName: UILabel!
    @IBOutlet weak var spouseDateOfBirth: UILabel!
    @IBOutlet weak var spouseAadharNumber: UILabel!
    @IBOutlet weak var spouseMobileNumber: UILabel!

    // MARK: - Properties
    var profile: EmployeeProfile?
    // MARK: - Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        fetchEmployeeProfile()
    }

    @IBAction func backButton(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }

    
    // MARK: - API Call
    private func fetchEmployeeProfile() {
        startProgressHUD()
        
        let parameters: [String: Any] = [:]
        NetworkManager.shared.load(path: "associates/viewAssociateDetails/1149", method: .get, params: parameters) { [weak self] (data, error, success) in
            guard let self = self else { return }

            DispatchQueue.main.async {
                self.stopProgressHUD()

                guard success == true else {
                    self.noActionAlertView(title: appTitle, message: "Network request failed.")
                    return
                }

                guard let responseData = data else {
                    self.noActionAlertView(title: appTitle, message: "No data received.")
                    return
                }

                do {
                    let apiResponse = try JSONDecoder().decode(ProfileResponse.self, from: responseData)
                    guard apiResponse.statusCode == 200 else {
                        self.noActionAlertView(title: appTitle, message: "Unexpected response code.")
                        return
                    }

                    self.profile = apiResponse.result
                    self.populateProfileUI()

                } catch {
                    self.noActionAlertView(title: appTitle, message: "Parsing error: \(error.localizedDescription)")
                }
            }
        }
    }

    // MARK: - UI Population
    private func populateProfileUI() {
        guard let profile = self.profile else { return }

        nameLabel.text = profile.fullName
        associateIdLabel.text = profile.associateId
        emailLabel.text = profile.emailId
        dobLabel.text = profile.joiningDate?.formattedDate() ?? "N/A"
        maritalStatusLabel.text = profile.maritalStatus ?? "N/A"
        panLabel.text = profile.pan ?? "N/A"
        aadhaarLabel.text = profile.aadhaar?.maskedAadhaar() ?? "N/A"

        departmentLabel.text = profile.department?.name ?? "N/A"
        designationLabel.text = profile.designation?.name ?? "N/A"
        joiningDateLabel.text = profile.joiningDate?.formattedDate() ?? "N/A"
        reportingManagerLabel.text = profile.reportingAssociate?.fullName ?? "N/A"

        employment.text = profile.role?.capitalized ?? "N/A"
        probation.text = "N/A"
        contactNumber.text = profile.contactNumber ?? "N/A"
        bloodGroup.text = profile.bloodGroup ?? "N/A"

        uanNumber.text = profile.uan ?? "N/A"
        esicNumber.text = profile.employeesStateInsurance ?? "N/A"
        bankAccountNumberLabel.text = profile.bankAccountNumber ?? "N/A"
        pfNumberLabel.text = profile.providentFund ?? "N/A"
        insuranceNumberLabel.text = profile.insuranceNumber ?? "N/A"

        let present = profile.address?.first(where: { $0.addressType.uppercased() == "PRESENT" })?.address ?? "N/A"
        let permanent = profile.address?.first(where: { $0.addressType.uppercased() == "PERMANENT" })?.address ?? "N/A"
        presentAddress.text = present
        permanentAddress.text = permanent

        if let latest = profile.qualification?.last {
            qualification.text = latest.qualification ?? "N/A"
            institution.text = latest.institution ?? "N/A"
            board.text = latest.board ?? "N/A"
            yearOfPassing.text = latest.yearOfPassing ?? "N/A"
            specialization.text = latest.specialization ?? "N/A"
            university.text = latest.university ?? "N/A"
            percentage.text = latest.percentage ?? "N/A"
            enrolledYear.text = latest.enrollmentYear ?? "N/A"
        }

        if let lastJob = profile.professional?.last {
            organizationName.text = lastJob.organizationName ?? "N/A"
            workLocation.text = lastJob.workLocation ?? "N/A"
            lastWorkingDate.text = lastJob.lastWorkingDate?.formattedDate() ?? "N/A"
            joiningDate.text = lastJob.joiningDate?.formattedDate() ?? "N/A"
        }

        if let familyList = profile.familyDetails {
            if let father = familyList.first(where: { $0.relation.uppercased() == "FATHER" }) {
                fatherName.text = father.name
                fatherDateOfBirth.text = father.dateOfBirth ?? "N/A"
                fatherAadharNumber.text = father.aadhaar ?? "N/A"
                fatherMobileNumber.text = father.contactNumber ?? "N/A"
            }

            if let mother = familyList.first(where: { $0.relation.uppercased() == "MOTHER" }) {
                motherName.text = mother.name
                motherDateOfBirth.text = mother.dateOfBirth ?? "N/A"
                motherAadharNumber.text = mother.aadhaar ?? "N/A"
                motherMobileNumber.text = mother.contactNumber ?? "N/A"
            }

            if let spouse = familyList.first(where: { $0.relation.uppercased() == "SPOUSE" }) {
                spouseName.text = spouse.name
                spouseDateOfBirth.text = spouse.dateOfBirth ?? "N/A"
                spouseAadharNumber.text = spouse.aadhaar ?? "N/A"
                spouseMobileNumber.text = spouse.contactNumber ?? "N/A"
            }
        }
    }
}

// MARK: - String Extensions
extension String {
    func formattedDate() -> String {
        let formats = [
            "yyyy-MM-dd HH:mm:ss.S",
            "yyyy-MM-dd'T'HH:mm:ss",
            "yyyy-MM-dd"
        ]
        let outputFormatter = DateFormatter()
        outputFormatter.dateStyle = .medium

        for format in formats {
            let inputFormatter = DateFormatter()
            inputFormatter.dateFormat = format
            if let date = inputFormatter.date(from: self) {
                return outputFormatter.string(from: date)
            }
        }
        return self
    }

    func maskedAadhaar() -> String {
        guard self.count == 12 else { return self }
        let prefix = String(self.prefix(4))
        let suffix = String(self.suffix(4))
        return "\(prefix)-XXXX-XXXX-\(suffix)"
    }
}

// MARK: - HUD Handling
extension MyProfileViewController {
    func startProgressHUD() {
        let hud = MBProgressHUD.showAdded(to: self.view, animated: true)
        hud.bezelView.style = .solidColor
        hud.bezelView.color = UIColor.systemGray5
        hud.contentColor = UIColor.label
        hud.label.text = "Loading..."
    }

    func stopProgressHUD() {
        MBProgressHUD.hide(for: self.view, animated: true)
    }
}
