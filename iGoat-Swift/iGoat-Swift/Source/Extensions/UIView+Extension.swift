// Copyright (c) 2026 Cass
import UIKit

extension UIView {
    /// Loads this view class from the nib with the same name.
    /// - Parameters: None.
    /// - Returns: The first view in the nib, as this class.
    @objc open class func loadFromNib() -> Self {
        /// Helper required for returning Self while still casting to subclass
        func loadFromNibHelper<ViewType : UIView>() -> ViewType {
            let nib = self.nibBundle.loadNibNamed(self.nibName, owner: self, options: nil)
            return nib!.first as! ViewType
        }
        return loadFromNibHelper()
    }
    
    /// Nib Name for the cell
    public class var nibName: String {
        return "\(self.self)"
    }

    /// NSBundle to fetch the nib resource from
    public class var nibBundle: Bundle {
        return Bundle(for: self.self)
    }
}
