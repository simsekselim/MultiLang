//
//  URLRouter.swift
//  MultiLang
//
//  Created by Selim Simsek on 24.11.2025.
//

import Foundation

import Foundation

@MainActor
class URLRouter {
    private let baseURL = "https://multilang.com"

    private let customScheme = "multilang"

    func url(for route: Route) -> URL? {
        guard let viewModelType = routableTypeMap[route.identifier] else {
            return nil
        }

        let config = viewModelType.routeConfig
        var path = config.path

        let params = viewModelType.extractParameters(from: route)
        for (key, value) in params {
            path = path.replacingOccurrences(of: ":\(key)", with: value)
        }

        return URL(string: "\(baseURL)\(path)")
    }

    func route(from url: URL) -> (activity: Activity, tab: Tab?, route: Route)? {
        if url.scheme == customScheme {
            return parseCustomSchemeURL(url)
        }

        if url.scheme == "https" && url.host == "multilang.com" {
            return parseUniversalLink(url)
        }

        return nil
    }

    private func parseCustomSchemeURL(_ url: URL) -> (activity: Activity, tab: Tab?, route: Route)? {
        let host = url.host ?? ""
        let urlPath = url.path
        let fullPath = "/" + host + (urlPath.isEmpty || urlPath == "/" ? "" : urlPath)
        let tab = extractTabFromURL(url)
        return matchPath(fullPath, parameters: url.queryParameters, preferredTab: tab)
    }

    private func parseUniversalLink(_ url: URL) -> (activity: Activity, tab: Tab?, route: Route)? {
        let path = url.path.isEmpty ? "/" : url.path
        let tab = extractTabFromURL(url)
        return matchPath(path, parameters: url.queryParameters, preferredTab: tab)
    }

    private func matchPath(_ urlPath: String, parameters: [String: String], preferredTab: Tab?) -> (activity: Activity, tab: Tab?, route: Route)? {
        for viewModelType in routableTypes {
            let config = viewModelType.routeConfig
            let pathPattern = config.path

            if let route = matchPathPattern(urlPath, against: pathPattern, viewModelType: viewModelType) {
                let configTab: Tab? = config.tab != nil ? Tab(rawValue: config.tab!.identifier) : nil
                let finalTab = preferredTab ?? configTab
                guard let activity = Activity(rawValue: config.activity) else {
                    continue
                }
                
                return (activity, finalTab, route)
            }
        }

        return nil
    }

    private func extractTabFromURL(_ url: URL) -> Tab? {
        guard let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              let queryItems = components.queryItems,
              let tabParam = queryItems.first(where: { $0.name == "tab" })?.value else {
            return nil
        }

        return Tab(rawValue: tabParam)
    }

    private func matchPathPattern(_ urlPath: String, against pattern: String, viewModelType: any Routable.Type) -> Route? {
        let urlComponents = urlPath.components(separatedBy: "/").filter { !$0.isEmpty }
        let patternComponents = pattern.components(separatedBy: "/").filter { !$0.isEmpty }
        guard urlComponents.count == patternComponents.count else {
            return nil
        }

        var extractedParams: [String: String] = [:]

        for (urlComp, patternComp) in zip(urlComponents, patternComponents) {
            if patternComp.hasPrefix(":") {
                let paramName = String(patternComp.dropFirst())
                extractedParams[paramName] = urlComp
            } else if urlComp != patternComp {
                return nil
            }
        }

        return viewModelType.createRoute(from: extractedParams)
    }
}


extension URL {
    var queryParameters: [String: String] {
        guard let components = URLComponents(url: self, resolvingAgainstBaseURL: false),
              let queryItems = components.queryItems else {
            return [:]
        }

        var parameters: [String: String] = [:]
        for item in queryItems {
            parameters[item.name] = item.value
        }
        return parameters
    }
}
