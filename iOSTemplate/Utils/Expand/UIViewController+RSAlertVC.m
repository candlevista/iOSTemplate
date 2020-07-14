//
//  UIViewController+RSAlertVC.m
//  park
//
//  Created by ClariS on 2017/10/18.
//  Copyright © 2017年 Wili. All rights reserved.
//

#import "UIViewController+RSAlertVC.h"

@implementation UIViewController (RSAlertVC)

- (UIAlertController *)rs_showAlertWithStyle:(UIAlertControllerStyle)style title:(NSString *)title message:(NSString *)message actions:(NSArray<UIAlertAction *> *)actions {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:title message:message preferredStyle:style];
    for (UIAlertAction *ele in actions) {
        [alert addAction:ele];
    }
    [self presentViewController:alert animated:YES completion:nil];
    return alert;
}

- (UIAlertController *)rs_showAlertViewWithTitle:(NSString *)title message:(NSString *)message btnTitle:(NSString *)btnTitle handle:(void (^)(void))handler {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:title message:message preferredStyle:UIAlertControllerStyleAlert];
    UIAlertAction *done = [UIAlertAction actionWithTitle:btnTitle style:UIAlertActionStyleCancel handler:^(UIAlertAction * _Nonnull action) {
        if (handler) {
            handler();
        }
    }];
    [alert addAction:done];
    [self presentViewController:alert animated:YES completion:nil];
    return alert;
}

- (UIAlertController *)rs_showAlertViewWithTitle:(NSString *)title message:(NSString *)message btnTitle:(NSString *)btnTitle cancelTitle:(NSString *)cancelTitle handle:(void (^)(void))handler {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:title message:message preferredStyle:UIAlertControllerStyleAlert];
    
    UIAlertAction *done = [UIAlertAction actionWithTitle:btnTitle style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        if (handler) {
            handler();
        }
    }];
    
    UIAlertAction *cancel = [UIAlertAction actionWithTitle:cancelTitle style:UIAlertActionStyleCancel handler:nil];
    
    [alert addAction:done];
    [alert addAction:cancel];
    [self presentViewController:alert animated:YES completion:nil];
    return alert;
}

@end
