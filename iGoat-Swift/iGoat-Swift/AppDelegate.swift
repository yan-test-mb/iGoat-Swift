// Copyright (c) 2026 Cass


import UIKit

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    /// Configures the side menu and root view controller when the app finishes launching.
    /// - Parameters:
    ///   - application: The shared application instance.
    ///   - launchOptions: The reasons the app was launched, if any.
    /// - Returns: `true` to let the launch continue.
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        configureSideMenu()
        configureRootController()
        return true
    }
    
    /// Handles `igoat://` URLs by showing the message and contact number from the query string (URL scheme exercise).
    /// - Parameters:
    ///   - app: The shared application instance.
    ///   - url: The URL being opened.
    ///   - options: Options describing how the URL was opened.
    /// - Returns: `true` if the URL used the `igoat` scheme and was handled, otherwise `false`.
    func application(_ app: UIApplication, open url: URL,
                     options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        if url.scheme?.caseInsensitiveCompare("igoat") == .orderedSame,
            let queryInfo = url.parmetersInfo
            {
                let mobileNumber = queryInfo["contactNumber"] ?? ""
            let message = queryInfo["message"] ?? ""
            UIAlertController.showAlertWith(title: "iGoat", message: "Message \"\(message)\" sent to \(mobileNumber)")
                return true
        }
        return false
    }
}

extension AppDelegate {
    /// Creates the window with the side menu controller as its root and shows it.
    /// - Parameters: None.
    /// - Returns: Nothing.
    func configureRootController() {
        self.window = UIWindow()
        let menuTableViewController = MenuTableViewController()
        let sideMenuViewController = SideMenuController()
        sideMenuViewController.embed(sideViewController: menuTableViewController)
        menuTableViewController.assets = Asset.allAssets()
        window?.rootViewController = sideMenuViewController
        window?.makeKeyAndVisible()
    }
    
    /// Applies the side menu drawing and animation preferences.
    /// - Parameters: None.
    /// - Returns: Nothing.
    func configureSideMenu() {
        SideMenuController.preferences.drawing.menuButtonImage = UIImage(named: "menu")
        SideMenuController.preferences.drawing.sidePanelPosition = .underCenterPanelLeft
        SideMenuController.preferences.drawing.sidePanelWidth = 300
        SideMenuController.preferences.drawing.centerPanelShadow = true
        SideMenuController.preferences.animating.statusBarBehaviour = .horizontalPan
        SideMenuController.preferences.animating.transitionAnimator = FadeAnimator.self
    }
}
