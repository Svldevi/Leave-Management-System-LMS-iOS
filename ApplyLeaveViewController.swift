//
//  ApplyLeaveViewController.swift
//  LMS_iOS
//
//  Created by SPSOFT on 26/09/25.
//

import UIKit

class ApplyLeaveViewController: UIViewController {

    // MARK: - UI Elements
    @IBOutlet weak var leaveApplyTableView: UITableView!
    @IBOutlet weak var fromDateTextField: UITextField!
    @IBOutlet weak var toDateTextField: UITextField!
    @IBOutlet weak var numberOfDaysTextField: UITextField!
    @IBOutlet weak var reasonForLeave: UITextField!
    @IBOutlet weak var halfDaysTextField: UITextField!

    // MARK: - Data Models
    var currentLeaveBalance: CurrentResult?
    var applicableLeaveTypes: [ApplicableResult] = []

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        leaveApplyTableView.delegate = self
        leaveApplyTableView.dataSource = self
        
        fetchCurrentLeaves()
        fetchApplicableLeaveTypes()
    }

    // MARK: - API Call: Current Leaves
    func fetchCurrentLeaves() {
        NetworkManager.shared.load(path: "leaves/currentLeaves", method: .get, params: [:]) { data, error, success in
            DispatchQueue.main.async {
                if success == true, let responseData = data {
                    do {
                        let decoded = try JSONDecoder().decode(CurrentResult.self, from: responseData)
                        self.currentLeaveBalance = decoded
                        self.updateLeaveBalanceUI()
                    } catch {
                        print("Error decoding current leaves: \(error)")
                    }
                } else {
                    print("Current leaves API error: \(error?.localizedDescription ?? "Unknown error")")
                }
            }
        }
    }

    // MARK: - API Call: Applicable Leave Types
    func fetchApplicableLeaveTypes() {
        NetworkManager.shared.load(path: "leavePolicies/applicableLeaveType", method: .get, params: [:]) { data, error, success in
            DispatchQueue.main.async {
                if success == true, let responseData = data {
                    do {
                        let decoded = try JSONDecoder().decode([ApplicableResult].self, from: responseData)
                        self.applicableLeaveTypes = decoded
                        self.leaveApplyTableView.reloadData()
                    } catch {
                        print("Error decoding applicable leave types: \(error)")
                    }
                } else {
                    print("Applicable leave types API error: \(error?.localizedDescription ?? "Unknown error")")
                }
            }
        }
    }

    // MARK: - Update UI
    func updateLeaveBalanceUI() {
        if let balance = currentLeaveBalance {
            numberOfDaysTextField.text = "SL: \(balance.sl ?? 0), CL: \(balance.cl ?? 0), PL: \(balance.pl ?? 0)"
        }
    }

    @IBAction func backButton(_ sender: Any) {
        navigationController?.popViewController(animated: true)
        
    }
    
    // MARK: - Button Actions
    @IBAction func fromDateButtonTapped(_ sender: Any) { }
    @IBAction func toDateButtonTapped(_ sender: Any) { }
    @IBAction func halfDayButtonTapped(_ sender: Any) { }
    @IBAction func cancelButtonTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    @IBAction func applyButtonTapped(_ sender: Any) { }
}
extension ApplyLeaveViewController: UITableViewDelegate, UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return applicableLeaveTypes.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeaveTypeCell", for: indexPath)
        let leaveType = applicableLeaveTypes[indexPath.row]
        
        cell.textLabel?.text = leaveType.leavePolicyType
        cell.detailTextLabel?.text = leaveType.leavesCode
        
        return cell
    }
}
