//
// original was created by Johannes Schickling on 7/20/15
// https://github.com/schickling/Device.swift/blob/master/Device/UIDeviceExtension.swift
// https://gist.github.com/adamawolf/3048717
// https://everymac.com/ultimate-mac-lookup/?search_keywords=iPad6%2C3   <<< best so far
// https://github.com/SeparateRecords/apple_device_identifiers
// https://github.com/clo4/apple_device_identifiers
//
// Copyright (c) 2017-2024 Shakuro (https://shakuro.com/)
// Sergey Laschuk
//
// last updated on: 2026-12-1
//

import Foundation
import UIKit

public struct DeviceType {
    public let identifier: String
    public let name: String
}

extension DeviceType {

    public static func all() -> [DeviceType] {
        [
            // Apple TV
            DeviceType(identifier: "AppleTV1,1", name: "Apple TV (1st generation)"),
            DeviceType(identifier: "AppleTV2,1", name: "Apple TV (2nd generation)"),
            DeviceType(identifier: "AppleTV3,1", name: "Apple TV (3rd generation, Early 2012)"),
            DeviceType(identifier: "AppleTV3,2", name: "Apple TV (3rd generation, Early 2013)"),
            DeviceType(identifier: "AppleTV5,3", name: "Apple TV HD"),
            DeviceType(identifier: "AppleTV6,2", name: "Apple TV 4K (1st generation)"),
            DeviceType(identifier: "AppleTV11,1", name: "Apple TV 4K (2nd generation)"),
            DeviceType(identifier: "AppleTV14,1", name: "Apple TV 4K (3rd generation)"),

            // iMac
            DeviceType(identifier: "iMac9,1", name: "iMac (20/24-inch, Early 2009)"),
            DeviceType(identifier: "iMac10,1", name: "iMac (21/27-inch, Late 2009)"),
            DeviceType(identifier: "iMac11,1", name: "iMac (27-inch, Late 2009, Intel Core i5)"),
            DeviceType(identifier: "iMac11,2", name: "iMac (21.5-inch, Mid 2010)"),
            DeviceType(identifier: "iMac11,3", name: "iMac (27-inch, Mid 2010)"),
            DeviceType(identifier: "iMac12,1", name: "iMac (21.5-inch, Mid 2011)"),
            DeviceType(identifier: "iMac12,2", name: "iMac (27-inch, Mid 2011)"),
            DeviceType(identifier: "iMac13,1", name: "iMac (21.5-inch, Late 2012)"),
            DeviceType(identifier: "iMac13,2", name: "iMac (27-inch, Late 2012)"),
            DeviceType(identifier: "iMac14,1", name: "iMac (21.5-inch, Late 2013)"),
            DeviceType(identifier: "iMac14,2", name: "iMac (27-inch, Late 2013)"),
            DeviceType(identifier: "iMac14,3", name: "iMac (21.5-inch, Mid 2014, Dual Graphics)"),
            DeviceType(identifier: "iMac14,4", name: "iMac (21.5-inch, Mid 2014)"),
            DeviceType(identifier: "iMac15,1", name: "iMac (Retina 5K, 27-inch, Late 2014 / Mid 2015)"),
            DeviceType(identifier: "iMac16,1", name: "iMac (21.5-inch, Late 2015)"),
            DeviceType(identifier: "iMac16,2", name: "iMac (Retina 4K, 21.5-inch, Late 2015)"),
            DeviceType(identifier: "iMac17,1", name: "iMac (Retina 5K, 27-inch, Late 2015)"),
            DeviceType(identifier: "iMac18,1", name: "iMac (21.5-inch, 2017)"),
            DeviceType(identifier: "iMac18,2", name: "iMac (Retina 4K, 21.5-inch, 2017)"),
            DeviceType(identifier: "iMac18,3", name: "iMac (Retina 5K, 27-inch, 2017)"),
            DeviceType(identifier: "iMac19,1", name: "iMac (Retina 5K, 27-inch, 2019)"),
            DeviceType(identifier: "iMac19,2", name: "iMac (Retina 4K, 21.5-inch, 2019)"),
            DeviceType(identifier: "iMac20,1", name: "iMac (Retina 5K, 27-inch, 2020)"),
            DeviceType(identifier: "iMac20,2", name: "iMac (Retina 5K, 27-inch, 2020, Radeon Pro 5700/XT)"),
            DeviceType(identifier: "iMac21,1", name: "iMac (24-inch, M1, 2021, 4 Ports)"),
            DeviceType(identifier: "iMac21,2", name: "iMac (24-inch, M1, 2021, 2 Ports)"),
            DeviceType(identifier: "Mac15,5", name: "iMac (24-inch, M3, 2023, 4 Ports)"),
            DeviceType(identifier: "Mac15,4", name: "iMac (24-inch, M3, 2023, 2 Ports)"),
            DeviceType(identifier: "Mac16,2", name: "iMac (24-inch, M4, 2026, 2 Ports)"),
            DeviceType(identifier: "Mac16,3", name: "iMac (24-inch, M4, 2026, 4 Ports)"),

            // iMac Pro
            DeviceType(identifier: "iMacPro1,1", name: "iMac Pro"),

            // Mac mini
            DeviceType(identifier: "Macmini3,1", name: "Mac mini (Early 2009 / Late 2009)"),
            DeviceType(identifier: "Macmini4,1", name: "Mac mini (Mid 2010)"),
            DeviceType(identifier: "Macmini5,1", name: "Mac mini (Mid 2011)"),
            DeviceType(identifier: "Macmini5,2", name: "Mac mini (Mid 2011, Intel Core i7)"),
            DeviceType(identifier: "Macmini5,3", name: "Mac mini (Mid 2011, Server)"),
            DeviceType(identifier: "Macmini6,1", name: "Mac mini (Late 2012)"),
            DeviceType(identifier: "Macmini6,2", name: "Mac mini (Late 2012, 1TB)"),
            DeviceType(identifier: "Macmini7,1", name: "Mac mini (Late 2014)"),
            DeviceType(identifier: "Macmini8,1", name: "Mac mini (2018)"),
            DeviceType(identifier: "Macmini9,1", name: "Mac mini (M1, 2020)"),
            DeviceType(identifier: "Mac14,3", name: "Mac mini (M2, 2023)"),
            DeviceType(identifier: "Mac14,12", name: "Mac mini (M2 Pro, 2023)"),
            DeviceType(identifier: "Mac16,10", name: "Mac mini (M4, 2026)"),
            DeviceType(identifier: "Mac16,11", name: "Mac mini (M4 Pro, 2026)"),

            // Mac Pro
            DeviceType(identifier: "MacPro4,1", name: "Mac Pro (Early 2009)"),
            DeviceType(identifier: "MacPro5,1", name: "Mac Pro [Server] (Mid 2010 / Mid 2012)"),
            DeviceType(identifier: "MacPro6,1", name: "Mac Pro (Late 2013)"),
            DeviceType(identifier: "MacPro7,1", name: "Mac Pro ([Rack], 2019)"),
            DeviceType(identifier: "Mac14,8", name: "Mac Pro (M2 Ultra, 2023)"),

            // Mac Studio
            DeviceType(identifier: "Mac13,1", name: "Mac Studio (M1 Max, 2022)"),
            DeviceType(identifier: "Mac13,2", name: "Mac Studio (M1 Ultra, 2022)"),
            DeviceType(identifier: "Mac14,13", name: "Mac Studio (M2 Max, 2023)"),
            DeviceType(identifier: "Mac14,14", name: "Mac Studio (M2 Ultra, 2023)"),
            DeviceType(identifier: "Mac16,9", name: "Mac Studio (M4 Max, 2025)"),
            DeviceType(identifier: "Mac15,14", name: "Mac Studio (M3 Ultra, 2026)"),

            // MacBook
            DeviceType(identifier: "MacBook5,1", name: "MacBook (13-inch, Mid 2009, Unibody)"),
            DeviceType(identifier: "MacBook5,2", name: "MacBook (13-inch, Early 2009 / Mid 2009)"),
            DeviceType(identifier: "MacBook6,1", name: "MacBook (13-inch, Late 2009)"),
            DeviceType(identifier: "MacBook7,1", name: "MacBook (13-inch, Mid 2010)"),
            DeviceType(identifier: "MacBook8,1", name: "MacBook (Retina, 12-inch, Early 2015)"),
            DeviceType(identifier: "MacBook9,1", name: "MacBook (Retina, 12-inch, Early 2016)"),
            DeviceType(identifier: "MacBook10,1", name: "MacBook (Retina, 12-inch, 2017)"),

            // MacBook Air
            DeviceType(identifier: "MacBookAir2,1", name: "MacBook Air (Mid 2009)"),
            DeviceType(identifier: "MacBookAir3,1", name: "MacBook Air (11-inch, Late 2010)"),
            DeviceType(identifier: "MacBookAir3,2", name: "MacBook Air (13-inch, Late 2010)"),
            DeviceType(identifier: "MacBookAir4,1", name: "MacBook Air (11-inch, Mid 2011)"),
            DeviceType(identifier: "MacBookAir4,2", name: "MacBook Air (13-inch, Mid 2011)"),
            DeviceType(identifier: "MacBookAir5,1", name: "MacBook Air (11-inch, Mid 2012)"),
            DeviceType(identifier: "MacBookAir5,2", name: "MacBook Air (13-inch, Mid 2012)"),
            DeviceType(identifier: "MacBookAir6,1", name: "MacBook Air (11-inch, Mid 2013 / Early 2014)"),
            DeviceType(identifier: "MacBookAir6,2", name: "MacBook Air (13-inch, Mid 2013 / Early 2014)"),
            DeviceType(identifier: "MacBookAir7,1", name: "MacBook Air (11-inch, Early 2015)"),
            DeviceType(identifier: "MacBookAir7,2", name: "MacBook Air (13-inch, Early 2015 / 2017)"),
            DeviceType(identifier: "MacBookAir8,1", name: "MacBook Air (Retina, 13-inch, 2018)"),
            DeviceType(identifier: "MacBookAir8,2", name: "MacBook Air (Retina, 13-inch, 2019)"),
            DeviceType(identifier: "MacBookAir9,1", name: "MacBook Air (Retina, 13-inch, 2020)"),
            DeviceType(identifier: "MacBookAir10,1", name: "MacBook Air (M1, 2020)"),
            DeviceType(identifier: "Mac14,2", name: "MacBook Air (M2, 2022)"),
            DeviceType(identifier: "Mac14,15", name: "MacBook Air (15-inch, M2, 2023)"),
            DeviceType(identifier: "Mac15,12", name: "MacBook Air (13-inch, M3, 2024)"),
            DeviceType(identifier: "Mac15,13", name: "MacBook Air (15-inch, M3, 2024)"),
            DeviceType(identifier: "Mac16,12", name: "MacBook Air (13-inch, M4, 2026)"),
            DeviceType(identifier: "Mac16,13", name: "MacBook Air (15-inch, M4, 2026)"),

            // MacBook Pro
            DeviceType(identifier: "MacBookPro4,1", name: "MacBook Pro (15/17-inch, Early 2008)"),
            DeviceType(identifier: "MacBookPro5,1", name: "MacBook Pro (15-inch, Late 2008)"),
            DeviceType(identifier: "MacBookPro5,2", name: "MacBook Pro (17-inch, Mid 2009 / Early 2009)"),
            DeviceType(identifier: "MacBookPro5,3", name: "MacBook Pro (15-inch, [2.53GHz], Mid 2009)"),
            DeviceType(identifier: "MacBookPro5,5", name: "MacBook Pro (13-inch, Mid 2009)"),
            DeviceType(identifier: "MacBookPro6,1", name: "MacBook Pro (17-inch, Mid 2010)"),
            DeviceType(identifier: "MacBookPro6,2", name: "MacBook Pro (15-inch, Mid 2010)"),
            DeviceType(identifier: "MacBookPro7,1", name: "MacBook Pro (13-inch, Mid 2010)"),
            DeviceType(identifier: "MacBookPro8,1", name: "MacBook Pro (13-inch, Early 2011 / Late 2011)"),
            DeviceType(identifier: "MacBookPro8,2", name: "MacBook Pro (15-inch, Early 2011 / Late 2011)"),
            DeviceType(identifier: "MacBookPro8,3", name: "MacBook Pro (17-inch, Early 2011 / Late 2011)"),
            DeviceType(identifier: "MacBookPro9,1", name: "MacBook Pro (15-inch, Mid 2012)"),
            DeviceType(identifier: "MacBookPro9,2", name: "MacBook Pro (13-inch, Mid 2012)"),
            DeviceType(identifier: "MacBookPro10,1", name: "MacBook Pro (Retina, 15-inch, Mid 2012 / Early 2013)"),
            DeviceType(identifier: "MacBookPro10,2", name: "MacBook Pro (Retina, 13-inch, Late 2012 / Early 2013)"),
            DeviceType(identifier: "MacBookPro11,1", name: "MacBook Pro (Retina, 13-inch, Late 2013 / Mid 2014)"),
            DeviceType(identifier: "MacBookPro11,2", name: "MacBook Pro (Retina, 15-inch, Late 2013 / Mid 2014)"),
            DeviceType(identifier: "MacBookPro11,3", name: "MacBook Pro (Retina, 15-inch, Late 2013 / Mid 2014, Dual Graphics)"),
            DeviceType(identifier: "MacBookPro11,4", name: "MacBook Pro (Retina, 15-inch, Mid 2015)"),
            DeviceType(identifier: "MacBookPro11,5", name: "MacBook Pro (Retina, 15-inch, Mid 2015, Dual Graphics)"),
            DeviceType(identifier: "MacBookPro12,1", name: "MacBook Pro (Retina, 13-inch, Early 2015)"),
            DeviceType(identifier: "MacBookPro13,1", name: "MacBook Pro (13-inch, 2016, Two Thunderbolt 3 ports)"),
            DeviceType(identifier: "MacBookPro13,2", name: "MacBook Pro (13-inch, 2016, Four Thunderbolt 3 ports)"),
            DeviceType(identifier: "MacBookPro13,3", name: "MacBook Pro (15-inch, 2016)"),
            DeviceType(identifier: "MacBookPro14,1", name: "MacBook Pro (13-inch, 2017, Two Thunderbolt 3 ports)"),
            DeviceType(identifier: "MacBookPro14,2", name: "MacBook Pro (13-inch, 2017, Four Thunderbolt 3 ports)"),
            DeviceType(identifier: "MacBookPro14,3", name: "MacBook Pro (15-inch, 2017)"),
            DeviceType(identifier: "MacBookPro15,1", name: "MacBook Pro (15-inch, 2018 / 2019)"),
            DeviceType(identifier: "MacBookPro15,2", name: "MacBook Pro (13-inch, 2018 / 2019, Four Thunderbolt 3 ports)"),
            DeviceType(identifier: "MacBookPro15,3", name: "MacBook Pro (15-inch, 2019, Vega)"),
            DeviceType(identifier: "MacBookPro15,4", name: "MacBook Pro (13-inch, 2019, Two Thunderbolt 3 ports)"),
            DeviceType(identifier: "MacBookPro16,1", name: "MacBook Pro (16-inch, 2019)"),
            DeviceType(identifier: "MacBookPro16,4", name: "MacBook Pro (16-inch, 2019, AMD Radeon Pro 5600M)"),
            DeviceType(identifier: "MacBookPro16,2", name: "MacBook Pro (13-inch, 2020, Four Thunderbolt 3 ports)"),
            DeviceType(identifier: "MacBookPro16,3", name: "MacBook Pro (13-inch, 2020, Two Thunderbolt 3 ports)"),
            DeviceType(identifier: "MacBookPro17,1", name: "MacBook Pro (13-inch, 2020, M1)"),
            DeviceType(identifier: "MacBookPro18,1", name: "MacBook Pro (16-inch, 2021, M1 Pro)"),
            DeviceType(identifier: "MacBookPro18,2", name: "MacBook Pro (16-inch, 2021, M1 Max)"),
            DeviceType(identifier: "MacBookPro18,3", name: "MacBook Pro (14-inch, 2021, M1 Pro)"),
            DeviceType(identifier: "MacBookPro18,4", name: "MacBook Pro (14-inch, 2021, M1 Max)"),
            DeviceType(identifier: "Mac14,7", name: "MacBook Pro (13-inch, M2, 2022)"),
            DeviceType(identifier: "Mac14,9", name: "MacBook Pro (14-inch, M2 Pro, 2023)"),
            DeviceType(identifier: "Mac14,6", name: "MacBook Pro (16-inch, M2 Max, 2023)"),
            DeviceType(identifier: "Mac14,10", name: "MacBook Pro (16-inch, M2 Pro, 2023)"),
            DeviceType(identifier: "Mac14,5", name: "MacBook Pro (14-inch, M2 Max, 2023)"),
            DeviceType(identifier: "Mac15,3", name: "MacBook Pro (14-inch, M3, 2023)"),
            DeviceType(identifier: "Mac15,6", name: "MacBook Pro (14-inch, M3 Pro, 2023)"),
            DeviceType(identifier: "Mac15,7", name: "MacBook Pro (16-inch, M3 Pro, 2023)"),
            DeviceType(identifier: "Mac15,8", name: "MacBook Pro (14-inch, M3 Max, 2023)"),
            DeviceType(identifier: "Mac15,9", name: "MacBook Pro (16-inch, M3 Max, 2023)"),
            DeviceType(identifier: "Mac15,10", name: "MacBook Pro (14-inch, M3 Max, 2023)"),
            DeviceType(identifier: "Mac15,11", name: "MacBook Pro (16-inch, M3 Max, 2023)"),
            DeviceType(identifier: "Mac16,1", name: "MacBook Pro (14-inch, M4, 2024)"),
            DeviceType(identifier: "Mac16,5", name: "MacBook Pro (16-inch, 2026, M4 Max)"),
            DeviceType(identifier: "Mac16,6", name: "MacBook Pro (14-inch, 2026, M4 Max)"),
            DeviceType(identifier: "Mac16,7", name: "MacBook Pro (16-inch, 2026, M4 Pro)"),
            DeviceType(identifier: "Mac16,6", name: "MacBook Pro (14-inch, 2026, M4 Pro)"),
            DeviceType(identifier: "Mac17,2", name: "MacBook Pro (14-inch, 2026, M5)"),

            // Apple Watch
            DeviceType(identifier: "Watch1,1", name: "Apple Watch 38mm"),
            DeviceType(identifier: "Watch1,2", name: "Apple Watch 42mm"),
            DeviceType(identifier: "Watch2,3", name: "Apple Watch Series 2 38mm"),
            DeviceType(identifier: "Watch2,4", name: "Apple Watch Series 2 42mm"),
            DeviceType(identifier: "Watch2,6", name: "Apple Watch Series 1 38mm"),
            DeviceType(identifier: "Watch2,7", name: "Apple Watch Series 1 42mm"),
            DeviceType(identifier: "Watch3,1", name: "Apple Watch Series 3 (GPS + Cellular) 38mm"),
            DeviceType(identifier: "Watch3,2", name: "Apple Watch Series 3 (GPS + Cellular) 42mm"),
            DeviceType(identifier: "Watch3,3", name: "Apple Watch Series 3 (GPS) 38mm"),
            DeviceType(identifier: "Watch3,4", name: "Apple Watch Series 3 (GPS) 42mm (GPS)"),
            DeviceType(identifier: "Watch4,1", name: "Apple Watch Series 4 (GPS) 40mm"),
            DeviceType(identifier: "Watch4,2", name: "Apple Watch Series 4 (GPS) 44mm"),
            DeviceType(identifier: "Watch4,3", name: "Apple Watch Series 4 (GPS + Cellular) 40mm"),
            DeviceType(identifier: "Watch4,4", name: "Apple Watch Series 4 (GPS + Cellular) 44mm"),
            DeviceType(identifier: "Watch5,1", name: "Apple Watch Series 5 (GPS) 40mm"),
            DeviceType(identifier: "Watch5,2", name: "Apple Watch Series 5 (GPS) 44mm"),
            DeviceType(identifier: "Watch5,3", name: "Apple Watch Series 5 (GPS + Cellular) 40mm"),
            DeviceType(identifier: "Watch5,4", name: "Apple Watch Series 5 (GPS + Cellular) 44mm"),
            DeviceType(identifier: "Watch6,1", name: "Apple Watch Series 6 (GPS) 40mm"),
            DeviceType(identifier: "Watch6,2", name: "Apple Watch Series 6 (GPS) 44mm"),
            DeviceType(identifier: "Watch6,3", name: "Apple Watch Series 6 (GPS + Cellular) 40mm"),
            DeviceType(identifier: "Watch6,4", name: "Apple Watch Series 6 (GPS + Cellular) 44mm"),
            DeviceType(identifier: "Watch6,6", name: "Apple Watch Series 7 (GPS) 41mm"),
            DeviceType(identifier: "Watch6,7", name: "Apple Watch Series 7 (GPS) 45mm"),
            DeviceType(identifier: "Watch6,8", name: "Apple Watch Series 7 (GPS + Cellular) 41mm"),
            DeviceType(identifier: "Watch6,9", name: "Apple Watch Series 7 (GPS + Cellular) 45mm"),
            DeviceType(identifier: "Watch6,14", name: "Apple Watch Series 8 (GPS) 41mm"),
            DeviceType(identifier: "Watch6,15", name: "Apple Watch Series 8 (GPS) 45mm"),
            DeviceType(identifier: "Watch6,16", name: "Apple Watch Series 8 (GPS + Cellular) 41mm"),
            DeviceType(identifier: "Watch6,17", name: "Apple Watch Series 8 (GPS + Cellular) 45mm"),
            DeviceType(identifier: "Watch7,1", name: "Apple Watch Series 9 (GPS) 41mm"),
            DeviceType(identifier: "Watch7,2", name: "Apple Watch Series 9 (GPS) 45mm"),
            DeviceType(identifier: "Watch7,3", name: "Apple Watch Series 9 (GPS + Cellular) 41mm"),
            DeviceType(identifier: "Watch7,4", name: "Apple Watch Series 9 (GPS + Cellular) 45mm"),
            DeviceType(identifier: "Watch7,8", name: "Apple Watch Series 10 (GPS) 42mm"),
            DeviceType(identifier: "Watch7,9", name: "Apple Watch Series 10 (GPS) 46mm"),
            DeviceType(identifier: "Watch7,10", name: "Apple Watch Series 10 (GPS + Cellular) 42mm"),
            DeviceType(identifier: "Watch7,11", name: "Apple Watch Series 10 (GPS + Cellular) 46mm"),
            DeviceType(identifier: "Watch7,17", name: "Apple Watch Series 11 (GPS) 42mm"),
            DeviceType(identifier: "Watch7,18", name: "Apple Watch Series 11 (GPS) 46mm"),
            DeviceType(identifier: "Watch7,19", name: "Apple Watch Series 11 (GPS + Cellular) 42mm"),
            DeviceType(identifier: "Watch7,20", name: "Apple Watch Series 11 (GPS + Cellular) 46mm"),

            // Apple Watch SE
            DeviceType(identifier: "Watch5,9", name: "Apple Watch SE (GPS) 40mm"),
            DeviceType(identifier: "Watch5,10", name: "Apple Watch SE (GPS) 44mm"),
            DeviceType(identifier: "Watch5,11", name: "Apple Watch SE (GPS + Cellular) 40mm"),
            DeviceType(identifier: "Watch5,12", name: "Apple Watch SE (GPS + Cellular) 44mm"),
            DeviceType(identifier: "Watch6,10", name: "Apple Watch SE 2 (GPS) 40mm"),
            DeviceType(identifier: "Watch6,11", name: "Apple Watch SE 2 (GPS) 44mm"),
            DeviceType(identifier: "Watch6,12", name: "Apple Watch SE 2 (GPS + Cellular) 40mm"),
            DeviceType(identifier: "Watch6,13", name: "Apple Watch SE 2 (GPS + Cellular) 44mm"),
            DeviceType(identifier: "Watch7,13", name: "Apple Watch SE 3 (GPS) 40mm"),
            DeviceType(identifier: "Watch7,14", name: "Apple Watch SE 3 (GPS) 44mm"),
            DeviceType(identifier: "Watch7,15", name: "Apple Watch SE 3 (GPS + Cellular) 40mm"),
            DeviceType(identifier: "Watch7,16", name: "Apple Watch SE 3 (GPS + Cellular) 44mm"),

            // Apple Watch Ultra
            DeviceType(identifier: "Watch6,18", name: "Apple Watch Ultra 49 mm"),
            DeviceType(identifier: "Watch7,5", name: "Apple Watch Ultra 2 49 mm"),
            DeviceType(identifier: "Watch7,12", name: "Apple Watch Ultra 3 49mm"),

            // Apple Vision
            DeviceType(identifier: "RealityDevice14,1", name: "Apple Vision Pro"),
            DeviceType(identifier: "RealityDevice17,1", name: "Apple Vision Pro M5"),

            // iPad
            DeviceType(identifier: "iPad1,1", name: "iPad"),
            DeviceType(identifier: "iPad1,2", name: "iPad 3G"),
            DeviceType(identifier: "iPad2,1", name: "iPad 2"),
            DeviceType(identifier: "iPad2,2", name: "iPad 2 (GSM)"),
            DeviceType(identifier: "iPad2,3", name: "iPad 2 (CDMA)"),
            DeviceType(identifier: "iPad2,4", name: "iPad 2 (Revision)"),
            DeviceType(identifier: "iPad3,1", name: "iPad (3rd generation)"),
            DeviceType(identifier: "iPad3,2", name: "iPad (3rd generation, CDMA)"),
            DeviceType(identifier: "iPad3,3", name: "iPad (3rd generation, GSM)"),
            DeviceType(identifier: "iPad3,4", name: "iPad (4th generation)"),
            DeviceType(identifier: "iPad3,5", name: "iPad (4th generation, LTE + GSM)"),
            DeviceType(identifier: "iPad3,6", name: "iPad (4th generation, LTE + CDMA)"),
            DeviceType(identifier: "iPad6,11", name: "iPad (5th generation) Wi-Fi"),
            DeviceType(identifier: "iPad6,12", name: "iPad (5th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad7,5", name: "iPad (6th generation) Wi-Fi"),
            DeviceType(identifier: "iPad7,6", name: "iPad (6th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad7,11", name: "iPad (7th generation) Wi-Fi"),
            DeviceType(identifier: "iPad7,12", name: "iPad (7th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad11,6", name: "iPad (8th generation) Wi-Fi"),
            DeviceType(identifier: "iPad11,7", name: "iPad (8th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad12,1", name: "iPad (9th generation) Wi-Fi"),
            DeviceType(identifier: "iPad12,2", name: "iPad (9th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad13,18", name: "iPad 10.9\" (10th generation) Wi-Fi"),
            DeviceType(identifier: "iPad13,19", name: "iPad 10.9\" (10th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad15,7", name: "iPad (11th generation) Wi-Fi"),
            DeviceType(identifier: "iPad15,8", name: "iPad (11th generation) Wi-Fi + Cellular"),

            // iPad mini
            DeviceType(identifier: "iPad2,5", name: "iPad mini"),
            DeviceType(identifier: "iPad2,6", name: "iPad mini (LTE + GSM)"),
            DeviceType(identifier: "iPad2,7", name: "iPad mini (LTE + CDMA)"),
            DeviceType(identifier: "iPad4,4", name: "iPad mini 2 Wi-Fi"),
            DeviceType(identifier: "iPad4,5", name: "iPad mini 2 Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad4,6", name: "iPad mini 2 Wi-Fi + Cellular (China)"),
            DeviceType(identifier: "iPad4,7", name: "iPad mini 3 Wi-Fi"),
            DeviceType(identifier: "iPad4,8", name: "iPad mini 3 Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad4,9", name: "iPad mini 3 Wi-Fi + Cellular (China)"),
            DeviceType(identifier: "iPad5,1", name: "iPad mini 4 Wi-Fi"),
            DeviceType(identifier: "iPad5,2", name: "iPad mini 4 Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad11,1", name: "iPad mini (5th generation) Wi-Fi"),
            DeviceType(identifier: "iPad11,2", name: "iPad mini (5th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad14,1", name: "iPad mini (6th generation) Wi-Fi"),
            DeviceType(identifier: "iPad14,2", name: "iPad mini (6th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad16,1", name: "iPad mini (7th generation) Wi-Fi"),
            DeviceType(identifier: "iPad16,2", name: "iPad mini (7th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad19,1", name: "iPad mini A20 (8th generation) Wi-Fi"),
            DeviceType(identifier: "iPad19,2", name: "iPad mini A20 (8th generation) Wi-Fi + Cellular"),

            // iPad Air
            DeviceType(identifier: "iPad4,1", name: "iPad Air Wi-Fi"),
            DeviceType(identifier: "iPad4,2", name: "iPad Air Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad4,3", name: "iPad Air Wi-Fi + Cellular (China)"),
            DeviceType(identifier: "iPad5,3", name: "iPad Air 2 Wi-Fi"),
            DeviceType(identifier: "iPad5,4", name: "iPad Air 2 Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad11,3", name: "iPad Air (3rd generation) Wi-Fi"),
            DeviceType(identifier: "iPad11,4", name: "iPad Air (3rd generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad13,1", name: "iPad Air (4th generation) Wi-Fi"),
            DeviceType(identifier: "iPad13,2", name: "iPad Air (4th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad13,16", name: "iPad Air (5th generation) Wi-Fi"),
            DeviceType(identifier: "iPad13,17", name: "iPad Air (5th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad14,8", name: "iPad Air 11 inch (6th generation) Wi-Fi"),
            DeviceType(identifier: "iPad14,9", name: "iPad Air 11 inch (6th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad14,10", name: "iPad Air 13 inch (6th generation) Wi-Fi"),
            DeviceType(identifier: "iPad14,11", name: "iPad Air 13 inch (6th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad15,3", name: "iPad Air M3 11-inch (7th generation) Wi-Fi"),
            DeviceType(identifier: "iPad15,4", name: "iPad Air M3 11-inch (7th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad15,5", name: "iPad Air M3 13-inch (7th generation) Wi-Fi"),
            DeviceType(identifier: "iPad15,6", name: "iPad Air M3 13-inch (7th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad16,8", name: "iPad Air M4 11-inch (8th generation) Wi-Fi"),
            DeviceType(identifier: "iPad16,9", name: "iPad Air M4 11-inch (8th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad16,10", name: "iPad Air M4 13-inch (8th generation) Wi-Fi"),
            DeviceType(identifier: "iPad16,11", name: "iPad Air M4 13-inch (8th generation) Wi-Fi + Cellular"),

            // iPad Pro
            DeviceType(identifier: "iPad6,3", name: "iPad Pro (9.7 inch) Wi-Fi"),
            DeviceType(identifier: "iPad6,4", name: "iPad Pro (9.7 inch) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad6,7", name: "iPad Pro (12.9 inch) Wi-Fi"),
            DeviceType(identifier: "iPad6,8", name: "iPad Pro (12.9 inch) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad7,3", name: "iPad Pro 10.5-inch Wi-Fi"),
            DeviceType(identifier: "iPad7,4", name: "iPad Pro 10.5-inch Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad8,1", name: "iPad Pro 11 inch (1st generation) Wi-Fi"),
            DeviceType(identifier: "iPad8,2", name: "iPad Pro 11 inch (1st generation) Wi-Fi (1TB)"),
            DeviceType(identifier: "iPad8,3", name: "iPad Pro 11 inch (1st generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad8,4", name: "iPad Pro 11 inch (1st generation) Wi-Fi + Cellular (1TB)"),
            DeviceType(identifier: "iPad7,1", name: "iPad Pro 12.9 inch (2nd generation) Wi-Fi"),
            DeviceType(identifier: "iPad7,2", name: "iPad Pro 12.9 inch (2nd generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad8,9", name: "iPad Pro 11 inch (2nd generation) Wi-Fi"),
            DeviceType(identifier: "iPad8,10", name: "iPad Pro 11 inch (2nd generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad8,5", name: "iPad Pro 12.9 inch (3rd generation) Wi-Fi"),
            DeviceType(identifier: "iPad8,6", name: "iPad Pro 12.9 inch (3rd generation) Wi-Fi (1TB)"),
            DeviceType(identifier: "iPad8,7", name: "iPad Pro 12.9 inch (3rd generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad8,8", name: "iPad Pro 12.9 inch (3rd generation) Wi-Fi + Cellular (1TB)"),
            DeviceType(identifier: "iPad13,4", name: "iPad Pro 11 inch (3rd generation) Wi-Fi"),
            DeviceType(identifier: "iPad13,5", name: "iPad Pro 11 inch (3rd generation) Wi-Fi + Cellular (US)"),
            DeviceType(identifier: "iPad13,6", name: "iPad Pro 11 inch (3rd generation) Wi-Fi + Cellular (Global)"),
            DeviceType(identifier: "iPad13,7", name: "iPad Pro 11 inch (3rd generation) Wi-Fi + Cellular (China)"),
            DeviceType(identifier: "iPad8,11", name: "iPad Pro 12.9 inch (4th generation) Wi-Fi"),
            DeviceType(identifier: "iPad8,12", name: "iPad Pro 12.9 inch (4th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad14,3", name: "iPad Pro 11 inch (4th generation) Wi-Fi"),
            DeviceType(identifier: "iPad14,4", name: "iPad Pro 11 inch (4th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad13,8", name: "iPad Pro 12.9 inch (5th generation) Wi-Fi"),
            DeviceType(identifier: "iPad13,9", name: "iPad Pro 12.9 inch (5th generation) Wi-Fi + Cellular (US)"),
            DeviceType(identifier: "iPad13,10", name: "iPad Pro 12.9 inch (5th generation) Wi-Fi + Cellular (Global)"),
            DeviceType(identifier: "iPad13,11", name: "iPad Pro 12.9 inch (5th generation) Wi-Fi + Cellular (China)"),
            DeviceType(identifier: "iPad14,5", name: "iPad Pro 12.9 inch (6th generation) Wi-Fi"),
            DeviceType(identifier: "iPad14,6", name: "iPad Pro 12.9 inch (6th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad16,3", name: "iPad Pro 11 inch (5th generation) Wi-Fi"),
            DeviceType(identifier: "iPad16,4", name: "iPad Pro 11 inch (5th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad16,5", name: "iPad Pro 12.9 inch (7th generation) Wi-Fi"),
            DeviceType(identifier: "iPad16,6", name: "iPad Pro 12.9 inch (7th generation) Wi-Fi + Cellular"),
            DeviceType(identifier: "iPad17,1", name: "iPad Pro M5 11 inch (Wi-Fi)"),
            DeviceType(identifier: "iPad17,2", name: "iPad Pro M5 11 inch (Wi-Fi + Cellular)"),
            DeviceType(identifier: "iPad17,3", name: "iPad Pro M5 13 inch (Wi-Fi)"),
            DeviceType(identifier: "iPad17,4", name: "iPad Pro M5 13 inch (Wi-Fi + Cellular)"),

            // iPhone
            DeviceType(identifier: "iPhone1,1", name: "iPhone"),
            DeviceType(identifier: "iPhone1,2", name: "iPhone 3G"),
            DeviceType(identifier: "iPhone2,1", name: "iPhone 3GS"),
            DeviceType(identifier: "iPhone3,1", name: "iPhone 4 (GSM)"),
            DeviceType(identifier: "iPhone3,2", name: "iPhone 4 (GSM, Revision A)"),
            DeviceType(identifier: "iPhone3,3", name: "iPhone 4 (CDMA)"),
            DeviceType(identifier: "iPhone4,1", name: "iPhone 4S"),
            DeviceType(identifier: "iPhone5,1", name: "iPhone 5 (GSM)"),
            DeviceType(identifier: "iPhone5,2", name: "iPhone 5 (Global)"),
            DeviceType(identifier: "iPhone5,3", name: "iPhone 5C (GSM)"),
            DeviceType(identifier: "iPhone5,4", name: "iPhone 5C (Global)"),
            DeviceType(identifier: "iPhone6,1", name: "iPhone 5S (GSM)"),
            DeviceType(identifier: "iPhone6,2", name: "iPhone 5S (Global)"),
            DeviceType(identifier: "iPhone7,1", name: "iPhone 6 Plus"),
            DeviceType(identifier: "iPhone7,2", name: "iPhone 6"),
            DeviceType(identifier: "iPhone8,1", name: "iPhone 6s"),
            DeviceType(identifier: "iPhone8,2", name: "iPhone 6s Plus"),
            DeviceType(identifier: "iPhone8,4", name: "iPhone SE (GSM)"),
            DeviceType(identifier: "iPhone9,1", name: "iPhone 7 (GSM)"),
            DeviceType(identifier: "iPhone9,3", name: "iPhone 7 (Global)"),
            DeviceType(identifier: "iPhone9,2", name: "iPhone 7 Plus (GSM)"),
            DeviceType(identifier: "iPhone9,4", name: "iPhone 7 Plus (Global)"),
            DeviceType(identifier: "iPhone10,1", name: "iPhone 8 (GSM)"),
            DeviceType(identifier: "iPhone10,4", name: "iPhone 8 (Global)"),
            DeviceType(identifier: "iPhone10,2", name: "iPhone 8 Plus (GSM)"),
            DeviceType(identifier: "iPhone10,5", name: "iPhone 8 Plus (Global)"),
            DeviceType(identifier: "iPhone10,3", name: "iPhone X (Global)"),
            DeviceType(identifier: "iPhone10,6", name: "iPhone X (GSM)"),
            DeviceType(identifier: "iPhone11,2", name: "iPhone XS"),
            DeviceType(identifier: "iPhone11,4", name: "iPhone XS Max (unreleased)"),
            DeviceType(identifier: "iPhone11,6", name: "iPhone XS Max"),
            DeviceType(identifier: "iPhone11,8", name: "iPhone XR"),
            DeviceType(identifier: "iPhone12,1", name: "iPhone 11"),
            DeviceType(identifier: "iPhone12,3", name: "iPhone 11 Pro"),
            DeviceType(identifier: "iPhone12,5", name: "iPhone 11 Pro Max"),
            DeviceType(identifier: "iPhone12,8", name: "iPhone SE (2nd generation)"),
            DeviceType(identifier: "iPhone13,1", name: "iPhone 12 Mini"),
            DeviceType(identifier: "iPhone13,2", name: "iPhone 12"),
            DeviceType(identifier: "iPhone13,3", name: "iPhone 12 Pro"),
            DeviceType(identifier: "iPhone13,4", name: "iPhone 12 Pro Max"),
            DeviceType(identifier: "iPhone14,2", name: "iPhone 13 Pro"),
            DeviceType(identifier: "iPhone14,3", name: "iPhone 13 Pro Max"),
            DeviceType(identifier: "iPhone14,4", name: "iPhone 13 Mini"),
            DeviceType(identifier: "iPhone14,5", name: "iPhone 13"),
            DeviceType(identifier: "iPhone14,6", name: "iPhone SE (3rd generation)"),
            DeviceType(identifier: "iPhone14,7", name: "iPhone 14"),
            DeviceType(identifier: "iPhone14,8", name: "iPhone 14 Plus"),
            DeviceType(identifier: "iPhone15,2", name: "iPhone 14 Pro"),
            DeviceType(identifier: "iPhone15,3", name: "iPhone 14 Pro Max"),
            DeviceType(identifier: "iPhone15,4", name: "iPhone 15"),
            DeviceType(identifier: "iPhone15,5", name: "iPhone 15 Plus"),
            DeviceType(identifier: "iPhone16,1", name: "iPhone 15 Pro"),
            DeviceType(identifier: "iPhone16,2", name: "iPhone 15 Pro Max"),
            DeviceType(identifier: "iPhone17,3", name: "iPhone 16"),
            DeviceType(identifier: "iPhone17,4", name: "iPhone 16 Plus"),
            DeviceType(identifier: "iPhone17,1", name: "iPhone 16 Pro"),
            DeviceType(identifier: "iPhone17,2", name: "iPhone 16 Pro Max"),
            DeviceType(identifier: "iPhone17,5", name: "iPhone 16e"),
            DeviceType(identifier: "iPhone18,3", name: "iPhone 17"),
            DeviceType(identifier: "iPhone18,1", name: "iPhone 17 Pro"),
            DeviceType(identifier: "iPhone18,2", name: "iPhone 17 Pro Max"),
            DeviceType(identifier: "iPhone18,5", name: "iPhone 17e"),
            DeviceType(identifier: "iPhone19,2", name: "iPhone 18 Pro"),
            DeviceType(identifier: "iPhone19,3", name: "iPhone 18 Pro Max (US)"),
            DeviceType(identifier: "iPhone19,7", name: "iPhone 18 Pro Max (Global)"),

            // iPhone Duo
            DeviceType(identifier: "iPhone19,4", name: "iPhone Duo"),

            // iPhone Air
            DeviceType(identifier: "iPhone18,4", name: "iPhone Air"),

            // iPod touch
            DeviceType(identifier: "iPod1,1", name: "iPod touch (1st generation)"),
            DeviceType(identifier: "iPod2,1", name: "iPod touch (2nd generation)"),
            DeviceType(identifier: "iPod3,1", name: "iPod touch (3rd generation)"),
            DeviceType(identifier: "iPod4,1", name: "iPod touch (4th generation)"),
            DeviceType(identifier: "iPod5,1", name: "iPod touch (5th generation)"),
            DeviceType(identifier: "iPod7,1", name: "iPod touch (6th generation)"),
            DeviceType(identifier: "iPod9,1", name: "iPod touch (7th generation)"),

            // Home Pod
            DeviceType(identifier: "AudioAccessory1,1", name: "HomePod (1st generation)"),
            DeviceType(identifier: "AudioAccessory5,1", name: "HomePod Mini"),
            DeviceType(identifier: "AudioAccessory6,1", name: "HomePod (2nd generation)"),

            // simulator
            DeviceType(identifier: "i386", name: "Simulator (i386)"),
            DeviceType(identifier: "x86_64", name: "Simulator (x86_64)"),
            DeviceType(identifier: "arm64", name: "Simulator (arm64)")
        ]
    }

}

