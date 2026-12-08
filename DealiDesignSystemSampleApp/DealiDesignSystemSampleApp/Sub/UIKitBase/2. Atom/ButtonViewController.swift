//
//  ButtonViewController.swift
//  DealiDesignSystemSampleApp
//
//  Created by 윤조현 on 2023/09/13.
//

import UIKit
import DealiDesignKit
import SnapKit
import SwiftUI

class ButtonViewController: UIViewController {
    
    private let stackView = UIStackView()
    
    private var isSwiftUI: Bool
    
    init(isSwiftUI: Bool = false) {
        self.isSwiftUI = isSwiftUI
        
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func loadView() {
        super.loadView()
        
        self.view.backgroundColor = .yellow
        
        if !isSwiftUI {
            let switchView = UISwitch()
            let switchItem = UIBarButtonItem(customView: switchView)
            self.navigationItem.rightBarButtonItem = switchItem
            switchView.do {
                $0.onTintColor = .primary01
                $0.addTarget(self, action: #selector(switchValueChanged(_:)), for: .valueChanged)
            }
        }
        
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
        
        contentView.addSubview(self.stackView)
        self.stackView.then {
            $0.axis = .vertical
            $0.spacing = 20.0
            $0.alignment = .center
        }.snp.makeConstraints {
            $0.top.bottom.equalToSuperview().inset(20.0)
            $0.width.equalTo(150.0)
            $0.centerX.equalToSuperview()
        }
        
        if isSwiftUI {
            self.addSwiftUIButtons()
            return
        }
        
        let testStackView = UIStackView()
        self.stackView.addArrangedSubview(testStackView)
        testStackView.do {
            $0.axis = .horizontal
            $0.spacing = 20.0
            $0.alignment = .fill
        }
        
        for i in 0..<2 {
            let label = UILabel()
            testStackView.addArrangedSubview(label)
            label.do {
                $0.text = "test_\(i)"
            }
        }
        
        let testButton = DealiControl.btnFilledLarge03()
        testStackView.addArrangedSubview(testButton)
        testButton.do {
            $0.isFixedSize = true
            $0.title = "PDF 다운로드"
            $0.leftImage = ClickableImage(UIImage.dealiIcon(named: "ic_download_2")?.resize(CGSize(width: 16.0, height: 16.0)))
        }
        
        self.addInjectedButtons()
        
        var buttonArray: [UIView] = []

        let largeButtonArray: [UIView] = [DealiControl.btnFilledLarge01(),
                                          DealiControl.btnFilledLarge02(),
                                          DealiControl.btnFilledLarge03(),
                                          DealiControl.btnFilledLarge04(),
                                          DealiControl.btnFilledLarge05(),
                                          DealiControl.btnFilledLarge06(),
                                          DealiControl.btnFilledRoundLarge01(),
                                          DealiControl.btnFilledRoundLarge02(),
                                          DealiControl.btnFilledRoundLarge03(),
                                          DealiControl.btnFilledRoundLarge04(),
                                          DealiControl.btnFilledRoundLarge05(),
                                          DealiControl.btnFilledRoundLarge06(),
                                          DealiControl.btnFilledTonalLarge01(),
                                          DealiControl.btnFilledTonalLarge02(),
                                          DealiControl.btnFilledTonalLarge03(),
                                          DealiControl.btnFilledTonalLarge04(),
                                          DealiControl.btnFilledTonalLarge05(),
                                          DealiControl.btnFilledTonalLarge06(),
                                          DealiControl.btnFilledTonalRoundLarge01(),
                                          DealiControl.btnFilledTonalRoundLarge02(),
                                          DealiControl.btnFilledTonalRoundLarge03(),
                                          DealiControl.btnFilledTonalRoundLarge04(),
                                          DealiControl.btnFilledTonalRoundLarge05(),
                                          DealiControl.btnFilledTonalRoundLarge06(),
                                          DealiControl.btnOutlineLarge01(),
                                          DealiControl.btnOutlineLarge02(),
                                          DealiControl.btnOutlineLarge03(),
                                          DealiControl.btnOutlineLarge04(),
                                          DealiControl.btnOutlineLarge05(),
                                          DealiControl.btnOutlineLarge06(),
                                          DealiControl.btnOutlineRoundLarge01(),
                                          DealiControl.btnOutlineRoundLarge02(),
                                          DealiControl.btnOutlineRoundLarge03(),
                                          DealiControl.btnOutlineRoundLarge04(),
                                          DealiControl.btnOutlineRoundLarge05(),
                                          DealiControl.btnOutlineRoundLarge06(),
                                          DealiControl.btnOutlineBgLarge01(),
                                          DealiControl.btnOutlineBgLarge03(),
                                          DealiControl.btnOutlineBgLarge04(),
                                          DealiControl.btnOutlineBgLarge05(),
                                          DealiControl.btnOutlineBgLarge06(),
                                          DealiControl.btnOutlineBgRoundLarge01(),
                                          DealiControl.btnOutlineBgRoundLarge03(),
                                          DealiControl.btnOutlineBgRoundLarge04(),
                                          DealiControl.btnOutlineBgRoundLarge05(),
                                          DealiControl.btnOutlineBgRoundLarge06(),
                                          DealiControl.btnTextLarge01(),
                                          DealiControl.btnTextLarge02(),
                                          DealiControl.btnTextLarge03(),
                                          DealiControl.btnTextLarge04(),
                                          DealiControl.btnTextLarge05(),
                                          DealiControl.btnTextLarge06(),
                                          DealiControl.btnTextLarge07(),
                                          DealiControl.btnTextRoundLarge01(),
                                          DealiControl.btnTextRoundLarge02(),
                                          DealiControl.btnTextRoundLarge03(),
                                          DealiControl.btnTextRoundLarge04(),
                                          DealiControl.btnTextRoundLarge05(),
                                          DealiControl.btnTextRoundLarge06(),
                                          DealiControl.btnTextRoundLarge07()
        ]

        let mediumButtonArray: [UIView] = [DealiControl.btnFilledMedium01(),
                                           DealiControl.btnFilledMedium02(),
                                           DealiControl.btnFilledMedium03(),
                                           DealiControl.btnFilledMedium04(),
                                           DealiControl.btnFilledMedium05(),
                                           DealiControl.btnFilledMedium06(),
                                           DealiControl.btnFilledRoundMedium01(),
                                           DealiControl.btnFilledRoundMedium02(),
                                           DealiControl.btnFilledRoundMedium03(),
                                           DealiControl.btnFilledRoundMedium04(),
                                           DealiControl.btnFilledRoundMedium05(),
                                           DealiControl.btnFilledRoundMedium06(),
                                           DealiControl.btnFilledTonalMedium01(),
                                           DealiControl.btnFilledTonalMedium02(),
                                           DealiControl.btnFilledTonalMedium03(),
                                           DealiControl.btnFilledTonalMedium04(),
                                           DealiControl.btnFilledTonalMedium05(),
                                           DealiControl.btnFilledTonalMedium06(),
                                           DealiControl.btnFilledTonalRoundMedium01(),
                                           DealiControl.btnFilledTonalRoundMedium02(),
                                           DealiControl.btnFilledTonalRoundMedium03(),
                                           DealiControl.btnFilledTonalRoundMedium04(),
                                           DealiControl.btnFilledTonalRoundMedium05(),
                                           DealiControl.btnFilledTonalRoundMedium06(),
                                           DealiControl.btnOutlineMedium01(),
                                           DealiControl.btnOutlineMedium02(),
                                           DealiControl.btnOutlineMedium03(),
                                           DealiControl.btnOutlineMedium04(),
                                           DealiControl.btnOutlineMedium05(),
                                           DealiControl.btnOutlineMedium06(),
                                           DealiControl.btnOutlineRoundMedium01(),
                                           DealiControl.btnOutlineRoundMedium02(),
                                           DealiControl.btnOutlineRoundMedium03(),
                                           DealiControl.btnOutlineRoundMedium04(),
                                           DealiControl.btnOutlineRoundMedium05(),
                                           DealiControl.btnOutlineRoundMedium06(),
                                           DealiControl.btnOutlineBgMedium01(),
                                           DealiControl.btnOutlineBgMedium03(),
                                           DealiControl.btnOutlineBgMedium04(),
                                           DealiControl.btnOutlineBgMedium05(),
                                           DealiControl.btnOutlineBgMedium06(),
                                           DealiControl.btnOutlineBgRoundMedium01(),
                                           DealiControl.btnOutlineBgRoundMedium03(),
                                           DealiControl.btnOutlineBgRoundMedium04(),
                                           DealiControl.btnOutlineBgRoundMedium05(),
                                           DealiControl.btnOutlineBgRoundMedium06(),
                                           DealiControl.btnTextMedium01(),
                                           DealiControl.btnTextMedium02(),
                                           DealiControl.btnTextMedium03(), 
                                           DealiControl.btnTextMedium04(),
                                           DealiControl.btnTextMedium05(),
                                           DealiControl.btnTextMedium06(),
                                           DealiControl.btnTextMedium07(),
                                           DealiControl.btnTextRoundMedium01(),
                                           DealiControl.btnTextRoundMedium02(),
                                           DealiControl.btnTextRoundMedium03(),
                                           DealiControl.btnTextRoundMedium04(),
                                           DealiControl.btnTextRoundMedium05(),
                                           DealiControl.btnTextRoundMedium06(),
                                           DealiControl.btnTextRoundMedium07()
                                             ]
        
        let semiMediumButtonArray: [UIView] = [DealiControl.btnFilledSemiMedium01(),
                                               DealiControl.btnFilledSemiMedium02(),
                                               DealiControl.btnFilledSemiMedium03(),
                                               DealiControl.btnFilledSemiMedium04(),
                                               DealiControl.btnFilledSemiMedium05(),
                                               DealiControl.btnFilledSemiMedium06(),
                                               DealiControl.btnFilledRoundSemiMedium01(),
                                               DealiControl.btnFilledRoundSemiMedium02(),
                                               DealiControl.btnFilledRoundSemiMedium03(),
                                               DealiControl.btnFilledRoundSemiMedium04(),
                                               DealiControl.btnFilledRoundSemiMedium05(),
                                               DealiControl.btnFilledRoundSemiMedium06(),
                                               DealiControl.btnFilledTonalSemiMedium01(),
                                               DealiControl.btnFilledTonalSemiMedium02(),
                                               DealiControl.btnFilledTonalSemiMedium03(),
                                               DealiControl.btnFilledTonalSemiMedium04(),
                                               DealiControl.btnFilledTonalSemiMedium05(),
                                               DealiControl.btnFilledTonalSemiMedium06(),
                                               DealiControl.btnFilledTonalRoundSemiMedium01(),
                                               DealiControl.btnFilledTonalRoundSemiMedium02(),
                                               DealiControl.btnFilledTonalRoundSemiMedium03(),
                                               DealiControl.btnFilledTonalRoundSemiMedium04(),
                                               DealiControl.btnFilledTonalRoundSemiMedium05(),
                                               DealiControl.btnFilledTonalRoundSemiMedium06(),
                                               DealiControl.btnOutlineSemiMedium01(),
                                               DealiControl.btnOutlineSemiMedium02(),
                                               DealiControl.btnOutlineSemiMedium03(),
                                               DealiControl.btnOutlineSemiMedium04(),
                                               DealiControl.btnOutlineSemiMedium05(),
                                               DealiControl.btnOutlineSemiMedium06(),
                                               DealiControl.btnOutlineRoundSemiMedium01(),
                                               DealiControl.btnOutlineRoundSemiMedium02(),
                                               DealiControl.btnOutlineRoundSemiMedium03(),
                                               DealiControl.btnOutlineRoundSemiMedium04(),
                                               DealiControl.btnOutlineRoundSemiMedium05(),
                                               DealiControl.btnOutlineRoundSemiMedium06(),
                                               DealiControl.btnOutlineBgSemiMedium01(),
                                               DealiControl.btnOutlineBgSemiMedium03(),
                                               DealiControl.btnOutlineBgSemiMedium04(),
                                               DealiControl.btnOutlineBgSemiMedium05(),
                                               DealiControl.btnOutlineBgSemiMedium06(),
                                               DealiControl.btnOutlineBgRoundSemiMedium01(),
                                               DealiControl.btnOutlineBgRoundSemiMedium03(),
                                               DealiControl.btnOutlineBgRoundSemiMedium04(),
                                               DealiControl.btnOutlineBgRoundSemiMedium05(),
                                               DealiControl.btnOutlineBgRoundSemiMedium06(),
                                               DealiControl.btnTextSemiMedium01(),
                                               DealiControl.btnTextSemiMedium02(),
                                               DealiControl.btnTextSemiMedium03(),
                                               DealiControl.btnTextSemiMedium04(),
                                               DealiControl.btnTextSemiMedium05(),
                                               DealiControl.btnTextSemiMedium06(),
                                               DealiControl.btnTextSemiMedium07(),
                                               DealiControl.btnTextRoundSemiMedium01(),
                                               DealiControl.btnTextRoundSemiMedium02(),
                                               DealiControl.btnTextRoundSemiMedium03(),
                                               DealiControl.btnTextRoundSemiMedium04(),
                                               DealiControl.btnTextRoundSemiMedium05(),
                                               DealiControl.btnTextRoundSemiMedium06(),
                                               DealiControl.btnTextRoundSemiMedium07()
                                           ]
        
        let smallButtonArray: [UIView] = [DealiControl.btnFilledSmall01(),
                                          DealiControl.btnFilledSmall02(),
                                          DealiControl.btnFilledSmall03(),
                                          DealiControl.btnFilledSmall04(),
                                          DealiControl.btnFilledSmall05(),
                                          DealiControl.btnFilledSmall06(),
                                          DealiControl.btnFilledRoundSmall01(),
                                          DealiControl.btnFilledRoundSmall02(),
                                          DealiControl.btnFilledRoundSmall03(),
                                          DealiControl.btnFilledRoundSmall04(),
                                          DealiControl.btnFilledRoundSmall05(),
                                          DealiControl.btnFilledRoundSmall06(),
                                          DealiControl.btnFilledTonalSmall01(),
                                          DealiControl.btnFilledTonalSmall02(),
                                          DealiControl.btnFilledTonalSmall03(),
                                          DealiControl.btnFilledTonalSmall04(),
                                          DealiControl.btnFilledTonalSmall05(),
                                          DealiControl.btnFilledTonalSmall06(),
                                          DealiControl.btnFilledTonalRoundSmall01(),
                                          DealiControl.btnFilledTonalRoundSmall02(),
                                          DealiControl.btnFilledTonalRoundSmall03(),
                                          DealiControl.btnFilledTonalRoundSmall04(),
                                          DealiControl.btnFilledTonalRoundSmall05(),
                                          DealiControl.btnFilledTonalRoundSmall06(),
                                          DealiControl.btnOutlineSmall01(),
                                          DealiControl.btnOutlineSmall02(),
                                          DealiControl.btnOutlineSmall03(),
                                          DealiControl.btnOutlineSmall04(),
                                          DealiControl.btnOutlineSmall05(),
                                          DealiControl.btnOutlineSmall06(),
                                          DealiControl.btnOutlineRoundSmall01(),
                                          DealiControl.btnOutlineRoundSmall02(),
                                          DealiControl.btnOutlineRoundSmall03(),
                                          DealiControl.btnOutlineRoundSmall04(),
                                          DealiControl.btnOutlineRoundSmall05(),
                                          DealiControl.btnOutlineRoundSmall06(),
                                          DealiControl.btnOutlineBgSmall01(),
                                          DealiControl.btnOutlineBgSmall03(),
                                          DealiControl.btnOutlineBgSmall04(),
                                          DealiControl.btnOutlineBgSmall05(),
                                          DealiControl.btnOutlineBgSmall06(),
                                          DealiControl.btnOutlineBgRoundSmall01(),
                                          DealiControl.btnOutlineBgRoundSmall03(),
                                          DealiControl.btnOutlineBgRoundSmall04(),
                                          DealiControl.btnOutlineBgRoundSmall05(),
                                          DealiControl.btnOutlineBgRoundSmall06(),
                                          DealiControl.btnTextSmall01(),
                                          DealiControl.btnTextSmall02(),
                                          DealiControl.btnTextSmall03(),
                                          DealiControl.btnTextSmall04(),
                                          DealiControl.btnTextSmall05(),
                                          DealiControl.btnTextSmall06(),
                                          DealiControl.btnTextSmall07(),
                                          DealiControl.btnTextRoundSmall01(),
                                          DealiControl.btnTextRoundSmall02(),
                                          DealiControl.btnTextRoundSmall03(),
                                          DealiControl.btnTextRoundSmall04(),
                                          DealiControl.btnTextRoundSmall05(),
                                          DealiControl.btnTextRoundSmall06(),
                                          DealiControl.btnTextRoundSmall07()
                                        ]
        
        
        buttonArray += largeButtonArray
        buttonArray += mediumButtonArray
        buttonArray += semiMediumButtonArray
        buttonArray += smallButtonArray
        
        
        buttonArray.forEach { button in
           if let new = button as? ClickableUnitButtonComponent {
               
               switch Int.random(in: 0...2) {
               case 0:
                   new.title = "한줄 텍스트 버튼입니다."
                   new.numberOfLines = 1

               case 1:
                   new.title = "두줄 텍스트 버튼입니다.\n두줄 텍스트 버튼입니다."
                   new.numberOfLines = 2
               default:
                   new.title = "세줄 텍스트 버튼입니다.\n세줄 텍스트 버튼입니다.\n세줄 텍스트 버튼입니다."
                   new.numberOfLines = 0
               }
               
               
                switch Int.random(in: 0...3) {
                case 0:
                    new.leftImage = ClickableImage(DealiIcon.ic_info.image)
                case 1:
                    new.rightImage = ClickableImage(DealiIcon.ic_arrow_right.image)
                case 2:
                    new.leftImage = ClickableImage(DealiIcon.ic_info.image, needOriginColor: true)
                    new.rightImage = ClickableImage(DealiIcon.ic_arrow_right.image, needOriginColor: true)
                default:
                    break
                }
            }
            
            self.stackView.addArrangedSubview(button)
        }

    }
    
    /// 사이즈·스타일·색을 밖에서 넣어 만드는 버튼 예시
    private func addInjectedButtons() {
        let titleLabel = UILabel()
        self.stackView.addArrangedSubview(titleLabel)
        titleLabel.do {
            $0.text = "size · style · color 주입"
            $0.font = .b3sb13
            $0.textColor = .g100
        }
        
        let moaColor = ClickableUnitButtonColor(
            normal: ClickableUnitButtonColorSet(background: .primary04, text: .secondary07, border: .secondary07),
            disabled: ClickableUnitButtonColorSet(background: .primary04, text: .g50, border: .g30),
            selected: ClickableUnitButtonColorSet(background: .secondary08, text: .secondary07, border: .secondary07)
        )
        let filledColor = ClickableUnitButtonColor(
            normal: ClickableUnitButtonColorSet(background: .secondary07, text: .primary04),
            disabled: ClickableUnitButtonColorSet(background: .g20, text: .g50)
        )
        let textColor = ClickableUnitButtonColor(
            normal: ClickableUnitButtonColorSet(background: .clear, text: .secondary07),
            disabled: ClickableUnitButtonColorSet(background: .clear, text: .g50)
        )
        
        // 탭하면 선택 색으로 바뀐다
        let selectableButton = ClickableUnitButtonComponent(size: .small, style: .outlineRound, color: moaColor)
        self.stackView.addArrangedSubview(selectableButton)
        selectableButton.do {
            $0.title = "선택"
            $0.addTarget(self, action: #selector(injectedSelectableButtonPressed(_:)), for: .touchUpInside)
        }
        
        let disabledButton = ClickableUnitButtonComponent(size: .small, style: .outlineRound, color: moaColor)
        self.stackView.addArrangedSubview(disabledButton)
        disabledButton.do {
            $0.title = "비활성"
            $0.isEnabled = false
        }
        
        let filledButton = ClickableUnitButtonComponent(size: .medium, style: .filled, color: filledColor)
        self.stackView.addArrangedSubview(filledButton)
        filledButton.title = "filled medium"
        
        let textButton = ClickableUnitButtonComponent(size: .semiMedium, style: .textRound, color: textColor)
        self.stackView.addArrangedSubview(textButton)
        textButton.title = "textRound semiMedium"
        
        // 폰트·여백·모서리를 기본값에서 바꾼 예시
        let overriddenButton = ClickableUnitButtonComponent(size: .small, style: .outline, color: moaColor)
        self.stackView.addArrangedSubview(overriddenButton)
        overriddenButton.do {
            $0.title = "값 변경"
            $0.titleFont = .b2sb14
            $0.heightPadding = 12.0
            $0.widthPadding = ClickableUnitButtonWidthPadding(normal: 24.0, withImage: 20.0)
            $0.cornerRadius = 12.0
        }
        
        // 탭하면 생성 뒤에 색을 바꾼다
        let recolorButton = ClickableUnitButtonComponent(size: .medium, style: .filledRound, color: filledColor)
        self.stackView.addArrangedSubview(recolorButton)
        recolorButton.do {
            $0.title = "색 변경"
            $0.addTarget(self, action: #selector(injectedRecolorButtonPressed(_:)), for: .touchUpInside)
        }
    }
    
    @objc func injectedSelectableButtonPressed(_ sender: ClickableUnitButtonComponent) {
        sender.isSelected.toggle()
        sender.title = (sender.isSelected == true ? "해제" : "선택")
    }
    
    @objc func injectedRecolorButtonPressed(_ sender: ClickableUnitButtonComponent) {
        sender.isSelected.toggle()
        let background: UIColor = (sender.isSelected == true ? .secondary08 : .secondary07)
        let text: UIColor = (sender.isSelected == true ? .secondary07 : .primary04)
        sender.color = ClickableUnitButtonColor(
            normal: ClickableUnitButtonColorSet(background: background, text: text),
            disabled: ClickableUnitButtonColorSet(background: .g20, text: .g50)
        )
    }
    
    @objc func btnTextMediumPrimary02Pressed(_ sender: ClickableUnitButtonComponent) {
     
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @objc func switchValueChanged(_ swc: UISwitch) {
        self.stackView.subviews.forEach { view in
            if let b = view as? ClickableUnitButtonComponent {
//                b.isEnabled = !swc.isOn
                if swc.isOn {
                    b.startIndicator()
                } else {
                    b.stopIndicator()
                }
            }
        }
        
    }
    
}

extension ButtonViewController {
    func addSwiftUIStyleButtons() {
        // Loading
        let loadingStackview = UIStackView()
        loadingStackview.do {
            $0.spacing = 10
            $0.axis = .horizontal
        }
        
        let loadingViewModel = ButtonViewModel(type: .btnFilledLarge01, title: "setLoading")
        let loadingButton = ButtonView(viewModel: loadingViewModel) {
            loadingViewModel.isLoading.toggle()
        }.UIKit()
        loadingStackview.addArrangedSubview(loadingButton)
        
        let onViewModel = ButtonViewModel(type: .btnOutlineBgLarge01, title: "On")
        let buttonOn = ButtonView(viewModel: onViewModel) {
            loadingViewModel.isLoading = true
        }.UIKit()
        loadingStackview.addArrangedSubview(buttonOn)
        
        let offViewModel = ButtonViewModel(type: .btnOutlineBgLarge01, title: "Off")
        let buttonOff = ButtonView(viewModel: offViewModel) {
            loadingViewModel.isLoading = false
        }.UIKit()
        loadingStackview.addArrangedSubview(buttonOff)
        
        self.stackView.addArrangedSubview(loadingStackview)
        
        
        // Enabled
        let enabledButtonStackview = UIStackView()
        enabledButtonStackview.do {
            $0.spacing = 10
            $0.axis = .horizontal
        }
        
        let enabledViewModel = ButtonViewModel(type: .btnFilledLarge01, title: "isEnabled True")
        enabledViewModel.leftImage = ClickableImage(DealiIcon.ic_info.image)
        let enabledButton = ButtonView(viewModel: enabledViewModel).UIKit()
        enabledButtonStackview.addArrangedSubview(enabledButton)
        
        let enableToggleViewModel = ButtonViewModel(type: .btnOutlineBgLarge01, title: "Enabled")
        let enableToggle = ButtonView(viewModel: enableToggleViewModel) {
            enabledViewModel.isEnabled = true
        }.UIKit()
        enabledButtonStackview.addArrangedSubview(enableToggle)
        
        let disableToggleViewModel = ButtonViewModel(type: .btnOutlineBgLarge01, title: "Disabled")
        let disableToggle = ButtonView(viewModel: disableToggleViewModel) {
            enabledViewModel.isEnabled = false
        }.UIKit()
        enabledButtonStackview.addArrangedSubview(disableToggle)
        
        self.stackView.addArrangedSubview(enabledButtonStackview)
        
        // Image
        let imageButtonStackview = UIStackView()
        imageButtonStackview.do {
            $0.spacing = 10
            $0.axis = .horizontal
        }
        
        let image = UIImage.dealiIcon(named: "ic_download_2")?.resize(CGSize(width: 16.0, height: 16.0))
        
        let leftImageViewModel = ButtonViewModel(
            type: .btnFilledSemiMedium01,
            title: "Left Image",
            leftImage: ClickableImage(image)
        )
        let leftImageButton = ButtonView(viewModel: leftImageViewModel).UIKit()
        imageButtonStackview.addArrangedSubview(leftImageButton)
        
        let rightImageViewModel = ButtonViewModel(
            type: .btnFilledSemiMedium01,
            title: "Right Image",
            rightImage: ClickableImage(image),
            titleAlignment: .trailing
        )
        let rightImageButton = ButtonView(viewModel: rightImageViewModel).UIKit()
        imageButtonStackview.addArrangedSubview(rightImageButton)
        
        let bothImageViewModel = ButtonViewModel(
            type: .btnFilledSemiMedium01,
            title: "Both Image",
            leftImage: ClickableImage(image),
            rightImage: ClickableImage(image),
            titleAlignment: .center
        )
        let bothImageButton = ButtonView(viewModel: bothImageViewModel).UIKit()
        imageButtonStackview.addArrangedSubview(bothImageButton)
        
        self.stackView.addArrangedSubview(imageButtonStackview)
    }
    
    func addSwiftUIButtons() {
        addSwiftUIStyleButtons()
        
        var buttonStyleArray: [ButtonView.ButtonConfigStyle] = []
        
        let largeButtonStyleArray: [ButtonView.ButtonConfigStyle] = [
            .btnFilledLarge01,
            .btnFilledLarge02,
            .btnFilledLarge03,
            .btnFilledLarge04,
            .btnFilledLarge05,
            .btnFilledLarge06,
            
            .btnFilledRoundLarge01,
            .btnFilledRoundLarge02,
            .btnFilledRoundLarge03,
            .btnFilledRoundLarge04,
            .btnFilledRoundLarge05,
            .btnFilledRoundLarge06,
            
            .btnFilledTonalLarge01,
            .btnFilledTonalLarge02,
            .btnFilledTonalLarge03,
            .btnFilledTonalLarge04,
            .btnFilledTonalLarge05,
            .btnFilledTonalLarge06,

            .btnFilledTonalRoundLarge01,
            .btnFilledTonalRoundLarge02,
            .btnFilledTonalRoundLarge03,
            .btnFilledTonalRoundLarge04,
            .btnFilledTonalRoundLarge05,
            .btnFilledTonalRoundLarge06,
            
            .btnOutlineLarge01,
            .btnOutlineLarge02,
            .btnOutlineLarge03,
            .btnOutlineLarge04,
            .btnOutlineLarge05,
            .btnOutlineLarge06,
            .btnOutlineRoundLarge01,
            .btnOutlineRoundLarge02,
            .btnOutlineRoundLarge03,
            .btnOutlineRoundLarge04,
            .btnOutlineRoundLarge05,
            .btnOutlineRoundLarge06,
            
            .btnOutlineBgLarge01,
            .btnOutlineBgLarge03,
            .btnOutlineBgLarge04,
            .btnOutlineBgLarge05,
            .btnOutlineBgLarge06,

            .btnOutlineBgRoundLarge01,
            .btnOutlineBgRoundLarge03,
            .btnOutlineBgRoundLarge04,
            .btnOutlineBgRoundLarge05,
            .btnOutlineBgRoundLarge06,
            
            .btnTextLarge01,
            .btnTextLarge02,
            .btnTextLarge03,
            .btnTextLarge04,
            .btnTextLarge05,
            .btnTextLarge06,
            .btnTextLarge07,
            .btnTextRoundLarge01,
            .btnTextRoundLarge02,
            .btnTextRoundLarge03,
            .btnTextRoundLarge04,
            .btnTextRoundLarge05,
            .btnTextRoundLarge06,
            .btnTextRoundLarge07
        ]
        
        let mediumButtonStyleArray: [ButtonView.ButtonConfigStyle] = [
            .btnFilledMedium01,
            .btnFilledMedium02,
            .btnFilledMedium03,
            .btnFilledMedium04,
            .btnFilledMedium05,
            .btnFilledMedium06,
            
            .btnFilledRoundMedium01,
            .btnFilledRoundMedium02,
            .btnFilledRoundMedium03,
            .btnFilledRoundMedium04,
            .btnFilledRoundMedium05,
            .btnFilledRoundMedium06,
            
            .btnFilledTonalMedium01,
            .btnFilledTonalMedium02,
            .btnFilledTonalMedium03,
            .btnFilledTonalMedium04,
            .btnFilledTonalMedium05,
            .btnFilledTonalMedium06,

            .btnFilledTonalRoundMedium01,
            .btnFilledTonalRoundMedium02,
            .btnFilledTonalRoundMedium03,
            .btnFilledTonalRoundMedium04,
            .btnFilledTonalRoundMedium05,
            .btnFilledTonalRoundMedium06,
            
            .btnOutlineMedium01,
            .btnOutlineMedium02,
            .btnOutlineMedium03,
            .btnOutlineMedium04,
            .btnOutlineMedium05,
            .btnOutlineMedium06,
            .btnOutlineRoundMedium01,
            .btnOutlineRoundMedium02,
            .btnOutlineRoundMedium03,
            .btnOutlineRoundMedium04,
            .btnOutlineRoundMedium05,
            .btnOutlineRoundMedium06,
            
            .btnOutlineBgMedium01,
            .btnOutlineBgMedium03,
            .btnOutlineBgMedium04,
            .btnOutlineBgMedium05,
            .btnOutlineBgMedium06,

            .btnOutlineBgRoundMedium01,
            .btnOutlineBgRoundMedium03,
            .btnOutlineBgRoundMedium04,
            .btnOutlineBgRoundMedium05,
            .btnOutlineBgRoundMedium06,
            
            .btnTextMedium01,
            .btnTextMedium02,
            .btnTextMedium03,
            .btnTextMedium04,
            .btnTextMedium05,
            .btnTextMedium06,
            .btnTextMedium07,
            .btnTextRoundMedium01,
            .btnTextRoundMedium02,
            .btnTextRoundMedium03,
            .btnTextRoundMedium04,
            .btnTextRoundMedium05,
            .btnTextRoundMedium06,
            .btnTextRoundMedium07
        ]
        
        let semiMediumButtonStyleArray: [ButtonView.ButtonConfigStyle] = [
            .btnFilledSemiMedium01,
            .btnFilledSemiMedium02,
            .btnFilledSemiMedium03,
            .btnFilledSemiMedium04,
            .btnFilledSemiMedium05,
            .btnFilledSemiMedium06,
            
            .btnFilledRoundSemiMedium01,
            .btnFilledRoundSemiMedium02,
            .btnFilledRoundSemiMedium03,
            .btnFilledRoundSemiMedium04,
            .btnFilledRoundSemiMedium05,
            .btnFilledRoundSemiMedium06,
            
            .btnFilledTonalSemiMedium01,
            .btnFilledTonalSemiMedium02,
            .btnFilledTonalSemiMedium03,
            .btnFilledTonalSemiMedium04,
            .btnFilledTonalSemiMedium05,
            .btnFilledTonalSemiMedium06,

            .btnFilledTonalRoundSemiMedium01,
            .btnFilledTonalRoundSemiMedium02,
            .btnFilledTonalRoundSemiMedium03,
            .btnFilledTonalRoundSemiMedium04,
            .btnFilledTonalRoundSemiMedium05,
            .btnFilledTonalRoundSemiMedium06,
            
            .btnOutlineSemiMedium01,
            .btnOutlineSemiMedium02,
            .btnOutlineSemiMedium03,
            .btnOutlineSemiMedium04,
            .btnOutlineSemiMedium05,
            .btnOutlineSemiMedium06,
            .btnOutlineRoundSemiMedium01,
            .btnOutlineRoundSemiMedium02,
            .btnOutlineRoundSemiMedium03,
            .btnOutlineRoundSemiMedium04,
            .btnOutlineRoundSemiMedium05,
            .btnOutlineRoundSemiMedium06,
            
            .btnOutlineBgSemiMedium01,
            .btnOutlineBgSemiMedium03,
            .btnOutlineBgSemiMedium04,
            .btnOutlineBgSemiMedium05,
            .btnOutlineBgSemiMedium06,

            .btnOutlineBgRoundSemiMedium01,
            .btnOutlineBgRoundSemiMedium03,
            .btnOutlineBgRoundSemiMedium04,
            .btnOutlineBgRoundSemiMedium05,
            .btnOutlineBgRoundSemiMedium06,
            
            .btnTextSemiMedium01,
            .btnTextSemiMedium02,
            .btnTextSemiMedium03,
            .btnTextSemiMedium04,
            .btnTextSemiMedium05,
            .btnTextSemiMedium06,
            .btnTextSemiMedium07,
            .btnTextRoundSemiMedium01,
            .btnTextRoundSemiMedium02,
            .btnTextRoundSemiMedium03,
            .btnTextRoundSemiMedium04,
            .btnTextRoundSemiMedium05,
            .btnTextRoundSemiMedium06,
            .btnTextRoundSemiMedium07
        ]
        
        let smallButtonStyleArray: [ButtonView.ButtonConfigStyle] = [
            .btnFilledSmall01,
            .btnFilledSmall02,
            .btnFilledSmall03,
            .btnFilledSmall04,
            .btnFilledSmall05,
            .btnFilledSmall06,
            
            .btnFilledRoundSmall01,
            .btnFilledRoundSmall02,
            .btnFilledRoundSmall03,
            .btnFilledRoundSmall04,
            .btnFilledRoundSmall05,
            .btnFilledRoundSmall06,
            
            .btnFilledTonalSmall01,
            .btnFilledTonalSmall02,
            .btnFilledTonalSmall03,
            .btnFilledTonalSmall04,
            .btnFilledTonalSmall05,
            .btnFilledTonalSmall06,

            .btnFilledTonalRoundSmall01,
            .btnFilledTonalRoundSmall02,
            .btnFilledTonalRoundSmall03,
            .btnFilledTonalRoundSmall04,
            .btnFilledTonalRoundSmall05,
            .btnFilledTonalRoundSmall06,
            
            .btnOutlineSmall01,
            .btnOutlineSmall02,
            .btnOutlineSmall03,
            .btnOutlineSmall04,
            .btnOutlineSmall05,
            .btnOutlineSmall06,
            .btnOutlineRoundSmall01,
            .btnOutlineRoundSmall02,
            .btnOutlineRoundSmall03,
            .btnOutlineRoundSmall04,
            .btnOutlineRoundSmall05,
            .btnOutlineRoundSmall06,
            
            .btnOutlineBgSmall01,
            .btnOutlineBgSmall03,
            .btnOutlineBgSmall04,
            .btnOutlineBgSmall05,
            .btnOutlineBgSmall06,

            .btnOutlineBgRoundSmall01,
            .btnOutlineBgRoundSmall03,
            .btnOutlineBgRoundSmall04,
            .btnOutlineBgRoundSmall05,
            .btnOutlineBgRoundSmall06,
            
            .btnTextSmall01,
            .btnTextSmall02,
            .btnTextSmall03,
            .btnTextSmall04,
            .btnTextSmall05,
            .btnTextSmall06,
            .btnTextSmall07,
            .btnTextRoundSmall01,
            .btnTextRoundSmall02,
            .btnTextRoundSmall03,
            .btnTextRoundSmall04,
            .btnTextRoundSmall05,
            .btnTextRoundSmall06,
            .btnTextRoundSmall07,
        ]
        
        buttonStyleArray += largeButtonStyleArray
        buttonStyleArray += mediumButtonStyleArray
        buttonStyleArray += semiMediumButtonStyleArray
        buttonStyleArray += smallButtonStyleArray
        
        buttonStyleArray.forEach { buttonStyle in
            
            var title = "\(buttonStyle)"
            switch Int.random(in: 0...2) {
            case 0:
                title += "\n세줄 텍스트 버튼입니다.\n세줄 텍스트 버튼입니다."
            case 1:
                title += "\n두줄 텍스트 버튼입니다."
            default:
                break
            }
            
            let buttonViewModel = ButtonViewModel(type: buttonStyle, title: title)
            
            switch Int.random(in: 0...3) {
            case 0:
                buttonViewModel.leftImage = ClickableImage(DealiIcon.ic_info.image)
            case 1:
                buttonViewModel.rightImage = ClickableImage(DealiIcon.ic_arrow_right.image)
            case 2:
                buttonViewModel.leftImage = ClickableImage(DealiIcon.ic_info.image, needOriginColor: true)
                buttonViewModel.rightImage = ClickableImage(DealiIcon.ic_arrow_right.image, needOriginColor: true)
            default:
                break
            }
            let button = ButtonView(viewModel: buttonViewModel).UIKit()
            
            self.stackView.addArrangedSubview(button)
        }
    }
}

extension UIImage {
    public func resize(_ size: CGSize) -> UIImage {
        return UIGraphicsImageRenderer(size: size).image { _ in
            draw(in: CGRect(origin: .zero, size: size))
        }
    }
}
