//
//  TableCell.swift
//  Student_Record
//
//  Created by Chaitanya on 16/02/26.
//

import UIKit

class TableCell: UITableViewCell {

    
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblEnr: UILabel!
    @IBOutlet weak var lblCGPA: UILabel!
    @IBOutlet weak var lblyear: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }

}
