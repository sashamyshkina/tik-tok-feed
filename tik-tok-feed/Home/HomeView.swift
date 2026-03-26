//
//  HomeView.swift
//  tik_tok_clone
//
//  Created by Sasha Myshkina on 26/01/2026.
//

import AVKit
import SwiftUI

struct HomeView: View {
    
    // MARK: - Properties
    
    @State var selectedTab: HomeTab = .forYou
    
    @Namespace private var tabAnimation
    
    // MARK: - Body
    
    var body: some View {
        ZStack(alignment: .top) {
            TabView(selection: $selectedTab) {
                explorePage
                followingPage

                TikTokFeedView()
                    .tag(HomeTab.forYou)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .ignoresSafeArea()
            
            topControlsView
        }
        .background(.black)
    }
    
    // MARK: - Views
    
    private var topControlsView: some View {
        HStack(alignment: .center) {
            liveButton
            Spacer()
            tabAccessoryView
            Spacer()
            searchButton
        }
        .padding(.horizontal, 15)
    }
    
    private var tabAccessoryView: some View {
        HStack(alignment: .top, spacing: 15) {
            ForEach([HomeTab.explore, HomeTab.following, HomeTab.forYou]) { tab in
                
                VStack {
                    Text(tab.title)
                        .font(selectedTab == tab ? .body.bold() : .body)
                        .foregroundStyle(.white)
                    
                    if selectedTab == tab {
                        Divider()
                            .frame(width: 25, height: 2)
                            .background(.white)
                            .matchedGeometryEffect(id: "tabDivider", in: tabAnimation)
                    }
                }
                .onTapGesture {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedTab = tab
                    }
                }
            }
        }
    }
    
    private var followingPage: some View {
        Color.gray
            .tag(HomeTab.following)
    }
    
    private var explorePage: some View {
        Color.black
            .tag(HomeTab.explore)
    }
    
    private var liveButton: some View {
        Button(action: {}) {
            Image(systemName: "play.tv")
                .font(.system(size: 20))
                .foregroundStyle(.white)
        }
    }
    
    private var searchButton: some View {
        Button(action: {}) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 20))
                .foregroundStyle(.white)
        }
    }
}

// MARK: - Previews

#Preview("content") {
    ContentView()
        .environment(FeedDataManager())
}

#Preview("home view") {
    HomeView()
        .environment(FeedDataManager())
}
