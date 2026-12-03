// Copyright (c) 2026 Cass

import UIKit

class HintVC: UIViewController {
    var exercise: Exercise? {
        didSet {
            guard let excercise = exercise else {
                return
            }
            loadPages(with: excercise)
        }
    }
    
    @IBOutlet weak var scrollView: UIScrollView!

    /// Sets the screen title once the view has loaded.
    /// - Parameters: None.
    /// - Returns: Nothing.
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Hints"
    }

    /// Adds one web view page per hint to the scroll view.
    /// - Parameters:
    ///   - exercise: The exercise whose hints are shown.
    /// - Returns: Nothing.
    func loadPages(with exercise: Exercise) {
        guard let hints = exercise.hints else { return }
        for hintIndex in 0..<hints.count {
            let hintText = hints[hintIndex]
            let htmlText = formatAsHTMLFor(text: hintText, index: hintIndex)
            let webView = configureWebviewWith(htmlText: htmlText)
            let pageOriginX = CGFloat(hintIndex) * view.frame.size.width
            webView.frame = CGRect(x: pageOriginX, y: 0,
                                   width: view.frame.size.width, height: view.frame.size.height)
            
            scrollView.addSubview(webView)
        }
        let contentWidth = CGFloat(hints.count) * view.frame.size.width
        scrollView.contentSize = CGSize(width: contentWidth, height: 0)
    }
    
    /// Wraps a hint in an HTML page with a numbered heading, unless it is already HTML.
    /// - Parameters:
    ///   - text: The hint text or HTML.
    ///   - index: The zero-based position of the hint.
    /// - Returns: The HTML page for the hint.
    func formatAsHTMLFor(text: String, index: Int) -> String {
        if text.hasPrefix("<html>") {
            return text
        } else {
            let htmlString =
            """
            <link href="igoat.css" rel="stylesheet" type="text/css">
            <head><body><h2>\(exercise?.name ?? "") (\(index + 1)/\(exercise?.hints?.count ?? 0))</h2>\(text)</body></html>
            """
            return htmlString
        }
    }
    
    /// Creates a web view that shows the given HTML.
    /// - Parameters:
    ///   - htmlText: The HTML to load.
    /// - Returns: The new web view.
    func configureWebviewWith(htmlText: String) -> UIWebView {
        let webView = UIWebView()
        let baseURL = URL(fileURLWithPath: Bundle.main.resourcePath!, isDirectory: true)
        webView.loadHTMLString(htmlText, baseURL: baseURL)
        return webView
    }
}
