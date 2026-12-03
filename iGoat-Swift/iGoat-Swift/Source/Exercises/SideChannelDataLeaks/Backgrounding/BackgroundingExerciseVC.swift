// Copyright (c) 2026 Cass
import UIKit

class BackgroundingExerciseVC: UIViewController {
    /// Shows a confirmation for the entered details.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func submitItemPressed() {
        UIAlertController.showAlertWith(title: "Success",
                                        message: "Data Submitted Successfully")
    }
}
