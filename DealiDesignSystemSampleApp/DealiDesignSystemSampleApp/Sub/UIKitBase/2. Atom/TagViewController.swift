//
//  TagViewController.swift
//
//
//  Created by 박경우 on 12/7/23.
//

import UIKit
import SwiftUI
import DealiDesignKit

class TagViewController: UIViewController {

    private var isSwiftUI: Bool

    init(isSwiftUI: Bool = false) {
        self.isSwiftUI = isSwiftUI

        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private let stackView = UIStackView()

    /// 사이즈·색을 밖에서 넣어 만드는 태그 예시
    private func addInjectedTags() {
        let titleLabel = UILabel()
        self.stackView.addArrangedSubview(titleLabel)
        titleLabel.do {
            $0.text = "size · color 주입"
            $0.font = .b3sb13
        }

        let filledColor = DealiTagColor(background: .secondary08, text: .secondary07)
        let outlineColor = DealiTagColor(background: .primary04, text: .secondary07, border: .secondary07)

        for size in DealiTag.ESize.allCases {
            let tag = DealiTag(size: size, color: filledColor)
            self.stackView.addArrangedSubview(tag)
            tag.text = "filled \(size.rawValue)"
        }

        let outlineTag = DealiTag(size: .medium, color: outlineColor)
        self.stackView.addArrangedSubview(outlineTag)
        outlineTag.text = "outline medium"

        // 폰트·좌우 여백·모서리를 기본값에서 바꾼 예시
        let overriddenTag = DealiTag(size: .medium, color: filledColor)
        self.stackView.addArrangedSubview(overriddenTag)
        overriddenTag.do {
            $0.text = "값 변경"
            $0.titleFont = .b3sb13
            $0.widthPadding = 12.0
            $0.cornerRadius = 13.0
        }

        // 생성 뒤에 색을 바꾼 예시
        let recoloredTag = DealiTag(size: .semiMedium, color: filledColor)
        self.stackView.addArrangedSubview(recoloredTag)
        recoloredTag.do {
            $0.text = "색 변경"
            $0.color = DealiTagColor(background: .secondary07, text: .primary04)
        }
    }

    /// 사이즈·색을 밖에서 넣어 만드는 SwiftUI 태그 예시
    private func addInjectedSwiftUITags() {
        let filledColor = DealiTagColor(background: .secondary08, text: .secondary07)
        let outlineColor = DealiTagColor(background: .primary04, text: .secondary07, border: .secondary07)

        for size in DealiTag.ESize.allCases {
            let tag = TagView(text: "filled \(size.rawValue)", size: size, color: filledColor)
            self.stackView.addArrangedSubview(tag.UIKit())
        }

        let outlineTag = TagView(text: "outline medium", size: .medium, color: outlineColor)
        self.stackView.addArrangedSubview(outlineTag.UIKit())

        // 폰트·좌우 여백·모서리를 기본값에서 바꾼 예시
        let overriddenTag = TagView(text: "값 변경", size: .medium, color: filledColor, titleFont: .b3sb13, widthPadding: 12.0, cornerRadius: 13.0)
        self.stackView.addArrangedSubview(overriddenTag.UIKit())
    }

    override func loadView() {
        self.view = UIView()

        self.view.backgroundColor = .systemBackground

        let scrollView = UIScrollView()

        self.view.addSubview(scrollView)
        scrollView.snp.makeConstraints {
            $0.top.bottom.equalToSuperview()
            $0.left.right.equalTo(self.view.safeAreaLayoutGuide)
        }

        let contentView = UIView()
        scrollView.addSubview(contentView)
        contentView.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.width.equalToSuperview()
        }

        scrollView.addSubview(self.stackView)
        self.stackView.then {
            $0.axis = .vertical
            $0.spacing = 20.0
            $0.alignment = .center
        }.snp.makeConstraints {
            $0.edges.equalToSuperview().inset(20.0)
        }

        if isSwiftUI == false {
            self.addInjectedTags()
        } else {
            self.addInjectedSwiftUITags()
        }

        for size in DealiTag.ESize.allCases {
            for outline in [false, true] {
                for variant in 1...5 {
                    guard let e = DealiTag.EType(size: size, outline: outline, variant: variant) else { continue }
                    let name = e.rawValue
                    if isSwiftUI {
                        let tag = TagView(text: name, type: e)
                        self.stackView.addArrangedSubview(tag.UIKit())
                    } else {
                        let tag = DealiTag(type: e)
                        self.stackView.addArrangedSubview(tag)
                        tag.text = name
                    }
                }
            }
            if let textType = DealiTag.EType(size: size, style: .text, variant: 5) {
                let name = textType.rawValue
                if isSwiftUI {
                    let tag = TagView(text: name, type: textType)
                    self.stackView.addArrangedSubview(tag.UIKit())
                } else {
                    let tag = DealiTag(type: textType)
                    self.stackView.addArrangedSubview(tag)
                    tag.text = name
                }
            }
        }

        let iconTitle = UILabel()
        iconTitle.text = "아이콘 (604:9456)"
        iconTitle.textColor = .white
        iconTitle.font = .b2sb14
        self.stackView.addArrangedSubview(iconTitle)

        let iconExampleTypes: [DealiTag.EType] = [
            .tagFilledLarge01,
            .tagFilledMedium01,
            .tagFilledSemiMedium01,
            .tagFilledSmall01
        ]

        if isSwiftUI {
            for type in iconExampleTypes {
                let iconTag = TagView(
                    text: "\(type.rawValue) + icon",
                    type: type,
                    leftIcon: Image.dealiIcon(named: "ic_arrow_close_1_filled"),
                    rightIcon: Image.dealiIcon(named: "ic_x_s")
                )
                self.stackView.addArrangedSubview(iconTag.UIKit())

                let iconOnlyTag = TagView(
                    icon: Image.dealiIcon(named: "ic_check_s"),
                    type: type
                )
                self.stackView.addArrangedSubview(iconOnlyTag.UIKit())
            }
        } else {
            for type in iconExampleTypes {
                let iconTag = DealiTag(type: type)
                iconTag.text = "\(type.rawValue) + icon"
                iconTag.leftIcon = UIImage.dealiIcon(named: "ic_arrow_close_1_filled")
                iconTag.rightIcon = UIImage.dealiIcon(named: "ic_x_s")
                self.stackView.addArrangedSubview(iconTag)

                let iconOnlyTag = DealiTag(type: type)
                iconOnlyTag.icon = UIImage.dealiIcon(named: "ic_check_s")
                self.stackView.addArrangedSubview(iconOnlyTag)
            }
        }

    }

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

}
