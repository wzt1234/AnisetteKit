//
//  AnisetteHeadersDTO.swift
//  AnisetteKit
//
//  Created by Magesh K on 07/09/26.
//  Copyright © 2026 Magesh K. All rights reserved.
//

import Foundation

public struct AnisetteHeadersDTO: Sendable, Equatable {
    public var dictionary: [String: String]
    public var isCaseSensitive: Bool

    public init(dictionary: [String: String] = [:], isCaseSensitive: Bool = false) {
        self.dictionary = dictionary
        self.isCaseSensitive = isCaseSensitive
    }

    private static func formatISO8601Date(_ date: Date) -> String {
        date.formatted(.iso8601)
    }

    private static func parseISO8601Date(_ dateString: String) -> Date? {
        try? Date(dateString, strategy: .iso8601)
    }

    public init(headers: AnisetteRequestHeaders) {
        var dict = [String: String]()
        if let v = headers.machineID       { dict[AnisetteConstants.Headers.machineID]       = v }
        if let v = headers.oneTimePassword { dict[AnisetteConstants.Headers.oneTimePassword] = v }
        if let v = headers.localUserID     { dict[AnisetteConstants.Headers.localUserID]     = v }
        if let v = headers.routingInfo     { dict[AnisetteConstants.Headers.routingInfo]     = v }
        if let v = headers.deviceID        { dict[AnisetteConstants.Headers.deviceID]        = v }
        // 序列号 "0"/空兜底为非零值，避免 -29004；小写 <macOS; 规范化避免 503。
        let serial = headers.serialNumber.flatMap { ($0.isEmpty || $0 == "0") ? nil : $0 }
            ?? AnisetteConstants.fallbackSerialNumber
        dict[AnisetteConstants.Headers.serialNumber] = serial
        if let v = headers.clientInfo {
            dict[AnisetteConstants.Headers.clientInfo] =
                v.replacingOccurrences(of: "<macOS;", with: "<Mac OS X;")
        }
        if let v = headers.clientAppName   { dict[AnisetteConstants.Headers.clientAppName]   = v }
        if let v = headers.clientBundleID  { dict[AnisetteConstants.Headers.clientBundleID]  = v }
        if let v = headers.appInfo         { dict[AnisetteConstants.Headers.appInfo]         = v }
        if let v = headers.xcodeVersion    { dict[AnisetteConstants.Headers.xcodeVersion]    = v }
        if let v = headers.userAgent       { dict[AnisetteConstants.Headers.userAgent]       = v }
        if let v = headers.clientTime {
            dict[AnisetteConstants.Headers.clientTime] = v
        } else if let d = headers.date {
            dict[AnisetteConstants.Headers.clientTime] = Self.formatISO8601Date(d)
        }
        if let v = headers.locale          { dict[AnisetteConstants.Headers.locale]          = v }
        if let v = headers.timeZone        { dict[AnisetteConstants.Headers.timeZone]        = v }
        if let v = headers.contentType     { dict[AnisetteConstants.Headers.contentType]     = v }
        if let v = headers.accept          { dict[AnisetteConstants.Headers.accept]          = v }
        self.dictionary = dict
        self.isCaseSensitive = false
    }

    public var headers: AnisetteRequestHeaders {
        var h = AnisetteRequestHeaders()
        h.machineID       = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.machineID]
        h.oneTimePassword = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.oneTimePassword]
        h.localUserID     = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.localUserID]
        h.routingInfo     = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.routingInfo]
        h.deviceID        = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.deviceID]
        h.serialNumber    = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.serialNumber]
        h.clientInfo      = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.clientInfo]
        h.userAgent       = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.userAgent]
        let timeStr       = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.clientTime]
        h.date            = timeStr.flatMap(Self.parseISO8601Date)
        h.clientTime      = timeStr
        h.locale          = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.locale]
        h.timeZone        = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.timeZone]
        h.contentType     = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.contentType]
        h.accept          = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.accept]
        h.clientAppName   = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.clientAppName]
        h.clientBundleID  = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.clientBundleID]
        h.appInfo         = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.appInfo]
        h.xcodeVersion    = dictionary[caseSensitive: isCaseSensitive, AnisetteConstants.Headers.xcodeVersion]
        h.rawHeaders      = dictionary
        return h
    }

    public static func toDictionary(from headers: AnisetteRequestHeaders) -> [String: String] {
        AnisetteHeadersDTO(headers: headers).dictionary
    }

    public static func toHeaders(isCaseSensitive: Bool = false, from dictionary: [String: String]) -> AnisetteRequestHeaders {
        AnisetteHeadersDTO(dictionary: dictionary, isCaseSensitive: isCaseSensitive).headers
    }
}

private extension Dictionary where Key == String, Value == String {
    subscript(caseSensitive caseSensitive: Bool = false, _ key: String) -> String? {
        if caseSensitive {
            return self[key]
        }
        if let exact = self[key] {
            return exact
        }
        return first(where: { $0.key.caseInsensitiveCompare(key) == .orderedSame })?.value
    }
}