//
//  SelectCurrency.swift
//  LOTRConverter
//
//  Created by Sergey on 29.09.25.
//
import SwiftUI

struct SelectCurrency: View {
    @Environment(\.dismiss) var dismiss
    @Binding var topCurrency : Currency
    @Binding var bottomCurrency : Currency

    var body: some View {
        ZStack{
            //background parchment
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack{
                //Text Info
                Text("Select the currency you are starting with:")
                    .fontWeight(.bold)
                //Currencies to start
                IconGrid(selectedCurrency: $topCurrency)
 
                
                //Text Info
                Text("Select the currency you would like to convert to:")
                    .fontWeight(.bold)
                    .padding(.top)
                
                //Currencies to convert to
                IconGrid(selectedCurrency: $bottomCurrency)
                    
                
                //Done Button
                Button("Done"){
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)
              
            }
            .padding()
            .multilineTextAlignment(.center)
            .foregroundStyle(.black)
        }
    }
}
#Preview{
    @Previewable @State var topCurrency : Currency = .silverPenny
    @Previewable @State var bottomCurrency : Currency = .goldPiece
    SelectCurrency(topCurrency: $topCurrency, bottomCurrency: $bottomCurrency)
}
