
import UIKit

protocol CustomViewDelegate {
    func customViewDidTap(_ view: CustomView, foundViewName: String?)
}

class CustomView: UIView {
    
    var delegate: CustomViewDelegate?
    var viewName: String?
    
    init(color: UIColor, name: String) {
        viewName = name
        super.init(frame: .zero)
        setupView(color: color)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView(color: UIColor) {
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = color
    }
    
    override func point(inside point: CGPoint, with event: UIEvent?) -> Bool {
            if super.point(inside: point, with: event) {
                return true
            }
            for subview in subviews {
                let pointInSubview = subview.convert(point, from: self)
                if subview.point(inside: pointInSubview, with: event) {
                    return true
                }
            }
        
            return false
        }
    
    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        let hitView = super.hitTest(point, with: event)
        
        if hitView == nil {
            print("super.hitTest вернул nil - точка не попала ни в одну вью")
            return nil
        }
        
        if let customView = hitView as? CustomView {
            print("Найдена CustomView: \(customView.viewName ?? "без имени")")
            customView.delegate?.customViewDidTap(customView, foundViewName: customView.viewName)
        }
            
            return hitView
        }
    }


