//
//  CircleImageView.swift
//  Ludwig App
//
//  Created by Alessandro Alberti on 08/12/21.
//

import SwiftUI

/// The circle containing the image of the operator or, in its absence, the placeholder and the button to modify or upload an image.
struct ImageOperator: View {
    
#if os(macOS)
    /// The image of the operator. If it is nil, the placeholder is shown.
    var image: NSImage?
#else
    /// The image of the operator. If it is nil, the placeholder is shown.
    var image: UIImage?
#endif
    /// A Boolean value indicating that the image has been uploaded.
    @State var imageUploaded: Bool = false
    
    /// A Boolean value indicating that the component is placed within the list.
    let isList: Bool
    /// A Boolean value indicating that edit mode is active.
    /// - Note: This parameter is optional. If you omit it, the system uses a default value of false.
    var isSaveButtonActive: Bool = false
    /// Color used for the warning.
    let orangeColor: Color = .orange
    
    
    var body: some View {
        
        ZStack(alignment: .bottomTrailing){
            if let image = image{
                
                // MARK: - IMAGE UPLOADED
                if image.size.height != 0{
#if os(macOS)
                    Image(nsImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .clipShape(Circle())
                        .onAppear{
                            imageUploaded = true
                        }
#else
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .clipShape(Circle())
#endif
                    
                }else{
                    // MARK: - PLACEHOLDER
                    Circle()
                        .fill(Color.grey3)
                        .overlay(
                            Image(systemName: "person.crop.circle")
                                .customText(size: !isList ? 89 : 45, color: .white)
                        )
                        .onAppear{
                            imageUploaded = false
                        }
                }
            }
            else{
                Circle()
                    .fill(Color.grey3)
                    .overlay(
                        Image(systemName: "person.crop.circle")
                            .customText(size: !isList ? 89 : 45, color: .white)
                    )
                    .onAppear{
                        imageUploaded = false
                    }
            }
            
            // MARK: - BUTTON
            if !isList && isSaveButtonActive{
                Circle()
                    .fill(orangeColor)
                    .overlay(
                        Image(systemName: imageUploaded ? "pencil" : "plus")
                            .customText(size: 29, weight: imageUploaded ? .regular : .semibold, color: .white)
                    )
                    .frame(width: DynamicWidth.w48, height: DynamicHeight.h48)
            }
            
        }
        .frame(width: !isList ? DynamicWidth.w115 : DynamicWidth.w58, height: !isList ? DynamicHeight.h115 : DynamicHeight.h58)
    }
}


/// View created to show the Image Operator.
struct ImageOperator_Previews: PreviewProvider {
    static var previews: some View {
        HStack(spacing: 20){
            ImageOperator(isList: true)
            ImageOperator(isList: false, isSaveButtonActive: false)
            ImageOperator(isList: false, isSaveButtonActive: true)
        }
        .padding()
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
    }
}
