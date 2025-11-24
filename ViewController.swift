//  ViewController.swift
//  LMS_iOS
//  Created by SPSOFT on 19/09/25.
 
import UIKit
import JWTDecode
import MBProgressHUD

class ViewController: UIViewController, UITextFieldDelegate {

    // MARK: - Outlets
    @IBOutlet weak var emailTextField: UITextField! {
        didSet {
                  emailTextField.setLeftView()
                  emailTextField.delegate = self
                  emailTextField.keyboardType = .emailAddress
                  emailTextField.autocapitalizationType = .none
                  emailTextField.autocorrectionType = .no
                  emailTextField.textContentType = .username // Enables iCloud Keychain autofill for email
                  emailTextField.smartInsertDeleteType = .no
              }
    }
 
    @IBOutlet weak var passwordTextField: UITextField! {
        didSet {
                   passwordTextField.setLeftView()
                   passwordTextField.delegate = self
                   passwordTextField.isSecureTextEntry = true
                   passwordTextField.autocapitalizationType = .none
                   passwordTextField.autocorrectionType = .no
                   passwordTextField.textContentType = .password // Enables iCloud Keychain autofill for password
                   passwordTextField.smartInsertDeleteType = .no

                   // Optional: define password rules (helps iCloud suggest strong passwords)
                   passwordTextField.passwordRules = UITextInputPasswordRules(descriptor: "required: upper, lower, digit; minlength: 6;")
               }
    }

    // MARK: - Properties
    private var isPasswordHidden = true

    // MARK: - Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.setNavigationBarHidden(true, animated: false)

        // Autofill previously used email & password (if stored manually)
              if let savedEmail = UserDefaults.standard.string(forKey: "lastUsedEmail") {
                  emailTextField.text = savedEmail
              }
              if let savedPassword = UserDefaults.standard.string(forKey: "lastUsedPassword") {
                  passwordTextField.text = savedPassword
              }
    }

    // MARK: - Actions
    @IBAction func forgotPasswordButton(_ sender: Any) {
        // Uncomment when Forgot Password screen is ready
        /*
        let forgotVC = UIStoryboard(name: "Main", bundle: nil)
            .instantiateViewController(withIdentifier: "cantLoginViewController")
        navigationController?.pushViewController(forgotVC, animated: true)
        */
    }

    @IBAction func passwordHideButton(_ sender: Any) {
        isPasswordHidden.toggle()
        passwordTextField.isSecureTextEntry = isPasswordHidden
    }

    @IBAction func loginButton(_ sender: Any) {
        guard let email = emailTextField.text, !email.isEmpty else {
                   noActionAlertView(title: appTitle, message: "Please enter email.")
                   return
               }

               guard email.isValidEmail else {
                   noActionAlertView(title: appTitle, message: "Please enter a valid email address.")
                   return
               }

               guard let password = passwordTextField.text, !password.isEmpty else {
                   noActionAlertView(title: appTitle, message: "Please enter password.")
                   return
               }

               // Save last used credentials locally (fallback when iCloud Keychain not used)
               UserDefaults.standard.set(email, forKey: "lastUsedEmail")
               UserDefaults.standard.set(password, forKey: "lastUsedPassword")

               serviceForLogin(email: email, password: password)
    }

    // MARK: - UITextFieldDelegate
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == emailTextField {
                passwordTextField.becomeFirstResponder()
            } else {
                textField.resignFirstResponder()
            }
            return true
        }
    }


// MARK: - Networking
extension ViewController {

