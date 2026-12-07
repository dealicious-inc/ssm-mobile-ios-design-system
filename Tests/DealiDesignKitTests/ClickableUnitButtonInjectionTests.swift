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

    /// 스타일·사이즈 조합의 기본값. 기대값은 스타일마다 직접 적는다
    func testStyleDefaults() {
        let boldFonts: [UIFont] = [.b1sb15, .b2sb14, .b2sb14, .b3sb13]
        let textFonts: [UIFont] = [.b1sb15, .b2r14, .b2r14, .b3r13]
        let normalPaddings: [CGFloat] = [20.0, 20.0, 16.0, 12.0]
        let fixedPaddings: [CGFloat] = [16.0, 16.0, 16.0, 16.0]

        let expected: [(style: ClickableUnitButton.Style, fonts: [UIFont], corner: ClickableUnitButton.ButtonPreset.Corner, paddings: [CGFloat])] = [
            (.filled, boldFonts, .normal, normalPaddings),
            (.filledRound, boldFonts, .round, normalPaddings),
            (.filledTonal, boldFonts, .normal, normalPaddings),
            (.filledTonalRound, boldFonts, .round, normalPaddings),
            (.outline, boldFonts, .normal, normalPaddings),
            (.outlineRound, boldFonts, .round, normalPaddings),
            (.text, textFonts, .normal, normalPaddings),
            (.textRound, textFonts, .round, fixedPaddings)
        ]

        XCTAssertEqual(expected.map(\.style), ClickableUnitButton.Style.allCases)

        for item in expected {
            XCTAssertEqual(item.style.corner, item.corner, "\(item.style)")
            for (index, size) in self.sizes.enumerated() {
                let label = "\(item.style) \(size)"
                XCTAssertEqual(item.style.font(with: size), item.fonts[index], label)

                let padding = item.style.buttonPadding.widthPadding(with: size)
                XCTAssertEqual(padding.normal, item.paddings[index], label)
                XCTAssertEqual(padding.internalSpacing, 4.0, label)
            }
        }

        // 일반 모서리 반경은 사이즈가 정한다
        XCTAssertEqual(self.sizes.map { ClickableUnitButton.ButtonPreset.Corner.normal.radius(with: $0) }, [6.0, 6.0, 6.0, 4.0])
    }

    /// 기존 버튼 설정은 대응하는 스타일에서 폰트·여백·모서리를 가져온다
    func testConfigsDeriveFromStyle() {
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
                XCTAssertEqual(config.font.normal, style.font(with: size), label)
                XCTAssertEqual(config.cornerRadius, style.corner, label)
                XCTAssertEqual(config.buttonPadding.widthPadding(with: size).normal, style.buttonPadding.widthPadding(with: size).normal, label)
            }
        }

        XCTAssertEqual(ButtonFilledConfig.small.style, .filled)
        XCTAssertEqual(ButtonFilledTonalRoundConfig.semiMedium.style, .filledTonalRound)
        XCTAssertEqual(ButtonOutlineConfig.roundSmall.style, .outlineRound)
        XCTAssertEqual(ButtonOutlineConfig.medium.style, .outline)
        XCTAssertEqual(ButtonTextConfig.roundLarge.style, .textRound)
        XCTAssertEqual(ButtonTextConfig.small.style, .text)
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

    /// title을 넣은 뒤 attributedTitle을 직접 넣었으면, 폰트를 바꿔도 직접 넣은 문구가 남는다
    func testTitleFontKeepsAttributedTitleSetAfterTitle() {
        let button = ClickableUnitButtonComponent(size: .small, style: .outline, color: self.color)
        button.title = "A"
        button.attributedTitle = NSAttributedString(string: "서식", attributes: [.font: UIFont.b1sb15])

        button.titleFont = .b2sb14

        XCTAssertEqual(button.attributedTitle?.string, "서식")
        XCTAssertEqual(button.attributedTitle?.attribute(.font, at: 0, effectiveRange: nil) as? UIFont, .b1sb15)

        // title로 다시 넣으면 그때부터는 폰트 변경을 따른다
        button.title = "B"
        XCTAssertEqual(button.attributedTitle?.attribute(.font, at: 0, effectiveRange: nil) as? UIFont, .b2sb14)
        button.titleFont = .b3sb13
        XCTAssertEqual(button.attributedTitle?.string, "B")
        XCTAssertEqual(button.attributedTitle?.attribute(.font, at: 0, effectiveRange: nil) as? UIFont, .b3sb13)

        // title을 비우면 문구가 지워지고, 폰트를 바꿔도 되살아나지 않는다
        button.title = nil
        button.titleFont = .b2sb14
        XCTAssertNil(button.attributedTitle)
    }

    /// 그라데이션은 지금 상태 색의 것을 그린다. 선택·비활성 색에 넣은 그라데이션도 보인다
    func testGradientFollowsStateColor() {
        let color = ClickableUnitButtonColor(
            normal: ClickableUnitButtonColorSet(gradient: PrimaryGradient.gradient, background: .clear, text: .primary04),
            disabled: ClickableUnitButtonColorSet(background: .g40, text: .primary04),
            selected: ClickableUnitButtonColorSet(gradient: MbsGradient.gradient01, background: .clear, text: .primary04)
        )
        let button = ClickableUnitButtonComponent(size: .large, style: .filled, color: color)

        XCTAssertEqual(self.gradientLayers(in: button).count, 1)
        XCTAssertEqual(self.gradientLayers(in: button).first?.isHidden, false)
        XCTAssertEqual(self.gradientColors(in: button), PrimaryGradient.gradient.colors.map(\.cgColor))

        button.isSelected = true
        XCTAssertEqual(self.gradientLayers(in: button).count, 1, "레이어를 겹쳐 쌓지 않는다")
        XCTAssertEqual(self.gradientLayers(in: button).first?.isHidden, false)
        XCTAssertEqual(self.gradientColors(in: button), MbsGradient.gradient01.colors.map(\.cgColor))

        button.isEnabled = false
        XCTAssertEqual(self.gradientLayers(in: button).first?.isHidden, true, "그라데이션이 없는 색이면 숨긴다")
        XCTAssertEqual(button.backgroundColor, .g40)

        button.isEnabled = true
        button.isSelected = false
        XCTAssertEqual(self.gradientLayers(in: button).first?.isHidden, false)
        XCTAssertEqual(self.gradientColors(in: button), PrimaryGradient.gradient.colors.map(\.cgColor))
    }

    /// 기본 색에는 그라데이션이 없고 선택 색에만 있어도 선택하면 그린다
    func testGradientOnlyInSelectedColor() {
        var color = self.color
        color.selected = ClickableUnitButtonColorSet(gradient: PrimaryGradient.gradient, background: .clear, text: .primary04)
        let button = ClickableUnitButtonComponent(size: .medium, style: .filled, color: color)
        XCTAssertTrue(self.gradientLayers(in: button).isEmpty)

        button.isSelected = true

        XCTAssertEqual(self.gradientLayers(in: button).count, 1)
        XCTAssertEqual(self.gradientLayers(in: button).first?.isHidden, false)
        XCTAssertTrue(button.layer.sublayers?.first is CAGradientLayer, "그라데이션은 내용 아래에 깔린다")
    }

    private func gradientLayers(in button: UIView) -> [CAGradientLayer] {
        return button.layer.sublayers?.compactMap { $0 as? CAGradientLayer } ?? []
    }

    private func gradientColors(in button: UIView) -> [CGColor]? {
        return self.gradientLayers(in: button).first?.colors as? [CGColor]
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
        // 계산값만이 아니라 실제 폭 제약도 바뀐다
        XCTAssertEqual(button.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize).width, baseWidth + 16.0, accuracy: 0.01)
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
