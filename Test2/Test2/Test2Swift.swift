//
//  Test2Swift.swift
//  Test2
//
//  Created by zhuwj on 23/7/2020.
//  Copyright © 2020 ClariS. All rights reserved.
//

import UIKit

public class Test2Swift: UIView {

    public override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .yellow
    }
    
    @objc public func testObjcFun() {
        
    }
    
    public func testFun() {
        let kkk = "dadada"
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
