// Copyright (c) 2026 Cass
import UIKit

class SQLInjectionArticlesVC: UITableViewController {
    var articles = [String]()
    
    /// Registers the article cell once the view has loaded.
    /// - Parameters: None.
    /// - Returns: Nothing.
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Articles"
        self.tableView.register(UITableViewCell.classForCoder(), forCellReuseIdentifier: "Cell")
    }

    // MARK: - Table view data source
    /// Gives the number of articles found.
    /// - Parameters:
    ///   - tableView: The table view asking.
    ///   - section: The section index.
    /// - Returns: The article count.
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return articles.count
    }

    /// Builds the cell showing an article title.
    /// - Parameters:
    ///   - tableView: The table view asking.
    ///   - indexPath: The position of the row.
    /// - Returns: The configured cell.
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        cell.textLabel?.text = articles[indexPath.row]
        return cell
    }
}
