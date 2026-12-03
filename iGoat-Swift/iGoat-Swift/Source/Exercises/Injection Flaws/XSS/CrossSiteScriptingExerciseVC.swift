// Copyright (c) 2026 Cass
import UIKit

class CrossSiteScriptingExerciseVC: UIViewController {
    @IBOutlet weak var webview: UIWebView!
    @IBOutlet weak var textField: UITextField!
    
    /// Loads the entered name into the web view (deliberately vulnerable to cross-site scripting).
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func loadItemPressed() {
        let webText = "Welcome to XSS Exercise !!! \n Here is UIWebView ! \(textField.text ?? "")"
        webview.loadHTMLString(webText, baseURL: nil)
    }
}
