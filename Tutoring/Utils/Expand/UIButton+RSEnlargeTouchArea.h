//
//  UIButton+RSEnlargeTouchArea.h
//  Rocket Snack
//
//  Created by ClariS on 12/4/14.
//  Copyright (c) 2014 ClariS. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface UIButton (RSEnlargeTouchArea)

- (void)rs_setEnlargeEdgeWithTop:(CGFloat)top
                        right:(CGFloat)right
                       bottom:(CGFloat)bottom
                         left:(CGFloat)left;

@end
