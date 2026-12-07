//
//  DealiLabeledTextInjectionTests.swift
//  DealiDesignKit
//
//  Created by 이창호 on 12/7/26.
//

import XCTest
@testable import DealiDesignKit

/**
 설명: 스타일·색을 밖에서 넣어 만드는 LabeledText의 기본값과 값 변경 검증
 */
final class DealiLabeledTextInjectionTests: XCTestCase {

    private let presets: [DealiLabeledTextPreset] = [
        .labeledTextBullet01, .labeledTextBullet02,
        .labeledTextNumber01, .labeledTextNumber02,
        .labeledTextIcon01, .labeledTextIcon02,
        .labeledTextCustom01, .labeledTextCustom02
    ]

    /// DealiLabeledTextView의 직속 subview중 messageLabel만 UILabel이다
    private func messageLabel(in view: DealiLabeledTextView) -> UILabel? {
        return view.subviews.compactMap { $0 as? UILabel }.first
    }

    private func messageAttribute<T>(_ key: NSAttributedString.Key, in view: DealiLabeledTextView) -> T? {
        return self.messageLabel(in: view)?.attributedText?.attribute(key, at: 0, effectiveRange: nil) as? T
    }

    /// 앞 표시(불릿·번호·아이콘)가 들어가는 스택. messageLabel 왼쪽에 놓인다
    private func leadingStackView(in view: DealiLabeledTextView) -> UIStackView? {
        return view.subviews.compactMap { $0 as? UIStackView }.first
    }

    func testPresetKeepsItsStyleColorFontAndSpacing() {
        let expected: [(DealiLabeledTextStyle, UIColor, CGFloat)] = [
            (.bullet, .g80, 8.0), (.bullet, .g100, 8.0),
            (.number, .g80, 4.0), (.number, .g100, 4.0),
            (.icon, .g80, 8.0), (.icon, .g100, 8.0),
            (.custom, .g80, 8.0), (.custom, .g100, 8.0)
        ]

        for (preset, (style, color, spacing)) in zip(self.presets, expected) {
            XCTAssertEqual(preset.style, style, "\(preset)")

            let view = DealiLabeledTextView(preset: preset, model: DealiLabeledTextModel(message: "문구", iconName: "ic_info", number: 1))
            XCTAssertEqual(view.color, color, "\(preset)")
            XCTAssertEqual(view.font, .b3r13, "\(preset)")
            XCTAssertEqual(view.itemSpacing, spacing, "\(preset)")
            XCTAssertEqual(self.messageAttribute(.foregroundColor, in: view), color, "\(preset)")
            XCTAssertEqual(self.messageAttribute(.font, in: view), UIFont.b3r13, "\(preset)")
        }
    }

    func testInitAppliesStyleDefaultsAndColor() {
        let view = DealiLabeledTextView(style: .bullet, color: .secondary07, model: DealiLabeledTextModel(message: "문구"))

        XCTAssertEqual(view.font, .b3r13)
        XCTAssertEqual(view.itemSpacing, 8.0)
        XCTAssertEqual(self.messageAttribute(.foregroundColor, in: view), UIColor.secondary07)
        XCTAssertEqual(self.leadingStackView(in: view)?.arrangedSubviews.first?.backgroundColor, .secondary07, "불릿도 같은 색이다")
    }

    func testColorAndFontCanBeChangedAfterInit() {
        let view = DealiLabeledTextView(style: .bullet, color: .g80, model: DealiLabeledTextModel(message: "문구"))

        view.color = .secondary07
        view.font = .b2sb14

        XCTAssertEqual(self.messageAttribute(.foregroundColor, in: view), UIColor.secondary07)
        XCTAssertEqual(self.messageAttribute(.font, in: view), UIFont.b2sb14)
        XCTAssertEqual(self.leadingStackView(in: view)?.arrangedSubviews.first?.backgroundColor, .secondary07)
    }

    func testNumberFollowsColorChange() {
        let view = DealiLabeledTextView(style: .number, color: .g80, model: DealiLabeledTextModel(message: "문구", number: 3))

        view.color = .secondary07

        let numberLabel = self.leadingStackView(in: view)?.arrangedSubviews.first as? UILabel
        XCTAssertEqual(numberLabel?.attributedText?.string, "3.")
        XCTAssertEqual(numberLabel?.attributedText?.attribute(.foregroundColor, at: 0, effectiveRange: nil) as? UIColor, .secondary07)
    }

