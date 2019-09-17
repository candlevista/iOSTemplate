//
//  TGUtilsMarco.h
//  Tutoring
//
//  Created by ClariS on 2019/2/11.
//  Copyright © 2019年 ClariS. All rights reserved.
//

#ifndef TGUtilsMarco_h
#define TGUtilsMarco_h

//#define ON_LINE 1           ///< 线上环境
//#define TG_RELEASE 1        ///< 是否上架


#ifdef ON_LINE

#define kApiRootHost @""

#else

#define kApiRootHost @""

#endif


#pragma mark - 常用常量

static NSInteger const kDefaultPage = 1;                              ///< 默认起始页
static NSInteger const kDefaultCount = 10;                            ///< 默认条数
static NSInteger const kCountdown = 60;                               ///< 默认倒计时
static NSInteger const kPhoneLength = 11;                             ///< 手机号限制位数
static NSString *const kNetworkError = @"当前网络不顺畅哦";


#pragma mark - 字体

#define TG_FONT_NAME @"PingFangSC-Regular"
#define TG_BOLD_NAME @"PingFangSC-Semibold"
#define TG_MEDIUM @"PingFangSC-Medium"
#define TG_LIGHT @"PingFangSC-Light"
#define TGFontWithSize(fontSize) ({[UIFont fontWithName:TG_FONT_NAME size:fontSize] ?: [UIFont systemFontOfSize:fontSize]; })
#define TGBoldWithSize(fontSize) ({[UIFont fontWithName:TG_BOLD_NAME size:fontSize] ?: [UIFont boldSystemFontOfSize:fontSize]; })
#define TGMediumWithSize(fontSize) ({[UIFont fontWithName:TG_MEDIUM size:fontSize] ?: [UIFont systemFontOfSize:fontSize]; })
#define TGLightWithSize(fontSize) ({[UIFont fontWithName:TG_LIGHT size:fontSize] ?: [UIFont systemFontOfSize:fontSize]; })
#define TGFont(name, fontSize) ({[UIFont fontWithName:name size:fontSize] ?: [UIFont systemFontOfSize:fontSize]; })

#define TGLocalString(key) NSLocalizedStringFromTable(key, @"Main", nil)


#pragma mark - 屏幕

#define kScreenWidthRate SCREEN_WIDTH/375.0

#define SCREEN_WIDTH ([UIScreen mainScreen].bounds.size.width)
#define SCREEN_HEIGHT ([UIScreen mainScreen].bounds.size.height)
#define SCREEN_SIZE ([UIScreen mainScreen].bounds.size)


#pragma mark - 调试

#if DEBUG

#define DD_LOG(...) NSLog(__VA_ARGS__)
#else
#define DD_LOG(...)
#endif


#endif /* TGUtilsMarco_h */
