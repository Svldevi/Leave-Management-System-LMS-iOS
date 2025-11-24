//
//  DownloadViewController.swift
//  LMS_iOS
//
//  Created by SPSOFT on 23/09/25.
//

import UIKit

class DownloadViewController: UIViewController {
    @IBOutlet weak var financialYearTableview: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func form16Button(_ sender: Any) {
    }
    
    @IBAction func payslipButton(_ sender: Any) {
    }
    
    @IBAction func downloadButton(_ sender: Any) {
    }
    @IBAction func dropDown(_ sender: Any) {
    }
    
    
    @IBAction func leavesButton(_ sender: Any) {
        let leavesVC = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "LeaveManagementSystemViewController") as? LeaveManagementSystemViewController
        self.navigationController?.pushViewController(leavesVC!, animated: false)
    }
    
    @IBAction func profileButton(_ sender: Any) {
        let profileVC = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "ProfileViewController") as? ProfileViewController
        self.navigationController?.pushViewController(profileVC!, animated: false)
    }
}
