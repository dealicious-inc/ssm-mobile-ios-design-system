//
//  DealiClickableButtonUnitView.swift
//  DealiDesignKit
//
//  Created by Lee Chang Ho on 8/21/25.
//

import UIKit

final public class ClickableUnitButtonComponent: ClickableUnitButton {
    /// 사이즈·스타일·색을 밖에서 넣어 만든다. 폰트·여백·모서리는 사이즈와 스타일이 정한 값으로 시작한다
    public override init(size: ClickableUnitButton.Size, style: ClickableUnitButton.Style, color: ClickableUnitButtonColor) {
        super.init(size: size, style: style, color: color)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

public class ClickableUnitButton: SystemButton {

    private var preset: ClickableUnitButton.ButtonPreset
    private var gradientBackgroundLayer: CAGradientLayer?
    /// gradientBackgroundLayer를 만든 그라데이션. 상태 색이 바뀔 때 다시 만들지 판단한다
    private var appliedGradient: GradientConfigurable?
    private let contentContainerView = UIView()
    private let contentStackView = UIStackView()
    private let dealiTitleLabel = UILabel()
    private let leftImageView = UIImageView()
    private let rightImageView = UIImageView()
    
    private var currentColor: ClickableUnitButtonColorSet?
    
    private lazy var singleImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .center
        return imageView
    }()
    
    private lazy var indicator: ClickableIndicatorView = {
        let indicatorView = ClickableIndicatorView()
        return indicatorView
    }()
    
    /// title 대입이 attributedTitle을 만드는 동안만 켠다
    private var isApplyingPlainTitle: Bool = false
    /// 지금 보이는 문구가 title로 넣은 것인지. attributedTitle을 직접 넣으면 꺼진다
    private var isPlainTitle: Bool = false
    
    public var title: String? {
        didSet {
            self.isApplyingPlainTitle = true
            defer { self.isApplyingPlainTitle = false }
            
            guard let title = self.title else {
                self.attributedTitle = nil
                self.isPlainTitle = false
                return
            }
            let titleFont: UIFont = (self.isEnabled == true ? (self.preset.font?.normal ?? .b3sb13) : (self.preset.font?.disabled ?? .b3sb13))
            
            self.attributedTitle = NSMutableAttributedString(string: title)
                .font(titleFont)
                .alignment(.center)
                .lineBreakMode(.byTruncatingTail)
                .setLineHeight()
            self.isPlainTitle = true
        }
    }

    public var attributedTitle: NSAttributedString? {
        didSet {
            if self.isApplyingPlainTitle == false {
                self.isPlainTitle = false
            }
            self.dealiTitleLabel.attributedText = attributedTitle
            self.dealiTitleLabel.isHidden = (attributedTitle?.string.isEmpty ?? true)
            self.updateContent()
        }
    }
    
    public var numberOfLines: Int = 1 {
        didSet {
            self.dealiTitleLabel.numberOfLines = self.numberOfLines
            self.updateContent()
        }
    }
    
    /// 왼쪽 이미지(텍스트 포함 / rightImage와 함께 사용 가능)
    public var leftImage: ClickableImage? {
        didSet {
            self.leftImageView.image = leftImage?.uiImage
            self.leftImageView.isHidden = (leftImage == nil)
            self.updateContent()
        }
    }
    
    /// 오른쪽 이미지(텍스트 포함 / leftImage와 함께 사용 가능)
    public var rightImage: ClickableImage? {
        didSet {
            self.rightImageView.image = rightImage?.uiImage
            self.rightImageView.isHidden = (rightImage == nil)
            self.updateContent()
        }
    }
    
    public var isFixedSize: Bool = false {
        didSet{
            self.updateContentConstraints()
        }
    }
    /// 고정된 width수치를 사용해야 할때 값을 세팅
    public var fixedWidth: CGFloat = 0.0 {
        didSet{
            self.updateContentConstraints()
        }
    }
    
    public var fixedSize: CGSize {
        return CGSize(width: self.flexibleWidth, height: self.bounds.size.height)
    }
    
    /// isFixedSize 값이 true일때 들어간 content별로 사이즈를 구해서 button width 값을 계산해서 사용
    private var flexibleWidth: CGFloat {
        
        var width: CGFloat = 0.0
        
        if let leftImage = self.leftImage {
            width += preset.widthPadding?.withImage ?? 0.0
            width += leftImage.uiImage?.size.width ?? 0.0
            width += preset.widthPadding?.internalSpacing ?? 0.0
        } else {
            width += preset.widthPadding?.normal ?? 0.0
        }
        
        width += ceil(self.dealiTitleLabel.intrinsicContentSize.width)
        
        if let rightImage = self.rightImage {
            width += preset.widthPadding?.withImage ?? 0.0
            width += rightImage.uiImage?.size.width ?? 0.0
            width += preset.widthPadding?.internalSpacing ?? 0.0
        } else {
            width += preset.widthPadding?.normal ?? 0.0
        }
        return width
    }
    
    public override var isEnabled: Bool {
        get {
            return super.isEnabled
        }
        set {
            super.isEnabled = newValue
            self.updateColor(color: self.stateColor)
            if newValue == true {
                self.dealiTitleLabel.font = self.preset.font?.normal
            } else {
                self.dealiTitleLabel.font = self.preset.font?.disabled
            }
        }
    }
    
    /// 선택 색을 넣은 버튼만 색이 바뀐다
    public override var isSelected: Bool {
        get {
            return super.isSelected
        }
        set {
            super.isSelected = newValue
            guard self.preset.color?.selected != nil else { return }
            self.updateColor(color: self.stateColor)
        }
    }
    
    /// 상태별 색. 생성할 때 넣은 값을 나중에 바꿀 수 있다
    public var color: ClickableUnitButtonColor {
        get {
            let fallback = ClickableUnitButtonColorSet(background: .clear, text: .g100)
            return self.preset.color ?? ClickableUnitButtonColor(normal: fallback, disabled: fallback)
        }
        set {
            self.preset.color = newValue
            self.updateColor(color: self.stateColor)
        }
    }
    
    /// 타이틀 폰트. 기본값은 사이즈와 스타일이 정한다
    ///
    /// `title`로 넣은 문구에 적용된다. `attributedTitle`로 직접 넣은 문구는 이 값을 바꿔도 다시 만들지 않는다.
    /// 다만 `isEnabled`를 대입하면 라벨 폰트를 이 값으로 다시 넣는 기존 동작은 그대로다(폰트 속성 없이 넣은 `attributedTitle`이 이 폰트로 그려진다).
    public var titleFont: UIFont {
        get {
            return self.preset.font?.normal ?? .b3sb13
        }
        set {
            self.preset.font = ClickableUnitButtonFont.set(font: newValue)
            // 지금 보이는 문구가 title로 넣은 것일 때만 새 폰트로 다시 만든다
            if self.isPlainTitle == true, let title = self.title {
                self.title = title
            }
        }
    }
    
    /// 상하 여백. 기본값은 사이즈가 정한다
    ///
    /// 높이 제약 없이 쓰면 UIButton 기본 높이보다 작아지지는 않는다. 더 낮은 버튼은 높이 제약을 같이 건다.
    public var heightPadding: CGFloat {
        get {
            return self.preset.heightPadding ?? 0.0
        }
        set {
            self.preset.heightPadding = newValue
            self.contentContainerView.snp.updateConstraints {
                $0.top.bottom.equalToSuperview().inset(newValue)
            }
        }
    }
    
    /// 좌우 여백과 이미지·타이틀 간격. 기본값은 사이즈와 스타일이 정한다
    public var widthPadding: ClickableUnitButtonWidthPadding {
        get {
            return self.preset.widthPadding ?? ClickableUnitButtonWidthPadding(normal: 0.0, withImage: 0.0, internalSpacing: 4.0)
        }
        set {
            self.preset.widthPadding = newValue
            self.contentStackView.spacing = newValue.internalSpacing
            self.updateContentConstraints()
        }
    }
    
    /// 모서리 반경. nil이면 사이즈와 스타일이 정한 값을 쓴다
    public var cornerRadius: CGFloat? {
        didSet {
            self.applyCornerRadius()
        }
    }
    
    /// 지금 상태(비활성 > 선택 > 기본)에 맞는 색
    private var stateColor: ClickableUnitButtonColorSet? {
        guard self.isEnabled == true else { return self.preset.color?.disabled }
        if self.isSelected == true, let selected = self.preset.color?.selected {
            return selected
        }
        return self.preset.color?.normal
    }
    /// layoutSubviews 함수가 호출될 경우 중복 호출을 막기위해 값이 변할 경우에만 새로 그릴수 있도록 하기위해 사용하는 플레그값
    private var contentSize: CGSize = .zero
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        
        if let gradientBackgroundLayer = self.gradientBackgroundLayer {
            CATransaction.begin()
            CATransaction.setDisableActions(true)
            gradientBackgroundLayer.frame = self.bounds
            CATransaction.commit()
        }
        
        guard (self.contentSize == .zero || self.contentSize != self.bounds.size) else { return }
        self.contentSize = self.bounds.size
        self.applyCornerRadius()
    }
    
