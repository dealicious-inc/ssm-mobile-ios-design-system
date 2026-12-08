//
//  DealiCustomColorTests.swift
//  DealiDesignKit
//
//  Created by 이창호 on 12/7/26.
//

import XCTest
@testable import DealiDesignKit

/**
 설명: 신규 색 토큰(secondary07, secondary08) 값 검증
 */
final class DealiCustomColorTests: XCTestCase {

    func testSecondary07And08Tokens() {
        XCTAssertEqual(UIColor.secondary07, UIColor(red: 0x00 / 255.0, green: 0xAB / 255.0, blue: 0x5E / 255.0, alpha: 1.0))
        XCTAssertEqual(UIColor.secondary08, UIColor(red: 0xED / 255.0, green: 0xFA / 255.0, blue: 0xEE / 255.0, alpha: 1.0))
    }
}
