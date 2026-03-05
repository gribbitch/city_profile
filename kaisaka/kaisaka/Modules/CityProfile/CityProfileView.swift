//
//  CityProfileView.swift
//  kaisaka
//
//  Created by Jemina Sy on 2/16/26.
//

import SwiftUI

struct CityProfileView: View {
    @State private var path: [CityProfilePath] = []

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack (alignment: .leading, spacing: 15) {
                    ForEach(CityProfileGroup.all.indices, id: \.self) { i in
                        HStack {
                            Rectangle()
                                .fill(Color.pink)
                                .frame(width: 4, height: 24)
                                .cornerRadius(2)
                            Text(CityProfileGroup.all[i].title)
                                .font(AppFont.semibold.size(3))
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }

                        ForEach(CityProfileGroup.all[i].sections.indices, id: \.self) { j in
                            let section = CityProfileGroup.all[i].sections[j] as CityProfileSection

                            NavigationLink(destination: CityProfileSectionView(section: section)) {
                                HStack (alignment: .center, spacing: 12) {
                                    Image(section.image)
                                        .renderingMode(.template)
                                            .foregroundColor(.black)

                                    VStack (alignment: .leading) {
                                        Text(section.title)
                                            .font(AppFont.semibold.size(2))
                                            .foregroundColor(.black)
                                            .frame(maxWidth: .infinity, alignment: .leading)

                                        Text(section.summary)
                                            .font(AppFont.regular.size(2))
                                            .foregroundColor(Color(hex: "#595959") ?? .gray)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                    }

                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .font(AppFont.regular.size(1))
                                        .foregroundColor(.black)
                                }
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                            }
                            .buttonStyle(
                                CardButtonStyle(
                                    backgroundColor: .white,
                                    shadowColor: .clear,
                                    shadowRadius: 0,
                                    shadowYOffset: 0,
                                    borderColor: Color.gray.opacity(0.3),
                                    borderWidth: 1,
                                    width: .infinity
                                )
                            )
                        }
                        Divider()
                            .frame(height: 15)
                    }
                    Spacer()
                }
                .padding()
                .padding(.top, 90)
            }
        }
        .ignoresSafeArea()
        .background(Color(hex: "#F1F3F5") ?? .white)
    }
}

struct CityProfileSectionView: View {
    let section: CityProfileSection

    var body: some View {
        ScrollView  {
            VStack (alignment: .leading, spacing: 12) {
                ForEach(section.cards.indices, id: \.self) { i in
                    VStack(alignment: .leading, spacing: 16) {
                        Text(section.cards[i].title)
                            .font(AppFont.semibold.size(2))
                            .frame(maxWidth: .infinity, alignment: .center)

                        Spacer()
                            .frame(height: 1)
                            .frame(maxWidth: .infinity)
                            .background(Color(hex: "#D1D3D4") ?? .gray)

                        VStack (alignment: .leading) {
                            ForEach(section.cards[i].contents.indices, id: \.self) { j in
                                section.cards[i].contents[j].render()
                            }
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                }
                Spacer()
            }
            .padding(.top, 90)
        }
        .padding()
        .scrollIndicators(.hidden)
        .ignoresSafeArea()
        .background(Color(hex: "#F1F3F5") ?? .white)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(section.title)
                    .font(AppFont.bold.size(3))
            }
        }
    }
}

enum CityProfilePath {
    case groupView
    case detailsView
}