    private func applyCornerRadius() {
        let radius: CGFloat
        if let cornerRadius = self.cornerRadius {
            radius = cornerRadius
        } else if self.preset.cornerRadius == .normal {
            radius = self.preset.cornerRadius.radius(with: self.preset.buttonType)
        } else {
            radius = self.bounds.height / 2.0
        }
        self.setCornerRadius(radius, borderWidth: 1.0, borderColor: self.currentColor?.border)
    }

    /// 사이즈·스타일·색을 밖에서 넣어 만든다. 폰트·여백·모서리는 사이즈와 스타일이 정한 값으로 시작한다
    public init(size: ClickableUnitButton.Size, style: ClickableUnitButton.Style, color: ClickableUnitButtonColor) {
        var preset = ClickableUnitButton.ButtonPreset()
        preset.buttonType = size
        preset.heightPadding = size.heightPadding
        preset.widthPadding = style.buttonPadding.widthPadding(with: size)
        preset.font = ClickableUnitButtonFont.set(font: style.font(with: size))
        preset.color = color
        preset.cornerRadius = style.corner
        self.preset = preset
        
        super.init(frame: .zero)
        
        self.setUpContent()
    }
    
    private func setUpContent() {
        let preset = self.preset
        
        self.addSubview(self.contentContainerView)
        self.contentContainerView.then {
            $0.isUserInteractionEnabled = false
        }.snp.makeConstraints {
            $0.top.bottom.equalToSuperview().inset(preset.heightPadding ?? 0.0)
            $0.left.equalToSuperview().offset(preset.widthPadding?.normal ?? 0.0)
            $0.right.equalToSuperview().offset(-(preset.widthPadding?.normal ?? 0.0))
        }
        
        self.contentContainerView.addSubview(self.contentStackView)
        self.contentStackView.then {
            $0.axis = .horizontal
            $0.distribution = .fill
            $0.alignment = .center
            $0.spacing = preset.widthPadding?.internalSpacing ?? 4.0
            $0.setContentHuggingPriority(.defaultLow, for: .horizontal)
            $0.setContentCompressionResistancePriority(.required, for: .horizontal)
            $0.isUserInteractionEnabled = false
        }.snp.makeConstraints {
            $0.centerX.equalToSuperview()
            $0.top.bottom.equalToSuperview()
            $0.left.greaterThanOrEqualToSuperview()
            $0.right.lessThanOrEqualToSuperview()
        }
        
        self.contentStackView.addArrangedSubview(self.leftImageView)
        self.leftImageView.then {
            $0.isHidden = true
            $0.contentMode = .scaleAspectFill
        }.snp.makeConstraints {
            $0.size.equalTo(preset.buttonType.imageSize)
            $0.centerY.equalToSuperview()
        }
        
        self.contentStackView.addArrangedSubview(self.dealiTitleLabel)
        self.dealiTitleLabel.then {
            $0.numberOfLines = self.numberOfLines
            $0.lineBreakMode = .byTruncatingTail
            $0.textAlignment = .center
            $0.lineBreakMode = .byWordWrapping
            $0.setContentCompressionResistancePriority(.required, for: .vertical)
        }.snp.makeConstraints {
            $0.top.bottom.equalToSuperview()
        }
        
        self.contentStackView.addArrangedSubview(self.rightImageView)
        self.rightImageView.then {
            $0.isHidden = true
            $0.contentMode = .scaleAspectFill
        }.snp.makeConstraints {
            $0.size.equalTo(preset.buttonType.imageSize)
            $0.centerY.equalToSuperview()
        }
        
        self.updateColor(color: self.preset.color?.normal)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    /// 지금 상태 색의 그라데이션을 보인다. 그라데이션이 없는 색이면 숨기고, 같은 그라데이션이면 레이어를 다시 만들지 않는다
    private func updateGradient(_ gradient: GradientConfigurable?) {
        guard let gradient else {
            self.gradientBackgroundLayer?.isHidden = true
            return
        }
        
        if self.gradientBackgroundLayer == nil || self.isSameAsAppliedGradient(gradient) == false {
            self.gradientBackgroundLayer?.removeFromSuperlayer()
            self.gradientBackgroundLayer = self.setSystemGradient(gradient)
            self.appliedGradient = gradient
        }
        self.gradientBackgroundLayer?.isHidden = false
    }
    
    private func isSameAsAppliedGradient(_ gradient: GradientConfigurable) -> Bool {
        guard let applied = self.appliedGradient else { return false }
        return applied.colors == gradient.colors
            && applied.location == gradient.location
            && applied.startPoint == gradient.startPoint
            && applied.endPoint == gradient.endPoint
    }
    
    /// content 상태 업데이트
    private func updateContent(with color: ClickableUnitButtonColorSet? = nil) {
        if let color {
            self.updateColor(color: color)
        } else {
            self.updateColor(color: self.currentColor)
        }
        
        self.updateContentConstraints()
    }
    
    /// 상태에 따른 content 색상 변경
    private func updateColor(color: ClickableUnitButtonColorSet?) {
        guard let color else { return }
        
        let hadBorder = (self.currentColor?.border != nil)
        self.currentColor = color
        
        self.backgroundColor = color.background
        self.indicator.color = color.text
        
        if let borderColor = color.border {
            self.layer.borderColor = borderColor.cgColor
            self.layer.borderWidth = 1.0
        } else if hadBorder == true {
            // 테두리 있는 색에서 없는 색으로 바뀌면 직전에 그린 테두리를 지운다
            self.layer.borderWidth = 0.0
        }
        self.updateGradient(color.gradient)
        
        if let attributedText = self.dealiTitleLabel.attributedText {
            self.dealiTitleLabel.attributedText = NSMutableAttributedString(attributedString: attributedText).color(color.text)
        }
        
        if let leftImage = self.leftImage, leftImage.needOriginColor == false {
            self.leftImageView.image = leftImage.uiImage?.withTintColor(color.text)
        }
        if let rightImage = self.rightImage, rightImage.needOriginColor == false {
            self.rightImageView.image = rightImage.uiImage?.withTintColor(color.text)
        }
    }
    
    private func updateContentConstraints() {
        let leftPadding: CGFloat = (self.leftImage != nil ? self.preset.widthPadding?.withImage : self.preset.widthPadding?.normal) ?? 0.0
        let rightPadding: CGFloat = (self.rightImage != nil ? self.preset.widthPadding?.withImage : self.preset.widthPadding?.normal) ?? 0.0
        
        self.contentContainerView.snp.updateConstraints {
            $0.left.equalToSuperview().offset(leftPadding)
            $0.right.equalToSuperview().offset(-rightPadding)
        }
        
        // 전체 constraints에서 width constraint만 filter
        let widthconstraints = self.constraints.filter({ $0.firstAttribute.rawValue == 7 })
        // width constraints 제거
        self.removeConstraints(widthconstraints)
        // width constraint 다시 추가
        if self.isFixedSize == true || self.fixedWidth > 0.0 {
            self.widthAnchor.constraint(equalToConstant: (self.fixedWidth == 0.0 ? self.flexibleWidth : self.fixedWidth)).isActive = true
        } else {
            self.widthAnchor.constraint(greaterThanOrEqualToConstant: self.fixedWidth).isActive = true
        }
        
    }
    
    open func startIndicator() {
        self.singleImageView.alpha = 0.0
        self.contentStackView.alpha = 0.0
        self.addSubview(self.indicator)
        self.indicator.snp.remakeConstraints {
            $0.center.equalToSuperview()
        }
        self.indicator.startAnimating()
    }

    open func stopIndicator() {
        self.singleImageView.alpha = 1.0
        self.contentStackView.alpha = 1.0
        self.indicator.stopAnimating()
    }

}

extension ClickableUnitButton {
    public struct ButtonPreset {
        
