//
//  DealiTag.swift
//
//
//  Created by 박경우 on 12/7/23.
//

import UIKit
import Then
import SnapKit

public final class DealiTag: UIView {

    public override var intrinsicContentSize: CGSize {
        self.titleLabel.sizeToFit()
        let height = self.size.layoutMetrics.height
        if self.showsIconArea {
            return CGSize(width: height, height: height)
        }

        var width = self.titleLabel.frame.width + self.resolvedWidthPadding * 2
        if self.showsLeftIconArea {
            width += self.size.iconDimension
        }
        if self.showsRightIconArea {
            width += self.size.iconDimension
        }
        return CGSize(width: width, height: height)
    }

    public var text: String? {
        didSet {
            self.titleLabel.text = text
            self.invalidateIntrinsicContentSize()
        }
    }

    /// 좌측 아이콘.
    public var leftIcon: UIImage? {
        didSet {
            self.refreshIcons()
        }
    }

    /// 우측 아이콘.
    public var rightIcon: UIImage? {
        didSet {
            self.refreshIcons()
        }
    }

    /// 단독 아이콘. 설정 시 leftIcon/rightIcon과 text 대신 아이콘만 표시합니다.
    public var icon: UIImage? {
        didSet {
            self.refreshIcons()
        }
    }

    /// 지정하면 사이즈와 색을 이 타입의 값으로 맞춘다
    @available(*, deprecated, message: "생성할 때 DealiTag(type:) 또는 DealiTag(size:color:)로 넣고, 생성 뒤에는 color·size로 바꿉니다.")
    public var type: EType {
        get {
            return self.currentType
        }
        set {
            self.applyType(newValue)
        }
    }

    /// 마지막으로 넣은 타입. color·size를 따로 바꿔도 이 값은 그대로다
    private var currentType: EType = .tagFilledLarge01

    /// 크기. 높이와 아이콘 크기, 그리고 폰트·좌우 여백·모서리의 기본값을 정한다
    public var size: ESize = .large {
        didSet {
            guard self.isConfiguring == false else { return }
            self.applyStyle()
        }
    }

    /// 색. 생성할 때 넣은 값을 나중에 바꿀 수 있다
    public var color: DealiTagColor = EType.tagFilledLarge01.color {
        didSet {
            guard self.isConfiguring == false else { return }
            self.applyStyle()
        }
    }

    /// 타이틀 폰트. nil이면 사이즈가 정한 값을 쓴다
    public var titleFont: UIFont? {
        didSet {
            self.applyStyle()
        }
    }

    /// 좌우 여백. nil이면 사이즈가 정한 값을 쓴다
    public var widthPadding: CGFloat? {
        didSet {
            self.applyStyle()
        }
    }

    /// 모서리 반경. nil이면 사이즈가 정한 값을 쓴다
    public var cornerRadius: CGFloat? {
        didSet {
            self.applyStyle()
        }
    }

    /// 사이즈와 색을 함께 바꾸는 동안 스타일을 한 번만 적용하기 위한 플래그
    private var isConfiguring: Bool = false

    private var resolvedWidthPadding: CGFloat {
        return self.widthPadding ?? self.size.layoutMetrics.padding
    }

    /// 아이콘 이미지와 컨테이너 사이 여백. 기본값 0이면 아이콘이 컨테이너를 꽉 채운다. 외부에서 값을 지정해 여백을 줄 수 있다.
    public var iconImageInset: CGFloat = 0.0 {
        didSet {
            self.refreshIcons()
        }
    }

    private var showsLeftIconArea: Bool {
        self.icon == nil && self.leftIcon != nil
    }

    private var showsRightIconArea: Bool {
        self.icon == nil && self.rightIcon != nil
    }

    private var showsIconArea: Bool {
        self.icon != nil
    }

    private let contentStackView = UIStackView()
    private let iconContainer = UIView()
    private let iconImageView = UIImageView()
    private let leftIconContainer = UIView()
    private let leftIconImageView = UIImageView()
    private let rightIconContainer = UIView()
    private let rightIconImageView = UIImageView()
    private let titleLabel = UILabel()

