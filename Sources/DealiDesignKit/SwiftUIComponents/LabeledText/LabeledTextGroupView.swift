//
//  SwiftUIView.swift
//  DealiDesignKit
//
//  Created by Lee Chang Ho on 2/28/25.
//

import SwiftUI

public struct LabeledTextGroupView: View {
    @ObservedObject private var viewModel = ViewModel()

    final class ViewModel: ObservableObject {
        @Published var style: DealiLabeledTextStyle = LabeledTextPreset.labeledTextBullet01.style
        @Published var color: UIColor = LabeledTextPreset.labeledTextBullet01.textColor
        @Published var font: UIFont = LabeledTextPreset.labeledTextBullet01.font
        @Published var itemSpacing: CGFloat = LabeledTextPreset.labeledTextBullet01.itemSpacing
        @Published var title: String?
        @Published var icon: UIImage?
        @Published var titleColor: UIColor = .g100
        @Published var titleFont: UIFont = .b3sb13
        @Published var labeledModelArray: [LabeledTextModel] = []
    }
    
    public init() { }
    
    /// 스타일과 색을 밖에서 넣어 만든다. 폰트와 간격은 스타일이 정한 값으로 시작한다
    /// - Parameter title: 타이틀 문구·아이콘·색·폰트. nil이면 타이틀을 그리지 않는다
    public init(style: DealiLabeledTextStyle, color: UIColor, title: DealiLabeledTextTitle? = nil) {
        self.viewModel.style = style
        self.viewModel.color = color
        self.viewModel.font = style.font
        self.viewModel.itemSpacing = style.itemSpacing
        if let title {
            self.viewModel.title = title.text
            self.viewModel.icon = title.imageName.flatMap { UIImage.dealiIcon(named: $0) }
            self.viewModel.titleColor = title.color
            self.viewModel.titleFont = title.font
        }
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 8.0) {
            HStack(alignment: .center, spacing: 8.0) {
                if let titleIconImage = viewModel.icon {
                    Image(uiImage: titleIconImage).renderingMode(.template).resizable().foregroundStyle(Color(uiColor: viewModel.titleColor)).frame(width: 16.0, height: 16.0, alignment: .center)
                }
                
                if let title = viewModel.title {
                    Text(title)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .lineLimit(1)
                        .foregroundStyle(Color(uiColor: viewModel.titleColor))
                        .font(viewModel.titleFont)
                }
            }

            ForEach(Array(viewModel.labeledModelArray.enumerated()), id: \.0) { index, model in
                LabeledTextView(style: viewModel.style, color: viewModel.color)
                    .textFont(viewModel.font)
                    .itemSpacing(viewModel.itemSpacing)
                    .model(model)
                    .number(index + 1)
            }
        }
    }
    
    /// DS에 정의된 프리셋을 적용한다. 스타일·색·폰트·간격이 프리셋 값으로 바뀐다
    public func preset(_ preset: LabeledTextPreset) -> Self {
        viewModel.style = preset.style
        viewModel.color = preset.textColor
        viewModel.font = preset.font
        viewModel.itemSpacing = preset.itemSpacing
        return self
    }
    
    /// 항목의 문구·불릿·번호·아이콘 색
    public func color(_ color: UIColor) -> Self {
        viewModel.color = color
        return self
    }
    
    /// 항목 문구 폰트. SwiftUI 기본 `font`와 겹치지 않게 이름을 나눴다
    public func textFont(_ font: UIFont) -> Self {
        viewModel.font = font
        return self
    }
    
    /// 항목의 앞 표시와 문구 사이 간격
    public func itemSpacing(_ itemSpacing: CGFloat) -> Self {
        viewModel.itemSpacing = itemSpacing
        return self
    }
    
    /// 타이틀 글자와 타이틀 아이콘 색
    public func titleColor(_ titleColor: UIColor) -> Self {
        viewModel.titleColor = titleColor
        return self
    }
    
    public func titleFont(_ titleFont: UIFont) -> Self {
        viewModel.titleFont = titleFont
        return self
    }
    
    public func title(_ title: String?) -> Self {
        viewModel.title = title
        return self
    }
    
    public func icon(_ icon: UIImage?) -> Self {
        viewModel.icon = icon
        return self
    }
    
    public func labeledModelArray(_ labeledModelArray: [LabeledTextModel]) -> Self {
        viewModel.labeledModelArray = labeledModelArray
        return self
    }
  
}

#Preview {
    
    let modelArray: [LabeledTextModel] = {
        [
            LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하"), icon: .dealiIcon(named: "ic_plus_ad_forward"), customView: Rectangle().frame(width: 32.0, height: 16.0).foregroundStyle(MbsGradient.gradient01.swiftUIGradient)),
            LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하"), icon: .dealiIcon(named: "ic_plus_ad_forward"), customView: Circle().frame(width: 16.0, height: 16.0).foregroundStyle(MbsGradient.gradient02.swiftUIGradient)),
            LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하"), icon: .dealiIcon(named: "ic_plus_ad_forward"), customView: Rectangle().frame(width: 32.0, height: 16.0).foregroundStyle(MbsGradient.gradient01.swiftUIGradient)),
            LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하"), icon: .dealiIcon(named: "ic_plus_ad_forward"), customView: Circle().frame(width: 16.0, height: 16.0).foregroundStyle(MbsGradient.gradient02.swiftUIGradient)),
            LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하"), icon: .dealiIcon(named: "ic_plus_ad_forward"), customView: Rectangle().frame(width: 32.0, height: 16.0).foregroundStyle(MbsGradient.gradient01.swiftUIGradient))
        ]
    }()
        
    
    VStack(spacing: 20.0) {
        LabeledTextGroupView()
            .preset(.labeledTextBullet01)
            .title("Bullet01")
            .icon(.dealiIcon(named: "ic_info"))
            .labeledModelArray(modelArray)
        
        LabeledTextGroupView()
            .preset(.labeledTextBullet02)
            .labeledModelArray(modelArray)
            .title("Bullet02")
        
        LabeledTextGroupView()
            .preset(.labeledTextNumber01)
            .title("Number01")
            .labeledModelArray(modelArray)
        
        LabeledTextGroupView()
            .preset(.labeledTextNumber02)
            .labeledModelArray(modelArray)
            .icon(.dealiIcon(named: "ic_info"))
            .title("Number02")
        
        LabeledTextGroupView()
            .preset(.labeledTextIcon01)
            .labeledModelArray(modelArray)
            .icon(.dealiIcon(named: "ic_info"))
            .title("Icon01")
        
        LabeledTextGroupView()
            .preset(.labeledTextIcon02)
            .labeledModelArray(modelArray)
            .title("Icon02")
        
        LabeledTextGroupView()
            .title("Custom01")
            .preset(.labeledTextCustom01)
            .labeledModelArray(modelArray)
            .icon(.dealiIcon(named: "ic_info"))
        
        LabeledTextGroupView(style: .bullet,
                             color: .secondary07,
                             title: DealiLabeledTextTitle(text: "style · color 주입", imageName: "ic_info", color: .secondary07, font: .b2sb14))
            .labeledModelArray(modelArray)
        
        LabeledTextGroupView()
            .title("Custom02")
            .preset(.labeledTextCustom01)
            .icon(.dealiIcon(named: "ic_info"))
            .labeledModelArray(modelArray)
    }
    
}
