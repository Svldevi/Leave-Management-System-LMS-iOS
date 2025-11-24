//
//  LeaveManagementSystemViewController.swift
//  LMS_iOS
//
//  Created by SPSOFT on 23/09/25.
//

import UIKit

class LeaveManagementSystemViewController: UIViewController {
    
    @IBOutlet weak var leaveController: UIButton!
    
    @IBOutlet weak var holidayController: UIButton!
    
    @IBOutlet weak var leavePolicy: UIButton!
    
    @IBOutlet weak var leaves: UIButton!
    
    @IBOutlet weak var downloads: UIButton!
    
    @IBOutlet weak var profile: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }
    
    @IBAction func leavesControllerButton(_ sender: Any) {
        let leavesViewController = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "LeavesViewController") as? LeavesViewController
        self.navigationController?.pushViewController(leavesViewController!, animated: false)
        
    }
    
    @IBAction func holidayControllerButton(_ sender: Any) {
        let holidayMandatoryWorkingDayViewController = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "HolidayMandatoryWorkingDayViewController") as? HolidayMandatoryWorkingDayViewController
        self.navigationController?.pushViewController(holidayMandatoryWorkingDayViewController!, animated: false)
    }
    
    @IBAction func leavePolicyControllerButton(_ sender: Any) {
        let leavePolicyViewController = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "leavePolicyViewController") as? leavePolicyViewController
        self.navigationController?.pushViewController(leavePolicyViewController!, animated: false)
        
    }
    
    @IBAction func leavesButton(_ sender: Any) {
        let leavesViewController = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "LeavesViewController") as? LeavesViewController
        self.navigationController?.pushViewController(leavesViewController!, animated: false)
    }
    
    @IBAction func downloadsButton(_ sender: Any) {
        let downloadViewController = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "DownloadViewController") as? DownloadViewController
        self.navigationController?.pushViewController(downloadViewController!, animated: false)
    }
    
    @IBAction func profileButton(_ sender: Any) {
        let profileViewController = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "ProfileViewController") as? ProfileViewController
        self.navigationController?.pushViewController(profileViewController!, animated: false)
    }
    
}


