//
//  UIViewController+RSAlertVC.h
//  park
//
//  Created by ClariS on 2017/10/18.
//  Copyright © 2017年 Wili. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface UIViewController (RSAlertVC)

/**
 根据参数配置弹窗

 */
- (UIAlertController *)rs_showAlertWithStyle:(UIAlertControllerStyle)style title:(NSString *)title message:(NSString *)message actions:(NSArray <UIAlertAction *>*)actions;

/**
 显示单按钮弹窗

 @param title alert标题
 @param message alert内容
 @param btnTitle 按钮标题
 */
- (UIAlertController *)rs_showAlertViewWithTitle:(NSString *)title message:(NSString *)message btnTitle:(NSString *)btnTitle handle:(void (^)(void))handler;

- (UIAlertController *)rs_showAlertViewWithTitle:(NSString *)title message:(NSString *)message btnTitle:(NSString *)btnTitle cancelTitle:(NSString *)cancelTitle handle:(void (^)(void))handler;

@end
