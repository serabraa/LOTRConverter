//
//  ExchangeRate.swift
//  LOTRConverter
//
//  Created by Sergey on 29.09.25.
//
import SwiftUI

struct ExchangeRate: View {
    let leftCurrencyImage : ImageResource
    let text : String
    let rightCurrencyImage : ImageResource
    var body: some View {
        HStack{
            //left currency image
            Image(leftCurrencyImage)
                .resizable()
                .scaledToFit()
                .frame(height: 33)
            //text about the currency
            Text(text)
            
            //right currency image
            Image(rightCurrencyImage)
                .resizable()
                .scaledToFit()
                .frame(height: 33)
        }
    }
}
#Preview{
    ExchangeRate(leftCurrencyImage: .silverpiece, text: "1 Siler Piece = 4 Silver Pennies", rightCurrencyImage: .silverpenny)
}