        public enum ButtonType {
            case large
            case semiMedium
            case medium
            case small
            
            var imageSize: CGSize {
                switch self {
                case .large, .medium, .semiMedium:
                    return CGSize(width: 20.0, height: 20.0)
                case .small:
                    return CGSize(width: 16.0, height: 16.0)
                }
            }
            
            var heightPadding: CGFloat {
                switch self {
                case .large:
                    return 15.0
                case .medium:
                    return 13.0
                case .semiMedium:
                    return 10.0
                case .small:
                    return 7.0
                }
            }
        }
        
        public enum ButtonPadding {
            case normal
            case text
            
            public func widthPadding(with buttonType: ClickableUnitButton.ButtonPreset.ButtonType) -> ClickableUnitButtonWidthPadding {
                switch self {
                case .normal:
                    switch buttonType {
                    case .large, .medium:
                        return ClickableUnitButtonWidthPadding(normal: 20.0, withImage: 16.0, internalSpacing: 4.0)
                    case .semiMedium:
                        return ClickableUnitButtonWidthPadding(normal: 16.0, withImage: 12.0, internalSpacing: 4.0)
                    case .small:
                        return ClickableUnitButtonWidthPadding(normal: 12.0, withImage: 8.0, internalSpacing: 4.0)
                    }
                case .text:
                    return ClickableUnitButtonWidthPadding(normal: 16.0, withImage: 16.0, internalSpacing: 4.0)
                }
            }
            
        }
        
