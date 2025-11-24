//import UIKit
//
//class LeaveCardTableViewCell: UITableViewCell {
//    
//    // MARK: - Employee Info Outlets
//    @IBOutlet weak var employee: UILabel!
//    @IBOutlet weak var department: UILabel!
//    @IBOutlet weak var designation: UILabel!
//    @IBOutlet weak var doj: UILabel!
//    @IBOutlet weak var reportingTo: UILabel!
//    
//    @IBOutlet weak var lcf: UILabel!
//    @IBOutlet weak var lop: UILabel!
//    @IBOutlet weak var lpa: UILabel!
//    
//    // MARK: - January
//    @IBOutlet weak var janslC: UILabel!
//    @IBOutlet weak var janclC: UILabel!
//    @IBOutlet weak var janplC: UILabel!
//    
//    // MARK: - February
//    @IBOutlet weak var febslC: UILabel!
//    @IBOutlet weak var febclC: UILabel!
//    @IBOutlet weak var febplC: UILabel!
//    
//    // MARK: - March
//    @IBOutlet weak var marslC: UILabel!
//    @IBOutlet weak var marclC: UILabel!
//    @IBOutlet weak var marplC: UILabel!
//    
//    // MARK: - April
//    @IBOutlet weak var aprslC: UILabel!
//    @IBOutlet weak var aprclC: UILabel!
//    @IBOutlet weak var aprplC: UILabel!
//    
//    // MARK: - May
//    @IBOutlet weak var mayslC: UILabel!
//    @IBOutlet weak var mayclC: UILabel!
//    @IBOutlet weak var mayplC: UILabel!
//    
//    // MARK: - June
//    @IBOutlet weak var junslC: UILabel!
//    @IBOutlet weak var junclC: UILabel!
//    @IBOutlet weak var junplC: UILabel!
//    
//    // MARK: - July
//    @IBOutlet weak var julslC: UILabel!
//    @IBOutlet weak var julclC: UILabel!
//    @IBOutlet weak var julplC: UILabel!
//    
//    // MARK: - August
//    @IBOutlet weak var augslC: UILabel!
//    @IBOutlet weak var augclC: UILabel!
//    @IBOutlet weak var augplC: UILabel!
//    
//    // MARK: - September
//    @IBOutlet weak var sepslC: UILabel!
//    @IBOutlet weak var sepclC: UILabel!
//    @IBOutlet weak var sepplC: UILabel!
//    
//    // MARK: - October
//    @IBOutlet weak var octslC: UILabel!
//    @IBOutlet weak var octclC: UILabel!
//    @IBOutlet weak var octplC: UILabel!
//    
//    // MARK: - November
//    @IBOutlet weak var novslC: UILabel!
//    @IBOutlet weak var novclC: UILabel!
//    @IBOutlet weak var novplC: UILabel!
//    
//    // MARK: - December
//    @IBOutlet weak var decslC: UILabel!
//    @IBOutlet weak var decclC: UILabel!
//    @IBOutlet weak var decplC: UILabel!
//    
//    // MARK: - Totals
//    @IBOutlet weak var totslC: UILabel!
//    @IBOutlet weak var totclC: UILabel!
//    @IBOutlet weak var totplC: UILabel!
//    
//    // MARK: - Unused Totals Placeholders (optional)
//    @IBOutlet weak var totslU: UILabel!
//    @IBOutlet weak var totclU: UILabel!
//    @IBOutlet weak var totplU: UILabel!
//    
//    // MARK: - Balances
//    @IBOutlet weak var balSL: UILabel!
//    @IBOutlet weak var balpCL: UILabel!
//    @IBOutlet weak var balPL: UILabel!
//    
//    // MARK: - Lifecycle
//    override func awakeFromNib() {
//        super.awakeFromNib()
//        // Additional styling if needed
//    }
//    
//    func configure(with data: LeaveCardData) {
//        employee.text = data.employee?.fullName ?? "-"
//        department.text = data.department?.name ?? "-"
//        designation.text = data.designation?.name ?? "-"
//        doj.text = data.employee?.joiningDate ?? "-"
//        reportingTo.text = data.reportingManager?.fullName ?? "-"
//        
//        // If you have those from somewhere, else placeholder
//        lcf.text = "-"
//        lop.text = "-"
//        lpa.text = "-"
//        
//        clearMonthlyLabels()
//        
//        let monthlyData = data.leavesSummary ?? []
//        for monthData in monthlyData {
//            guard let month = monthData.month?.lowercased() else { continue }
//            
//            switch month {
//            case "january":
//                janslC.text = formatInt(monthData.csl)
//                janclC.text = formatInt(monthData.ccl)
//                janplC.text = formatInt(monthData.cpl)
//            case "february":
//                febslC.text = formatInt(monthData.csl)
//                febclC.text = formatInt(monthData.ccl)
//                febplC.text = formatInt(monthData.cpl)
//            case "march":
//                marslC.text = formatInt(monthData.csl)
//                marclC.text = formatInt(monthData.ccl)
//                marplC.text = formatInt(monthData.cpl)
//            case "april":
//                aprslC.text = formatInt(monthData.csl)
//                aprclC.text = formatInt(monthData.ccl)
//                aprplC.text = formatInt(monthData.cpl)
//            case "may":
//                mayslC.text = formatInt(monthData.csl)
//                mayclC.text = formatInt(monthData.ccl)
//                mayplC.text = formatInt(monthData.cpl)
//            case "june":
//                junslC.text = formatInt(monthData.csl)
//                junclC.text = formatInt(monthData.ccl)
//                junplC.text = formatInt(monthData.cpl)
//            case "july":
//                julslC.text = formatInt(monthData.csl)
//                julclC.text = formatInt(monthData.ccl)
//                julplC.text = formatInt(monthData.cpl)
//            case "august":
//                augslC.text = formatInt(monthData.csl)
//                augclC.text = formatInt(monthData.ccl)
//                augplC.text = formatInt(monthData.cpl)
//            case "september":
//                sepslC.text = formatInt(monthData.csl)
//                sepclC.text = formatInt(monthData.ccl)
//                sepplC.text = formatInt(monthData.cpl)
//            case "october":
//                octslC.text = formatInt(monthData.csl)
//                octclC.text = formatInt(monthData.ccl)
//                octplC.text = formatInt(monthData.cpl)
//            case "november":
//                novslC.text = formatInt(monthData.csl)
//                novclC.text = formatInt(monthData.ccl)
//                novplC.text = formatInt(monthData.cpl)
//            case "december":
//                decslC.text = formatInt(monthData.csl)
//                decclC.text = formatInt(monthData.ccl)
//                decplC.text = formatInt(monthData.cpl)
//            default:
//                break
//            }
//        }
//        
//        let totalSL = monthlyData.reduce(0) { $0 + ($1.csl ?? 0) }
//        let totalCL = monthlyData.reduce(0) { $0 + ($1.ccl ?? 0) }
//        let totalPL = monthlyData.reduce(0) { $0 + $1.cpl }
//        
//        totslC.text = "\(totalSL)"
//        totclC.text = "\(totalCL)"
//        totplC.text = "\(totalPL)"
//        
//        totslU.text = "-"
//        totclU.text = "-"
//        totplU.text = "-"
//        
//        balSL.text = "-"
//        balpCL.text = "-"
//        balPL.text = "-"
//    }
//    
//    private func formatInt(_ value: Int?) -> String {
//        guard let v = value else { return "-" }
//        return "\(v)"
//    }
//    
//    private func clearMonthlyLabels() {
//        let monthLabels = [
//            janslC, janclC, janplC,
//            febslC, febclC, febplC,
//            marslC, marclC, marplC,
//            aprslC, aprclC, aprplC,
//            mayslC, mayclC, mayplC,
//            junslC, junclC, junplC,
//            julslC, julclC, julplC,
//            augslC, augclC, augplC,
//            sepslC, sepclC, sepplC,
//            octslC, octclC, octplC,
//            novslC, novclC, novplC,
//            decslC, decclC, decplC
//        ]
//        monthLabels.forEach { $0?.text = "-" }
//    }
//}
import UIKit

class LeaveCardTableViewCell: UITableViewCell {

    // Define outlets for your UI elements
    @IBOutlet weak var monthLabel: UILabel!
    @IBOutlet weak var cslLabel: UILabel!
    @IBOutlet weak var cclLabel: UILabel!
    @IBOutlet weak var cplLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
}
