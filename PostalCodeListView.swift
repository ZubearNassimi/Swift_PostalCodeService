//
//  PostalCodeListView.swift
//  Zubear_Final
//
//  Created by Zubear Nassimi on 2023-12-11.
//  student ID : 991 628 529

import SwiftUI

struct PostalCodeListView: View {
    @State private var postalCodes: [PostalCode] = []
    private let postalCodeService = PostalCodeService()

    var body: some View {
        NavigationView {
            List(postalCodes, id: \.id) { postalCode in
                NavigationLink(destination: MapView(postalCode: postalCode)) {
                    Text(postalCode.postCode)
                }//navigationLink
            }//list
            .navigationTitle("Toronto Postal Codes By Zubear Nassimi")
            .onAppear {
                postalCodeService.fetchPostalCodes { fetchedPostalCodes in
                    self.postalCodes = fetchedPostalCodes
                }
            }//onAppear
        }//NavigationView
    }//body
}//struct

//
//#Preview {
//    PostalCodeListView()
//}
