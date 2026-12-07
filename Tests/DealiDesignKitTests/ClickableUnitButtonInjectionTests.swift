//
//  ClickableUnitButtonInjectionTests.swift
//  DealiDesignKit
//
//  Created by 이창호 on 12/7/26.
//

import XCTest
@testable import DealiDesignKit

/**
 설명: 사이즈·스타일·색을 밖에서 넣어 만드는 버튼의 기본값과 값 변경 검증
 */
final class ClickableUnitButtonInjectionTests: XCTestCase {

    private let sizes: [ClickableUnitButton.Size] = [.large, .medium, .semiMedium, .small]

    private let color = ClickableUnitButtonColor(
        normal: ClickableUnitButtonColorSet(background: .primary04, text: .secondary07, border: .secondary07),
        disabled: ClickableUnitButtonColorSet(background: .g10, text: .g50, border: .g30),
        selected: ClickableUnitButtonColorSet(background: .secondary08, text: .secondary07)
    )

    /// 기존 버튼 설정과 같은 값이 나오는지 사이즈·스타일 조합 전체를 대조한다
    func testDefaultsMatchExistingConfigs() {
        let table: [(ClickableUnitButton.Style, [ClickableUnitButtonConfig])] = [
            (.filled, [ButtonFilledConfig.large, ButtonFilledConfig.medium, ButtonFilledConfig.semiMedium, ButtonFilledConfig.small]),
            (.filledRound, [ButtonFilledRoundConfig.large, ButtonFilledRoundConfig.medium, ButtonFilledRoundConfig.semiMedium, ButtonFilledRoundConfig.small]),
            (.filledTonal, [ButtonFilledTonalConfig.large, ButtonFilledTonalConfig.medium, ButtonFilledTonalConfig.semiMedium, ButtonFilledTonalConfig.small]),
            (.filledTonalRound, [ButtonFilledTonalRoundConfig.large, ButtonFilledTonalRoundConfig.medium, ButtonFilledTonalRoundConfig.semiMedium, ButtonFilledTonalRoundConfig.small]),
            (.outline, [ButtonOutlineConfig.large, ButtonOutlineConfig.medium, ButtonOutlineConfig.semiMedium, ButtonOutlineConfig.small]),
            (.outlineRound, [ButtonOutlineConfig.roundLarge, ButtonOutlineConfig.roundMedium, ButtonOutlineConfig.roundSemiMedium, ButtonOutlineConfig.roundSmall]),
            (.text, [ButtonTextConfig.large, ButtonTextConfig.medium, ButtonTextConfig.semiMedium, ButtonTextConfig.small]),
            (.textRound, [ButtonTextConfig.roundLarge, ButtonTextConfig.roundMedium, ButtonTextConfig.roundSemiMedium, ButtonTextConfig.roundSmall])
        ]

        XCTAssertEqual(table.count, ClickableUnitButton.Style.allCases.count)

        for (style, configs) in table {
            for (size, config) in zip(self.sizes, configs) {
                let label = "\(style) \(size)"
                XCTAssertEqual(config.buttonType, size, label)
                XCTAssertEqual(style.font(with: size), config.font.normal, label)
                XCTAssertEqual(style.corner, config.cornerRadius, label)

                let expected = config.buttonPadding.widthPadding(with: size)
                let actual = style.buttonPadding.widthPadding(with: size)
                XCTAssertEqual(actual.normal, expected.normal, label)
                XCTAssertEqual(actual.withImage, expected.withImage, label)
                XCTAssertEqual(actual.internalSpacing, expected.internalSpacing, label)
            }
        }
    }

    func testInitAppliesDefaultsFromSizeAndStyle() {
        let button = ClickableUnitButtonComponent(size: .small, style: .outline, color: self.color)

        XCTAssertEqual(button.titleFont, .b3sb13)
        XCTAssertEqual(button.heightPadding, 7.0)
        XCTAssertEqual(button.widthPadding.normal, 12.0)
        XCTAssertNil(button.cornerRadius)
        XCTAssertEqual(button.backgroundColor, .primary04)
        XCTAssertEqual(button.layer.borderColor, UIColor.secondary07.cgColor)
    }

    func testStateColors() {
        let button = ClickableUnitButtonComponent(size: .small, style: .outline, color: self.color)

        button.isSelected = true
        XCTAssertEqual(button.backgroundColor, .secondary08)
        XCTAssertEqual(button.layer.borderWidth, 0.0, "선택 색에 테두리가 없으면 직전 테두리를 지운다")

        button.isEnabled = false
        XCTAssertEqual(button.backgroundColor, .g10, "비활성이 선택보다 먼저다")
        XCTAssertEqual(button.layer.borderWidth, 1.0)

        button.isEnabled = true
        XCTAssertEqual(button.backgroundColor, .secondary08)

        button.isSelected = false
        XCTAssertEqual(button.backgroundColor, .primary04)
        XCTAssertEqual(button.layer.borderColor, UIColor.secondary07.cgColor)
    }

