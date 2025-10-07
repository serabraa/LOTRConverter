//
//  IconGrid.swift
//  LOTRConverter
//
//  Created by Sergey on 02.10.25.
//

import SwiftUI

struct IconGrid: View {
    @Binding var selectedCurrency : Currency
    
    var body: some View {
        //Currencies
        LazyVGrid(columns: [GridItem(),GridItem(),GridItem()]){
            ForEach(Currency.allCases){ currency in
                if selectedCurrency == currency {
                    CurrencyIcon(currencyImage: currency.image, currencyName: currency.name)
                        .shadow(color: .black, radius: 10)
                        .overlay {
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(lineWidth: 3)
                                .opacity(0.5)
                        }
                } else {
                    CurrencyIcon(currencyImage: currency.image, currencyName: currency.name)
                        .onTapGesture{
                            selectedCurrency = currency
                        }
                }
            }
        }
    }
}
                


#Preview{
    @Previewable @State var currency : Currency = .goldPenny
    IconGrid(selectedCurrency: $currency)
}
