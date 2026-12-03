// Copyright (c) 2026 Cass

import UIKit

class PlistStorageExerciseViewController: UIViewController {
    
    
    @IBOutlet weak var txt_user: UITextField!
    @IBOutlet weak var txt_pwd: UITextField!
    
    let plistPath = NSHomeDirectory() + "/Documents/Credentials.plist"
    let bundlePath = Bundle.main.resourcePath!.appending("/Credentials.plist")
    
    /// Stores the sample credentials in a plist once the view has loaded.
    /// - Parameters: None.
    /// - Returns: Nothing.
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Plist Storage";
        storeInPlist()
    }

    /// Writes the sample credentials to a plist in the documents directory.
    /// - Parameters: None.
    /// - Returns: Nothing.
    func storeInPlist() {
        do {
            try FileManager.default.copyItem(atPath: bundlePath, toPath: plistPath)
        } catch {}
    }
    
    /// Checks the entered credentials against the plist and shows the result.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func login(){
        
        if self.txt_user.text!.isEmpty || self.txt_pwd.text!.isEmpty {
            UIAlertController.showAlertWith(title: "Error", message: "Username and Password must not be blank")
        }
        else {
            let username = txt_user.text
            let password = txt_pwd.text
            let myDict = NSDictionary(contentsOfFile: plistPath) as! Dictionary<String, String>
            if username == myDict["User"] && password == myDict["Password"] {                
                txt_user.text = ""
                txt_pwd.text = ""
                UIAlertController.showAlertWith(title: "Success", message: "Congrats! You're on right track.")
            }
            else{
                UIAlertController.showAlertWith(title: "Invalid!", message: "Try little bit.")
            }
        }
    }
}
