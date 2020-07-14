//
//  NSString+RSAddition.h
//  intochina-ios
//
//  Created by ClariS on 2018/11/21.
//  Copyright © 2018年 Wili. All rights reserved.
//

#import <Foundation/Foundation.h>

UIKIT_EXTERN NSString *const timeRegex;         ///< 时间匹配 HH:mm
UIKIT_EXTERN NSString *const intRegex;          ///< 匹配整数

NS_ASSUME_NONNULL_BEGIN

@interface NSString (RSAddition)

/**
 计算文字尺寸
 
 */
- (CGRect)rs_textFrameWithSize:(CGSize)size font:(UIFont *)font;

/**
 返回特定格式字符串
 
 @param color 字符串颜色
 @param font 字符串文字
 @param rangeColor 范围字符串颜色
 @param rangefont 范围字符串文字
 @param range 范围
 */
- (NSMutableAttributedString *)rs_returnAttributeStrWithColor:(UIColor *)color
                                                         font:(UIFont *)font
                                                   rangeColor:(UIColor *)rangeColor
                                                    rangeFont:(UIFont *)rangefont
                                                        range:(NSRange)range;

/**
 正则表达式判断
 
 @param regex 匹配规则
 @return 成功与否
 */
- (BOOL)rs_checkAccordWithRegex:(NSString *)regex;

@end

NS_ASSUME_NONNULL_END
