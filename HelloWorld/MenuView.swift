//
//  MenuView.swift
//  sdk_demo_apps
//
//  Created by Chloe_INT_Tech on 10/12/2025.
//

import SwiftUI

class MenuViewModel {
    var openMenu: (() -> Void)?
}

@available(iOS 15.0, *)
struct MenuRowView: View {

    var name: String
    var action: (() -> Void) = {}

    var body: some View {
        Button(action: action) {
            HStack {
                Text(name)
                Spacer()
                Image(systemName: "chevron.compact.right")
            }
            .padding(8)
        }
        .containerShape(Rectangle())
    }
}

@available(iOS 15.0, *)
struct MenuView: View {

    var menuViewModel: MenuViewModel

    var body: some View {
        VStack {
            MenuRowView(name: "Menu item")
            MenuRowView(name: "Open conversation list", action: {
                menuViewModel.openMenu?()
            })
            MenuRowView(name: "Menu item")
            MenuRowView(name: "Menu item")
            Spacer()
        }
    }
}
