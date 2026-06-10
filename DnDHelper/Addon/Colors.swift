//
//  Colors.swift
//  Ludwig App
//
//  Created by Alessandro Alberti on 14/12/21.
//

import SwiftUI

extension Color {
    
    // MARK: - PRIMARY
    
    /// A color object with RGB values of 0.99, 0.75, and 0.42, and an alpha value of 1.0.
    public static var orange: Color {
        return Color("orange")
    }
    
    /// A color object with RGB values of 1.0, 0.9, and 0.76, and an alpha value of 1.0.
    public static var lightOrange: Color {
        return Color("lightOrange")
    }

    /// A color object with RGB values of 1.0, 0.9, and 0.76, and an alpha value of 0.3.
    public static var selectedRowOrange: Color {
        return Color("selectedRowOrange")
    }
    
    // MARK: - STATE
    
    /// A color object with RGB values of 0.41, 0.67, and 0.53, and an alpha value of 1.0.
    public static var green: Color {
        return Color("green")
    }
    
    /// A color object with RGB values of 0.9, 0.31, and 0.31, and an alpha value of 1.0.
    public static var red: Color {
        return Color("red")
    }
    
    /// A color object with RGB values of 1.0, 0.54, and 0.54, and an alpha value of 1.0.
    public static var lightRed: Color {
        return Color("lightRed")
    }
    
    /// A color object with RGB values of 0.3, 0.64, and 0.79, and an alpha value of 1.0.
    public static var lightBlue: Color {
        return Color("lightBlue")
    }
    
    // MARK: - TEXT
    
    /// A color object with RGB values of 0.0, 0.22, and 0.38, and an alpha value of 1.0.
    public static var darkBlue: Color {
        return Color("darkBlue")
    }
    
    /// A color object with RGB values of 0.29, 0.37, and 0.4, and an alpha value of 1.0.
    public static var grey4: Color {
        return Color("grey4")
    }
    
    /// A color object with RGB values of 0.46, 0.55, and 0.58, and an alpha value of 1.0.
    public static var grey3: Color {
        return Color("grey3")
    }
    
    // MARK: - BACKGROUND
    
    /// A color object with RGB values of 0.77, 0.77, and 0.77, and an alpha value of 1.0.
    public static var grey2: Color {
        return Color("grey2")
    }
    
    /// A color object with RGB values of 0.9, 0.9, and 0.9, and an alpha value of 1.0.
    public static var grey1: Color {
        return Color("grey1")
    }
    
    /// A color object with RGB values of 0.96, 0.96, and 0.96, and an alpha value of 1.0.
    public static var background: Color {
        return Color("background")
    }
    
    // MARK: - CARD
    
    /// A color object with RGB values of 1.0, 0.54, and 0.54, and an alpha value of 1.0.
    public static var cardPink: Color {
        return Color("card_Pink")
    }
    
    /// A color object with RGB values of 0.33, 0.81, and 0.56, and an alpha value of 1.0.
    public static var cardGreen: Color {
        return Color("card_Green")
    }
    
    /// A color object with RGB values of 0.51, 0.82, and 1.0, and an alpha value of 1.0.
    public static var cardAzure: Color {
        return Color("card_Azure")
    }
    
    /// A color object with RGB values of 1.0, 0.84, and 1.0, and an alpha value of 1.0.
    public static var cardYellow: Color {
        return Color("card_Yellow")
    }
    
    /// A color object with RGB values of 0.21, 0.55, and 0.67, and an alpha value of 1.0.
    public static var cardBlue: Color {
        return Color("card_Blue")
    }
    
    // MARK: - CARD LIGHT
    
    /// A color object with RGB values of 1.0, 0.87, and 0.84, and an alpha value of 1.0.
    public static var cardPinkLight: Color {
        return Color("card_PinkLight")
    }
    
    /// A color object with RGB values of 0.93, 1.0, and 0.96, and an alpha value of 1.0.
    public static var cardGreenLight: Color {
        return Color("card_GreenLight")
    }
    
    /// A color object with RGB values of 0.87, 0.96, and 1.0, and an alpha value of 1.0.
    public static var cardAzureLight: Color {
        return Color("card_AzureLight")
    }
    
    /// A color object with RGB values of 1.0, 0.97, and 0.9, and an alpha value of 1.0.
    public static var cardYellowLight: Color {
        return Color("card_YellowLight")
    }
    
    /// A color object with RGB values of 0.6, 0.77, and 0.84, and an alpha value of 1.0.
    public static var cardBlueLight: Color {
        return Color("card_BlueLight")
    }
    
}


/// Views created in order to show the color palette used within the app divided according to the category.
/// - Note: The orange, green and red colors have been entered using RGB, instead of with the created extension, because the preview gives an error when using the overwritten system colors.
struct Colors_Previews: PreviewProvider {
    
