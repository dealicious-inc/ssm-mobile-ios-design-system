//
//  DealiLabeledTextGroupView.swift
//
//
//  Created by Lee Chang Ho on 8/22/24.
//

import UIKit

public class DealiLabeledText {
    public static func labeledTextBullet01() -> DealiLabeledTextGroupView {
        return DealiLabeledTextGroupView(preset: .labeledTextBullet01)
    }
    
    public static func labeledTextBullet02() -> DealiLabeledTextGroupView {
        return DealiLabeledTextGroupView(preset: .labeledTextBullet02)
    }
    
    public static func labeledTextNumber01() -> DealiLabeledTextGroupView {
        return DealiLabeledTextGroupView(preset: .labeledTextNumber01)
    }
    
    public static func labeledTextNumber02() -> DealiLabeledTextGroupView {
        return DealiLabeledTextGroupView(preset: .labeledTextNumber02)
    }
    
    public static func labeledTextIcon01() -> DealiLabeledTextGroupView {
        return DealiLabeledTextGroupView(preset: .labeledTextIcon01)
    }
    
    public static func labeledTextIcon02() -> DealiLabeledTextGroupView {
        return DealiLabeledTextGroupView(preset: .labeledTextIcon02)
    }
    
    public static func labeledTextCustom01() -> DealiLabeledTextGroupView {
        return DealiLabeledTextGroupView(preset: .labeledTextCustom01)
    }
    
    public static func labeledTextCustom02() -> DealiLabeledTextGroupView {
        return DealiLabeledTextGroupView(preset: .labeledTextCustom02)
    }
}

public class DealiLabeledTextGroupView: UIView {
    
    private let style: DealiLabeledTextStyle
    
    /// 항목의 문구·불릿·번호·아이콘 색. 생성할 때 넣은 값을 나중에 바꿀 수 있다
    public var color: UIColor {
        didSet {
            self.itemViews.forEach { $0.color = self.color }
        }
    }
    
    /// 항목 문구 폰트. 기본값은 스타일이 정한다
    public var font: UIFont {
        didSet {
            self.itemViews.forEach { $0.font = self.font }
        }
    }
    
    /// 항목의 앞 표시와 문구 사이 간격. 기본값은 스타일이 정한다
    public var itemSpacing: CGFloat {
        didSet {
            self.itemViews.forEach { $0.itemSpacing = self.itemSpacing }
        }
    }
    
    private var itemViews: [DealiLabeledTextView] {
        return self.labeledTextStackView.arrangedSubviews.compactMap { $0 as? DealiLabeledTextView }
    }
    
    private let titleContainerStackView = UIStackView()
    private let titleIconImageView = UIImageView()
    private let titleLabel = UILabel()
    
    private let labeledTextStackView = UIStackView()
    
    public var titleImageName: String? {
        didSet {
            self.renderTitleIcon()
        }
    }
    
    public var title: String? {
        didSet {
            self.renderTitle()
        }
    }
    
    /// 타이틀 글자와 타이틀 아이콘 색. 기본값은 g100
    public var titleColor: UIColor = .g100 {
        didSet {
            self.renderTitle()
            self.renderTitleIcon()
        }
    }
    
    /// 타이틀 폰트. 기본값은 b3sb13
    public var titleFont: UIFont = .b3sb13 {
        didSet {
            self.renderTitle()
        }
    }
    
    private func renderTitleIcon() {
        guard let imageName = self.titleImageName else {
            self.titleIconImageView.isHidden = true
            return
        }
        
        self.titleIconImageView.isHidden = false
        self.titleIconImageView.image = UIImage.dealiIcon(named: imageName)?.withTintColor(self.titleColor).resize(CGSize(width: 16.0, height: 16.0))
    }
    
    private func renderTitle() {
        guard let title = self.title else {
            self.titleContainerStackView.isHidden = true
            return
        }
        
        self.titleContainerStackView.isHidden = false
        self.titleLabel.attributedText = NSMutableAttributedString(string: title)
            .font(self.titleFont)
            .color(self.titleColor)
            .alignment(.left)
            .setLineHeight()
    }
    
    /// DS에 정의된 프리셋으로 만든다. 스타일과 색은 프리셋이 정한 값으로 시작한다
    public convenience init(preset: DealiLabeledTextPreset) {
        self.init(style: preset.style, color: preset.textColor)
    }
    
    /// 스타일과 색을 밖에서 넣어 만든다. 폰트와 간격은 스타일이 정한 값으로 시작한다
    /// - Parameter title: 타이틀 문구·아이콘·색·폰트. nil이면 타이틀 영역을 그리지 않는다
    public init(style: DealiLabeledTextStyle, color: UIColor, title: DealiLabeledTextTitle? = nil) {
        self.style = style
        self.color = color
        self.font = style.font
        self.itemSpacing = style.itemSpacing
        self.title = title?.text
        self.titleImageName = title?.imageName
        if let title {
            self.titleColor = title.color
            self.titleFont = title.font
        }
        
        super.init(frame: .zero)
        
        let contentStackView = UIStackView()
        self.addSubview(contentStackView)
        contentStackView.then {
            $0.axis = .vertical
            $0.alignment = .fill
            $0.distribution = .fill
            $0.spacing = 8.0
        }.snp.makeConstraints {
            $0.top.left.bottom.right.equalToSuperview()
        }
        
        contentStackView.addArrangedSubview(self.titleContainerStackView)
        self.titleContainerStackView.then {
            $0.axis = .horizontal
            $0.spacing = 8.0
            $0.alignment = .center
            $0.distribution = .fill
            $0.isHidden = true
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        self.titleContainerStackView.addArrangedSubview(self.titleIconImageView)
        self.titleIconImageView.then {
            $0.isHidden = true
        }.snp.makeConstraints {
            $0.size.equalTo(CGSize(width: 16.0, height: 16.0))
        }
        
        self.titleContainerStackView.addArrangedSubview(self.titleLabel)
        self.titleLabel.snp.makeConstraints {
            $0.top.bottom.equalToSuperview()
        }
        
        contentStackView.addArrangedSubview(self.labeledTextStackView)
        self.labeledTextStackView.then {
            $0.axis = .vertical
            $0.alignment = .fill
            $0.distribution = .fill
            $0.spacing = 8.0
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        // init 본문의 대입은 didSet을 부르지 않아 타이틀을 직접 그린다
        self.renderTitle()
        self.renderTitleIcon()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func configure(modelArray: [DealiLabeledTextModel]) {
        
        self.labeledTextStackView.subviews.forEach { $0.removeFromSuperview() }
        
        for (index, model) in modelArray.enumerated() {
            var cModel = model
            cModel.number = (index + 1)
            
            let itemView = DealiLabeledTextView(style: self.style, color: self.color)
            self.labeledTextStackView.addArrangedSubview(itemView)
            itemView.then {
                $0.font = self.font
                $0.itemSpacing = self.itemSpacing
                $0.configure(model: cModel)
            }.snp.makeConstraints {
                $0.left.right.equalToSuperview()
            }
        }
    }
}
