//
//  URLProvider.swift
//  Tuk
//
//  Created by 김수민 on 7/28/25.
//

import Foundation

public protocol URLProvider {
    var testURL: String { get }
    var baseURL: String { get }
    func provide() -> URL
}

extension URLProvider {
    public func provide() -> URL {
#if DEV
        return URL(string: testURL)!
#else
        return URL(string: baseURL)!
#endif
    }
}

public struct TukURLProvider: URLProvider {
    public var testURL: String {
        return "http://110.165.16.227"
    }

    public var baseURL: String {
        return "http://110.165.16.227"
    }
}
