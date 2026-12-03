// Copyright (c) 2026 Cass
import UIKit

// NOTE: CouchbaseLite framework disabled for arm64 simulator compatibility.
// To re-enable, uncomment CouchbaseLite-Swift in Podfile and run pod install.

class CouchBaseExerciseVC: UIViewController {

    @IBOutlet weak var nameTextfield: UITextField!
    @IBOutlet weak var ageTextField: UITextField!
    @IBOutlet weak var genderTextField: UITextField!
    @IBOutlet weak var diseaseTextField: UITextField!

    let couchbaseKeyPatientName = "CouchKeyPatientName"
    let couchbaseKeyPatientAge = "CouchKeyPatientAge"
    let couchbaseKeyPatientGender = "CouchKeyPatientGender"
    let couchbaseKeyPatientDisease = "CouchKeyPatientDisease"

    let couchbaseValuePatientName = "Jane Roe"
    let couchbaseValuePatientAge = "52"
    let couchbaseValuePatientGender = "Female"
    let couchbaseValuePatientDisease = "Cancer"

    /// Stores the sample patient record once the view has loaded.
    /// - Parameters: None.
    /// - Returns: Nothing.
    override func viewDidLoad() {
        super.viewDidLoad()
        saveData()
    }

    /// Saves the sample patient record to Couchbase Lite.
    /// - Parameters: None.
    /// - Returns: Nothing.
    func saveData() {
        // Store in UserDefaults as a fallback (CouchbaseLite disabled)
        if UserDefaults.standard.object(forKey: "couchbase_patient") == nil {
            let properties: [String: String] = [
                couchbaseKeyPatientName: couchbaseValuePatientName,
                couchbaseKeyPatientAge: couchbaseValuePatientAge,
                couchbaseKeyPatientGender: couchbaseValuePatientGender,
                couchbaseKeyPatientDisease: couchbaseValuePatientDisease
            ]
            UserDefaults.standard.set(properties, forKey: "couchbase_patient")
        }
    }

    /// Checks the entered patient details and shows the result.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func verifyItemPressed() {
        let info: [String: String] = [
            couchbaseKeyPatientName: nameTextfield.text ?? "",
            couchbaseKeyPatientAge: ageTextField.text ?? "",
            couchbaseKeyPatientGender: genderTextField.text ?? "",
            couchbaseKeyPatientDisease: diseaseTextField.text ?? ""
        ]

        let isVerified = verifyPatientInfo(info)
        UIAlertController.showAlertWith(title: "iGoat", message: isVerified ? "Success!!" : "Failed")
    }

    /// Checks the entered patient details against the stored record.
    /// - Parameters:
    ///   - info: The entered patient details, keyed like the stored document.
    /// - Returns: `true` if every value matches, otherwise `false`.
    func verifyPatientInfo(_ info: [String: String]) -> Bool {
        guard let stored = UserDefaults.standard.dictionary(forKey: "couchbase_patient") as? [String: String] else {
            return false
        }

        return stored[couchbaseKeyPatientName] == info[couchbaseKeyPatientName] &&
               stored[couchbaseKeyPatientAge] == info[couchbaseKeyPatientAge] &&
               stored[couchbaseKeyPatientGender] == info[couchbaseKeyPatientGender] &&
               stored[couchbaseKeyPatientDisease] == info[couchbaseKeyPatientDisease]
    }
}
