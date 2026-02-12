//
//  ArticleDetailView.swift
//  Nebula
//
//  Created by Maria Wilfling on 21.03.25.
//

import SwiftUI
import shared

struct ArticleDetailView: View {
    var article: Article

    var body: some View {
        ScrollView {
            content
                .padding(.top, 20)
        }
        .scrollBounceBehavior(.basedOnSize)
        .background(Color(\.surfaceBackgroundColorPrimary))
    }
}

extension ArticleDetailView {
    var content: some View {
        VStack(alignment: .leading, spacing: 32) {
            titleView(article.title)

            VStack(alignment: .leading, spacing: 24) {
                ForEach(article.items, id: \.self) { item in
                    switch item {
                    case .header(let header):
                        headerView(header)
                    case .paragraph(let paragraph):
                        paragraphView(paragraph)
                    case .image(let image):
                        imageView(image)
                    case .infoBox(let infoBox):
                        infoBoxView(infoBox)
                    }
                }
            }
        }
    }

    func titleView(_ title: String) -> some View {
        Text(title)
            .font(.headline2Bold)
            .foregroundStyle(Color(\.textFillColorPrimary))
            .multilineTextAlignment(.leading)
            .lineSpacing(for: .headline2Bold)
            .padding(.horizontal, 32)
    }

    func headerView(_ header: String) -> some View {
        Text(header)
            .font(.bodyBold)
            .foregroundStyle(Color(\.textFillColorPrimary))
            .multilineTextAlignment(.leading)
            .lineSpacing(for: .bodyBold)
            .padding(.horizontal, 32)
    }

    func paragraphView(_ paragraph: String) -> some View {
        Text(paragraph)
            .font(.bodyRegular)
            .foregroundStyle(Color(\.textFillColorPrimary))
            .multilineTextAlignment(.leading)
            .lineSpacing(for: .bodyRegular)
            .padding(.horizontal, 32)
    }

    func imageView(_ image: ArticleImage) -> some View {
        Image(image.resource)
            .padding(.horizontal, 32)
    }

    func infoBoxView(_ infoBox: ArticleInfoBox) -> some View {
        ZStack(alignment: .top) {
            Image(infoBox.resource)
                .resizable()
                .scaledToFit()
                .background(Color(\.illustrationBackgroundColorBrandLightblue))

            VStack(alignment: .leading, spacing: 10) {
                if let title = infoBox.title {
                    Text(title)
                        .font(.bodyBold)
                        .foregroundStyle(Color(\.textFillColorPrimary))
                        .multilineTextAlignment(.leading)
                        .lineSpacing(for: .bodyBold)
                }

                Text(infoBox.text)
                    .font(.bodyRegular)
                    .foregroundStyle(Color(\.textFillColorPrimary))
                    .multilineTextAlignment(.leading)
                    .lineSpacing(for: .bodyRegular)
            }
            .padding(24)
            .background {
                RoundedRectangle(cornerRadius: 12.0)
                    .fill(Color(\.infoboxBackgroundColor))
            }
            .padding(.horizontal, 25)
            .padding(.top, 156)
        }
    }
}

#Preview {
    ArticleDetailView(article: .appFunctionality)
}
