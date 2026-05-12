//
//  ContentView.swift
//  Zubear_WatchFinalApp Watch App
//
//  Created by Zubear Nassimi on 2023-12-11.
//  student ID : 991 628 529

import SwiftUI

struct ContentView: View {
    @State private var postalCodes: [PostalCode] = []
    private let postalCodeService = PostalCodeService()

    var body: some View {
        VStack {
            List(postalCodes, id: \.id) { postalCode in
                Text(postalCode.postCode)
            }//list
            .font(.body)
            .onAppear {
                postalCodeService.fetchPostalCodes { fetchedPostalCodes in
                    self.postalCodes = fetchedPostalCodes
                }
            }//onAppear
        }//VStack
    }//body
}//struct

//#Preview {
//    ContentView()
//}