    func serviceForLogin(email: String, password: String) {
        self.view.endEditing(true)
        startProgressHUD()

        let parameters = [
            "userName": email,
            "password": password
        ]

        NetworkManager.shared.load(path: "auth/login", method: .post, params: parameters) { [weak self] (data, error, success) in
            guard let self = self else { return }

            DispatchQueue.main.async {
                self.stopProgressHUD()

                guard success == true else {
                    self.noActionAlertView(title: appTitle, message: "Network request failed.")
                    return
                }

                guard let responseData = data else {
                    self.noActionAlertView(title: appTitle, message: "No response data received.")
                    return
                }

                do {
                    let apiResponse = try JSONDecoder().decode(LoginModel.self, from: responseData)

                    guard apiResponse.statusCode == 200,
                          let result = apiResponse.result,
                          let token = result.token else {
                        self.noActionAlertView(title: appTitle, message: "Invalid login credentials.")
                        return
                    }

                    // Save JWT Token safely
                    Appstorage.token = token
                    print("🪪 Current Token: \(Appstorage.token ?? "")")

                    // Decode JWT safely
                    let jwt = try decode(jwt: token)
                    Appstorage.name        = jwt.claim(name: "name").string ?? ""
                    Appstorage.userID      = "\(jwt.claim(name: "userId").integer ?? 0)"
                    Appstorage.phoneNumber = jwt.claim(name: "phoneNumber").string ?? ""
                    Appstorage.emailId     = jwt.claim(name: "emailId").string ?? ""
                    Appstorage.empId       = jwt.claim(name: "empId").string ?? ""
                    print(Appstorage.empId ?? "")

                    // Navigate to LMS screen
                    if let lmsVC = UIStoryboard(name: "Main", bundle: .main)
                        .instantiateViewController(withIdentifier: "LeaveManagementSystemViewController") as? LeaveManagementSystemViewController {
                        self.navigationController?.pushViewController(lmsVC, animated: true)
                    }

                } catch {
                    self.noActionAlertView(title: appTitle, message: "Login failed: \(error.localizedDescription)")
                }
            }
        }
    }
}

// MARK: - Progress HUD
extension ViewController {
    func startProgressHUD() {
        let hud = MBProgressHUD.showAdded(to: self.view, animated: true)
        hud.bezelView.style = .solidColor
        hud.bezelView.color = UIColor(named: "ButtonBackgroundColor") ?? UIColor.systemGray5
        hud.contentColor = UIColor(named: "ButtonTitleColor") ?? UIColor.label
        hud.label.text = "Loading..."
    }

    func stopProgressHUD() {
        MBProgressHUD.hide(for: self.view, animated: true)
    }
}

// MARK: - UITextField Padding
extension UITextField {
    func setLeftView() {
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: 15))
        leftView = paddingView
        leftViewMode = .always
    }
}

// MARK: - Email Validation
extension String {
    var isValidEmail: Bool {
        NSPredicate(format: "SELF MATCHES %@", "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}")
            .evaluate(with: self)
    }
}

 
 