        public enum Corner {
            case normal
            case round
            
            public func radius(with buttonType: ClickableUnitButton.ButtonPreset.ButtonType) -> CGFloat {
                switch self {
                case .normal:
                    switch buttonType {
                    case .large, .medium, .semiMedium:
                        return 6.0
                    case .small:
                        return 4.0
                    }
                case .round:
                    return 0.0
                }
            }
        }
        
        public var buttonType: ButtonType = .large
        public var heightPadding: CGFloat?
        public var widthPadding: ClickableUnitButtonWidthPadding?
        public var font: ClickableUnitButtonFont?
        public var color: ClickableUnitButtonColor?
        public var cornerRadius: ClickableUnitButton.ButtonPreset.Corner = .normal
    }
}

// MARK: - Font
public struct ClickableUnitButtonFont {
    var normal: UIFont
    var disabled: UIFont
    
    static func set(font: UIFont) -> ClickableUnitButtonFont {
        return ClickableUnitButtonFont(normal: font, disabled: font)
    }
}

// MARK: - Color
public protocol ClickableUnitButtonColorConfig {
    var attribute: ClickableUnitButtonColor { get }
}

public struct ClickableUnitButtonColorSet {
    public var gradient: GradientConfigurable?
    public var background: UIColor
    public var text: UIColor
    public var border: UIColor?
    
