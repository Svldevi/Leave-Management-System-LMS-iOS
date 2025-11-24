import UIKit
import MBProgressHUD
import JWTDecode

class HolidayMandatoryWorkingDayViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    // MARK: - Outlets
    @IBOutlet weak var holidaysTableView: UITableView! {
        didSet {
            holidaysTableView.delegate = self
            holidaysTableView.dataSource = self
            holidaysTableView.tableFooterView = UIView()
          
        }
    }

    // MARK: - Properties
    private var holidaysList: [HolidayItem] = []

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Holidays"
        fetchHolidays()
        
        holidaysTableView.layer.borderWidth = 1.0
        holidaysTableView.layer.borderColor = UIColor.lightGray.cgColor
        holidaysTableView.layer.cornerRadius = 10.0
        holidaysTableView.clipsToBounds = true
    }

    // MARK: - Actions
    @IBAction func backButtonTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }

    private func fetchHolidays() {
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

        NetworkManager.shared.load(path: "holidays", method: .post, params: parameters) { data, error, success in
            DispatchQueue.main.async {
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
                    let jsonData = try JSONSerialization.jsonObject(with: responseData, options: .mutableContainers)
                    print("📦 JSON Response: \(jsonData)")

                    let apiResponse = try JSONDecoder().decode(HolidaysModel.self, from: responseData)

                    guard apiResponse.statusCode == 200 else {
                        self.noActionAlertView(title: appTitle, message: apiResponse.message ?? "Unknown error.")
                        return
                    }

                    if let newToken = apiResponse.token,
                       !newToken.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        Appstorage.token = newToken
                        self.decodeJWT(newToken)
                    }

                    if let result = apiResponse.result {
                        self.holidaysList = result
                        self.holidaysTableView.reloadData()
                    } else {
                        self.noActionAlertView(title: appTitle, message: "No holidays found.")
                    }

                } catch {
                    self.noActionAlertView(title: appTitle, message: "Parsing error: \(error.localizedDescription)")
                }
            }
        }
    }

    // MARK: - JWT Decode
    private func decodeJWT(_ token: String) {
        do {
            let jwt = try decode(jwt: token)
            print("🔍 Decoded JWT Claims: \(jwt.body)")

            Appstorage.holidayID = jwt.claim(name: "holidayID").integer ?? 0
            Appstorage.month = jwt.claim(name: "month").string ?? ""
            Appstorage.day = jwt.claim(name: "day").integer ?? 0
            Appstorage.weekDay = jwt.claim(name: "weekDay").string ?? ""
            Appstorage.occasion = jwt.claim(name: "occasion").string ?? ""

        } catch {
            print("❌ JWT Decode Error: \(error)")
        }
    }

    // MARK: - TableView Data Source
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return holidaysList.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as? HolidayTableViewCell else {
            return UITableViewCell()
        }

        let holiday = holidaysList[indexPath.row]
        cell.configure(with: holiday)
        return cell
    }

    // MARK: - TableView Delegate
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

// MARK: - Progress HUD
extension HolidayMandatoryWorkingDayViewController {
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
