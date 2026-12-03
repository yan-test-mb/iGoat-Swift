// Copyright (c) 2026 Cass
import UIKit

extension UIViewController {
    /// Creates a view controller from the nib named after this class.
    /// - Parameters: None.
    /// - Returns: The new view controller.
    class func loadFromNib<ViewControllerType: UIViewController>() -> ViewControllerType {
        return ViewControllerType(nibName: String(describing: self), bundle: nil)
    }
    
    /// Finds the view controller currently on top, following navigation, tab bar and presented controllers.
    /// - Parameters:
    ///   - viewController: Where to start; the key window’s root view controller by default.
    /// - Returns: The top visible view controller.
    class func topVisibleViewController(of viewController: UIViewController? = nil) -> UIViewController {
        var viewController = viewController
        if viewController == nil {
            viewController = UIApplication.shared.keyWindow?.rootViewController
        }
        
        if let navigationController = viewController as? UINavigationController,
            navigationController.viewControllers.count != 0 {
            return topVisibleViewController(of:navigationController.viewControllers.last)
        }
            
        else if let tabBarController = viewController as? UITabBarController,
            let selectedViewController = tabBarController.selectedViewController {
            return topVisibleViewController(of: selectedViewController)
        }
            
        else if let presentedController = viewController?.presentedViewController {
            return topVisibleViewController(of: presentedController)
        }
        return viewController!
    }
}
