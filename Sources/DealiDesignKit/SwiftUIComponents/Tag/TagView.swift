//
//  TagView.swift
//  DealiDesignKit
//
//  Created by 조서현 on 5/30/25.
//

import SwiftUI

public struct TagView: View {
    private let text: String
    private let size: DealiTag.ESize
    private let color: DealiTagColor
    /// nil이면 사이즈가 정한 값을 쓴다
    private let titleFont: UIFont?
    private let widthPadding: CGFloat?
    private let cornerRadius: CGFloat?
    private let icon: Image?
    private let leftIcon: Image?
    private let rightIcon: Image?
    /// 아이콘 이미지와 컨테이너 사이 여백. 기본값 0이면 아이콘이 컨테이너를 꽉 채운다.
    private let iconImageInset: CGFloat

    /// DS에 정의된 타입으로 만든다. 사이즈와 색은 타입이 정한 값을 쓴다
    public init(
        text: String,
        type: DealiTag.EType,
        leftIcon: Image? = nil,
        rightIcon: Image? = nil,
        iconImageInset: CGFloat = 0.0
    ) {
        self.init(
            text: text,
            size: type.layoutSizeCategory,
            color: type.color,
            leftIcon: leftIcon,
            rightIcon: rightIcon,
            iconImageInset: iconImageInset
        )
    }

    /// DS에 정의된 타입으로 아이콘만 있는 태그를 만든다
    public init(
        icon: Image,
        type: DealiTag.EType
    ) {
        self.init(icon: icon, size: type.layoutSizeCategory, color: type.color)
    }

    /// 사이즈와 색을 밖에서 넣어 만든다. 폰트·좌우 여백·모서리는 넣지 않으면 사이즈가 정한 값을 쓴다
    public init(
        text: String,
        size: DealiTag.ESize,
        color: DealiTagColor,
        titleFont: UIFont? = nil,
        widthPadding: CGFloat? = nil,
        cornerRadius: CGFloat? = nil,
        leftIcon: Image? = nil,
        rightIcon: Image? = nil,
        iconImageInset: CGFloat = 0.0
    ) {
        self.text = text
        self.size = size
        self.color = color
        self.titleFont = titleFont
        self.widthPadding = widthPadding
        self.cornerRadius = cornerRadius
        self.icon = nil
        self.leftIcon = leftIcon
        self.rightIcon = rightIcon
        self.iconImageInset = iconImageInset
    }

    /// 사이즈와 색을 밖에서 넣어 아이콘만 있는 태그를 만든다
    public init(
        icon: Image,
        size: DealiTag.ESize,
        color: DealiTagColor,
        cornerRadius: CGFloat? = nil
    ) {
        self.text = ""
        self.size = size
        self.color = color
        self.titleFont = nil
        self.widthPadding = nil
        self.cornerRadius = cornerRadius
        self.icon = icon
        self.leftIcon = nil
        self.rightIcon = nil
        self.iconImageInset = 0.0
    }

    private var category: DealiTag.ESize {
        size
    }

    private var showLeftIcon: Bool {
        icon == nil && leftIcon != nil
    }

    private var showRightIcon: Bool {
        icon == nil && rightIcon != nil
    }

    private var showIcon: Bool {
        icon != nil
    }

    public var body: some View {
        let metrics = category.layoutMetrics
        let padding = self.widthPadding ?? metrics.padding
        let radius = self.cornerRadius ?? metrics.cornerRadius
        let iconDimension = category.iconDimension
        let gap = category.iconTextSpacing
        let inset = self.iconImageInset
        let leftPadding = max(0, padding - (showLeftIcon ? gap : 0))
        let rightPadding = max(0, padding - (showRightIcon ? gap : 0))

        Group {
            if showIcon {
                iconOnlyView(
                    icon: icon,
                    iconDimension: iconDimension,
                    padding: category.iconOnlyPadding
                )
            } else {
                HStack(spacing: gap) {
                    if showLeftIcon {
                        iconView(
                            icon: leftIcon,
                            iconDimension: iconDimension,
                            inset: inset
                        )
                    }
                    Text(text)
                        .font(Font(self.titleFont ?? category.font))
                        .frame(height: metrics.height)
                        .foregroundColor(Color(color.text))
                    if showRightIcon {
                        iconView(
                            icon: rightIcon,
                            iconDimension: iconDimension,
                            inset: inset
                        )
                    }
                }
                .padding(.leading, leftPadding)
                .padding(.trailing, rightPadding)
            }
        }
        .background(Color(color.background))
        .cornerRadius(radius)
        .overlay(
            RoundedRectangle(cornerRadius: radius)
                .stroke(
                    Color(color.border ?? .clear),
                    lineWidth: 1.0
                )
        )
    }

    @ViewBuilder
    private func iconView(
        icon: Image?,
        iconDimension: CGFloat,
        inset: CGFloat
    ) -> some View {
        ZStack {
            if let icon {
                icon
                    .resizable()
                    .renderingMode(.template)
                    .foregroundStyle(Color(color.text))
                    .padding(inset)
                    .frame(width: iconDimension, height: iconDimension)
            }
        }
        .frame(width: iconDimension, height: iconDimension)
    }

    @ViewBuilder
    private func iconOnlyView(
        icon: Image?,
        iconDimension: CGFloat,
        padding: CGFloat
    ) -> some View {
        if let icon {
            icon
                .resizable()
                .renderingMode(.template)
                .foregroundStyle(Color(color.text))
                .frame(width: iconDimension, height: iconDimension)
                .padding(padding)
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        TagView(text: "Test", type: .tagOutlineLarge01)
        TagView(text: "Test", type: .tagOutlineLarge04)
        TagView(
            text: "아이콘 슬롯",
            type: .tagFilledLarge01,
            leftIcon: Image.dealiIcon(named: "ic_check_s"),
            rightIcon: Image.dealiIcon(named: "ic_x_s")
        )
        TagView(
            icon: Image.dealiIcon(named: "ic_check_s"),
            type: .tagFilledSmall01
        )
        TagView(
            text: "size · color 주입",
            size: .medium,
            color: DealiTagColor(background: .secondary08, text: .secondary07)
        )
        TagView(
            text: "값 변경",
            size: .medium,
            color: DealiTagColor(background: .primary04, text: .secondary07, border: .secondary07),
            titleFont: .b3sb13,
            widthPadding: 12.0,
            cornerRadius: 13.0
        )
    }
}
