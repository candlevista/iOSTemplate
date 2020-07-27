//
//  UIColor+TGColor.h
//  Tutoring
//
//  Created by ClariS on 2019/2/11.
//  Copyright © 2019年 ClariS. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIColor (TGColor)

+ (UIColor *)hex:(NSString *)hex;
+ (UIColor *)r:(CGFloat)red g:(CGFloat)green b:(CGFloat)blue a:(CGFloat)alpha;
+ (UIColor *)light:(UIColor *)light dark:(UIColor *)dark;

@end

NS_ASSUME_NONNULL_END
