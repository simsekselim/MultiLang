//
//  AppStrings.swift
//  MultiLang
//
//  Created by Selim Simsek on 17.11.2025.
//

struct AppStrings {
    
    static func productsTitle(_ lang: AppLanguage) -> String {
        switch lang {
        case .tr: return "Ürünler"
        case .en: return "Products"
        case .ar: return "المنتجات"
        }
    }
    
    static func detailsTitle(_ lang: AppLanguage) -> String {
        switch lang {
        case .tr: return "Detay"
        case .en: return "Details"
        case .ar: return "تفاصيل"
        }
    }
    
    static func brochuresTitle(_ lang: AppLanguage) -> String {
          switch lang {
          case .tr: return "Broşürler"
          case .en: return "Brochures"
          case .ar: return "الكتيبات"
          }
      }
    
    static func languageLabel(_ lang: AppLanguage) -> String {
        switch lang {
        case .tr: return "Dil"
        case .en: return "Language"
        case .ar: return "اللغة"
        }
    }
    
    static func apps(_ lang: AppLanguage) -> String {
        switch lang {
        case .tr: return "Uygulamalar"
        case .en: return "Apps"
        case .ar: return "التطبيقات"
        }
    }
}