    /// 사이즈와 색을 밖에서 넣어 만든다. 폰트·좌우 여백·모서리는 사이즈가 정한 값으로 시작한다
    public convenience init(size: ESize, color: DealiTagColor) {
        self.init(frame: .zero)
        self.configure(size: size, color: color)
    }

    /// DS에 정의된 타입을 넣어 만든다. 사이즈와 색은 타입이 정한 값으로 시작한다
    public convenience init(type: EType) {
        self.init(frame: .zero)
        self.applyType(type)
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        self.do {
            $0.layer.cornerRadius = 4.0
            $0.clipsToBounds = true
        }
        self.setUpIcons()
        self.addSubview(self.contentStackView)
        self.contentStackView.do {
            $0.axis = .horizontal
            $0.alignment = .center
            $0.spacing = 0.0
            $0.isLayoutMarginsRelativeArrangement = true
        }
        self.contentStackView.addArrangedSubview(self.iconContainer)
        self.contentStackView.addArrangedSubview(self.leftIconContainer)
        self.contentStackView.addArrangedSubview(self.titleLabel)
        self.contentStackView.addArrangedSubview(self.rightIconContainer)

        self.titleLabel.do {
            $0.textAlignment = .center
        }

        self.initTag()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func initTag() {
        self.applyType(.tagFilledLarge02)
    }

    private func applyType(_ type: EType) {
        self.currentType = type
        self.configure(size: type.layoutSizeCategory, color: type.color)
    }

    private func setUpIcons() {
        self.iconContainer.addSubview(self.iconImageView)
        self.iconImageView.then {
            $0.contentMode = .scaleAspectFit
            $0.clipsToBounds = true
        }.snp.makeConstraints {
            $0.center.equalToSuperview()
            $0.width.height.equalTo(0)
        }

        self.leftIconContainer.addSubview(self.leftIconImageView)
        self.leftIconImageView.then {
            $0.contentMode = .scaleAspectFit
            $0.clipsToBounds = true
        }.snp.makeConstraints {
            $0.center.equalToSuperview()
            $0.width.height.equalToSuperview().inset(self.iconImageInset)
        }

        self.rightIconContainer.addSubview(self.rightIconImageView)
        self.rightIconImageView.then {
            $0.contentMode = .scaleAspectFit
            $0.clipsToBounds = true
        }.snp.makeConstraints {
            $0.center.equalToSuperview()
            $0.width.height.equalToSuperview().inset(self.iconImageInset)
        }

        self.iconContainer.snp.makeConstraints {
            $0.width.height.equalTo(0)
        }
        self.leftIconContainer.snp.makeConstraints {
            $0.width.height.equalTo(0)
        }
        self.rightIconContainer.snp.makeConstraints {
            $0.width.height.equalTo(0)
        }
    }

    private func configure(size: ESize, color: DealiTagColor) {
        self.isConfiguring = true
        self.size = size
        self.color = color
        self.isConfiguring = false
        self.applyStyle()
    }

    private func applyStyle() {
        let size = self.size.layoutMetrics
        let category = self.size
        let color = self.color
        let iconDimension = category.iconDimension
        let gap = category.iconTextSpacing

        self.titleLabel.font = self.titleFont ?? category.font
        self.titleLabel.textColor = color.text
        self.setCornerRadius(self.cornerRadius ?? size.cornerRadius)

        self.backgroundColor = color.background
        if let borderColor = color.border {
            self.layer.borderColor = borderColor.cgColor
            self.layer.borderWidth = 1.0
        } else {
            self.layer.borderWidth = 0.0
        }

        self.contentStackView.spacing = gap
        self.updateContentLayoutMargins()

        self.contentStackView.snp.remakeConstraints {
            $0.centerY.equalToSuperview()
            $0.left.right.equalToSuperview()
            $0.height.equalTo(size.height)
        }

        self.titleLabel.snp.remakeConstraints {
            $0.height.equalTo(size.height)
        }

        let showIcon = self.showsIconArea
        let showLeftIcon = self.showsLeftIconArea
        let showRightIcon = self.showsRightIconArea
        self.iconContainer.isHidden = !showIcon
        self.leftIconContainer.isHidden = !showLeftIcon
        self.rightIconContainer.isHidden = !showRightIcon
        self.titleLabel.isHidden = showIcon

        self.iconContainer.snp.updateConstraints {
            $0.width.height.equalTo(showIcon ? iconDimension : 0)
        }

        self.leftIconContainer.snp.updateConstraints {
            $0.width.height.equalTo(showLeftIcon ? iconDimension : 0)
        }
        self.rightIconContainer.snp.updateConstraints {
            $0.width.height.equalTo(showRightIcon ? iconDimension : 0)
        }

        self.refreshIcons()
        self.invalidateIntrinsicContentSize()
    }

    private func updateContentLayoutMargins() {
        let widthPadding = self.resolvedWidthPadding
        let category = self.size
        let gap = category.iconTextSpacing
        if self.showsIconArea {
            let padding = category.iconOnlyPadding
            self.contentStackView.layoutMargins = UIEdgeInsets(
                top: padding,
                left: padding,
                bottom: padding,
                right: padding
            )
            return
        }

        let leftPadding = max(0, widthPadding - (self.showsLeftIconArea ? gap : 0))
        let rightPadding = max(0, widthPadding - (self.showsRightIconArea ? gap : 0))
        self.contentStackView.layoutMargins = UIEdgeInsets(
            top: 0,
            left: leftPadding,
            bottom: 0,
            right: rightPadding
        )
    }

    private func refreshIcons() {
        let color = self.color
        let category = self.size
        let iconDimension = category.iconDimension
        let iconInset = self.iconImageInset

        let showIcon = self.showsIconArea
        let showLeftIcon = self.showsLeftIconArea
        let showRightIcon = self.showsRightIconArea

        self.iconContainer.isHidden = !showIcon
        self.leftIconContainer.isHidden = !showLeftIcon
        self.rightIconContainer.isHidden = !showRightIcon
        self.titleLabel.isHidden = showIcon
        self.updateContentLayoutMargins()

        if let img = self.icon {
            self.iconImageView.image = img.withRenderingMode(.alwaysTemplate)
            self.iconImageView.tintColor = color.text
            self.iconImageView.isHidden = false
        } else {
            self.iconImageView.image = nil
            self.iconImageView.isHidden = true
        }

        if let img = self.leftIcon {
            self.leftIconImageView.image = img.withRenderingMode(.alwaysTemplate)
            self.leftIconImageView.tintColor = color.text
            self.leftIconImageView.isHidden = false
        } else {
            self.leftIconImageView.image = nil
            self.leftIconImageView.isHidden = true
        }

        if let img = self.rightIcon {
            self.rightIconImageView.image = img.withRenderingMode(.alwaysTemplate)
            self.rightIconImageView.tintColor = color.text
            self.rightIconImageView.isHidden = false
        } else {
            self.rightIconImageView.image = nil
            self.rightIconImageView.isHidden = true
        }

        self.iconImageView.snp.remakeConstraints {
            $0.center.equalToSuperview()
            $0.width.height.equalTo(showIcon ? iconDimension : 0)
        }
        self.leftIconImageView.snp.remakeConstraints {
            $0.center.equalToSuperview()
            $0.width.height.equalToSuperview().inset(iconInset)
        }
        self.rightIconImageView.snp.remakeConstraints {
            $0.center.equalToSuperview()
            $0.width.height.equalToSuperview().inset(iconInset)
        }

        self.iconContainer.snp.updateConstraints {
            $0.width.height.equalTo(showIcon ? iconDimension : 0)
        }
        self.leftIconContainer.snp.updateConstraints {
            $0.width.height.equalTo(showLeftIcon ? iconDimension : 0)
        }
        self.rightIconContainer.snp.updateConstraints {
            $0.width.height.equalTo(showRightIcon ? iconDimension : 0)
        }

        self.invalidateIntrinsicContentSize()
    }

}

public extension DealiTag {
    enum ESize: String, CaseIterable {
        case large
        case medium
        case semiMedium
        case small

