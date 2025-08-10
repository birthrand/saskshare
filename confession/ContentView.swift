//
//  ContentView.swift
//  confession
//
//  Created by Betrand Nnamdi on 2025-08-09.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            ExploreView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Explore")
                }
                .tag(0)
            
            TripsView()
                .tabItem {
                    Image(systemName: "car.fill")
                    Text("Trips")
                }
                .tag(1)
            
            InboxView()
                .tabItem {
                    Image(systemName: "message.fill")
                    Text("Inbox")
                }
                .tag(2)
            
            ProfileView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
                .tag(3)
        }
        .accentColor(.blue)
    }
}

#Preview {
    ContentView()
}
