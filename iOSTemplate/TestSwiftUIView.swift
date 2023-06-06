//
//  TestSwiftUIView.swift
//  iOSTemplate
//
//  Created by zhuwj on 2022/4/21.
//  Copyright © 2022 ClariS. All rights reserved.
//

import SwiftUI

struct TestSwiftUIView: View {
    var body: some View {
        ProgressView(value:10,total:15)
    }
}

struct TestSwiftUIView_Previews: PreviewProvider {
    static var previews: some View {
        TestSwiftUIView()
    }
}
