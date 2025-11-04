//
//  ContentView.swift
//  SwiftUI_in_UIKit
//
//  Created by M Balakauskas on 04/11/2025.
//

import SwiftUI

struct ContentView: View {
    
    @State var shouldShowAnimation = true
    
    var body: some View {
        ScrollView {
            VStack {
                images
                VStack (alignment: .leading) {
                    Text("title")
                        .font(.headline)
                        .background(Color.red)
                    
                    Text("subtitle")
                        .font(.subheadline)
                        .background(Color.blue)
                    ratings
                    Text("description")
                        .font(.body)
                }
            }
            .padding()
        }
    }
    var images: some View {
        ScrollViewReader { proxy in
            ScrollView(.horizontal) {
                HStack {
                    Image("Cover")
                        .resizable()// still image and can use here
                        .scaledToFit() // the same as .aspectRatio()
                    // .aspectRatio(contentMode: .fit) // after this point you can not use resizable as image becomes a view!
                        .frame(height: 400)
                        .id("Cover")
                    ForEach(0..<3,) { i in
                        Image("image-\(i)")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 400)
                            .id("image-\(i)")
                    }
                }
            }
            .onAppear {
                guard shouldShowAnimation else { return }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    withAnimation {
                        proxy.scrollTo("image-0", anchor: .trailing)
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                        withAnimation {
                            proxy.scrollTo("image-1", anchor: .trailing)
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                            withAnimation {
                                proxy.scrollTo("image-2", anchor: .trailing)
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                                withAnimation {
                                    proxy.scrollTo("Cover", anchor: .trailing)
                                    shouldShowAnimation = false
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    var ratings: some View {
        HStack(spacing: 0) {
            Image(systemName: "star.fill")
                .foregroundColor(.yellow)
            Image(systemName: "star.fill")
                .foregroundColor(.yellow)
            Image(systemName: "star.fill")
                .foregroundColor(.yellow)
            Image(systemName: "star.fill")
                .foregroundColor(.yellow)
            Image(systemName: "star.leadinghalf.fill") //half filled star
                .foregroundColor(.yellow)
        }
    }
}
#Preview {
    ContentView()
        .onAppear {
            UserDefaults.standard.removeObject(forKey: "shouldShowAnimation")
        }
}
