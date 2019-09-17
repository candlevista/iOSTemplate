//
//  RSUtilsMethod.h
//  Rocket Snack
//
//  Created by ClariS on 2019/1/3.
//  Copyright © 2019年 ClariS. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface RSUtilsMethod : NSObject

/**
 APP检测新版本
 
 @return YES:有新版本
 */
+ (BOOL)checkNewWithCurrentVersion:(NSString *)currentVersion newVersion:(NSString *)newVersion;

/**
 返回格式化number字符串，有小数时保留两位，没有时不保留, 10,000
 
 @param originNum 原数字
 */
+ (NSString *)returnAttributeNumber:(double)originNum;

/**
 返回格式化number字符串保留两位小数, 10,000.00
 
 @param originNum 原数字
 */
+ (NSString *)returnTwoAttributeNumber:(double)originNum;

/**
 返回原样number字符串，有多少位小数就保留多少位, 10000

 @param originNum 原数字
 */
+ (NSString *)returnOriginNum:(double)originNum;

/**
 返回格式化时间
 
 @param time 时间戳，秒
 */
+ (NSString *)returnTimeString:(double)time format:(NSString *)format;

/**
 返回时间对象

 @param time 时间字符串
 @param format 格式
 */
+ (NSDate *)dateWithString:(NSString *)time format:(NSString *)format;

@end

NS_ASSUME_NONNULL_END
