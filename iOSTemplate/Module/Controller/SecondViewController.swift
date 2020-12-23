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
import SDWebImage
import JJSPods

class SecondViewController: TGBaseViewController {
    
    deinit {
        print("SecondViewControllerdealloc")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        let sw = Test2Swift(frame: CGRect(x: 100, y: 100, width: 100, height: 100))
        sw.testObjcFun {
//            print(self.view ?? "")
        }
        view.addSubview(sw)
        
        navigationBar.titleLabel.text = "2222222"
        
//        let ad = RootClass(fromJson: JSON(arrayLiteral: ""))
//        ad.aaaaa()
        view.backgroundColor = UIColor.hex(0x999999)
        
        let label = UILabel()
        view.addSubview(label)
        label.font = UIFont.bold(13)
        label.textColor = UIColor.rgba(13, 15, 17, 1)
        
        UserDefaults.saveValue(value: "", key: "kkk")
        
        JJSPrint("dddadadad")
        
        let test = Test2View(frame: .init(x: 200, y: 100, width: 100, height: 100))
        view.addSubview(test)
    }
}

extension RootClass {
    func aaaaa() {
        print("aaaaaa")
    }
}

//extension SecondViewController: UITableViewDelegate, UITableViewDataSource {
//    typealias ProtocolCell = UITableViewCell & RSMultipleCellProtocol
//
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return 3
//    }
//
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let cell = tableView.dequeueReusableCell(withIdentifier: "", for: indexPath) as! ProtocolCell
//        cell.setModel("")
//        return cell
//    }
//}