extension DeviceType {

    /// Returns the current device type
    public static func current() -> DeviceType {
        var systemInfo = utsname()
        uname(&systemInfo)

        let machine = systemInfo.machine
        let mirror = Mirror(reflecting: machine)
        var identifier = ""

        for child in mirror.children {
            if let value = child.value as? Int8, value != 0 {
                identifier.append(String(UnicodeScalar(UInt8(value))))
            }
        }
        return DeviceType.make(identifier: identifier)
    }

    /// Returns the current model.
    /// For real devices this property will return same result as `current()`.
    /// For Simulator it will return simulated device model.
    /// This property is supposed to never return `DeviceType.isSimulator() == true` value - use `current()` if you need to detect simulator.
    public static func model() -> DeviceType {
        let deviceType = DeviceType.current()
        if deviceType.isSimulator() {
            return DeviceType.make(identifier: String(cString: getenv("SIMULATOR_MODEL_IDENTIFIER")))
        }
        return deviceType
    }

    /// Creates a device type
    /// - parameter identifier: The identifier of the device
    /// - returns: The device type based on the provided identifier
    public static func make(identifier: String) -> DeviceType {
        if let result = DeviceType.all().first(where: { $0.identifier == identifier }) {
            return result
        } else {
            return DeviceType(identifier: identifier, name: "Not Available")
        }
    }

    public func isSimulator() -> Bool {
        switch identifier {
        case "i386",
            "x86_64",
            "arm64":
            return true
        default:
            return false
        }
    }

}
