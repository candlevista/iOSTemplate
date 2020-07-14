//
//  JFBaseAlertView.h
//  56finance
//
//  Created by ClariS on 2018/3/27.
//

#import <UIKit/UIKit.h>

@interface JFBaseAlertView : UIView

@property (nonatomic, assign) BOOL touchBlankHid;       ///< 点击空白处消失
@property (nonatomic, weak) UIView *baseView;           ///< 要展示在哪个view上，不设置则展示在keyWindow

- (void)showAnimate:(BOOL)animate;
- (void)dissmissAnimate:(BOOL)animate;

@end