//
//import UIKit
//import JWTDecode
//import MBProgressHUD
//
//class ViewController: UIViewController, UITextFieldDelegate {
//
//    // MARK: - Outlets
//    @IBOutlet weak var emailTextField: UITextField! {
//        didSet {
//            emailTextField.setLeftView()
//            emailTextField.delegate = self
//        }
//    }
//
//    @IBOutlet weak var passwordTextField: UITextField! {
//        didSet {
//            passwordTextField.setLeftView()
//            passwordTextField.delegate = self
//            passwordTextField.isSecureTextEntry = true
//        }
//    }
//
//    // MARK: - Properties
//    private var isPasswordHidden = true
//
//    // MARK: - Life Cycle
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        navigationController?.setNavigationBarHidden(true, animated: false)
//    }
//
//    // MARK: - Actions
//    @IBAction func forgotPasswordButton(_ sender: Any) {
//        // Uncomment and configure when Forgot Password screen is ready
//        /*
//        let forgotVC = UIStoryboard(name: "Main", bundle: nil)
//            .instantiateViewController(withIdentifier: "cantLoginViewController")
//        navigationController?.pushViewController(forgotVC, animated: true)
//        */
//    }
//
//    @IBAction func passwordHideButton(_ sender: Any) {
//        isPasswordHidden.toggle()
//        passwordTextField.isSecureTextEntry = isPasswordHidden
//    }
//
//    @IBAction func loginButton(_ sender: Any) {
//        guard let email = emailTextField.text, !email.isEmpty else {
//            noActionAlertView(title: appTitle, message: "Please enter email.")
//            return
//        }
//
//        guard email.isValidEmail else {
//            noActionAlertView(title: appTitle, message: "Please enter a valid email address.")
//            return
//        }
//
//        guard let password = passwordTextField.text, !password.isEmpty else {
//            noActionAlertView(title: appTitle, message: "Please enter password.")
//            return
//        }
//
//        serviceForLogin(email: email, password: password)
//    }
//
//    // MARK: - UITextFieldDelegate
//    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
//        textField.resignFirstResponder()
//        return true
//    }
//}
//
//// MARK: - Networking
//extension ViewController {
//
//    func serviceForLogin(email: String, password: String) {
//        self.view.endEditing(true)
//        startProgressHUD()
//
//        let parameters = [
//            "userName": email,
//            "password": password
//        ]
//
//        NetworkManager.shared.load(path: "auth/login", method: .post, params: parameters) { [weak self] (data, error, success) in
//            guard let self = self else { return }
//
//            DispatchQueue.main.async {
//                self.stopProgressHUD()
//
//                guard success == true else {
//                    self.noActionAlertView(title: appTitle, message: "Network request failed.")
//                    return
//                }
//
//                guard let responseData = data else {
//                    self.noActionAlertView(title: appTitle, message: "No response data received.")
//                    return
//                }
//
//                do {
//                    let apiResponse = try JSONDecoder().decode(LoginModel.self, from: responseData)
//
//                    guard apiResponse.statusCode == 200, let result = apiResponse.result else {
//                        self.noActionAlertView(title: appTitle, message: "Invalid login response.")
//                        return
//                    }
//
//                    // Save JWT Token
//                    Appstorage.token = result.token ?? ""
//
//                    // Decode JWT Claims
//                    let jwt = try decode(jwt: result.token ?? "")
//
//                    Appstorage.name        = jwt.claim(name: "userName").string ?? ""
//                    Appstorage.userID      = jwt.claim(name: "userID").string ?? ""
//                    Appstorage.phoneNumber = jwt.claim(name: "phoneNumber").string ?? ""
//                    Appstorage.emailId     = jwt.claim(name: "emailId").string ?? ""
//                    Appstorage.status      = jwt.claim(name: "status").integer ?? 0
//                    Appstorage.empId       = jwt.claim(name: "empId").string ?? ""
//
//                    // Navigate to next screen
//                    if let lmsVC = UIStoryboard(name: "Main", bundle: .main)
//                        .instantiateViewController(withIdentifier: "LeaveManagementSystemViewController") as? LeaveManagementSystemViewController {
//                        self.navigationController?.pushViewController(lmsVC, animated: true)
//                    }
//
//                } catch {
//                    self.noActionAlertView(title: appTitle, message: error.localizedDescription)
//                }
//            }
//        }
//    }
//}
//
//// MARK: - Progress HUD
//extension ViewController {
//    func startProgressHUD() {
//        let hud = MBProgressHUD.showAdded(to: self.view, animated: true)
//        hud.bezelView.style = .solidColor
//
//        // ✅ Safe fallback colors (no crash if asset missing)
//        hud.bezelView.color = UIColor(named: "ButtonBackgroundColor") ?? UIColor.systemGray5
//        hud.contentColor = UIColor(named: "ButtonTitleColor") ?? UIColor.label
//
//        hud.label.text = "Loading..."
//    }
//
//    func stopProgressHUD() {
//        MBProgressHUD.hide(for: self.view, animated: true)
//    }
//}
//
//// MARK: - UITextField Padding
//extension UITextField {
//    func setLeftView() {
//        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: 15))
//        leftView = paddingView
//        leftViewMode = .always
//    }
//}
//
//// MARK: - Email Validation
//extension String {
//    var isValidEmail: Bool {
//        NSPredicate(format: "SELF MATCHES %@", "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}")
//            .evaluate(with: self)
//    }
//}
//
//  ViewController.swift
//  LMS_iOS
//
