//
//  ProfileViewController.swift
//  LMS_iOS
//
//  Created by SPSOFT on 23/09/25.
//

import UIKit

class ProfileViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func myProfileButton(_ sender: Any) {
        let myProfileVC = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "MyProfileViewController") as? MyProfileViewController
        self.navigationController?.pushViewController(myProfileVC!, animated: false)
    }
    
    @IBAction func registrationButton(_ sender: Any) {
        
        let myRegVC = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "RegistrationViewController") as? RegistrationViewController
        self.navigationController?.pushViewController(myRegVC!, animated: false)
    
    }
    
    @IBAction func employmentButton(_ sender: Any) {
        let employmentVC = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "EmploymentViewController") as? EmploymentViewController
        self.navigationController?.pushViewController(employmentVC!, animated: false)
    }
    
    @IBAction func educationButton(_ sender: Any) {
        let educationtVC = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "EducationViewController") as? EducationViewController
        self.navigationController?.pushViewController(educationtVC!, animated: false)
        
    }
    
    @IBAction func familyButton(_ sender: Any) {
        let familyVC = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "FamilyViewController") as? FamilyViewController
        self.navigationController?.pushViewController(familyVC!, animated: false)
    }
    
    @IBAction func leavesButton(_ sender: Any) {
        let leavesVC = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "LeaveManagementSystemViewController") as? LeaveManagementSystemViewController
        self.navigationController?.pushViewController(leavesVC!, animated: false)
        
        
    }
    
    @IBAction func downloadButton(_ sender: Any) {
        let downloadVC = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "DownloadViewController") as? DownloadViewController
        self.navigationController?.pushViewController(downloadVC!, animated: false)
        
    }
    
    @IBAction func profileButton(_ sender: Any) {
        let profileVC = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "ProfileViewController") as? ProfileViewController
        self.navigationController?.pushViewController(profileVC!, animated: false)
        
    }
    
}
