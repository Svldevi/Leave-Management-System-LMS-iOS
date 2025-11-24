//
//  leavePolicyViewController.swift
//  LMS_iOS
//
//  Created by SPSOFT on 11/10/25.
//

import UIKit
import WebKit

class leavePolicyViewController: UIViewController {

    @IBOutlet weak var webView: WKWebView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let path = Bundle.main.path(forResource: "SPSoftLeavePolicy", ofType: "pdf")
        let url = URL(fileURLWithPath: path!)
        let request = URLRequest(url:url)
        webView.load(request)

        // Do any additional setup after loading the view.
    }
    

    @IBAction func backButton(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    

}
