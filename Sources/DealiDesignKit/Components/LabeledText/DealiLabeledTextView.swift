//
//  DealiLabeledTextView.swift
//  DealiDesignKit
//
//  Created by Lee Chang Ho on 12/19/24.
//

import UIKit

final public class DealiLabeledTextView: UIView {
    
    private let style: DealiLabeledTextStyle
    
    /// 문구·불릿·번호·아이콘 색. 생성할 때 넣은 값을 나중에 바꿀 수 있다
    public var color: UIColor {
        didSet {
            self.applyAppearance()
        }
    }
    
    /// 문구 폰트. 기본값은 스타일이 정한다
    public var font: UIFont {
        didSet {
            self.applyAppearance()
        }
    }
    
    /// 앞 표시와 문구 사이 간격. 기본값은 스타일이 정한다
    public var itemSpacing: CGFloat {
        didSet {
            self.applyItemSpacing()
        }
    }
    
    /// 앞 표시 영역의 높이. 문구 첫 줄 가운데에 오도록 한 줄 높이에 맞추고, 아이콘(16)보다 작아지지 않게 한다
    private var leadingHeight: CGFloat {
        let lineHeight = self.font.dealiLineHeight
        return (self.style == .icon ? max(lineHeight, 16.0) : lineHeight)
    }
    
    private let labeledStackView = UIStackView()
    private lazy var bulletView = UIView()
    private lazy var iconImageView = UIImageView()
    private lazy var numberingLabel = UILabel()
    private let messageLabel = UILabel()
    
    /// message로 넣은 문구. attributedMessage로 넣으면 nil이 되고, 그 문구는 색·폰트를 바꿔도 호출한 쪽 속성을 유지한다
    private var message: String? {
        didSet {
            self.renderMessage()
        }
    }
    
    private var attributedMessage: NSMutableAttributedString? {
        didSet {
            self.messageLabel.attributedText = self.attributedMessage
        }
    }
    
    private var number: Int? {
        didSet {
            self.renderNumber()
        }
    }
    
    private var iconName: String? {
        didSet {
            self.renderIcon()
        }
    }
    
    /// 문구영역의 링크 텍스트를 탭했을때 호출되는 핸들러. 설정되어 있을때만 messageLabel에 탭 제스처가 연결된다
    private var textLinkHandler: ((String) -> Void)?
    private var messageLinkTapGesture: UITapGestureRecognizer?
    
    private var labeledCustomView: UIView? {
        didSet {
            guard let labeledCustomView = self.labeledCustomView else { return }
            self.labeledStackView.addArrangedSubview(labeledCustomView)
        }
    }
    
    /// DS에 정의된 프리셋으로 만든다. 스타일과 색은 프리셋이 정한 값으로 시작한다
    public convenience init(preset: DealiLabeledTextPreset) {
        self.init(style: preset.style, color: preset.textColor)
    }
    
