// Copyright (c) 2026 Cass

import UIKit

class NSUserDefaultsStorageExerciseVC: UIViewController {
    @IBOutlet weak var textfield: UITextField!
    
    /// Stores the sample PIN in user defaults once the view has loaded.
    /// - Parameters: None.
    /// - Returns: Nothing.
    override func viewDidLoad() {
        super.viewDidLoad()
        storeInDefaults()
    }

    /// Saves the sample PIN in user defaults.
    /// - Parameters: None.
    /// - Returns: Nothing.
    func storeInDefaults() {
        UserDefaults.standard.set("53cr3tP", forKey: "PIN")
    }
    
    /// Checks the entered PIN and shows the result.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func verifyItemPressed() {
        if textfield.text?.isEmpty == true || textfield.text == "" {
            UIAlertController.showAlertWith(title: "Error", message: "Enter details!")
        } else if
            let pin = UserDefaults.standard.object(forKey: "PIN") as? String,
            pin == textfield.text {
            textfield.text = ""
            UIAlertController.showAlertWith(title: "Success",
                                                message: "Congrats! You're on right track.")
        } else {
            UIAlertController.showAlertWith(title: "Invalid!", message: "Try harder!!")
        }
    }
}
