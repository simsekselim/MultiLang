//
//  ProductData.swift
//  MultiLang
//
//  Created by Selim Simsek on 17.11.2025.
//

struct ProductData {
    static let products: [Product] = [
        Product(
            id: 1,
            name: [.tr: "Laptop", .en: "Laptop", .ar: "حاسوب محمول"],
            category: [.tr: "Elektronik", .en: "Electronics", .ar: "إلكترونيات"],
            description: [.tr: "Yüksek performanslı bir laptop.", .en: "A high-performance laptop.", .ar: "حاسوب محمول عالي الأداء."]
        ),
        Product(
            id: 2,
            name: [.tr: "Tişört", .en: "T-Shirt", .ar: "قميص"],
            category: [.tr: "Giyim", .en: "Apparel", .ar: "ملابس"],
            description: [.tr: "Rahat bir tişört.", .en: "A comfortable t-shirt.", .ar: "قميص مريح."]
        ),
        Product(
            id: 3,
            name: [.tr: "Kahve Bardağı", .en: "Coffee Mug", .ar: "كوب القهوة"],
            category: [.tr: "Mutfak", .en: "Kitchen", .ar: "مطبخ"],
            description: [.tr: "Seramik kahve bardağı.", .en: "Ceramic coffee mug.", .ar: "كوب قهوة سيراميك."]
        ),
        Product(
            id: 4,
            name: [.tr: "Gaming Mouse", .en: "Gaming Mouse", .ar: "فأرة الألعاب"],
            category: [.tr: "Elektronik", .en: "Electronics", .ar: "إلكترونيات"],
            description: [.tr: "Hassasiyet ayarlı gaming mouse.", .en: "Gaming mouse with adjustable sensitivity.", .ar: "فأرة ألعاب بحساسية قابلة للتعديل."]
        ),
        Product(
            id: 5,
            name: [.tr: "Kot Pantolon", .en: "Jeans", .ar: "بنطال جينز"],
            category: [.tr: "Giyim", .en: "Apparel", .ar: "ملابس"],
            description: [.tr: "Şık bir kot pantolon.", .en: "Stylish jeans.", .ar: "بنطال جينز أنيق."]
        ),
        Product(
            id: 6,
            name: [.tr: "Blender", .en: "Blender", .ar: "خلاط"],
            category: [.tr: "Mutfak", .en: "Kitchen", .ar: "مطبخ"],
            description: [.tr: "Çok amaçlı bir blender.", .en: "A multi-purpose blender.", .ar: "خلاط متعدد الاستخدامات."]
        )
    ]
}
