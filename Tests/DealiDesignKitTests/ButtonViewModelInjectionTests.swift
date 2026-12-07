//
//  ButtonViewModelInjectionTests.swift
//  DealiDesignKit
//
//  Created by 이창호 on 12/7/26.
//

import XCTest
import SwiftUI
@testable import DealiDesignKit

/**
 설명: SwiftUI 버튼 뷰모델의 사이즈·스타일·색 주입과 상태별 색 검증
 */
final class ButtonViewModelInjectionTests: XCTestCase {

    private let color = ClickableUnitButtonColor(
        normal: ClickableUnitButtonColorSet(background: .primary04, text: .secondary07, border: .secondary07),
        disabled: ClickableUnitButtonColorSet(background: .g10, text: .g50, border: .g30),
        selected: ClickableUnitButtonColorSet(background: .secondary08, text: .secondary07)
    )

    func testInitAppliesDefaultsFromSizeAndStyle() {
        let viewModel = ButtonViewModel(size: .small, style: .textRound, color: self.color, title: "선택")

        XCTAssertEqual(viewModel.titleFont, .b3r13)
        XCTAssertEqual(viewModel.heightPadding, 7.0)
        XCTAssertEqual(viewModel.widthPadding.normal, 16.0)
        XCTAssertNil(viewModel.cornerRadius)
        XCTAssertEqual(viewModel.radius(height: 32.0), 16.0, "round 스타일은 높이의 절반이다")
    }

    /// 타입으로 만든 뷰모델은 같은 사이즈·스타일로 만든 뷰모델과 값이 같다
    func testTypeInitMatchesSizeAndStyleInit() {
        let pairs: [(ButtonView.ButtonConfigStyle, ClickableUnitButton.Size, ClickableUnitButton.Style)] = [
            (.btnFilledLarge01, .large, .filled),
            (.btnFilledTonalRoundSemiMedium01, .semiMedium, .filledTonalRound),
            (.btnOutlineRoundSmall04, .small, .outlineRound),
            (.btnOutlineBgMedium01, .medium, .outline),
            (.btnTextMedium01, .medium, .text),
            (.btnTextRoundSmall01, .small, .textRound)
        ]

        for (type, size, style) in pairs {
            let typed = ButtonViewModel(type: type, title: "")
            let injected = ButtonViewModel(size: size, style: style, color: self.color, title: "")

            XCTAssertEqual(typed.titleFont, injected.titleFont, "\(type)")
            XCTAssertEqual(typed.heightPadding, injected.heightPadding, "\(type)")
            XCTAssertEqual(typed.widthPadding.normal, injected.widthPadding.normal, "\(type)")
            XCTAssertEqual(typed.widthPadding.withImage, injected.widthPadding.withImage, "\(type)")
            XCTAssertEqual(typed.radius(height: 40.0), injected.radius(height: 40.0), "\(type)")
            XCTAssertEqual(typed.color.normal.background, type.color.attribute.normal.background, "\(type)")
        }
    }

    func testStateColorOrder() {
        let viewModel = ButtonViewModel(size: .small, style: .outline, color: self.color, title: "")
        XCTAssertEqual(viewModel.stateColor.background, .primary04)

        viewModel.isSelected = true
        XCTAssertEqual(viewModel.stateColor.background, .secondary08)
        XCTAssertNil(viewModel.stateColor.border)

        viewModel.isEnabled = false
        XCTAssertEqual(viewModel.stateColor.background, .g10, "비활성이 선택보다 먼저다")

        viewModel.isEnabled = true
        viewModel.isSelected = false
        XCTAssertEqual(viewModel.stateColor.background, .primary04)
    }

    /// 처음부터 비활성으로 만든 버튼도 비활성 색을 쓴다
    func testInitiallyDisabledUsesDisabledColor() {
        let viewModel = ButtonViewModel(type: .btnFilledLarge01, title: "", isEnabled: false)

        XCTAssertEqual(viewModel.stateColor.background, ButtonFilledColor.primary01.attribute.disabled.background)
    }

    func testSelectedWithoutSelectedColorKeepsNormalColor() {
        let viewModel = ButtonViewModel(type: .btnOutlineSmall01, title: "")

        viewModel.isSelected = true

        XCTAssertEqual(viewModel.stateColor.text, ButtonOutlineColor.primary01.attribute.normal.text)
    }

    func testValuesCanBeChangedAfterInit() {
        let viewModel = ButtonViewModel(size: .small, style: .outline, color: self.color, title: "")
        XCTAssertEqual(viewModel.radius(height: 32.0), 4.0)

        viewModel.cornerRadius = 12.0
        viewModel.titleFont = .b2sb14
        viewModel.heightPadding = 12.0
        viewModel.widthPadding = ClickableUnitButtonWidthPadding(normal: 24.0, withImage: 20.0)
        viewModel.color = ClickableUnitButtonColor(normal: ClickableUnitButtonColorSet(background: .secondary07, text: .primary04),
                                                   disabled: ClickableUnitButtonColorSet(background: .g20, text: .g50))

        XCTAssertEqual(viewModel.radius(height: 32.0), 12.0)
        XCTAssertEqual(viewModel.titleFont, .b2sb14)
        XCTAssertEqual(viewModel.heightPadding, 12.0)
        XCTAssertEqual(viewModel.widthPadding.normal, 24.0)
        XCTAssertEqual(viewModel.stateColor.background, .secondary07)
    }
}
