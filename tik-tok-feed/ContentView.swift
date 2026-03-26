//
//  ContentView.swift
//  tik-tok-feed
//
//  Created by Sasha Myshkina on 25/03/2026.
//

import SwiftUI

enum Tab {
    case home, friends, create, inbox, profile
    
    var iconName: String {
        switch self {
        case .home:
            return "house.fill"

        case .friends:
            return "person.2"

        case .create:
            return "plus"

        case .inbox:
            return "message"

        case .profile:
            return "person"
        }
    }
    
    var title: String {
        switch self {
        case .home:
            return "Feed"

        case .friends:
            return "Discover"

        case .create:
            return "Create"

        case .inbox:
            return "message"

        case .profile:
            return "person"
        }
    }
}

struct ContentView: View {
    
    // MARK: - Properties

    @State private var selectedTab: Tab = .home
    
    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            switch selectedTab {
            case .home:
                HomeView()
                    .foregroundColor(.white)
                
            default:
                tabView(selectedTab)
            }
            
            Divider()

            CustomTabBar(selectedTab: $selectedTab)
        }
    }
    
    private func tabView(_ tab: Tab) -> some View {
        Color.black
            .ignoresSafeArea()
            .overlay(
                Text(tab.title)
                    .foregroundColor(.white)
            )
    }
}

struct CustomTabBar: View {
    
    // MARK: - Properties

    @Binding var selectedTab: Tab
    
    // MARK: - Body

    var body: some View {
        HStack {
            tabButton(.home)
            tabButton(.friends)
            
            tabButton(.create) {
                plusButton
            }
            .padding(.horizontal, 12)

            tabButton(.inbox)
            tabButton(.profile)
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
        .background(Color.black)
    }

    private func tabButton<Label: View>(_ tab: Tab, @ViewBuilder label: () -> Label) -> some View {
        Button {
            selectedTab = tab
        } label: {
            label()
                .padding(.horizontal)
        }
    }

    private func tabButton(_ tab: Tab) -> some View {
        tabButton(tab) {
            Image(systemName: tab.iconName)
                .font(.system(size: 20))
                .foregroundStyle(selectedTab == tab ? .white : .gray)
        }
    }
    
    private var plusButton: some View {
        Image(systemName: "plus")
            .font(.system(size: 20, weight: .bold))
            .foregroundColor(.black)
            .frame(width: 50, height: 32)
            .background {
                ZStack {
                    Color.blue
                        .offset(x: -10)
                    Color.pink
                        .offset(x: 10)
                    
                    Color.white
                        .cornerRadius(8)
                        .padding(.horizontal, 4)
                }
            }
            .cornerRadius(8)
    }
}

// MARK: - Previews

#Preview {
    ContentView()
        .environment(FeedDataManager())
}
