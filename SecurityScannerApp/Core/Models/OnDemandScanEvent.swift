//
//  OnDemandScanEvent.swift
//  SecurityScannerApp
//
//  Created by Developer on 04.07.2026.
//

import Foundation

enum OnDemandScanEvent: Sendable {
  case progress(ScanProgress)
  case result(ScanResult)
}
