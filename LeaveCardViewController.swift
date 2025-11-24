import UIKit

class LeaveCardViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    // UI Elements
    @IBOutlet weak var leaveCardTableView: UITableView!
    
    // Data Model
    var leaveCardData: LeaveCardResult?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set up the table view
        leaveCardTableView.delegate = self
        leaveCardTableView.dataSource = self
        
        // Call the API to fetch data
        fetchLeaveCardData()
    }
    
    // MARK: - Card Back Button Action
    @IBAction func cardBackButtonTapped(_ sender: Any) {
        // Ensure the view controller is inside a navigation controller
        if let navigationController = self.navigationController {
            navigationController.popViewController(animated: true)
        } else {
            // Handle the case where the navigation controller is not available
            print("No navigation controller available")
        }
    }
    
    // MARK: - API Call to Fetch Data
    func fetchLeaveCardData() {
        let parameters: [String: Any] = [:]  // Add any parameters if needed
        
        NetworkManager.shared.load(path: "leaves/leavesSummary/1149", method: .get, params: parameters) { data, error, success in
            DispatchQueue.main.async {
                if success == true, let responseData = data {
                    do {
                        let decoded = try JSONDecoder().decode(LeaveCardModel.self, from: responseData)
                        self.leaveCardData = decoded.result
                        self.leaveCardTableView.reloadData()
                    } catch {
                        print("Error parsing data: \(error.localizedDescription)")
                    }
                } else {
                    print("Error: \(error?.localizedDescription ?? "Unknown error")")
                }
            }
        }
    }

    // MARK: - UITableView DataSource Methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return leaveCardData?.leavesSummaryMonthlies.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeaveCardCell", for: indexPath) as! LeaveCardTableViewCell
        
        // Get the leave summary for this month
        if let leaveSummary = leaveCardData?.leavesSummaryMonthlies[indexPath.row] {
            cell.monthLabel.text = leaveSummary.month
            cell.cslLabel.text = "\(leaveSummary.csl ?? 0)"
            cell.cclLabel.text = "\(leaveSummary.ccl ?? 0)"
            cell.cplLabel.text = "\(leaveSummary.cpl ?? 0)"
        }
        
        return cell
    }

    // MARK: - UITableView Delegate Methods (Optional)
    // Handle row selection if needed
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // Handle row selection
    }
}