        public struct LayoutMetrics {
            public var height: CGFloat
            public var padding: CGFloat
            public var cornerRadius: CGFloat

            public init(height: CGFloat, padding: CGFloat, cornerRadius: CGFloat = 4.0) {
                self.height = height
                self.padding = padding
                self.cornerRadius = cornerRadius
            }
        }

        public var layoutMetrics: LayoutMetrics {
            switch self {
            case .large:
                return LayoutMetrics(height: 28.0, padding: 8.0)
            case .medium:
                return LayoutMetrics(height: 26.0, padding: 8.0)
            case .semiMedium:
                return LayoutMetrics(height: 22.0, padding: 6.0)
            case .small:
                return LayoutMetrics(height: 16.0, padding: 4.0, cornerRadius: 3.0)
            }
        }

        public var font: UIFont {
            switch self {
            case .large:
                return .b2sb14
            case .medium, .semiMedium:
                return .b4sb12
            case .small:
                return .c1sb10
            }
        }

        public var iconDimension: CGFloat {
            switch self {
            case .large:
                return 20.0
            case .medium, .semiMedium:
                return 16.0
            case .small:
                return 12.0
            }
        }

        public var iconTextSpacing: CGFloat {
            2.0
        }

        public var iconOnlyPadding: CGFloat {
            (self.layoutMetrics.height - self.iconDimension) / 2
        }
    }