    /// 스타일과 색을 밖에서 넣어 만든다. 폰트와 간격은 스타일이 정한 값으로 시작한다
    public init(style: DealiLabeledTextStyle, color: UIColor) {
        self.style = style
        self.color = color
        self.font = style.font
        self.itemSpacing = style.itemSpacing
        
        super.init(frame: .zero)
        
        self.addSubview(self.labeledStackView)
        self.labeledStackView.then {
            $0.axis = .horizontal
            $0.spacing = self.itemSpacing
            $0.alignment = .center
            $0.distribution = .fill
        }.snp.makeConstraints {
            $0.top.left.equalToSuperview()
            $0.height.equalTo(self.leadingHeight)
        }
        
        self.addSubview(self.messageLabel)
        self.messageLabel.then {
            $0.numberOfLines = 0
        }.snp.makeConstraints {
            $0.top.bottom.right.equalToSuperview()
            $0.left.equalTo(labeledStackView.snp.right).offset(self.itemSpacing)
        }
        
        switch self.style {
        case .bullet:
            self.labeledStackView.addArrangedSubview(self.bulletView)
            self.bulletView.then {
                $0.layer.cornerRadius = 1.5
                $0.layer.masksToBounds = true
                $0.backgroundColor = self.color
            }.snp.makeConstraints {
                $0.size.equalTo(CGSize(width: 3.0, height: 3.0))
            }
        case .number:
            self.labeledStackView.addArrangedSubview(self.numberingLabel)
            self.numberingLabel.snp.makeConstraints {
                $0.width.equalTo(0.0)
            }
        case .icon:
            self.labeledStackView.addArrangedSubview(self.iconImageView)
            self.iconImageView.snp.makeConstraints {
                $0.size.equalTo(CGSize(width: 16.0, height: 16.0))
            }
        default:
            break
        }
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func configure(model: DealiLabeledTextModel?) {
        guard let model = model else { return }
        
        if let message = model.message {
            self.message = message
        } else if let attributedMessage = model.attributedMessage {
            self.message = nil
            self.attributedMessage = attributedMessage
        }
        
        self.iconName = model.iconName
        self.number = model.number
        self.labeledCustomView = model.labeledCustomView
        self.textLinkHandler = model.textLinkHandler
        
        self.updateMessageLinkTapGesture()
    }
    
    private func renderMessage() {
        guard let message = self.message else { return }
        self.attributedMessage = NSMutableAttributedString(string: message)
            .font(self.font)
            .color(self.color)
            .alignment(.left)
            .setLineHeight()
    }
    
    private func renderNumber() {
        guard let number = self.number, self.style == .number else { return }
        let numberString = "\(number)."
        self.numberingLabel.attributedText = NSMutableAttributedString(string: numberString)
            .font(self.font)
            .color(self.color)
            .alignment(.left)
            .setLineHeight()
        self.numberingLabel.snp.updateConstraints {
            $0.width.equalTo(CGFloat(numberString.size(withAttributes: [.font: self.font]).width))
        }
    }
    
    private func renderIcon() {
        guard let iconName = self.iconName, self.style == .icon else { return }
        self.iconImageView.image = UIImage.dealiIcon(named: iconName)?.withTintColor(self.color).resize(CGSize(width: 16.0, height: 16.0))
    }
    
    /// 색·폰트가 바뀌면 이미 그린 문구와 앞 표시를 다시 그린다
    private func applyAppearance() {
        if self.style == .bullet {
            self.bulletView.backgroundColor = self.color
        }
        self.renderMessage()
        self.renderNumber()
        self.renderIcon()
        // 앞 표시는 첫 줄 가운데에 오도록 문구 한 줄 높이에 맞춘다
        self.labeledStackView.snp.updateConstraints {
            $0.height.equalTo(self.leadingHeight)
        }
    }
    
    private func applyItemSpacing() {
        self.labeledStackView.spacing = self.itemSpacing
        self.messageLabel.snp.updateConstraints {
            $0.left.equalTo(self.labeledStackView.snp.right).offset(self.itemSpacing)
        }
        self.setNeedsLayout()
    }
    
    /// textLinkHandler 유무에 따라 messageLabel의 탭 제스처를 연결하거나 해제한다. configure를 다시 호출해도 제스처가 중복 등록되지 않는다
    private func updateMessageLinkTapGesture() {
        if self.textLinkHandler != nil {
            guard self.messageLinkTapGesture == nil else { return }
            
            let messageLinkTapGesture = UITapGestureRecognizer(target: self, action: #selector(self.messageLabelDidTap(_:)))
            messageLinkTapGesture.delegate = self
            self.messageLabel.isUserInteractionEnabled = true
            self.messageLabel.addGestureRecognizer(messageLinkTapGesture)
            self.messageLinkTapGesture = messageLinkTapGesture
        } else {
            guard let messageLinkTapGesture = self.messageLinkTapGesture else { return }
            
            self.messageLabel.removeGestureRecognizer(messageLinkTapGesture)
            self.messageLabel.isUserInteractionEnabled = false
            self.messageLinkTapGesture = nil
        }
    }
    
    @objc private func messageLabelDidTap(_ gesture: UITapGestureRecognizer) {
        guard let linkText = self.messageLabel.tappedLinkText(at: gesture.location(in: self.messageLabel)) else { return }
        
        self.textLinkHandler?(linkText)
    }
    
    /// 링크 지점을 탭했을때만 제스처를 인식한다. 링크가 아닌 지점은 상위 뷰(셀 선택 등)가 터치를 받아야 한다
    func shouldRecognizeMessageLinkTap(at point: CGPoint) -> Bool {
        return self.messageLabel.tappedLinkText(at: point) != nil
    }
    
    public convenience init(preset: DealiLabeledTextPreset, model: DealiLabeledTextModel) {
        self.init(preset: preset)
        self.configure(model: model)
    }
    
    public convenience init(style: DealiLabeledTextStyle, color: UIColor, model: DealiLabeledTextModel) {
        self.init(style: style, color: color)
        self.configure(model: model)
    }
}

extension DealiLabeledTextView: UIGestureRecognizerDelegate {
    public func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        guard gestureRecognizer === self.messageLinkTapGesture else { return true }
        
        return self.shouldRecognizeMessageLinkTap(at: touch.location(in: self.messageLabel))
    }
}
