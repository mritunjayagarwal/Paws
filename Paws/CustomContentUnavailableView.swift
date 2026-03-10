//
//  CustomContentUnavailableView.swift
//  Paws
//
//  Created by Mritunjay Agarwal on 09/03/26.
//

import SwiftUI

struct CustomContentUnavailableView: View {
    var icon: String
    var title: String
    var description: String
    var body: some View {
        ContentUnavailableView {
            Image(systemName: icon)
                .resizable()
                .frame(width: 100, height: 100)
                .clipShape(Circle())
                .padding()
            Text(title)
                .font(.largeTitle)
                .bold()
        } description: {
            Text(description)
        }
        .foregroundStyle(.tertiary)
    }
}

#Preview {
    CustomContentUnavailableView(icon: "cat.circle", title: "Catto", description: "my Love catto")
}
