import UIKit

class HolidayTableViewCell: UITableViewCell {

    // MARK: - Outlets
    @IBOutlet weak var holidayIDLabel: UILabel!
    @IBOutlet weak var monthLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var weekDayLabel: UILabel!
    @IBOutlet weak var occasionLabel: UILabel!

    // MARK: - Configuration
    func configure(with holiday: HolidayItem) {
        // Use nil-coalescing to provide defaults if values are nil
        holidayIDLabel.text = holiday.holidayID != nil ? "\(holiday.holidayID!)" : "-"
        monthLabel.text = holiday.month ?? "-"
        dateLabel.text = holiday.day ?? "-"
        weekDayLabel.text = holiday.weekDay ?? "-"
        occasionLabel.text = holiday.occasion ?? "-"
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // Example: right side labels
        monthLabel.layer.cornerRadius = 8
        monthLabel.layer.masksToBounds = true
        monthLabel.layer.borderWidth = 1
        monthLabel.layer.borderColor = UIColor.systemGray3.cgColor

        dateLabel.layer.cornerRadius = 8
        dateLabel.layer.masksToBounds = true
        dateLabel.layer.borderWidth = 1
        dateLabel.layer.borderColor = UIColor.systemGray3.cgColor

        weekDayLabel.layer.cornerRadius = 8
        weekDayLabel.layer.masksToBounds = true
        weekDayLabel.layer.borderWidth = 1
        weekDayLabel.layer.borderColor = UIColor.systemGray3.cgColor
    }

}
