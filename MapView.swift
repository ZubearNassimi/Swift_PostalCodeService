//
//  MapView.swift
//  Zubear_Final
//
//  Created by Zubear Nassimi on 2023-12-11.
//  student ID : 991 628 529

import SwiftUI
import MapKit

struct MapView: View {
    var postalCode: PostalCode
    @State private var region = MKCoordinateRegion()

    var body: some View {
        Map(coordinateRegion: $region)
            .onAppear {
                self.setMapRegion()
            }
    }//body

    private func setMapRegion() {
        guard let latitude = Double(postalCode.latitude), let longitude = Double(postalCode.longitude) else { return }
        self.region = MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: latitude, longitude: longitude), span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1))
    }//func setMapRegion
}//struct


//#Preview {
//    MapView()
//}
