//
//  BrochureCard.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//

import SwiftUI

struct BrochureCard: View {
    let brochure: Brochure
    @State var selectedLanguage: AppLanguage

    var body: some View {
        HStack(alignment: .top, spacing: 16) {

            brochureImage

            VStack(alignment: .leading, spacing: 8) {
                Text(brochure.title[selectedLanguage] ?? "")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)

                Text(brochure.description[selectedLanguage] ?? "")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)

                categoryTag
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.15), radius: 4, x: 0, y: 2)
    }

    private var brochureImage: some View {
        AsyncImage(url: URL(string: brochure.imageUrl)) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
            case .failure(_):
                placeholder
            case .empty:
                placeholder
            @unknown default:
                placeholder
            }
        }
        .frame(width: 80, height: 120)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    private var placeholder: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(Color(.systemGray5))
            .overlay {
                ProgressView()
            }
    }

    private var categoryTag: some View {
        HStack {
            Text(brochure.category[selectedLanguage] ?? "")
                .font(.caption2)
                .fontWeight(.medium)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.blue.opacity(0.2))
                .foregroundColor(.blue)
                .cornerRadius(4)

            Spacer()
        }
    }
}
