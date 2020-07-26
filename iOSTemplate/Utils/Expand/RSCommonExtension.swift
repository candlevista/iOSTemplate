//
//  RSCommonExtension.swift
//  iOSTemplate
//
//  Created by ClariS on 2020/7/26.
//  Copyright © 2020 ClariS. All rights reserved.
//

import Foundation

extension UIColor {
    
    convenience init(hex: UInt32) {
        let r: CGFloat = CGFloat((hex & 0xFF000000) >> 24) / 255.0
        let g: CGFloat = CGFloat((hex & 0x00FF0000) >> 16) / 255.0
        let b: CGFloat = CGFloat((hex & 0x0000FF00) >> 8) / 255.0
        let a: CGFloat = CGFloat(hex & 0x000000FF) / 255.0
        self.init(red: r, green: g, blue: b, alpha: a)
    }
    
    convenience init(r: CGFloat, g: CGFloat, b: CGFloat, a: CGFloat) {
        let red = r / 255.0
        let green = g / 255.0
        let blue = b / 255.0
        let alpha = a / 255.0
        self.init(red: red, green: green, blue: blue, alpha: alpha)
    }
}

