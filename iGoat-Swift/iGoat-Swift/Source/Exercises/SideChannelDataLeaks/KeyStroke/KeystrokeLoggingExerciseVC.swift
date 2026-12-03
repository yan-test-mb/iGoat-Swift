// Copyright (c) 2026 Cass

import UIKit

class KeystrokeLoggingExerciseVC: UIViewController {
    /// Shows a confirmation for the entered message.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func sendItemPressed() {
        UIAlertController.showAlertWith(title: "Message",
                                        message: "Message Sent Successfully")
    }
}
