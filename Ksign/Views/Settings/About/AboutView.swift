//
//  AboutView.swift
//  Feather
//
//  Created by samara on 30.04.2025.
//  Modified by [Dein Name] in 2026.
//

import SwiftUI
import NimbleViews
import NimbleJSON

// MARK: - View
struct AboutView: View {
	@State private var _credits: [CreditsModel] = [
		.init(name: "Jamule", desc: "Creator & Developer", github: "Jamule-smew")
	]
	
	// MARK: Body
	var body: some View {
		NBList(.localized("About")) {
			NBSection(.localized("Credits")) {
				if !_credits.isEmpty {
					ForEach(_credits, id: \.self) { credit in
						_credit(name: credit.name, desc: credit.desc, github: credit.github)
					}
					.transition(.slide)
				}
			}
			
			NBSection(.localized("License")) {
				Text("Open-Source software licensed under AGPL-3.0. Built using open-source components from Feather, Ksign, and SideStore.")
					.font(.footnote)
					.foregroundStyle(.secondary)
			}
		}
	}
}
