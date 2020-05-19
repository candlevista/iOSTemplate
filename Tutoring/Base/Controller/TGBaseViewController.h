//
//  TGBaseViewController.h
//  Tutoring
//
//  Created by ClariS on 2019/2/11.
//  Copyright © 2019年 ClariS. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "TGBaseNavigationBar.h"

NS_ASSUME_NONNULL_BEGIN

@interface TGBaseViewController : UIViewController

@property (nonatomic, assign) BOOL noPopGestureRecognizer;      ///< 禁止侧滑返回，默认允许
@property (nonatomic, copy) NSString *popVCClassName;           ///< 需要返回到哪个页面
@property (nonatomic, assign, readonly) BOOL isVisible;

@property (nonatomic, strong) TGBaseNavigationBar *navigationBar;

- (void)configNavigationBar __attribute__((objc_requires_super));

@end

NS_ASSUME_NONNULL_END