    /// attributedMessage로 넣은 문구는 색을 바꿔도 호출한 쪽 속성을 유지한다
    func testAttributedMessageKeepsCallerAttributes() {
        let attributed = NSMutableAttributedString(string: "문구").font(.b3r13).color(.primary01)
        let view = DealiLabeledTextView(style: .bullet, color: .g80, model: DealiLabeledTextModel(attributedMessage: attributed))

        view.color = .secondary07

        XCTAssertEqual(self.messageAttribute(.foregroundColor, in: view), UIColor.primary01)
    }

    /// 앞 표시 영역은 문구 한 줄 높이를 따라가고, 아이콘 스타일은 아이콘(16)보다 작아지지 않는다
    func testLeadingHeightFollowsFont() throws {
        let bullet = DealiLabeledTextView(style: .bullet, color: .g80, model: DealiLabeledTextModel(message: "문구"))
        XCTAssertEqual(self.leadingHeightConstant(in: bullet), UIFont.b3r13.dealiLineHeight)

        bullet.font = .sh2sb18
        XCTAssertEqual(self.leadingHeightConstant(in: bullet), UIFont.sh2sb18.dealiLineHeight)
        XCTAssertNotEqual(UIFont.sh2sb18.dealiLineHeight, UIFont.b3r13.dealiLineHeight)

        let icon = DealiLabeledTextView(style: .icon, color: .g80, model: DealiLabeledTextModel(message: "문구", iconName: "ic_info"))
        icon.font = .c1sb10
        XCTAssertLessThan(UIFont.c1sb10.dealiLineHeight, 16.0)
        XCTAssertEqual(self.leadingHeightConstant(in: icon), 16.0)
    }

    private func leadingHeightConstant(in view: DealiLabeledTextView) -> CGFloat? {
        guard let stackView = self.leadingStackView(in: view) else { return nil }
        return stackView.constraints.first { $0.firstItem === stackView && $0.firstAttribute == .height && $0.secondItem == nil }?.constant
    }

    func testItemSpacingCanBeChangedAfterInit() throws {
        let view = DealiLabeledTextView(style: .bullet, color: .g80, model: DealiLabeledTextModel(message: "문구"))
        view.frame = CGRect(x: 0.0, y: 0.0, width: 320.0, height: 40.0)
        view.layoutIfNeeded()
        let baseLeft = try XCTUnwrap(self.messageLabel(in: view)).frame.minX

        view.itemSpacing = 12.0
        view.layoutIfNeeded()

        XCTAssertEqual(try XCTUnwrap(self.messageLabel(in: view)).frame.minX, baseLeft + 4.0, accuracy: 0.01)
    }

    func testGroupAppliesInjectedValuesToItems() {
        let group = DealiLabeledTextGroupView(style: .bullet, color: .secondary07)
        group.configure(modelArray: [DealiLabeledTextModel(message: "첫째"), DealiLabeledTextModel(message: "둘째")])

        let items = self.itemViews(in: group)
        XCTAssertEqual(items.count, 2)
        XCTAssertTrue(items.allSatisfy { $0.color == .secondary07 })

        group.color = .g100
        group.font = .b2sb14
        group.itemSpacing = 12.0
        XCTAssertTrue(items.allSatisfy { $0.color == .g100 && $0.font == .b2sb14 && $0.itemSpacing == 12.0 })

        // 다시 configure해도 바꾼 값이 새 항목에 적용된다
        group.configure(modelArray: [DealiLabeledTextModel(message: "셋째")])
        let next = self.itemViews(in: group)
        XCTAssertEqual(next.count, 1)
        XCTAssertTrue(next.allSatisfy { $0.color == .g100 && $0.font == .b2sb14 && $0.itemSpacing == 12.0 })
    }

