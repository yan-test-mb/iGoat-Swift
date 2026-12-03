// Copyright (c) 2026 Cass
import UIKit

class MemoryManagementVC: UIViewController {
    @IBOutlet weak var cardNoTextField: UITextField!
    @IBOutlet weak var cardCCVTextField: UITextField!
    
    var cardNumberString: String = ""
    
    /// Takes the entered card details and shows a payment confirmation.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func payItemPressed() {
        if cardNoTextField.text?.isEmpty ?? true {
            UIAlertController.showAlertWith(title: "iGoat", message: "Enter card number")
            return
        }
        if cardCCVTextField.text?.isEmpty ?? true {
            UIAlertController.showAlertWith(title: "iGoat", message: "Enter cvv number")
            return
        }
        self.cardNumberString = self.cardNoTextField.text ?? ""
        UIAlertController.showAlertWith(title: "iGoat", message: "Thanks for purchase!! Do you think card details are safe. Check out memory :)")
    }

}
