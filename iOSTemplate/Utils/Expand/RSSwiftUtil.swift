//
//  RSSwiftUtil.swift
//  iOSTemplate
//
//  Created by zhuwj on 27/7/2020.
//  Copyright © 2020 ClariS. All rights reserved.
//

import Foundation

// MARK:颜色
extension UIColor {
    
    static func hexa(_ hex: UInt32) -> UIColor {
        let r: CGFloat = CGFloat((hex & 0xFF000000) >> 24) / 255.0
        let g: CGFloat = CGFloat((hex & 0x00FF0000) >> 16) / 255.0
        let b: CGFloat = CGFloat((hex & 0x0000FF00) >> 8) / 255.0
        let a: CGFloat = CGFloat(hex & 0x000000FF) / 255.0
        return UIColor(red: r, green: g, blue: b, alpha: a)
    }
    
    static func hex(_ hex: UInt32) -> UIColor {
        let r: CGFloat = CGFloat((hex & 0xFF0000) >> 16) / 255.0
        let g: CGFloat = CGFloat((hex & 0x00FF00) >> 8) / 255.0
        let b: CGFloat = CGFloat((hex & 0x0000FF)) / 255.0
        return UIColor(red: r, green: g, blue: b, alpha: 1)
    }
    
    static func rgba(_ r: CGFloat, _ g: CGFloat, _ b: CGFloat, _ a: CGFloat) -> UIColor {
        let red = r / 255.0
        let green = g / 255.0
        let blue = b / 255.0
        return UIColor(red: red, green: green, blue: blue, alpha: a)
    }
    
    static func dynamic(light: UIColor, dark: UIColor) -> UIColor {
        if #available(iOS 13.0, *) {
            return UIColor { (traitCollection) -> UIColor in
                if traitCollection.userInterfaceStyle == .dark {
                    return dark
                } else {
                    return light
                }
            }
        } else {
            return light
        }
    }
}

// MARK:屏幕
extension UIScreen {
    
    class var width: CGFloat {
        get {
            UIScreen.main.bounds.width
        }
    }
    
    class var height: CGFloat {
        get {
            UIScreen.main.bounds.height
        }
    }
    
    static func widthRate(_ value: CGFloat) -> CGFloat {
        UIScreen.width / 375.0 * value
    }
    
    static func heightRate(_ value: CGFloat) -> CGFloat {
        UIScreen.height / 667.0 * value
    }
}

// MARK:字体
extension UIFont {
    
    static func bold(_ size:CGFloat) -> UIFont {
        UIFont(name: "PingFangSC-Semibold", size: size) ?? UIFont.boldSystemFont(ofSize: size)
    }
    
    static func medium(_ size: CGFloat) -> UIFont {
        UIFont(name: "PingFangSC-Medium", size: size) ?? UIFont.systemFont(ofSize: size)
    }
    
    static func regular(_ size: CGFloat) -> UIFont {
        UIFont(name: "PingFangSC-Regular", size: size) ?? UIFont.systemFont(ofSize: size)
    }
    
    static func light(_ size: CGFloat) -> UIFont {
        UIFont(name: "PingFangSC-Light", size: size) ?? UIFont.systemFont(ofSize: size)
    }
}

// MARK:存储
extension UserDefaults {
    
    static func saveValue(value: Any?, key: String) {
        UserDefaults.standard.setValue(value, forKey: key)
        UserDefaults.standard.synchronize()
    }
    
    static func getValue(key: String) {
        UserDefaults.standard.object(forKey: key)
    }
    
    static func deleteValue(key: String) {
        UserDefaults.standard.removeObject(forKey: key)
        UserDefaults.standard.synchronize()
    }
}

// MARK:沙盒
func documentDirectory() -> String {
    NSSearchPathForDirectoriesInDomains(FileManager.SearchPathDirectory.documentDirectory, FileManager.SearchPathDomainMask.userDomainMask, true).first ?? ""
}

func cachesDirectory() -> String {
    NSSearchPathForDirectoriesInDomains(FileManager.SearchPathDirectory.cachesDirectory, FileManager.SearchPathDomainMask.userDomainMask, true).first ?? ""
}

func tempDirectory() -> String {
    NSTemporaryDirectory()
}


// MARK:拨打电话
func canTel() -> Bool {
    guard let url = URL(string: "tel:") else {
        return false
    }
    return UIApplication.shared.canOpenURL(url)
}

func callTel(_ phone: String) {
    guard let url = URL(string: "tel:" + phone) else {
        return
    }
    UIApplication.shared.open(url, options: [:], completionHandler: nil)
}

func JJSPrint(_ items: Any..., separator: String = " ", terminator: String = "\n") {
    #if DEBUG
    print(items, separator, terminator)
    #endif
}
