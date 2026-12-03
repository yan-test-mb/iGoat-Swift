// Copyright (c) 2026 Cass


import UIKit
import WebKit

class ExerciseIntroductionVC: HTMLViewController {
    var exercise: Exercise? {
        didSet {
            guard let exercise = exercise else { return }
            contentString = exercise.htmlDescription
        }
    }
        
    /// Adds the navigation bar buttons once the view has loaded.
    /// - Parameters: None.
    /// - Returns: Nothing.
    override func viewDidLoad() {
        super.viewDidLoad()
        configureNavigationBar()
    }
    
    /// Adds the "Start" button to the navigation bar.
    /// - Parameters: None.
    /// - Returns: Nothing.
    func configureNavigationBar() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Start",
                                                            style: .plain, target: self,
                                                            action: #selector(startExerciseItemTapped))
        navigationItem.title = "Introduction"
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain,
                                                           target: nil, action: nil)
    }
}

extension ExerciseIntroductionVC {
    /// Pushes the demo screen for the current exercise.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @objc func startExerciseItemTapped() {
        guard let demoVC = storyboard?.instantiateViewController(type: ExerciseDemoVC.self) else { return }
        demoVC.exercise = exercise
        navigationController?.pushViewController(demoVC, animated: true)
    }
}