    func testSelectedWithoutSelectedColorKeepsNormalColor() {
        var color = self.color
        color.selected = nil
        let button = ClickableUnitButtonComponent(size: .medium, style: .filled, color: color)

        button.isSelected = true

        XCTAssertEqual(button.backgroundColor, .primary04)
    }

    func testColorCanBeChangedAfterInit() {
        let button = ClickableUnitButtonComponent(size: .medium, style: .filled, color: self.color)
        button.isEnabled = false

        button.color = ClickableUnitButtonColor(
            normal: ClickableUnitButtonColorSet(background: .secondary07, text: .primary04),
            disabled: ClickableUnitButtonColorSet(background: .g20, text: .g50)
        )

        XCTAssertEqual(button.backgroundColor, .g20, "바꾼 색도 지금 상태에 맞춰 적용된다")
        XCTAssertEqual(button.layer.borderWidth, 0.0)

        button.isEnabled = true
        XCTAssertEqual(button.backgroundColor, .secondary07)
    }

    func testTitleFontCanBeChangedAfterInit() {
        let button = ClickableUnitButtonComponent(size: .small, style: .text, color: self.color)
        button.title = "선택"
        XCTAssertEqual(button.attributedTitle?.attribute(.font, at: 0, effectiveRange: nil) as? UIFont, .b3r13)

        button.titleFont = .b2sb14

        XCTAssertEqual(button.titleFont, .b2sb14)
        XCTAssertEqual(button.attributedTitle?.attribute(.font, at: 0, effectiveRange: nil) as? UIFont, .b2sb14)
    }

    func testPaddingCanBeChangedAfterInit() {
        let button = ClickableUnitButtonComponent(size: .small, style: .outline, color: self.color)
        button.title = "선택"
        button.isFixedSize = true

        // UIButton 기본 높이보다 큰 값끼리 비교해야 여백 차이가 그대로 드러난다
        button.heightPadding = 12.0
        let baseHeight = button.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize).height
        let baseWidth = button.fixedSize.width

        button.heightPadding = 15.0
        button.widthPadding = ClickableUnitButtonWidthPadding(normal: 20.0, withImage: 16.0)

        XCTAssertEqual(button.heightPadding, 15.0)
        XCTAssertEqual(button.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize).height, baseHeight + 6.0, accuracy: 0.01)
        XCTAssertEqual(button.fixedSize.width, baseWidth + 16.0, accuracy: 0.01)
    }

    func testCornerRadiusDefaultAndOverride() {
        let normal = ClickableUnitButtonComponent(size: .small, style: .outline, color: self.color)
        normal.frame = CGRect(x: 0.0, y: 0.0, width: 100.0, height: 32.0)
        normal.layoutIfNeeded()
        XCTAssertEqual(normal.layer.cornerRadius, 4.0)

        normal.cornerRadius = 10.0
        XCTAssertEqual(normal.layer.cornerRadius, 10.0)

        normal.cornerRadius = nil
        XCTAssertEqual(normal.layer.cornerRadius, 4.0)

        let round = ClickableUnitButtonComponent(size: .small, style: .outlineRound, color: self.color)
        round.frame = CGRect(x: 0.0, y: 0.0, width: 100.0, height: 32.0)
        round.layoutIfNeeded()
        XCTAssertEqual(round.layer.cornerRadius, 16.0)
    }

    /// 기존 팩토리 버튼도 사이즈·스타일 init을 거쳐 같은 값으로 만들어진다
    func testExistingFactoryButtonsKeepTheirValues() {
        let filled = DealiControl.btnFilledLarge01()
        XCTAssertEqual(filled.titleFont, .b1sb15)
        XCTAssertEqual(filled.heightPadding, 15.0)
        XCTAssertEqual(filled.widthPadding.normal, 20.0)

        let outlineRound = DealiControl.btnOutlineRoundSmall04()
        XCTAssertEqual(outlineRound.titleFont, .b3sb13)
        XCTAssertEqual(outlineRound.heightPadding, 7.0)
        XCTAssertEqual(outlineRound.widthPadding.normal, 12.0)
        outlineRound.frame = CGRect(x: 0.0, y: 0.0, width: 100.0, height: 32.0)
        outlineRound.layoutIfNeeded()
        XCTAssertEqual(outlineRound.layer.cornerRadius, 16.0)

        let textRound = DealiControl.btnTextRoundSmall01()
        XCTAssertEqual(textRound.titleFont, .b3r13)
        XCTAssertEqual(textRound.widthPadding.normal, 16.0)

        let text = DealiControl.btnTextMedium01()
        XCTAssertEqual(text.titleFont, .b2r14)
        XCTAssertEqual(text.widthPadding.normal, 20.0)
    }

    /// 기존 팩토리 버튼은 isSelected를 줘도 색이 바뀌지 않는다
    func testExistingFactoryButtonIgnoresSelected() {
        let button = DealiControl.btnOutlineSmall01()
        let background = button.backgroundColor
        let border = button.layer.borderColor

        button.isSelected = true

        XCTAssertEqual(button.backgroundColor, background)
        XCTAssertEqual(button.layer.borderColor, border)
    }
}
