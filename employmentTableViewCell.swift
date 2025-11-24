//
//  employmentTableViewCell.swift
//  LMS_iOS
//
//  Created by SPSOFT on 15/10/25.
//

import UIKit

class EmploymentTableViewCell: UITableViewCell {

    @IBOutlet weak var associateID: UILabel!
    @IBOutlet weak var joiningDate: UILabel!
    @IBOutlet weak var lastWorkingDate: UILabel!
    @IBOutlet weak var organizationName: UILabel!
    @IBOutlet weak var workLocation: UILabel!

    func configure(with item: EmploymentItem) {
        associateID.text = "\(item.associate)"
        joiningDate.text = item.joiningDate
        lastWorkingDate.text = item.lastWorkingDate
        organizationName.text = item.organizationName
        workLocation.text = item.workLocation
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        // Optional: styling
    }
}
