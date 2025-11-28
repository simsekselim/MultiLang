//
//  BrochureData.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//

import Foundation

struct BrochureData {
    static let brochures: [Brochure] = [

        Brochure(
            id: 1,
            title: [
                .tr: "2024 İlkbahar Koleksiyonu",
                .en: "Spring Collection 2024",
                .ar: "مجموعة ربيع 2024"
            ],
            description: [
                .tr: "Taze tasarımlar ve canlı renklerle yeni sezon koleksiyonunu keşfedin.",
                .en: "Explore our latest spring collection featuring fresh designs and vibrant colors.",
                .ar: "استكشف أحدث مجموعة ربيعية بتصاميم جديدة وألوان زاهية."
            ],
            category: [
                .tr: "Sezonluk",
                .en: "Seasonal",
                .ar: "موسمي"
            ],
            imageUrl: "https://images.pexels.com/photos/2983464/pexels-photo-2983464.jpeg",
            pdfUrl: "https://example.com/spring-2024.pdf",
            publishedDate: Date().addingTimeInterval(-86400 * 30)
        ),

        Brochure(
            id: 2,
            title: [
                .tr: "Yaz İndirimi",
                .en: "Summer Sale",
                .ar: "تخفيضات الصيف"
            ],
            description: [
                .tr: "Tüm yaz ürünlerinde harika indirimler! Bu fırsatları kaçırmayın.",
                .en: "Amazing discounts on all summer items. Don't miss out on these incredible deals!",
                .ar: "خصومات رائعة على جميع منتجات الصيف. لا تفوت هذه العروض المذهلة!"
            ],
            category: [
                .tr: "Kampanya",
                .en: "Promotional",
                .ar: "ترويجي"
            ],
            imageUrl: "https://images.pexels.com/photos/1124465/pexels-photo-1124465.jpeg",
            pdfUrl: "https://example.com/summer-sale.pdf",
            publishedDate: Date().addingTimeInterval(-86400 * 15)
        ),

        Brochure(
            id: 3,
            title: [
                .tr: "Yeni Gelenler",
                .en: "New Arrivals",
                .ar: "وصل حديثاً"
            ],
            description: [
                .tr: "Mağazamıza yeni eklenen ürünleri keşfedin.",
                .en: "Check out the newest products that just landed in our store.",
                .ar: "اكتشف أحدث المنتجات التي وصلت إلى متجرنا."
            ],
            category: [
                .tr: "Yeni",
                .en: "New",
                .ar: "جديد"
            ],
            imageUrl: "https://images.pexels.com/photos/794062/pexels-photo-794062.jpeg",
            pdfUrl: "https://example.com/new-arrivals.pdf",
            publishedDate: Date().addingTimeInterval(-86400 * 7)
        ),

        Brochure(
            id: 4,
            title: [
                .tr: "Yılbaşı Kataloğu",
                .en: "Holiday Catalog",
                .ar: "كتالوج العطلات"
            ],
            description: [
                .tr: "Özel hediye önerileriyle dolu yılbaşı alışveriş rehberiniz.",
                .en: "Your complete guide to holiday shopping with exclusive gift ideas.",
                .ar: "دليل كامل للتسوق في العطلات مع أفكار هدايا مميزة."
            ],
            category: [
                .tr: "Sezonluk",
                .en: "Seasonal",
                .ar: "موسمي"
            ],
            imageUrl: "https://images.pexels.com/photos/1303081/pexels-photo-1303081.jpeg",
            pdfUrl: "https://example.com/holiday-catalog.pdf",
            publishedDate: Date().addingTimeInterval(-86400 * 3)
        )
    ]
}