    func testGroupTitleColorAndFontCanBeChanged() throws {
        let group = DealiLabeledTextGroupView(style: .bullet, color: .g80)
        group.title = "타이틀"
        let titleLabel = try XCTUnwrap(self.labels(in: group).first { $0.attributedText?.string == "타이틀" })
        XCTAssertEqual(titleLabel.attributedText?.attribute(.foregroundColor, at: 0, effectiveRange: nil) as? UIColor, .g100)
        XCTAssertEqual(titleLabel.attributedText?.attribute(.font, at: 0, effectiveRange: nil) as? UIFont, .b3sb13)

        group.titleColor = .secondary07
        group.titleFont = .b2sb14

        XCTAssertEqual(titleLabel.attributedText?.attribute(.foregroundColor, at: 0, effectiveRange: nil) as? UIColor, .secondary07)
        XCTAssertEqual(titleLabel.attributedText?.attribute(.font, at: 0, effectiveRange: nil) as? UIFont, .b2sb14)

        // 타이틀이 없는 묶음은 색·폰트를 바꿔도 타이틀 영역이 나타나지 않는다
        let noTitleGroup = DealiLabeledTextGroupView(style: .bullet, color: .g80)
        noTitleGroup.titleColor = .secondary07
        let hiddenTitleLabel = try XCTUnwrap(self.labels(in: noTitleGroup).first)
        XCTAssertNil(hiddenTitleLabel.attributedText)
        XCTAssertEqual(hiddenTitleLabel.superview?.isHidden, true)
    }

    func testGroupInitAppliesTitleValues() throws {
        let title = DealiLabeledTextTitle(text: "타이틀", imageName: "ic_info", color: .secondary07, font: .b2sb14)
        let group = DealiLabeledTextGroupView(style: .bullet, color: .g80, title: title)

        XCTAssertEqual(group.title, "타이틀")
        XCTAssertEqual(group.titleImageName, "ic_info")
        let titleLabel = try XCTUnwrap(self.labels(in: group).first { $0.attributedText?.string == "타이틀" })
        XCTAssertEqual(titleLabel.attributedText?.attribute(.foregroundColor, at: 0, effectiveRange: nil) as? UIColor, .secondary07)
        XCTAssertEqual(titleLabel.attributedText?.attribute(.font, at: 0, effectiveRange: nil) as? UIFont, .b2sb14)
        XCTAssertEqual(titleLabel.superview?.isHidden, false, "타이틀을 넣으면 타이틀 영역이 보인다")

        // 타이틀을 넣지 않으면 기본값으로 시작한다
        let plain = DealiLabeledTextGroupView(style: .bullet, color: .g80)
        XCTAssertNil(plain.title)
        XCTAssertEqual(plain.titleColor, .g100)
        XCTAssertEqual(plain.titleFont, .b3sb13)

        // 문구만 넣은 타이틀은 색·폰트가 기본값이다
        let textOnly = DealiLabeledTextGroupView(style: .bullet, color: .g80, title: DealiLabeledTextTitle(text: "문구만"))
        XCTAssertEqual(textOnly.title, "문구만")
        XCTAssertNil(textOnly.titleImageName)
        XCTAssertEqual(textOnly.titleColor, .g100)
        XCTAssertEqual(textOnly.titleFont, .b3sb13)
    }

    private func labels(in view: UIView) -> [UILabel] {
        var result: [UILabel] = []
        for subview in view.subviews {
            if subview is DealiLabeledTextView { continue }
            if let label = subview as? UILabel {
                result.append(label)
            } else {
                result.append(contentsOf: self.labels(in: subview))
            }
        }
        return result
    }

    func testGroupFactoryKeepsPresetColor() {
        let group = DealiLabeledText.labeledTextBullet02()
        group.configure(modelArray: [DealiLabeledTextModel(message: "첫째")])

        XCTAssertEqual(group.color, .g100)
        XCTAssertTrue(self.itemViews(in: group).allSatisfy { $0.color == .g100 })
    }

    private func itemViews(in view: UIView) -> [DealiLabeledTextView] {
        var result: [DealiLabeledTextView] = []
        for subview in view.subviews {
            if let item = subview as? DealiLabeledTextView {
                result.append(item)
            } else {
                result.append(contentsOf: self.itemViews(in: subview))
            }
        }
        return result
    }
}
