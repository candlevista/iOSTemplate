项目模板

```
.
├── Pods
│   ├── AFNetworking
│   ├── DZNEmptyDataSet
│   ├── Headers
│   ├── IGListDiffKit
│   ├── IGListKit
│   ├── IQKeyboardManager
│   ├── Local\ Podspecs
│   ├── MBProgressHUD
│   ├── MJRefresh
│   ├── Masonry
│   ├── Pods.xcodeproj
│   ├── ReactiveCocoa
│   ├── SDWebImage
│   ├── SwiftyJSON
│   ├── Target\ Support\ Files
│   ├── YBAttributeTextTapAction
│   ├── YTKNetwork
│   ├── YYKit
│   └── iCarousel
├── Resource
│   ├── Resource
│   └── Resource.xcodeproj
├── Test2
│   ├── Test2
│   └── Test2.xcodeproj
├── iOSTemplate
│   ├── Assets.xcassets
│   ├── Base
│   ├── Base.lproj
│   ├── Marco
│   ├── Module
│   ├── Pubilc
│   └── Utils
├── iOSTemplate.xcodeproj
│   ├── project.xcworkspace
│   ├── xcshareddata
│   └── xcuserdata
└── iOSTemplate.xcworkspace
    ├── xcshareddata
    └── xcuserdata


命令：tree -d -L 2
-d：只显示目录
-L：深度
```

# 使用静态库OC与swift混编

## 模块内OC调swift

`#import <模块名-Swift.h>`即可

## 模块内swift调OC

直接调用即可

## 跨模块OC调swift

暂无法实现

## 跨模块swift调OC

在`模块名-Bridging-Header.h`文件中import对应的OC文件即可

