//
//  ExchangeInfo.swift
//  LOTRConverter
//
//  Created by Sergey on 29.09.25.
//

import SwiftUI

struct ExchangeInfo: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack{
            //image of bakcgorund
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
                
            
            VStack{
                //text exchange rates
                Text("Exchange Rates")
                    .font(.largeTitle)
                    .tracking(3)
                
                //text how to do an exchange
                Text("Here at the Prancing Pony, we are happy to offer you a place where you can exchange all the known currencies in the entire world except one. We used to take Brandy Bucks, but after finding out that it was a person instead of a piece of paper, we realized it had no value to us. Below is a simple guide to our currency exchange rates:")
                    .font(.title3)
                    .padding()
                
                ExchangeRate(leftCurrencyImage: .lennakanianDragonCoin, text: "1 Lennakanium = 4 Gold Pieces", rightCurrencyImage: .goldpiece)
                
                ExchangeRate(leftCurrencyImage: .goldpiece, text: "1 Gold Piece = 4 Gold Pennies", rightCurrencyImage: .goldpenny)
                
                ExchangeRate(leftCurrencyImage: .goldpenny, text: "1 Gold Penny = 4 Silver Pieces", rightCurrencyImage: .silverpiece)
//
                ExchangeRate(leftCurrencyImage: .silverpiece, text: "1 Silver Piece = 4 Silver Pennies", rightCurrencyImage: .silverpenny)
//
                ExchangeRate(leftCurrencyImage: .silverpenny, text: "1 Silver Penny = 100 Copper Pennies", rightCurrencyImage: .copperpenny)
                
                //Done button
                Button("Done"){
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)
            }
            .foregroundStyle(.black)
        }
    }
}

#Preview {
    ExchangeInfo()
}
