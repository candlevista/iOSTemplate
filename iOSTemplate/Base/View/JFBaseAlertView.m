//
//  JFBaseAlertView.m
//  56finance
//
//  Created by ClariS on 2018/3/27.
//

#import "JFBaseAlertView.h"

@implementation JFBaseAlertView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = [UIColor colorWithWhite:0 alpha:0.6];
    }
    return self;
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    if (self.touchBlankHid) {
        CGPoint point = [[touches anyObject] locationInView:self];     // 点击位置
        for (UIView *ele in self.subviews) {
            CALayer *layer = [ele.layer hitTest:point];     // 子视图被点中，没点中返回Nil
            if (layer) {
                return;
            }
        }
        [self dissmissAnimate:YES];
    }
}

- (void)showAnimate:(BOOL)animate {
    self.alpha = 0;
    UIView *showView;
    if (self.baseView) {
        showView = self.baseView;
    } else {
        UIWindow *keyWindow = [UIApplication sharedApplication].keyWindow;
        showView = keyWindow;
    }
    [showView addSubview:self];
    
    if (animate) {
        [UIView animateWithDuration:0.3 animations:^{
            self.alpha = 1;
        }];
    } else {
        self.alpha = 1;
    }
}

- (void)dissmissAnimate:(BOOL)animate {
    if (!self.superview) {
        return;
    }
    
    if (animate) {
        [UIView animateWithDuration:0.3 animations:^{
            self.alpha = 0;
        } completion:^(BOOL finished) {
            [self removeFromSuperview];
        }];
    } else {
        [self removeFromSuperview];
    }
}

@end
