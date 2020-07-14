//
//  NSString+RSAddition.m
//  intochina-ios
//
//  Created by ClariS on 2018/11/21.
//  Copyright © 2018年 Wili. All rights reserved.
//

#import "NSString+RSAddition.h"

NSString *const timeRegex = @"([0-1]?[0-9]|2[0-3]):([0-5]?[0-9])";
NSString *const intRegex = @"^-?\\d+$";

@implementation NSString (RSAddition)

- (CGRect)rs_textFrameWithSize:(CGSize)size font:(UIFont *)font {
    CGRect rect = [self boundingRectWithSize:size options:NSStringDrawingUsesLineFragmentOrigin | NSStringDrawingUsesFontLeading attributes:@{NSFontAttributeName:font} context:nil];
    return rect;
}

- (NSMutableAttributedString *)rs_returnAttributeStrWithColor:(UIColor *)color font:(UIFont *)font rangeColor:(UIColor *)rangeColor rangeFont:(UIFont *)rangefont range:(NSRange)range {
    NSMutableAttributedString *mStr = [[NSMutableAttributedString alloc] initWithString:self attributes:@{NSFontAttributeName:font, NSForegroundColorAttributeName:color}];
    [mStr setAttributes:@{NSFontAttributeName:rangefont, NSForegroundColorAttributeName:rangeColor} range:range];
    return mStr;
}

- (BOOL)rs_checkAccordWithRegex:(NSString *)regex {
    NSPredicate *pred = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", regex];
    BOOL isMatch = [pred evaluateWithObject:self];
    return isMatch;
}

@end
