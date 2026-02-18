//
//  File.swift
//  NNSSharedLibrary
//
//  Created by Nicholas Sabelli on 2026-02-08.
//

import Foundation
import SwiftUI

extension View {
	@ViewBuilder
	func `if`<Content: View>(_ condition: Bool, transform: (Self) -> Content) -> some View {
		if condition {
			transform(self)
		} else {
			self
		}
	}
}