    public init(gradient: GradientConfigurable? = nil, background: UIColor, text: UIColor, border: UIColor? = nil) {
        self.gradient = gradient
        self.background = background
        self.text = text
        self.border = border
    }
}

public struct ClickableUnitButtonColor {
    public var normal: ClickableUnitButtonColorSet
    public var disabled: ClickableUnitButtonColorSet
    /// 선택 상태 색. nil이면 isSelected여도 normal 색을 쓴다
    public var selected: ClickableUnitButtonColorSet?
    
    public init(normal: ClickableUnitButtonColorSet, disabled: ClickableUnitButtonColorSet, selected: ClickableUnitButtonColorSet? = nil) {
        self.normal = normal
        self.disabled = disabled
        self.selected = selected
    }
}

// MARK: - Padding
public struct ClickableUnitButtonWidthPadding {
    /// 이미지가 없는 경우 Padding
    public var normal: CGFloat
    /// 이미지가 있는 경우 Padding
    public var withImage: CGFloat
    /// 이미지와 타이틀 사이 spacing
    public var internalSpacing: CGFloat
    
    public init(normal: CGFloat, withImage: CGFloat, internalSpacing: CGFloat = 4.0) {
        self.normal = normal
        self.withImage = withImage
        self.internalSpacing = internalSpacing
    }
}

public protocol ClickableUnitButtonConfig {
    var font: ClickableUnitButtonFont { get }
    var buttonType: ClickableUnitButton.ButtonPreset.ButtonType { get }
    var buttonPadding: ClickableUnitButton.ButtonPreset.ButtonPadding { get }
    var cornerRadius: ClickableUnitButton.ButtonPreset.Corner { get }
}

// MARK: - Image
public struct ClickableImage {
    /// 이미지명
    var named: String
    /// 이미지 색상 유지?
    var needOriginColor: Bool = false // true = 이미지 색상 유지 / false = 상태마다 타이틀 생상과 동일
    var uiImage: UIImage?
    public init(named name: String, needOriginColor: Bool = false) {
        self.named = name
        self.needOriginColor = needOriginColor
        self.uiImage = UIImage(named: name)
    }
    public init(dealiIconName: String, needOriginColor: Bool = false) {
        self.named = dealiIconName
        self.needOriginColor = needOriginColor
        self.uiImage = UIImage.dealiIcon(named: dealiIconName)?.resize(CGSize(width: 16.0, height: 16.0))
    }
    public init(_ image: UIImage?, needOriginColor: Bool = false) {
        self.named = ""
        self.uiImage = image
        self.needOriginColor = needOriginColor
    }
}


#if canImport(SwiftUI) && DEBUG
import SwiftUI

struct ClickableButtonUnitViewPreview: PreviewProvider {
    static var testString = "김수한무거북이와 두루미"
    
    static var previews: some View {
        VStack(alignment: .leading) {

            Text("RadioButtonWithText")
//            UIViewPreview {
//                let radioButtonWithText = ClickableButtonUnitView()
//                
//
//                return radioButtonWithText
//            }
//            .padding(.bottom, 10.0)
//            
//            UIViewPreview {
//                let radioButtonWithText = DealiRadioButtonWithText()
//                radioButtonWithText.text = testString
//                radioButtonWithText.isSelected = true
//                radioButtonWithText.cannotDeselect = true
//                return radioButtonWithText
//            }
//            .padding(.bottom, 10.0)
//
//            UIViewPreview {
//                let radioButtonWithText = DealiRadioButtonWithText()
//                radioButtonWithText.text = testString
//                radioButtonWithText.attributedText = .init()
//                radioButtonWithText.isEnabled = false
//                return radioButtonWithText
//            }
        }
        .padding(10.0)
        .previewLayout(.sizeThatFits)
    }
}
#endif
