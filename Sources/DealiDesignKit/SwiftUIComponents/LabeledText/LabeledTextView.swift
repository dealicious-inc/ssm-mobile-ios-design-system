//
//  SwiftUIView.swift
//  DealiDesignKit
//
//  Created by Lee Chang Ho on 2/27/25.
//

import SwiftUI

public struct LabeledTextView: View {
    
    @ObservedObject private var viewModel = ViewModel()

    final class ViewModel: ObservableObject {
        @Published var style: DealiLabeledTextStyle = LabeledTextPreset.labeledTextBullet01.style
        @Published var color: UIColor = LabeledTextPreset.labeledTextBullet01.textColor
        @Published var font: UIFont = LabeledTextPreset.labeledTextBullet01.font
        @Published var itemSpacing: CGFloat = LabeledTextPreset.labeledTextBullet01.itemSpacing
        @Published var model: LabeledTextModel?
        @Published var number: Int?
    }
    
    public init() { }
    
    /// 스타일과 색을 밖에서 넣어 만든다. 폰트와 간격은 스타일이 정한 값으로 시작한다
    public init(style: DealiLabeledTextStyle, color: UIColor) {
        self.viewModel.style = style
        self.viewModel.color = color
        self.viewModel.font = style.font
        self.viewModel.itemSpacing = style.itemSpacing
    }
    
    public var body: some View {
        
        if let model = viewModel.model {
            HStack(alignment: .top, spacing: viewModel.itemSpacing) {
                labelView
                
                Text(model.message)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(Color(uiColor: viewModel.color))
                    .font(viewModel.font)
                    .background(Color.clear)
            }
        }
    }
    
    @ViewBuilder
    private var labelView: some View {
        if let model = viewModel.model {
            let textColor = Color(uiColor: viewModel.color)
            switch viewModel.style {
            case .bullet:
                Circle()
                    .frame(width: 3, height: 3)
                    .foregroundStyle(textColor)
                    .offset(y: 7.5)
                
            case .icon:
                if let icon = model.icon {
                    Image(uiImage: icon)
                        .renderingMode(.template)
                        .resizable()
                        .foregroundStyle(textColor)
                        .frame(width: 16, height: 16)
                        .offset(y: 1)
                }
                
            case .number:
                Text("\(self.viewModel.number ?? 0).")
                    .foregroundStyle(textColor)
                    .font(viewModel.font)
                
            case .custom:
                if let customView = model.customView {
                    customView
                        .foregroundStyle(textColor)
                        .offset(y: 1)
                }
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
    
    /// 문구·불릿·번호·아이콘 색
    public func color(_ color: UIColor) -> Self {
        viewModel.color = color
        return self
    }
    
    /// 문구 폰트. SwiftUI 기본 `font`와 겹치지 않게 이름을 나눴다
    public func textFont(_ font: UIFont) -> Self {
        viewModel.font = font
        return self
    }
    
    /// 앞 표시와 문구 사이 간격
    public func itemSpacing(_ itemSpacing: CGFloat) -> Self {
        viewModel.itemSpacing = itemSpacing
        return self
    }
    
    public func model(_ model: LabeledTextModel) -> Self {
        viewModel.model = model
        return self
    }
    
    public func number(_ number: Int?) -> Self {
        viewModel.number = number
        return self
    }

}

#Preview {
    
    VStack(spacing: 20) {
        LabeledTextView()
            .preset(.labeledTextBullet01)
            .model(LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하")))
        
        LabeledTextView()
            .preset(.labeledTextBullet02)
            .model(LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하").applyStyle(TextStyleAttributes(text: "가나다라", color: .primary01))))
        
        LabeledTextView()
            .preset(.labeledTextNumber01)
            .model(LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하")))
        
        LabeledTextView()
            .preset(.labeledTextNumber02)
            .model(LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하")))
        
        LabeledTextView()
            .preset(.labeledTextIcon01)
            .model(LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하"), icon: .dealiIcon(named: "ic_plus_ad_forward")))
        
        LabeledTextView()
            .preset(.labeledTextIcon02)
            .model(LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하"), icon: .dealiIcon(named: "ic_repeat")))
        
        LabeledTextView()
            .preset(.labeledTextCustom01)
            .model(LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하"), customView: Circle().frame(width: 16.0, height: 16.0).foregroundStyle(MbsGradient.gradient02.swiftUIGradient)))
        
        LabeledTextView(style: .bullet, color: .secondary07)
            .model(LabeledTextModel(message: AttributedString("style · color 주입")))
        
        LabeledTextView(style: .number, color: .g80)
            .color(.secondary07)
            .textFont(.b2sb14)
            .itemSpacing(12.0)
            .model(LabeledTextModel(message: AttributedString("색·폰트·간격 변경")))
            .number(1)
        
        LabeledTextView()
            .preset(.labeledTextCustom02)
            .model(LabeledTextModel(message: AttributedString("내용 가나다라마바사아자차카타파하가나다라마바사아자차카타파하"), customView: Rectangle().frame(width: 32.0, height: 16.0).foregroundStyle(MbsGradient.gradient01.swiftUIGradient)))
    }
}

