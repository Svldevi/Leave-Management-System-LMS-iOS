//
//  LeavesViewController.swift
//  LMS_iOS
//
//  Created by SPSOFT on 23/09/25.
//

import UIKit
import MBProgressHUD

class LeavesViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UITextFieldDelegate {
    
    
    @IBOutlet weak var leavesTableView: UITableView!
    
    
    
    private var leavesList: [LeaveResult] = []
    var leaves: [LeaveResult] = []
    var filteredUsers: [LeaveResult] = []
    
    @IBOutlet weak var searchTextField: UITextField! {
        didSet {
            // Add magnifying glass icon to search bar
            let searchIcon = UIImageView(image: UIImage(systemName: "magnifyingglass"))
            searchIcon.tintColor = .gray
            searchTextField.leftView = searchIcon
            searchTextField.leftViewMode = .always
        }
    }
    
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        leavesTableView.delegate = self
        leavesTableView.dataSource = self
        leavesTableView.tableFooterView = UIView()
        searchTextField.delegate = self
        
        
        
        searchTextField.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        fetchLeaves()
        
        // Border for the table view
           leavesTableView.layer.borderWidth = 1.5
           leavesTableView.layer.borderColor = UIColor.lightGray.cgColor
           leavesTableView.layer.cornerRadius = 10.0
           leavesTableView.clipsToBounds = true
        
    }
    
    
    @IBAction func backButton(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func leaveCardButton(_ sender: Any) {
        if let cardVC = storyboard?.instantiateViewController(withIdentifier: "LeaveCardViewController") {
            navigationController?.pushViewController(cardVC, animated: true)
        }
        // Navigate or present leave card
    }
    
    @IBAction func applyLeavesButton(_ sender: Any) {
        if let applyVC = storyboard?.instantiateViewController(withIdentifier: "ApplyLeaveViewController") {
            navigationController?.pushViewController(applyVC, animated: true)
        }
        // Navigate or present leave apply screen
    }
    
    private func fetchLeaves() {
        view.endEditing(true)
        startProgressHUD()
        
        let parameters: [String: Any] = [
            "calendarYear": 2025,
            "client": "",
            "headoffice": "463"
        ]
        
        guard let token = Appstorage.token, !token.isEmpty else {
            self.stopProgressHUD()
            self.noActionAlertView(title: appTitle, message: "Session expired. Please log in again.")
            return
        }
        
        print("🛡️ Using Token: \(token)")
        
        NetworkManager.shared.load(path: "leaves/leavesView/2025", method: .get, params: parameters) { data, error, success in
            DispatchQueue.main.async {  // <-- Correct trailing closure usage
                self.stopProgressHUD()
                
                if success != true {
                    self.noActionAlertView(title: appTitle, message: "Request failed or unauthorized.")
                    return
                }
                
                guard let responseData = data else {
                    self.noActionAlertView(title: appTitle, message: "No data received from server.")
                    return
                }
                
                do {
                    let apiResponse = try JSONDecoder().decode(LeaveResponse.self, from: responseData) // fixed model name
                    print("📦 Leaves JSON: \(apiResponse)")
                    
                    guard apiResponse.statusCode == 200 else {
                        self.noActionAlertView(title: appTitle, message: "Server Error.")
                        return
                    }
                    
                    self.leavesList = apiResponse.result
                    if self.leavesList.isEmpty {
                        self.noActionAlertView(title: appTitle, message: "No leaves found.")
                    }
                    self.leavesTableView.reloadData()
                    
                } catch {
                    self.noActionAlertView(title: appTitle, message: "Parsing error: \(error.localizedDescription)")
                }
            }
        }
    }
    
    // MARK: - UITableViewDataSource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return leavesList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as? LeavesTableViewCell else {
            return UITableViewCell()
        }
        
        let leave = leavesList[indexPath.row]
        cell.configure(with: leave)
        return cell
    }
    
    // MARK: - UITableViewDelegate
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        // Handle selection if needed
    }
    @objc func textFieldDidChange(_ sender: UITextField) {
        let searchText = sender.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        filterLeaves(searchText: searchText)
    }
    
    func filterLeaves(searchText: String) {
        if searchText.isEmpty {
            // Show all leaves
            filteredUsers = leavesList
        } else {
            filteredUsers = leavesList.filter { leave in
                // Check if leavesId contains the search text or any other property
                let leaveIDString = "\(leave.leavesId)"
                return leaveIDString.contains(searchText) ||
                (leave.leaveStatus?.localizedCaseInsensitiveContains(searchText) ?? false) ||
                (leave.leavePolicy?.leavesCode?.localizedCaseInsensitiveContains(searchText) ?? false)
            }
        }
        leavesTableView.reloadData()
    }
}
// MARK: - Progress HUD
extension LeavesViewController {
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
}
