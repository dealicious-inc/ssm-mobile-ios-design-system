//
//  LabeledTextComponentViewController.swift
//  DealiDesignSystemSampleApp
//
//  Created by Lee Chang Ho on 8/23/24.
//  Copyright © 2024 Dealicious Inc. All rights reserved.
//

import UIKit
import DealiDesignKit

final class LabeledTextComponentViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        self.title = "Labeled Text Component"
        self.view.backgroundColor = .white
    }
    
    override func loadView() {
        super.loadView()
        
        
        let contentScrollView = UIScrollView()
        self.view.addSubview(contentScrollView)
        contentScrollView.then {
            $0.bounces = false
        }.snp.makeConstraints {
            $0.top.bottom.equalToSuperview()
            $0.left.right.equalTo(self.view.safeAreaLayoutGuide)
        }
        
        let contentView = UIView()
        contentScrollView.addSubview(contentView)
        contentView.then {
            $0.backgroundColor = .white
        }.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.width.equalToSuperview()
        }
        
        let contentStackView = UIStackView()
        contentView.addSubview(contentStackView)
        contentStackView.then {
            $0.axis = .vertical
            $0.spacing =  30.0
            $0.alignment = .center
            $0.distribution = .equalSpacing
        }.snp.makeConstraints {
            $0.top.equalToSuperview().offset(10)
            $0.left.right.equalToSuperview().inset(16.0)
            $0.bottom.equalToSuperview()
        }
         
        let labeledTextModelArray = [DealiLabeledTextModel(message: "내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하", iconName: "ic_plus_ad_forward"),
                                     DealiLabeledTextModel(message: "내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하", iconName: "ic_plus_ad_forward"),
                                     DealiLabeledTextModel(message: "내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하", iconName: "ic_repeat"),
                                     DealiLabeledTextModel(message: "내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하", iconName: "ic_plus_ad_forward"),
                                     DealiLabeledTextModel(message: "내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하", iconName: "ic_repeat")]
        
        let labeledTextAttrivutedModelArray = [DealiLabeledTextModel(attributedMessage: NSMutableAttributedString(string: "내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하")
            .font(.b3r13)
            .color(.g100)
            .alignment(.left)
            .updateMultipleAttributes(for: [TextStyleAttributes(text: "가나다", font: .b3sb13, color: .primary01),
                                            TextStyleAttributes(text: "카타파", font: .b3sb13, color: .secondary01)])
                .setLineHeight(), iconName: "ic_plus_ad_forward"),
                                               DealiLabeledTextModel(attributedMessage: NSMutableAttributedString(string: "내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하")
                                                   .font(.b3r13)
                                                   .color(.g100)
                                                   .alignment(.left)
                                                   .updateMultipleAttributes(for: [TextStyleAttributes(text: "가나다라마바사아", font: .b3sb13, color: .primary01),
                                                                                   TextStyleAttributes(text: "자차카타파하내용", font: .b3sb13, color: .secondary01)])
                                                       .setLineHeight(), iconName: "ic_plus_ad_forward"),
                                               DealiLabeledTextModel(attributedMessage: NSMutableAttributedString(string: "내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하")
                                                   .font(.b3r13)
                                                   .color(.g100)
                                                   .alignment(.left)
                                                   .updateMultipleAttributes(for: [TextStyleAttributes(text: "가나다라마바", font: .b3sb13, color: .primary01),
                                                                                   TextStyleAttributes(text: "아자차카타파하내용", font: .b3sb13, color: .secondary01)])
                                                       .setLineHeight(), iconName: "ic_repeat"),
                                               DealiLabeledTextModel(attributedMessage: NSMutableAttributedString(string: "내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하")
                                                   .font(.b3r13)
                                                   .color(.g100)
                                                   .alignment(.left)
                                                   .updateMultipleAttributes(for: [TextStyleAttributes(text: "바사아", font: .b3sb13, color: .primary01),
                                                                                   TextStyleAttributes(text: "하내용", font: .b3sb13, color: .secondary01)])
                                                       .setLineHeight(), iconName: "ic_plus_ad_forward"),
                                               DealiLabeledTextModel(attributedMessage: NSMutableAttributedString(string: "내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하")
                                                   .font(.b3r13)
                                                   .color(.g100)
                                                   .alignment(.left)
                                                   .updateMultipleAttributes(for: [TextStyleAttributes(text: "마바사아", font: .b3sb13, color: .primary01),
                                                                                   TextStyleAttributes(text: "카타파하내용", font: .b3sb13, color: .secondary01)])
                                                       .setLineHeight(), iconName: "ic_repeat")]
        
        let textLinkModelArray = [DealiLabeledTextModel(attributedMessage: NSMutableAttributedString(string: "배송완료되었으나 상품 또는 구성품을 수령하지 못한 경우 고객센터로 문의해 주세요.")
            .font(.b3r13)
            .color(.g80)
            .alignment(.left)
            .applyLinkStyle(for: TextStyleAttributes(text: "고객센터", color: .linkAndInfo, underline: true))
            .setLineHeight(),
                                                       iconName: "ic_info",
                                                       textLinkHandler: { [weak self] linkText in
            guard let self else { return }
            DealiAlert.showConfirm(message: "링크 탭 : \(linkText)", confirmButtonTitle: "확인", alertPresentingViewController: self, confirmAction: nil)
        }),
                                  DealiLabeledTextModel(attributedMessage: NSMutableAttributedString(string: "링크는 여러개도 걸 수 있습니다. 문의는 고객센터 또는 신상톡으로 연락해 주세요.")
                                      .font(.b3r13)
                                      .color(.g80)
                                      .alignment(.left)
                                      .applyMultipleLinkStyle(for: [TextStyleAttributes(text: "고객센터", color: .linkAndInfo, underline: true),
                                                                    TextStyleAttributes(text: "신상톡", color: .linkAndInfo, underline: true)])
                                      .setLineHeight(),
                                                        iconName: "ic_info",
                                                        textLinkHandler: { [weak self] linkText in
            guard let self else { return }
            DealiAlert.showConfirm(message: "여러 링크중 탭한 링크 : \(linkText)", confirmButtonTitle: "확인", alertPresentingViewController: self, confirmAction: nil)
        }),
                                  DealiLabeledTextModel(message: "textLinkHandler가 없는 항목은 탭해도 아무 동작이 없습니다.", iconName: "ic_info")]
        
        var customLabeledText01ModelArray: [DealiLabeledTextModel] = []
        var customLabeledText02ModelArray: [DealiLabeledTextModel] = []
        for (index, model) in labeledTextModelArray.enumerated() {
            var c01Model = model
            var c02Model = model
            
            let tagType: DealiTag.EType
            if index % 3 == 0 {
                tagType = .tagFilledSmall01
            } else if index % 3 == 1 {
                tagType = .tagOutlineSmall02
            } else {
                tagType = .tagOutlineSmall04
            }
            
            let tag01 = DealiTag(type: tagType)
            tag01.text = "태그\(index)"
            c01Model.labeledCustomView = tag01
            
            let tag02 = DealiTag(type: tagType)
            tag02.text = "태그\(index)"
            c02Model.labeledCustomView = tag02
            
            customLabeledText01ModelArray.append(c01Model)
            customLabeledText02ModelArray.append(c02Model)
        }
        
        
        // 스타일·색을 밖에서 넣어 만드는 예시
        let injectedStackView = UIStackView()
        contentStackView.addArrangedSubview(injectedStackView)
        injectedStackView.then {
            $0.axis = .vertical
            $0.spacing = 8.0
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let injectedTitleLabel = UILabel()
        injectedStackView.addArrangedSubview(injectedTitleLabel)
        injectedTitleLabel.do {
            $0.text = "style · color 주입"
            $0.font = .b3sb13
        }
        
        let injectedBulletView = DealiLabeledTextView(style: .bullet, color: .secondary07, model: DealiLabeledTextModel(message: "bullet 스타일에 secondary07 색을 넣은 항목"))
        injectedStackView.addArrangedSubview(injectedBulletView)
        
        let injectedNumberView = DealiLabeledTextView(style: .number, color: .secondary07, model: DealiLabeledTextModel(message: "number 스타일에 secondary07 색을 넣은 항목", number: 1))
        injectedStackView.addArrangedSubview(injectedNumberView)
        
        let injectedIconView = DealiLabeledTextView(style: .icon, color: .secondary07, model: DealiLabeledTextModel(message: "icon 스타일에 secondary07 색을 넣은 항목", iconName: "ic_info"))
        injectedStackView.addArrangedSubview(injectedIconView)
        
        // 생성 뒤에 색·폰트·간격을 바꾼 예시
        let overriddenView = DealiLabeledTextView(style: .bullet, color: .g80, model: DealiLabeledTextModel(message: "생성 뒤에 색·폰트·간격을 바꾼 항목"))
        injectedStackView.addArrangedSubview(overriddenView)
        overriddenView.do {
            $0.color = .secondary07
            $0.font = .b2sb14
            $0.itemSpacing = 12.0
        }
        
        let injectedGroupTitle = DealiLabeledTextTitle(text: "그룹에 색 주입 (타이틀도 생성할 때 주입)", imageName: "ic_info", color: .secondary07, font: .b2sb14)
        let injectedGroupView = DealiLabeledTextGroupView(style: .bullet, color: .secondary07, title: injectedGroupTitle)
        injectedStackView.addArrangedSubview(injectedGroupView)
        injectedGroupView.do {
            $0.configure(modelArray: [DealiLabeledTextModel(message: "그룹 첫째 항목"), DealiLabeledTextModel(message: "그룹 둘째 항목")])
        }
        
        let bulletLabeledTextItemView_01_title = DealiLabeledText.labeledTextBullet01()
        contentStackView.addArrangedSubview(bulletLabeledTextItemView_01_title)
        bulletLabeledTextItemView_01_title.then {
            $0.configure(modelArray: labeledTextModelArray)
            $0.title = "labeledTextBullet01"
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let bulletLabeledTextItemView_01 = DealiLabeledText.labeledTextBullet01()
        contentStackView.addArrangedSubview(bulletLabeledTextItemView_01)
        bulletLabeledTextItemView_01.then {
            $0.configure(modelArray: labeledTextModelArray)
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let bulletLabeledTextItemView_01_custom = DealiLabeledText.labeledTextBullet01()
        contentStackView.addArrangedSubview(bulletLabeledTextItemView_01_custom)
        bulletLabeledTextItemView_01_custom.then {
            $0.configure(modelArray: labeledTextAttrivutedModelArray)
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let bulletLabeledTextItemView_02_title = DealiLabeledText.labeledTextBullet02()
        contentStackView.addArrangedSubview(bulletLabeledTextItemView_02_title)
        bulletLabeledTextItemView_02_title.then {
            $0.configure(modelArray: labeledTextModelArray)
            $0.titleImageName = "ic_info"
            $0.title = "labeledTextBullet02"
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let bulletLabeledTextItemView_02 = DealiLabeledText.labeledTextBullet02()
        contentStackView.addArrangedSubview(bulletLabeledTextItemView_02)
        bulletLabeledTextItemView_02.then {
            $0.configure(modelArray: labeledTextModelArray)
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let numberLabeledTextItemView_01_title = DealiLabeledText.labeledTextNumber01()
        contentStackView.addArrangedSubview(numberLabeledTextItemView_01_title)
        numberLabeledTextItemView_01_title.then {
            $0.configure(modelArray: labeledTextModelArray)
            $0.title = "labeledTextNumber01"
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let numberLabeledTextItemView_01 = DealiLabeledText.labeledTextNumber01()
        contentStackView.addArrangedSubview(numberLabeledTextItemView_01)
        numberLabeledTextItemView_01.then {
            $0.configure(modelArray: labeledTextModelArray)
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let numberLabeledTextItemView_01_custom = DealiLabeledText.labeledTextNumber01()
        contentStackView.addArrangedSubview(numberLabeledTextItemView_01_custom)
        numberLabeledTextItemView_01_custom.then {
            $0.configure(modelArray: labeledTextAttrivutedModelArray)
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let numberLabeledTextItemView_02_title = DealiLabeledText.labeledTextNumber02()
        contentStackView.addArrangedSubview(numberLabeledTextItemView_02_title)
        numberLabeledTextItemView_02_title.then {
            $0.configure(modelArray: labeledTextModelArray)
            $0.title = "labeledTextNumber02"
            $0.titleImageName = "ic_info"
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let numberLabeledTextItemView_02 = DealiLabeledText.labeledTextNumber02()
        contentStackView.addArrangedSubview(numberLabeledTextItemView_02)
        numberLabeledTextItemView_02.then {
            $0.configure(modelArray: labeledTextModelArray)
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let iconLabeledTextItemView_01_title = DealiLabeledText.labeledTextIcon01()
        contentStackView.addArrangedSubview(iconLabeledTextItemView_01_title)
        iconLabeledTextItemView_01_title.then {
            $0.configure(modelArray: labeledTextModelArray)
            $0.title = "labeledTextIcon01"
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let iconLabeledTextItemView_01 = DealiLabeledText.labeledTextIcon01()
        contentStackView.addArrangedSubview(iconLabeledTextItemView_01)
        iconLabeledTextItemView_01.then {
            $0.configure(modelArray: labeledTextModelArray)
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let iconLabeledTextItemView_01_custom = DealiLabeledText.labeledTextNumber01()
        contentStackView.addArrangedSubview(iconLabeledTextItemView_01_custom)
        iconLabeledTextItemView_01_custom.then {
            $0.configure(modelArray: labeledTextAttrivutedModelArray)
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let iconLabeledTextItemView_02_title = DealiLabeledText.labeledTextIcon02()
        contentStackView.addArrangedSubview(iconLabeledTextItemView_02_title)
        iconLabeledTextItemView_02_title.then {
            $0.configure(modelArray: labeledTextModelArray)
            $0.title = "labeledTextIcon02"
            $0.titleImageName = "ic_info"
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let iconLabeledTextItemView_02 = DealiLabeledText.labeledTextIcon02()
        contentStackView.addArrangedSubview(iconLabeledTextItemView_02)
        iconLabeledTextItemView_02.then {
            $0.configure(modelArray: labeledTextModelArray)
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let textLinkLabeledTextItemView_icon = DealiLabeledText.labeledTextIcon01()
        contentStackView.addArrangedSubview(textLinkLabeledTextItemView_icon)
        textLinkLabeledTextItemView_icon.then {
            $0.configure(modelArray: textLinkModelArray)
            $0.title = "textLinkHandler - labeledTextIcon01"
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let textLinkLabeledTextItemView_bullet = DealiLabeledText.labeledTextBullet01()
        contentStackView.addArrangedSubview(textLinkLabeledTextItemView_bullet)
        textLinkLabeledTextItemView_bullet.then {
            $0.configure(modelArray: textLinkModelArray)
            $0.title = "textLinkHandler - labeledTextBullet01"
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let textLinkLabeledTextItemView_number = DealiLabeledText.labeledTextNumber01()
        contentStackView.addArrangedSubview(textLinkLabeledTextItemView_number)
        textLinkLabeledTextItemView_number.then {
            $0.configure(modelArray: textLinkModelArray)
            $0.title = "textLinkHandler - labeledTextNumber01"
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let customLabeledTextItemView_01_title = DealiLabeledText.labeledTextCustom01()
        contentStackView.addArrangedSubview(customLabeledTextItemView_01_title)
        customLabeledTextItemView_01_title.then {
            $0.configure(modelArray: customLabeledText01ModelArray)
            $0.title = "labeledTextCustom"
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
        
        let customLabeledTextItemView_02_title = DealiLabeledText.labeledTextCustom02()
        contentStackView.addArrangedSubview(customLabeledTextItemView_02_title)
        customLabeledTextItemView_02_title.then {
            $0.configure(modelArray: customLabeledText02ModelArray)
            $0.title = "labeledTextCustom02"
            $0.titleImageName = "ic_info"
        }.snp.makeConstraints {
            $0.left.right.equalToSuperview()
        }
    }

}
