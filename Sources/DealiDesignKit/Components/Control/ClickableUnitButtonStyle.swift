//
//  ClickableUnitButtonStyle.swift
//
//
//  Created by 이창호 on 12/7/26.
//

import UIKit

extension ClickableUnitButton {
    /// 버튼 크기. 상하 여백과 이미지 크기를 정한다
    public typealias Size = ClickableUnitButton.ButtonPreset.ButtonType

    /**
     설명: 버튼 생김새. 사이즈와 함께 폰트·좌우 여백·모서리의 기본값을 정한다
     */
    public enum Style: CaseIterable {
        case filled
        case filledRound
        case filledTonal
        case filledTonalRound
        case outline
        case outlineRound
        case text
        case textRound

        /// 캡슐 모양 여부
        public var isRound: Bool {
            switch self {
            case .filledRound, .filledTonalRound, .outlineRound, .textRound:
                return true
            case .filled, .filledTonal, .outline, .text:
                return false
            }
        }

        /// 글자 버튼 여부
        public var isText: Bool {
            switch self {
            case .text, .textRound:
                return true
            case .filled, .filledRound, .filledTonal, .filledTonalRound, .outline, .outlineRound:
                return false
            }
        }

        /// 사이즈가 크기를, 글자 버튼 여부가 굵기를 정한다
        public func font(with size: ClickableUnitButton.Size) -> UIFont {
            switch size {
            case .large:
                return .b1sb15
            case .medium, .semiMedium:
                return (self.isText == true ? .b2r14 : .b2sb14)
            case .small:
                return (self.isText == true ? .b3r13 : .b3sb13)
            }
        }

        /// 캡슐 모양 글자 버튼만 좌우 여백이 사이즈와 무관하게 고정이다
        public var buttonPadding: ClickableUnitButton.ButtonPreset.ButtonPadding {
            return (self == .textRound ? .text : .normal)
        }

        public var corner: ClickableUnitButton.ButtonPreset.Corner {
            return (self.isRound == true ? .round : .normal)
        }
    }
}
