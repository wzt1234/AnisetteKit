//
//  Constants.swift
//  AnisetteKit
//
//  Created by Magesh K on 07/09/26.
//  Copyright © 2026 Magesh K. All rights reserved.
//

import Foundation

public enum AnisetteConstants {
    // 2026-12-28 登录修复：小写 <macOS; 触发 HTTP 503，统一 <Mac OS X;；
    // 档案用 iloader 公开实测通过的 26.2.2;25C56（27.2.1;26B131 被 -29004 拒）。
    public static let defaultClientInfo     = "<MacBookPro17,1> <Mac OS X;26.2.2;25C56> <com.apple.AuthKit/1 (com.apple.akd/1.0)>"
    public static let defaultUserAgent      = "com.apple.akd/1.0 CFNetwork/3896.200.61 Darwin/27.2.0"
    public static let defaultRoutingInfo    = "17106176"    // 0x01050500 default US routing code
    public static let defaultLocalUserID    = "0000000000000000000000000000000000000000000000000000000000000001"
    // 序列号 "0"/空会被 GrandSlam 打成 -29004，用非零兜底值。
    public static let defaultSerialNumber   = "C02000000000"
    public static let fallbackSerialNumber  = "C02000000000"
    // 2026-12-25 起 GrandSlam 要求请求报明客户端 App 身份，
    // Provisioning（lookup/SPIM/PTM）与登录统一带同一套身份头。
    public static let clientAppName         = "SideStore"
    public static let clientBundleID        = "com.SideStore.SideStore"
    public static let authApp               = "com.apple.gs.xcode.auth"
    public static let defaultLocale         = "en_US"
    public static let defaultTimeZone       = "UTC"
    public static let posixLocaleIdentifier = "en_US_POSIX"
    public static let iso8601DateFormat     = "yyyy-MM-dd'T'HH:mm:ss'Z'"

    public enum URLs {
        public static let grandSlamLookup = URL(string: "https://gsa.apple.com/grandslam/GsService2/lookup")!
    }

    public enum Headers {
        public static let contentTypePlist = "text/x-xml-plist"
        public static let acceptAll        = "*/*"
        public static let contentType      = "Content-Type"
        public static let accept           = "Accept"
        public static let userAgent        = "User-Agent"
        public static let clientInfo       = "X-Mme-Client-Info"
        public static let deviceID         = "X-Mme-Device-Id"
        public static let localUserID      = "X-Apple-I-MD-LU"
        public static let routingInfo      = "X-Apple-I-MD-RINFO"
        public static let oneTimePassword  = "X-Apple-I-MD"
        public static let machineID        = "X-Apple-I-MD-M"
        public static let serialNumber     = "X-Apple-I-SRL-NO"
        public static let clientTime       = "X-Apple-I-Client-Time"
        public static let locale           = "X-Apple-Locale"
        public static let timeZone         = "X-Apple-I-TimeZone"
        public static let clientAppName    = "X-Apple-Client-App-Name"
        public static let clientBundleID   = "X-Apple-I-Client-Bundle-Id"
        public static let appInfo          = "X-Apple-App-Info"
        public static let xcodeVersion     = "X-Xcode-Version"
    }

    public enum Files {
        public static let adiPb = "adi.pb"
        public static let rinfo = "rinfo"
    }

    public enum Libraries {
        public static let requiredNames = [
            "libstoreservicescore.so",
            "libCoreADI.so"
        ]
    }
}