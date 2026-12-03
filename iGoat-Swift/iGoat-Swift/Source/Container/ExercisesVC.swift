// Copyright (c) 2026 Cass

import UIKit

class ExercisesVC: UITableViewController {
    // MARK: - Table view data source
    var asset: Asset? {
        let navVC = navigationController as! ExerciseFlowController
        return navVC.asset
    }
    
    /// Reloads the exercise list and updates the title before the view appears.
    /// - Parameters:
    ///   - animated: Whether the appearance is animated.
    /// - Returns: Nothing.
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
        title = asset?.title
        navigationItem.title = title
    }
    
    /// Registers the table cell and clears the back button title once the view has loaded.
    /// - Parameters: None.
    /// - Returns: Nothing.
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UITableViewCell.classForCoder(), forCellReuseIdentifier: UITableViewCell.identifier)
        self.navigationItem.backBarButtonItem = UIBarButtonItem(
            title: "", style: .plain, target: nil, action: nil)
    }
}

// MARK: - Table view data source
extension ExercisesVC {
    /// Gives the number of sections in the exercise list.
    /// - Parameters:
    ///   - tableView: The table view asking.
    /// - Returns: Always `1`.
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    /// Gives the number of exercises in the current asset.
    /// - Parameters:
    ///   - tableView: The table view asking.
    ///   - section: The section index.
    /// - Returns: The exercise count, or `0` when there is no asset.
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return asset?.exercises.count ?? 0
    }
    
    /// Builds the cell showing an exercise name.
    /// - Parameters:
    ///   - tableView: The table view asking.
    ///   - indexPath: The position of the row.
    /// - Returns: The configured cell.
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: UITableViewCell.identifier, for: indexPath)
        cell.textLabel?.text = asset?.exercises[indexPath.row].name
        return cell
    }
    
    /// Opens the introduction of the selected exercise.
    /// - Parameters:
    ///   - tableView: The table view.
    ///   - indexPath: The position of the selected row.
    /// - Returns: Nothing.
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        loadExerciseIntroduction(at: indexPath.row)
    }
    
    /// Pushes the introduction screen for an exercise.
    /// - Parameters:
    ///   - index: The index of the exercise in the current asset.
    /// - Returns: Nothing.
    func loadExerciseIntroduction(at index: Int) {
        guard let introVC = storyboard?.instantiateViewController(withIdentifier: "ExerciseIntroductionVC") as? ExerciseIntroductionVC
            else { return }
        navigationController?.pushViewController(introVC, animated: true)
        _ = introVC.view
        introVC.exercise =  asset?.exercises[index]
    }
}
