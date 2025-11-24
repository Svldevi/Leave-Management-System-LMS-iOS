//
//  EducationTableViewCell.swift
//  LMS_iOS
//
//  Created by SPSOFT on 28/10/25.


import UIKit

class EducationTableViewCell: UITableViewCell {
    @IBOutlet weak var universityLabel: UILabel!
    @IBOutlet weak var institutionLabel: UILabel!
    @IBOutlet weak var specializationLabel: UILabel!
    @IBOutlet weak var qualificationLabel: UILabel!
    @IBOutlet weak var boardLabel: UILabel!
    @IBOutlet weak var enrolledYearLabel: UILabel!
    @IBOutlet weak var yearOfPassingLabel: UILabel!
    @IBOutlet weak var percentageLabel: UILabel!
    
    func configure(with item: EducationDetailsModel.EducationDetails) {
        universityLabel.text = item.university
        institutionLabel.text = item.institution
        specializationLabel.text = item.specialization
        qualificationLabel.text = item.qualification
        boardLabel.text = item.board
        enrolledYearLabel.text = item.enrollmentYear
        yearOfPassingLabel.text = item.yearOfPassing
        percentageLabel.text = item.percentage
    }
}