    enum EType: String {
        /// Background:Pink/Text:Pink
        case tagFilledLarge01
        /// Background:Blue/Text:Blue
        case tagFilledLarge02
        /// Background:Orange/Text:Orange
        case tagFilledLarge03
        /// Background:Gray/Text:Gray
        case tagFilledLarge04
        /// Background:Dark/Text:White
        case tagFilledLarge05
        /// Background:White/Text:Pink/Border:Pink
        case tagOutlineLarge01
        /// Background:White/Text:Blue/Border:Blue
        case tagOutlineLarge02
        /// Background:White/Text:Orange/Border:Orange
        case tagOutlineLarge03
        /// Background:White/Text:Gray/Border:Gray
        case tagOutlineLarge04
        /// Background:White/Text:Dark/Border:Gray
        case tagOutlineLarge05
        /// Background:Clear/Text:Dark
        case tagTextLarge05
        /// Background:Pink/Text:Pink
        case tagFilledMedium01
        /// Background:Blue/Text:Blue
        case tagFilledMedium02
        /// Background:Orange/Text:Orange
        case tagFilledMedium03
        /// Background:Gray/Text:Gray
        case tagFilledMedium04
        /// Background:Dark/Text:White
        case tagFilledMedium05
        /// Background:White/Text:Pink/Border:Pink
        case tagOutlineMedium01
        /// Background:White/Text:Blue/Border:Blue
        case tagOutlineMedium02
        /// Background:White/Text:Orange/Border:Orange
        case tagOutlineMedium03
        /// Background:White/Text:Gray/Border:Gray
        case tagOutlineMedium04
        /// Background:White/Text:Dark/Border:Gray
        case tagOutlineMedium05
        /// Background:White/Text:Dark
        case tagTextMedium05
        /// Background:Pink/Text:Pink
        case tagFilledSemiMedium01
        /// Background:Blue/Text:Blue
        case tagFilledSemiMedium02
        /// Background:Orange/Text:Orange
        case tagFilledSemiMedium03
        /// Background:Gray/Text:Gray
        case tagFilledSemiMedium04
        /// Background:Dark/Text:White
        case tagFilledSemiMedium05
        /// Background:White/Text:Pink/Border:Pink
        case tagOutlineSemiMedium01
        /// Background:White/Text:Blue/Border:Blue
        case tagOutlineSemiMedium02
        /// Background:White/Text:Orange/Border:Orange
        case tagOutlineSemiMedium03
        /// Background:White/Text:Gray/Border:Gray
        case tagOutlineSemiMedium04
        /// Background:White/Text:Dark/Border:Gray
        case tagOutlineSemiMedium05
        /// Background:White/Text:Dark
        case tagTextSemiMedium05
        /// Background:Pink/Text:Pink
        case tagFilledSmall01
        /// Background:Blue/Text:Blue
        case tagFilledSmall02
        /// Background:Orange/Text:Orange
        case tagFilledSmall03
        /// Background:Gray/Text:Gray
        case tagFilledSmall04
        /// Background:Dark/Text:White
        case tagFilledSmall05
        /// Background:White/Text:Pink/Border:Pink
        case tagOutlineSmall01
        /// Background:White/Text:Blue/Border:Blue
        case tagOutlineSmall02
        /// Background:White/Text:Orange/Border:Orange
        case tagOutlineSmall03
        /// Background:White/Text:Gray/Border:Gray
        case tagOutlineSmall04
        /// Background:White/Text:Dark/Border:Gray
        case tagOutlineSmall05
        /// Background:White/Text:Dark
        case tagTextSmall05

