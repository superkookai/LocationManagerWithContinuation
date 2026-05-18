//
//  ContentView.swift
//  LocationManagerWithContinuation
//
//  Created by Weerawut on 18/5/2569 BE.
//

import SwiftUI
import CoreLocationUI
import CoreLocation

struct ContentView: View {
    @State private var locationManager = LocationManager()
    
    @State private var yourLocation: String = ""
    
    var body: some View {
        VStack {
            LocationButton {
                Task {
                    if let location = try? await locationManager.requestLocation() {
                        yourLocation = "Lat: \(location.latitude)\nLng: \(location.longitude)"
                        print("Location: \(location)")
                    } else {
                        yourLocation = "Location unknown"
                    }
                }
            }
            
            Text(yourLocation)
        }
    }
}

#Preview {
    ContentView()
}
