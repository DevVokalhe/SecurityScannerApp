//
//  RatingBadgeView.swift
//  SecurityScannerApp
//
//  Created by Developer on 22.06.2026.
//

import SwiftUI

struct RatingBadgeView: View {
  let rating: FileRating
  
  var body: some View {
    Text(rating.title)
      .font(.caption)
      .fontWeight(.medium)
      .foregroundStyle(rating.color)
      .padding(.horizontal, 10)
      .padding(.vertical, 4)
      .background(rating.color.opacity(0.16))
      .clipShape(RoundedRectangle(cornerRadius: 6))
  }
}