        public var layoutSizeCategory: ESize {
            Self.layoutSizeCategory(forTypeName: rawValue)
        }

        private static func layoutSizeCategory(forTypeName name: String) -> ESize {
            if name.contains("Large") { return ESize.large }
            if name.contains("SemiMedium") { return ESize.semiMedium }
            if name.contains("Medium") { return ESize.medium }
            if name.contains("Small") { return ESize.small }
            return .small
        }

        public enum Style {
            case filled
            case outline
            case text
        }

        public init?(size: ESize, outline: Bool, variant: Int) {
            self.init(size: size, style: outline ? .outline : .filled, variant: variant)
        }

        public init?(size: ESize, style: Style, variant: Int) {
            guard (1...5).contains(variant) else { return nil }
            let sizeSegment: String
            switch size {
            case .large:
                sizeSegment = "Large"
            case .medium:
                sizeSegment = "Medium"
            case .semiMedium:
                sizeSegment = "SemiMedium"
            case .small:
                sizeSegment = "Small"
            }
            let styleSegment: String
            switch style {
            case .filled:
                styleSegment = "Filled"
            case .outline:
                styleSegment = "Outline"
            case .text:
                styleSegment = "Text"
            }
            let rawValue = "tag\(styleSegment)\(sizeSegment)0\(variant)"
            self.init(rawValue: rawValue)
        }

        public var font: UIFont {
            self.layoutSizeCategory.font
        }

        public struct DealiTagSize {
            public var height: CGFloat
            public var padding: CGFloat
            public var cornerRadius: CGFloat

            public init(height: CGFloat, padding: CGFloat, cornerRadius: CGFloat = 4.0) {
                self.height = height
                self.padding = padding
                self.cornerRadius = cornerRadius
            }
        }

        public var size: DealiTagSize {
            let m = self.layoutSizeCategory.layoutMetrics
            return DealiTagSize(height: m.height, padding: m.padding, cornerRadius: m.cornerRadius)
        }

        public var color: DealiTagColor {
            let name = self.rawValue
            let number = Int(name.suffix(2))

            if name.contains("Filled") == true {
                switch number {
                case 1:
                    return DealiTagColor(background: .primary03, text: .primary01)
                case 2:
                    return DealiTagColor(background: .secondary03, text: .secondary01)
                case 3:
                    return DealiTagColor(background: .secondary06, text: .secondary04)
                case 4:
                    return DealiTagColor(background: .g10, text: .g80)
                default: // 5
                    return DealiTagColor(background: .g10, text: .g100)
                }
            } else if name.contains("Outline") == true {
                switch number {
                case 1:
                    return DealiTagColor(background: .primary04, text: .primary01, border: .primary01)
                case 2:
                    return DealiTagColor(background: .primary04, text: .secondary01, border: .secondary01)
                case 3:
                    return DealiTagColor(background: .primary04, text: .secondary04, border: .secondary04)
                case 4:
                    return DealiTagColor(background: .primary04, text: .g80, border: .g20)
                default: // 5
                    return DealiTagColor(background: .primary04, text: .g100, border: .g20)
                }
            } else {
                // Text 타입은 Large만 배경이 없고, 나머지 크기는 흰 배경이다
                let backgroundColor: UIColor = self.layoutSizeCategory == .large ? .clear : .primary04
                return DealiTagColor(background: backgroundColor, text: .g100)
            }
        }
    }

}

/**
 설명: 태그 색. 배경·글자·테두리 색을 묶어 태그에 넣는다
 */
public struct DealiTagColor {
    public var background: UIColor
    public var text: UIColor
    /// nil이면 테두리를 그리지 않는다
    public var border: UIColor?

    public init(background: UIColor, text: UIColor, border: UIColor? = nil) {
        self.background = background
        self.text = text
        self.border = border
    }
}
