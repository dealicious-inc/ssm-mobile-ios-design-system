//
//  DealiTagInjectionTests.swift
//  DealiDesignKit
//
//  Created by 이창호 on 12/7/26.
//

import XCTest
@testable import DealiDesignKit

/**
 설명: 사이즈·색을 밖에서 넣어 만드는 태그의 기본값과 값 변경 검증
 */
final class DealiTagInjectionTests: XCTestCase {

    private let moaColor = DealiTagColor(background: .secondary08, text: .secondary07)

    func testInitAppliesSizeDefaultsAndColor() {
        let expected: [(DealiTag.ESize, CGFloat, CGFloat)] = [
            (.large, 28.0, 4.0),
            (.medium, 26.0, 4.0),
            (.semiMedium, 22.0, 4.0),
            (.small, 16.0, 3.0)
        ]

        for (size, height, cornerRadius) in expected {
            let tag = DealiTag(size: size, color: self.moaColor)
            tag.text = "NEW"

            XCTAssertEqual(tag.size, size)
            XCTAssertEqual(tag.intrinsicContentSize.height, height, "\(size)")
            XCTAssertEqual(tag.layer.cornerRadius, cornerRadius, "\(size)")
            XCTAssertEqual(tag.backgroundColor, .secondary08)
            XCTAssertEqual(tag.layer.borderWidth, 0.0)
            XCTAssertNil(tag.titleFont)
            XCTAssertNil(tag.widthPadding)
            XCTAssertNil(tag.cornerRadius)
        }
    }

    /// 같은 크기의 기존 타입 태그와 크기가 같다
    func testInjectedTagMatchesExistingTypeLayout() {
        let pairs: [(DealiTag.ESize, DealiTag.EType)] = [
            (.large, .tagFilledLarge01),
            (.medium, .tagFilledMedium02),
            (.semiMedium, .tagFilledSemiMedium01),
            (.small, .tagFilledSmall01)
        ]

        for (size, type) in pairs {
            let injected = DealiTag(size: size, color: self.moaColor)
            injected.text = "픽업대기중"

            let typed = DealiTag(type: type)
            typed.text = "픽업대기중"

            XCTAssertEqual(injected.intrinsicContentSize, typed.intrinsicContentSize, "\(size)")
            XCTAssertEqual(injected.layer.cornerRadius, typed.layer.cornerRadius, "\(size)")
        }
    }

    /// deprecated인 type 대입도 없애기 전까지는 그대로 동작한다
    @available(*, deprecated)
    func testDeprecatedTypeSetterStillWorks() {
        let tag = DealiTag()
        tag.type = .tagOutlineSmall01

        XCTAssertEqual(tag.type, .tagOutlineSmall01)
        XCTAssertEqual(tag.size, .small)
        XCTAssertEqual(tag.backgroundColor, .primary04)
        XCTAssertEqual(tag.layer.borderColor, UIColor.primary01.cgColor)
        XCTAssertEqual(tag.layer.borderWidth, 1.0)
        XCTAssertEqual(tag.layer.cornerRadius, 3.0)

        tag.type = .tagFilledLarge04
        XCTAssertEqual(tag.size, .large)
        XCTAssertEqual(tag.backgroundColor, .g10)
        XCTAssertEqual(tag.layer.borderWidth, 0.0)
    }

    func testInitWithTypeAppliesTypeAndCanBeChangedAfterInit() {
        let tag = DealiTag(type: .tagOutlineSmall01)

        XCTAssertEqual(tag.size, .small)
        XCTAssertEqual(tag.backgroundColor, .primary04)
        XCTAssertEqual(tag.layer.borderColor, UIColor.primary01.cgColor)
        XCTAssertEqual(tag.layer.cornerRadius, 3.0)

        // 타입으로 만든 태그는 다른 타입의 색·사이즈를 넣어 바꾼다
        let next = DealiTag.EType.tagFilledMedium02
        tag.color = next.color
        tag.size = next.layoutSizeCategory
        XCTAssertEqual(tag.size, .medium)
        XCTAssertEqual(tag.backgroundColor, .secondary03)
        XCTAssertEqual(tag.layer.borderWidth, 0.0)

        tag.color = self.moaColor
        XCTAssertEqual(tag.backgroundColor, .secondary08)
        XCTAssertEqual(tag.size, .medium)
    }

    func testColorCanBeChangedAfterInit() {
        let tag = DealiTag(size: .medium, color: self.moaColor)

        tag.color = DealiTagColor(background: .primary04, text: .secondary07, border: .secondary07)

        XCTAssertEqual(tag.backgroundColor, .primary04)
        XCTAssertEqual(tag.layer.borderColor, UIColor.secondary07.cgColor)
        XCTAssertEqual(tag.layer.borderWidth, 1.0)
    }

    func testFontPaddingAndCornerCanBeChangedAfterInit() {
        let tag = DealiTag(size: .semiMedium, color: self.moaColor)
        tag.text = "FAQ"
        let baseWidth = tag.intrinsicContentSize.width

        tag.widthPadding = 10.0
        XCTAssertEqual(tag.intrinsicContentSize.width, baseWidth + 8.0, accuracy: 0.01)

        tag.cornerRadius = 11.0
        XCTAssertEqual(tag.layer.cornerRadius, 11.0)

        let paddedWidth = tag.intrinsicContentSize.width
        tag.titleFont = .b1sb15
        XCTAssertGreaterThan(tag.intrinsicContentSize.width, paddedWidth)

        tag.widthPadding = nil
        tag.cornerRadius = nil
        tag.titleFont = nil
        XCTAssertEqual(tag.intrinsicContentSize.width, baseWidth, accuracy: 0.01)
        XCTAssertEqual(tag.layer.cornerRadius, 4.0)
    }

    func testSizeCanBeChangedAfterInit() {
        let tag = DealiTag(size: .small, color: self.moaColor)

        tag.size = .large

        XCTAssertEqual(tag.intrinsicContentSize.height, 28.0)
        XCTAssertEqual(tag.layer.cornerRadius, 4.0)
        XCTAssertEqual(tag.backgroundColor, .secondary08)
    }
}
