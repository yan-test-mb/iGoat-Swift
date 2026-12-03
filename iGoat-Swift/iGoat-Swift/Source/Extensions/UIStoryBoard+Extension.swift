// Copyright (c) 2026 Cass
import UIKit

extension UIStoryboard {
    /// Instantiates a view controller whose storyboard identifier matches its class name.
    /// - Parameters:
    ///   - type: The view controller class to create.
    /// - Returns: The new view controller.
    func instantiateViewController<ViewControllerType: UIViewController>(type: ViewControllerType.Type) -> ViewControllerType {
        var fullName: String = String(describing: ViewControllerType.self)
        if let range = fullName.range(of: ".", options: .backwards) {
            fullName = String(fullName[range.upperBound...])
        }
        return self.instantiateViewController(withIdentifier: fullName) as! ViewControllerType
    }
}
