//
//  leavesTableViewCell.swift
//  LMS_iOS
//
//  Created by SPSOFT on 10/10/25.
//
//import UIKit
// 
//class LeavesTableViewCell: UITableViewCell {
//    
//    @IBOutlet weak var leaveID: UILabel!
//    
//    @IBOutlet weak var appliedOn: UILabel!
//    
//    @IBOutlet weak var fromDate: UILabel!
//    
//    @IBOutlet weak var toDate: UILabel!
//    
//    
//    @IBOutlet weak var leaveType: UILabel!
//    
//    @IBOutlet weak var numberOfDays: UILabel!
//    
//    @IBOutlet weak var status: UILabel!
//    
//    @IBOutlet weak var action: UIButton!
//     
//    // MARK: - Lifecycle
//    override func awakeFromNib() {
//        super.awakeFromNib()
//        disableEditing()
//    }
//    // MARK: - Configuration
//    func configure(with leave: LeaveResult) {
//        leaveID.text = "\(leave.leavesId)"
//        appliedOn.text = formatDate(leave.appliedOn)
//        fromDate.text = formatDate(leave.fromDate)
//        toDate.text = formatDate(leave.toDate)
//        leaveType.text = leave.leavePolicy?.leavePolicyType ?? "-"
//        numberOfDays.text = leave.noOfDays != nil ? "\(leave.noOfDays!)" : "-"
//        status.text = leave.leaveStatus ?? "-"
//        
//        // Optional: Color status field based on status
//        if let leaveStatus = leave.leaveStatus?.uppercased() {
//            switch leaveStatus {
//            case "APPROVED":
//                status.textColor = .systemGreen
//            case "DECLINED":
//                status.textColor = .systemRed
//            case "PENDING":
//                status.textColor = .systemOrange
//            default:
//                status.textColor = .label
//            }
//        }
//    }
//    
//    // MARK: - Helpers
//    private func disableEditing() {
//        [leaveID, appliedOn, fromDate, toDate, leaveType, numberOfDays, status].forEach {
//            $0?.isUserInteractionEnabled = false
//        }
//    }
//    
//    private func formatDate(_ dateString: String?) -> String {
//        guard let dateString = dateString else { return "-" }
//        // Example input: "2025-08-26 11:27:01.0"
//        let formatter = DateFormatter()
//        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss.S"
//        if let date = formatter.date(from: dateString) {
//            formatter.dateFormat = "dd MMM yyyy"
//            return formatter.string(from: date)
//        }
//        return dateString
//    }
//}
// 
// 
import UIKit
 
class LeavesTableViewCell: UITableViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var leaveID: UITextField!
    @IBOutlet weak var appliedOn: UITextField!
    @IBOutlet weak var fromDate: UITextField!
    @IBOutlet weak var toDate: UITextField!
    @IBOutlet weak var leaveType: UITextField!
    @IBOutlet weak var numberOfDays: UITextField!
    @IBOutlet weak var status: UITextField!
    @IBOutlet weak var action: UIButton!
    
    // MARK: - Lifecycle
    override func awakeFromNib() {
        super.awakeFromNib()
        disableEditing()
        setupBorders()
        setupCellBorder()
        
    }
    
    // MARK: - Configuration
    func configure(with leave: LeaveResult) {
        leaveID.text = "\(leave.leavesId)"
        appliedOn.text = formatDate(leave.appliedOn)
        fromDate.text = formatDate(leave.fromDate)
        toDate.text = formatDate(leave.toDate)
        leaveType.text = leave.leavePolicy?.leavePolicyType ?? "-"
        numberOfDays.text = leave.noOfDays != nil ? "\(leave.noOfDays!)" : "-"
        status.text = leave.leaveStatus ?? "-"
        
        // MARK: - Status Color Logic
        if let leaveStatus = leave.leaveStatus?.uppercased() {
            switch leaveStatus {
            case "APPROVED":
                status.backgroundColor = .systemGreen
                status.textColor = .white
            case "DECLINED":
                status.backgroundColor = .systemRed
                status.textColor = .white
            case "PENDING":
                status.backgroundColor = .systemOrange
                status.textColor = .white
            default:
                status.backgroundColor = .clear
                status.textColor = .label
            }
            
            // Rounded badge-style look
            status.layer.cornerRadius = 8
            status.clipsToBounds = true
        }
    }
    
    
    // MARK: - Helpers
    private func disableEditing() {
        [leaveID, appliedOn, fromDate, toDate, leaveType, numberOfDays, status].forEach {
            $0?.isUserInteractionEnabled = false
        }
    }
    
    private func formatDate(_ dateString: String?) -> String {
        guard let dateString = dateString else { return "-" }
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss.S"
        if let date = formatter.date(from: dateString) {
            formatter.dateFormat = "dd MMM yyyy"
            return formatter.string(from: date)
        }
        return dateString
    }
    
    // MARK: - Border Styling
    private func setupBorders() {
        // Add borders to all text fields
        let allTextFields = [leaveID, appliedOn, fromDate, toDate, leaveType, numberOfDays, status]
        allTextFields.forEach {
            $0?.layer.borderWidth = 1.5
            $0?.layer.borderColor = UIColor.lightGray.cgColor
//            $0?.layer.cornerRadius = 6.0
            $0?.clipsToBounds = true
        }
    }
    
    private func setupCellBorder() {
        // Add border around the entire cell
        self.contentView.layer.borderWidth = 1.5
        self.contentView.layer.borderColor = UIColor.systemGray4.cgColor
//        self.contentView.layer.cornerRadius = 10.0
        self.contentView.clipsToBounds = true
    }
}
 
 
