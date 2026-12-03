// Copyright (c) 2026 Cass

import UIKit
import Realm

class RealmCreditInfo: RLMObject {
    @objc dynamic var name:String?
    @objc dynamic var cardNumber:String?
    @objc dynamic var cvv:String?
}

class RealmExerciseVC: UIViewController {
    
    @IBOutlet weak var creditNameTextField: UITextField!
    @IBOutlet weak var creditNumberTextField: UITextField!
    @IBOutlet weak var creditCVVTextField: UITextField!
    
    let RealmCardName = "John Doe";
    let RealmCardNumber = "4444 5555 8888 1111";
    let RealmCardCVV = "911";
    
    /// Stores the sample card details once the view has loaded.
    /// - Parameters: None.
    /// - Returns: Nothing.
    override func viewDidLoad() {
        super.viewDidLoad()
        do {
            try saveData()
        } catch {
            print("Error writing data")
        }
    }

    /// Saves the sample card details to Realm if none are stored.
    /// - Parameters: None.
    /// - Returns: Nothing.
    func saveData() throws {
        if RealmCreditInfo.allObjects().count == 0 {
            let realm = RLMRealm.default()
            let creditInfo = RealmCreditInfo()
            creditInfo.name = RealmCardName
            creditInfo.cardNumber = RealmCardNumber
            creditInfo.cvv = RealmCardCVV
            realm.beginWriteTransaction()
            realm.add(creditInfo)
            try realm.commitWriteTransactionWithoutNotifying([])
        }
    
    }
    
    /// Checks the entered card details and shows the result.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func verifyItemPressed() {
        let isVerified = verifyName(name: creditNameTextField.text!, number: creditNumberTextField.text!, cvv: creditCVVTextField.text!)
        let message = isVerified ? "Success" : "Failed"
        UIAlertController.showAlertWith(title: "iGoat", message: message)
    }
    
    /// Checks the entered card details against the stored ones.
    /// - Parameters:
    ///   - name: The entered card holder name.
    ///   - number: The entered card number.
    ///   - cvv: The entered card verification value.
    /// - Returns: `true` if all values match, otherwise `false`.
    func verifyName(name:String, number:String, cvv:String) -> Bool {

        guard let creditInfo = RealmCreditInfo.allObjects().firstObject() as? RealmCreditInfo else {
            return false
        }
        
        return name == creditInfo.name &&
        number.replacingOccurrences(of: " ", with: "") == creditInfo.cardNumber?.replacingOccurrences(of: " ", with: "") &&
        cvv == creditInfo.cvv
    }
}