    static var previews: some View {
        // PRIMARY
        VStack(alignment: .leading, spacing: 50){
            Text("Primary")
                .font(.system(size: 30, weight: .semibold))
                .foregroundColor(.grey3)
            
            HStack(spacing: 80){
                ColorPreviewComponent(color: Color(red: 0.992, green: 0.753, blue: 0.42), nameColor: "Orange", hexColor: "#FDC06B")
                ColorPreviewComponent(color: Color.lightOrange, nameColor: "Light Orange", hexColor: "#FFE6C2")
                ColorPreviewComponent(color: Color.selectedRowOrange, nameColor: "Selected Row Orange", hexColor: "#768C94  30%")
            }
        }
        .frame(height: 430).padding(100).background(.white)
        .previewDisplayName("Primary")
        
        // STATE
        VStack(alignment: .leading, spacing: 50){
            Text("State")
                .font(.system(size: 30, weight: .semibold))
                .foregroundColor(.grey3)
            
            HStack(spacing: 80){
                ColorPreviewComponent(color: Color(red: 0.408, green: 0.671, blue: 0.533), nameColor: "Green", hexColor: "#2F80ED")
                ColorPreviewComponent(color: Color(red: 0.9, green: 0.315, blue: 0.315), nameColor: "Red", hexColor: "#ED3A3A")
                ColorPreviewComponent(color: Color.lightRed, nameColor: "Light Red", hexColor: "#FF8A8A")
                ColorPreviewComponent(color: Color.lightBlue, nameColor: "Light Blue", hexColor: "#4DA4C9")
            }
        }
        .frame(height: 430).padding(100).background(.white)
        .previewDisplayName("State")
        
        // TEXT
        VStack(alignment: .leading, spacing: 50){
            Text("Text")
                .font(.system(size: 30, weight: .semibold))
                .foregroundColor(.grey3)
            
            HStack(spacing: 80){
                ColorPreviewComponent(color: .black, nameColor: "Black", hexColor: "#000000")
                ColorPreviewComponent(color: Color.darkBlue, nameColor: "Dark Blue", hexColor: "#003760")
                ColorPreviewComponent(color: Color.grey4, nameColor: "Grey 4", hexColor: "#495E66")
                ColorPreviewComponent(color: Color.grey3, nameColor: "Grey 3", hexColor: "#768C94")
            }
        }
        .frame(height: 430).padding(100).background(.white)
        .previewDisplayName("Text")
        
        // BACKGROUND
        VStack(alignment: .leading, spacing: 50){
            Text("Background")
                .font(.system(size: 30, weight: .semibold))
                .foregroundColor(.grey3)
            
            HStack(spacing: 80){
                ColorPreviewComponent(color: Color.grey2, nameColor: "Grey 2", hexColor: "#C4C4C4")
                ColorPreviewComponent(color: Color.grey1, nameColor: "Grey 1", hexColor: "#E5E5E5")
                ColorPreviewComponent(color: Color.background, nameColor: "Background", hexColor: "#F5F5F5")
            }
        }
        .frame(height: 430).padding(100).background(.white)
        .previewDisplayName("Background")
        
        // CARD
        VStack(alignment: .leading, spacing: 50){
            Text("Card")
                .font(.system(size: 30, weight: .semibold))
                .foregroundColor(.grey3)
            
            HStack(spacing: 80){
                ColorPreviewComponent(color: Color.cardPink, nameColor: "Card_Pink", hexColor: "#FF8A8A")
                ColorPreviewComponent(color: Color.cardGreen, nameColor: "Card_Green", hexColor: "#54CF8F")
                ColorPreviewComponent(color: Color.cardAzure, nameColor: "Card_Azure", hexColor: "#82D2FF")
                ColorPreviewComponent(color: Color.cardYellow, nameColor: "Card_Yellow", hexColor: "#FFD66D")
                ColorPreviewComponent(color: Color.cardBlue, nameColor: "Card_Blue", hexColor: "#368BAA")
            }
        }
        .frame(height: 430).padding(100).background(.white)
        .previewDisplayName("Card")
        
        // CARD LIGHT
        VStack(alignment: .leading, spacing: 50){
            Text("Card Light")
                .font(.system(size: 30, weight: .semibold))
                .foregroundColor(.grey3)
            
            HStack(spacing: 80){
                ColorPreviewComponent(color: Color.cardPinkLight, nameColor: "Card_Pink Light", hexColor: "#FFDDD6")
                ColorPreviewComponent(color: Color.cardGreenLight, nameColor: "Card_Green Light", hexColor: "#EDFFF6")
                ColorPreviewComponent(color: Color.cardAzureLight, nameColor: "Card_Azure Light", hexColor: "#DFF4FF")
                ColorPreviewComponent(color: Color.cardYellowLight, nameColor: "Card_Yellow Light", hexColor: "#FFF8E5")
                ColorPreviewComponent(color: Color.cardBlueLight, nameColor: "Card_Blue Light", hexColor: "#9AC5D5")
            }
        }
        .frame(height: 430).padding(100).background(.white)
        .previewDisplayName("Card Light")
    }
    
}


/// A structure to show within the preview the information of the individual colors used in the application.
struct ColorPreviewComponent: View{
    /// A representation of a color.
    let color: Color
    /// The nomenclature given to the color.
    let nameColor: String
    /// The hexadecimal code of the color.
    let hexColor: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 50){
            
            // Color
            Rectangle()
                .fill(color)
                .frame(width: 200, height: 200)
                .cornerRadius(20)
            
            // Information
            VStack(alignment: .leading, spacing: 10){
                Text(nameColor)
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(.black)
                
                Text(hexColor)
                    .font(.system(size: 40, weight: .regular))
                    .foregroundColor(Color.grey3)
                
            }
            .frame(width: 280, height: 160, alignment: .topLeading)
        }
    }
}
