//
//  Test2Swift.swift
//  Test2
//
//  Created by zhuwj on 23/7/2020.
//  Copyright © 2020 ClariS. All rights reserved.
//

import UIKit

public class Test2Swift: UIView {
    
    var callBack: (()->())?

    public override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .yellow
    }
    
    @objc public func testObjcFun(callback: @escaping ()->()) {
        callBack = callback
    }
    
    public func testFun() {
        let kkk = "dadada"
//        let ddd = OCPods()
//        OCPods2.oc2fun()
        let _ = Test2View()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
