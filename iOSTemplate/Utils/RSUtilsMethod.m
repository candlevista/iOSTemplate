//
//  RSUtilsMethod.m
//  Rocket Snack
//
//  Created by ClariS on 2019/1/3.
//  Copyright © 2019年 ClariS. All rights reserved.
//

#import "RSUtilsMethod.h"

@implementation RSUtilsMethod

+ (BOOL)checkNewWithCurrentVersion:(NSString *)currentVersion newVersion:(NSString *)newVersion {
    NSArray *new = [newVersion componentsSeparatedByString:@"."];
    NSArray *app = [currentVersion componentsSeparatedByString:@"."];
    NSInteger count = MIN(new.count, app.count);    //版本号数组最短的count
    BOOL hasNewVersion = NO;
    for (int i = 0; i < count; i++) {
        if ([new[i] integerValue] > [app[i] integerValue]) {
            hasNewVersion = YES;
            break;
        } else if ([new[i] integerValue] < [app[i] integerValue]) {
            break;
        }
    }
    BOOL difference = NO;
    for (int i = 0; i < count; i++) {
        if ([new[i] integerValue] != [app[i] integerValue]) {
            difference = YES;
            break;
        }
    }
    if (!difference) {
        //同一位数值相同
        if (new.count > app.count) {
            hasNewVersion = YES;
        }
    }
    return hasNewVersion;
}

+ (NSString *)returnAttributeNumber:(double)originNum {
    NSNumberFormatter *format = [[NSNumberFormatter alloc] init];
    format.positiveFormat = @"0";
    format.numberStyle = NSNumberFormatterDecimalStyle;
//    format.roundingMode = NSNumberFormatterRoundFloor;      // 不四舍五入

    if ((int)(originNum*1000)%1000 == 0) {    //无小数
        format.maximumFractionDigits = format.minimumFractionDigits = 0;
    } else {    //有小数
        format.maximumFractionDigits = format.minimumFractionDigits = 2;
    }

    return [format stringFromNumber:[NSNumber numberWithDouble:originNum]];
}

+ (NSString *)returnTwoAttributeNumber:(double)originNum {
    NSNumberFormatter *format = [[NSNumberFormatter alloc] init];
    format.numberStyle = kCFNumberFormatterDecimalStyle;
    format.positiveFormat = @"#.##";
    format.minimumFractionDigits = format.maximumFractionDigits = 2;
//    format.roundingMode = NSNumberFormatterRoundFloor;      // 不四舍五入
    return [format stringFromNumber:[NSNumber numberWithDouble:originNum]];
}

+ (NSString *)returnOriginNum:(double)originNum {
    NSNumberFormatter *format = [[NSNumberFormatter alloc] init];
    format.numberStyle = kCFNumberFormatterDecimalStyle;
//    format.roundingMode = NSNumberFormatterRoundFloor;      // 不四舍五入
    NSNumber *num = [NSNumber numberWithDouble:originNum];
    return [format stringFromNumber:num];
}

+ (NSString *)returnTimeString:(double)time format:(NSString *)format {
    if (time == 0) {
        return @"";
    }
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    [formatter setDateFormat:format];
    [formatter setLocale:[NSLocale currentLocale]];
    [formatter setTimeZone:[NSTimeZone timeZoneWithName:@"Asia/Shanghai"]];
    return [formatter stringFromDate:[NSDate dateWithTimeIntervalSince1970:time]];
}

+ (NSDate *)dateWithString:(NSString *)time format:(NSString *)format {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    [formatter setDateFormat:format];
    [formatter setLocale:[NSLocale currentLocale]];
    [formatter setTimeZone:[NSTimeZone timeZoneWithName:@"Asia/Shanghai"]];
    return [formatter dateFromString:time];
}

@end
