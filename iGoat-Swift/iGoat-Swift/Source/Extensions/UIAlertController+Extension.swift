// Copyright (c) 2026 Cass
import UIKit

extension UIAlertController {
    /// Adds a cancel action.
    /// - Parameters:
    ///   - action: The button title; "Dismiss" by default.
    ///   - onCancel: Called when the action is tapped.
    /// - Returns: This alert controller, for chaining.
    @discardableResult func cancel(_ action: String? = "Dismiss", onCancel: ((UIAlertAction) -> Void)? = nil) -> UIAlertController {
        self.addAction(UIAlertAction(title: action, style: .cancel, handler: { alert in
            onCancel?(alert)
        }))
        return self
    }
    
    /// Adds a destructive action.
    /// - Parameters:
    ///   - action: The button title.
    ///   - onDestruct: Called when the action is tapped.
    /// - Returns: This alert controller, for chaining.
    @discardableResult func destructive(_ action: String, onDestruct: @escaping ((UIAlertAction) -> Void)) -> UIAlertController {
        self.addAction(UIAlertAction(title: action, style: .destructive, handler: { action in
            onDestruct(action)
        }))
        return self
    }
    
    /// Presents this alert on the top visible view controller.
    /// - Parameters:
    ///   - completion: Called after the alert is presented.
    /// - Returns: Nothing.
    func showAlert(with completion: (() -> Void)? = nil) {
        let topViewController = UIViewController.topVisibleViewController()
        topViewController.present(self, animated: true, completion: completion)
    }
    
    /// Shows an alert with a Dismiss button on the top visible view controller.
    /// - Parameters:
    ///   - title: The alert title.
    ///   - message: The alert message.
    /// - Returns: The presented alert controller.
    @discardableResult class func showAlertWith(title: String, message: String) -> UIAlertController {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alertController.cancel()
        alertController.showAlert()
        return alertController
    }
}
