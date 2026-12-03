// Copyright (c) 2026 Cass
import UIKit

class MenuTableViewController: UITableViewController {
    var assets: [Asset] = [] {
        didSet {
            tableView.reloadData()
            igoatIconTapped()
        }
    }
    
    /// Registers the menu cells and enables self-sizing rows once the view has loaded.
    /// - Parameters: None.
    /// - Returns: Nothing.
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UITableViewCell.classForCoder(), forCellReuseIdentifier: UITableViewCell.identifier)
        let aboutNib = UINib(nibName: "AboutCell", bundle: nil)
        tableView.register(aboutNib, forCellReuseIdentifier: AboutCell.identifier)
        tableView.estimatedRowHeight = 100
        tableView.rowHeight = UITableView.automaticDimension
    }
}

// MARK: - Table view data source
extension MenuTableViewController {
    /// Gives the number of sections in the menu.
    /// - Parameters:
    ///   - tableView: The table view asking.
    /// - Returns: Always `1`.
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    /// Gives the number of menu rows: the About row plus one per asset.
    /// - Parameters:
    ///   - tableView: The table view asking.
    ///   - section: The section index.
    /// - Returns: The asset count plus one.
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return assets.count + 1
    }
    
    /// Builds the About cell for the first row and an asset cell for the others.
    /// - Parameters:
    ///   - tableView: The table view asking.
    ///   - indexPath: The position of the row.
    /// - Returns: The configured cell.
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: AboutCell.identifier, for: indexPath) as! AboutCell
            if let overlayButton = cell.overlayButton,
                overlayButton.allTargets.count == 0 {
                overlayButton.addTarget(self, action: #selector(igoatIconTapped),
                                        for: .touchUpInside)
            }
            return cell
        }
        
        
        let cell = tableView.dequeueReusableCell(withIdentifier: UITableViewCell.identifier, for: indexPath)
        cell.textLabel?.text = assets[indexPath.row - 1].title
        return cell
    }
    
    /// Shows the About screen or the selected asset’s exercises.
    /// - Parameters:
    ///   - tableView: The table view.
    ///   - indexPath: The position of the selected row.
    /// - Returns: Nothing.
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 0 {
            igoatIconTapped()
        } else {
            loadExercise(at: indexPath.row - 1)
        }
    }

    /// Shows the About iGoat screen in the center panel.
    /// - Parameters: None.
    /// - Returns: Nothing.
    @objc func igoatIconTapped() {
        let aboutVC: HTMLViewController = HTMLViewController.loadFromNib()
        _ = aboutVC.view
        aboutVC.contentHTMLFile = "splash.html"
        let navVC = UINavigationController(rootViewController: aboutVC)
        aboutVC.title = "About iGoat"
        sideMenuController?.embed(centerViewController: navVC)
    }
    
    /// Shows the exercise list for an asset in the center panel.
    /// - Parameters:
    ///   - index: The index of the asset in `assets`.
    /// - Returns: Nothing.
    func loadExercise(at index: Int) {
        let asset = assets[index]
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let flowVC = storyboard.instantiateInitialViewController() as? ExerciseFlowController
            else { return }
        
        flowVC.asset = asset
        sideMenuController?.embed(centerViewController: flowVC)
    }
}
