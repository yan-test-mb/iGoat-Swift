// Copyright (c) 2026 Cass
import UIKit

class StringAnalysisExerciseVC: UIViewController {

    @IBOutlet weak var answerTextField: UITextField!
        
    /// Checks the entered text against the hidden string and shows the result.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func submit() {
        
        if answerTextField.text!.isEmpty {
            UIAlertController.showAlertWith(title: "iGoat", message: "Empty entry!!")
            return
        }
        
        let text = answerTextField.text ?? ""
        
        if (self.isValidResponse(proposedText: text)) {
            if self.isPlaintextStringTableEntry() {
                UIAlertController.showAlertWith(title: "Almost there...",
                                                message: "How can you change the string table entry to not store the plaintext answer?")
            } else {
                UIAlertController.showAlertWith(title: "Congratulations!",
                                                message: "You appear to have protected the answer against string analysis")
            }
        } else {
            UIAlertController.showAlertWith(title: "Incorrect!",
                                            message: "Look at the hints if you're having trouble analyzing the binary for the answer")
        }
    }
}


enum StringAnalysisConstants {
    static let stringAnalysisExercise = "to prove it wasn’t chicken"
}

extension StringAnalysisExerciseVC {
    /// Gives the string hidden in the string table.
    /// - Parameters: None.
    /// - Returns: The hidden string.
    func retrieveStringTableEntry() -> String {
        return StringAnalysisConstants.stringAnalysisExercise
    }

    /// Checks whether the hidden string contains the entered text.
    /// - Parameters:
    ///   - proposedText: The entered text.
    /// - Returns: `true` if it does, otherwise `false`.
    func isValidResponse(proposedText: String) -> Bool {
        let stringTableEntry = retrieveStringTableEntry()
        return stringTableEntry.contains(proposedText)
    }

    /// Tells whether the hidden string is stored as plain text.
    /// - Parameters: None.
    /// - Returns: `true` for the vulnerable version.
    func isPlaintextStringTableEntry() -> Bool {
        return false
    }
}



//Solution on cryptic encoding.
/*
enum StringAnalysisConstants {
    static let stringAnalysisExercise = "HShPEQYGMQpBHR1nGAAHB6Xv+ABJJAcIFwIiAQ=="
}
 
extension StringAnalysisExerciseVC {
    
    /// XORs a string with the key "iGoat".
    /// - Parameters:
    ///   - inputString: The text to encrypt.
    /// - Returns: The encrypted bytes.
    func encrypt(_ inputString: String) -> [UInt8] {
        let key = "iGoat"
        let cipher = [UInt8](key.utf8)
        let text = [UInt8](inputString.utf8)
        var encrypted = [UInt8]()
        // encrypt bytes
        for byte in text.enumerated() {
            encrypted.append(byte.element ^ cipher[byte.offset % key.length])
        }
        return encrypted
    }
    
    /// XORs bytes with the key "iGoat" and decodes them as UTF-8.
    /// - Parameters:
    ///   - bytes: The encrypted bytes.
    /// - Returns: The decrypted text, or an empty string if it is not valid UTF-8.
    func decrypt(_ bytes: [UInt8]) -> String {
        let key = "iGoat"
        let cipher = [UInt8](key.utf8)
        var decrypted = [UInt8]()
        for byte in bytes.enumerated() {
            decrypted.append(byte.element ^ cipher[byte.offset % key.length])
        }
        return String(bytes: decrypted, encoding: .utf8) ?? ""
    }

    /// Gives the encrypted string from the string table.
    /// - Parameters: None.
    /// - Returns: The Base64 ciphertext.
    func retrieveStringTableEntry() -> String {
        print(StringAnalysisConstants.stringAnalysisExercise)
        return StringAnalysisConstants.stringAnalysisExercise
    }
    
    /// Checks whether the decrypted string contains the entered text.
    /// - Parameters:
    ///   - proposedText: The entered text.
    /// - Returns: `true` if it does, otherwise `false`.
    func isValidResponse(proposedText: String) -> Bool {
        let data = Data(base64Encoded: retrieveStringTableEntry())
        let buf = [UInt8](data!)
        let stringTableEntry = decrypt(buf)
        return stringTableEntry.contains(proposedText)
    }
    
    /// Tells whether the hidden string is stored as plain text.
    /// - Parameters: None.
    /// - Returns: `false`, because this version stores it encrypted.
    func isPlaintextStringTableEntry() -> Bool {
        return false
    }
}


extension String {
    var length: Int {
        return self.count
    }
    
    subscript (characterIndex: Int) -> String {
        return self[characterIndex ..< characterIndex + 1]
    }
    
    /// Gives the characters from an index to the end.
    /// - Parameters:
    ///   - fromIndex: The first character index.
    /// - Returns: The substring.
    func substring(fromIndex: Int) -> String {
        return self[min(fromIndex, length) ..< length]
    }
    
    /// Gives the characters before an index.
    /// - Parameters:
    ///   - toIndex: The index after the last character.
    /// - Returns: The substring.
    func substring(toIndex: Int) -> String {
        return self[0 ..< max(0, toIndex)]
    }
    
    subscript (bounds: Range<Int>) -> String {
        let range = Range(uncheckedBounds: (lower: max(0, min(length, bounds.lowerBound)),
                                            upper: min(length, max(0, bounds.upperBound))))
        let start = index(startIndex, offsetBy: range.lowerBound)
        let end = index(start, offsetBy: range.upperBound - range.lowerBound)
        return String(self[start ..< end])
    }
}

*/




