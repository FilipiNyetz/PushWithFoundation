//
//  ContentView.swift
//  PushWithFoundation
//
//  Created by Filipi Romão on 21/10/25.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var cloudKitVM = CloudKitManager()
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
