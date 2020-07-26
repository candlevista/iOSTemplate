//
//  SecondViewController.swift
//  iOSTemplate
//
//  Created by zhuwj on 23/7/2020.
//  Copyright © 2020 ClariS. All rights reserved.
//

import UIKit
import Test2
import SwiftyJSON

class SecondViewController: TGBaseViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        let sw = Test2Swift(frame: CGRect(x: 100, y: 100, width: 100, height: 100))
        sw.testFun()
        view.addSubview(sw)
        
        navigationBar.titleLabel.text = "2222222"
        
        let ad = RootClass(fromJson: JSON(arrayLiteral: ""))
        ad.aaaaa()
        view.backgroundColor = UIColor(hex: 0x333333)        
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

extension RootClass {
    func aaaaa() {
        print("aaaaaa")
    }
}
