// Copyright (c) 2026 Cass


import UIKit

class ExerciseDemoVC: UIViewController {
    @IBOutlet weak var containerView: UIView!

    var exercise: Exercise?

    /// Embeds the exercise view controller once the view has loaded.
    /// - Parameters: None.
    /// - Returns: Nothing.
    override func viewDidLoad() {
        super.viewDidLoad()
        configureDemoVC()
    }
}

extension ExerciseDemoVC {
    /// Instantiates the current exercise's view controller and pins it to `containerView`.
    /// - Parameters: None.
    /// - Returns: Nothing.
    func configureDemoVC() {
        guard
            let exercise = exercise,
            let viewControllerType = NSClassFromString("iGoat_Swift." + exercise.viewControllerIdentifier) as? UIViewController.Type
        else { return }
        self.title = exercise.name
        let viewController = viewControllerType.init(nibName: exercise.viewControllerIdentifier, bundle: nil)
        let view = viewController.view
        view?.translatesAutoresizingMaskIntoConstraints = false
        addChild(viewController)
        containerView.addSubview(viewController.view)
        viewController.didMove(toParent: self)
        NSLayoutConstraint.constraints(withVisualFormat: "V:|[childView]|",
                                       options: [], metrics:nil,
                                       views: ["childView": viewController.view]).forEach { $0.isActive = true }
        NSLayoutConstraint.constraints(withVisualFormat: "|[childView]|",
                                       options: [], metrics:nil,
                                       views: ["childView": viewController.view]).forEach { $0.isActive = true }
    }
    
    /// Pushes an HTML screen showing the current exercise's solution.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func solutionItemPressed() {
        let htmlVC = HTMLViewController(nibName: "HTMLViewController", bundle: nil)
        _ = htmlVC.view
        if let name = exercise?.name { htmlVC.title = name }
        htmlVC.contentString = exercise?.htmlSolution ?? ""
        navigationController?.pushViewController(htmlVC, animated: true)
    }
    
    /// Pushes the hints screen for the current exercise.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @IBAction func hintItemPressed() {
        guard let hintVC = storyboard?.instantiateViewController(type: HintVC.self) else { return }
        navigationController?.pushViewController(hintVC, animated: true)
        _ = hintVC.view
        hintVC.exercise = exercise
    }
}
