//
//  AppLanguage.swift
//  MultiLang
//
//  Created by Selim Simsek on 17.11.2025.
//

import SwiftUI

enum AppLanguage: String, CaseIterable {
    case tr = "TR"
    case en = "EN"
    case ar = "AR"
    
    var isRTL: Bool {
        return self == .ar
    }
    
//    func next() -> AppLanguage {
//        let all = AppLanguage.allCases
//        let index = all.firstIndex(of: self)!
//        let nextIndex = (index + 1) % all.count
//        return all[nextIndex]
//    }
//    
//    var layoutDirection: UISemanticContentAttribute {
//        return isRTL ? .forceRightToLeft : .forceLeftToRight
//    }
}
