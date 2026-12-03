// Copyright (c) 2026 Cass
import UIKit

class BinaryPatchingVC: UIViewController {
    @IBOutlet weak var passwordTextField: UITextField!
    
    /// Checks the entered credentials and shows whether login succeeded.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func loginItemPressed() {
        if passwordTextField.text?.isEmpty ?? true {
            UIAlertController.showAlertWith(title: "iGoat", message: "Password Field empty!!")
        }
        
        let password = passwordTextField.text!
        if password == "root" {
            UIAlertController.showAlertWith(title: "Incorrect Password", message: "Enter the correct password")
            return
        }
        UIAlertController.showAlertWith(title: "iGoat", message: "Congratulations")
    }
}
