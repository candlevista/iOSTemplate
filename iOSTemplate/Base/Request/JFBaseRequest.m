//
//  JFBaseRequest.m
//  56jf
//
//  Created by ClariS on 2018/5/14.
//  Copyright © 2018年 JinYun. All rights reserved.
//

#import "JFBaseRequest.h"
//#import "JFUserManager+Setter.h"
//#import "JFGlobalAlertManager.h"

@interface JFBaseRequest ()

@property (nonatomic, strong, readwrite) id responseModel;
@property (nonatomic, strong, readwrite) NSError *customError;

@end

@implementation JFBaseRequest

- (void)startWithCompletionBlock:(JFRequestCompletionBlock)completionBlock {
//    [super startWithCompletionBlockWithSuccess:^(__kindof YTKBaseRequest * _Nonnull request) {
//        NSDictionary *dict = self.responseJSONObject[@"status"];
//        NSInteger errCode = [self resultCode];
//        if (errCode == 506) {
//            [[YTKNetworkAgent sharedAgent] cancelAllRequests];
//            [[JFUserManager sharedInstance] clearUserInfo];
//            [[NSNotificationCenter defaultCenter] postNotificationName:kJFLoginInvalidNotification object:nil];
//        }
//        if ([[JFGlobalAlertManager sharedInstance] handleRequest:request]) {
//        } else if (errCode != 200) {
//            NSString *message = dict[@"message"] ?: kNetworkError;
//            ((JFBaseRequest *)request).customError = [NSError errorWithDomain:@"com.chd.chd56lc" code:errCode userInfo:@{NSLocalizedDescriptionKey:message}];
//        } else {
//            NSString *token = request.responseHeaders[kJFAccessToken];
//            if (token.length > 0 && ![token isEqualToString:@"null"]) {
//                [JFUserManager sharedInstance].token = token;
//            }
//        }
//        if (completionBlock) {
//            completionBlock((JFBaseRequest *)request);
//        }
//    } failure:^(__kindof YTKBaseRequest * _Nonnull request) {
//        if (completionBlock) {
//            NSString *message = kNetworkError;
//            ((JFBaseRequest *)request).customError = [NSError errorWithDomain:@"com.chd.chd56lc" code:request.error.code userInfo:@{NSLocalizedDescriptionKey:message}];
//            completionBlock((JFBaseRequest *)request);
//        }
//    }];
}

- (BOOL)isSucceed {
    if (self.resultCode == 200) {
        return YES;
    }
    return NO;
}

- (NSInteger)resultCode {
    if ([self.responseJSONObject[@"status"] isKindOfClass:[NSNumber class]]) {
        return [self.responseJSONObject[@"status"] integerValue];
    }
    NSDictionary *dict = self.responseJSONObject[@"status"];
    return [dict[@"errCode"] integerValue];
}
// 请求成功后执行
- (void)requestCompletePreprocessor {
    [super requestCompletePreprocessor];
    if (![self isSucceed]) {
        return;
    }
    id jsonContentObject = self.responseJSONObject[@"data"];
    self.responseModel = jsonContentObject;
    NSString *className = [self modelClassName];
    if (className.length == 0) {
        return;
    }
    Class modelClass = NSClassFromString(className);
    if (!modelClass) {
        return;
    }
    // 返回的json是不是数组，是就直接转成数组
    if ([jsonContentObject isKindOfClass:[NSDictionary class]]) {
        self.responseModel = [modelClass modelWithDictionary:jsonContentObject];
        
    } else if ([jsonContentObject isKindOfClass:[NSArray class]]){
        self.responseModel = [NSArray modelArrayWithClass:modelClass json:jsonContentObject];
    }
}

- (NSString *)modelClassName {
    return @"";
}

//- (NSDictionary<NSString *,NSString *> *)requestHeaderFieldValueDictionary {
//    NSString *token = [JFUserManager sharedInstance].token;
//    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
//    [dic setValue:@"1" forKey:@"p2b-channel"];
//    [dic setValue:token forKey:kJFAccessToken];
//    return dic;
//}

@end

/*
 SUCCESS("成功", 200),
 
 SYSTEM_BUSY("系统繁忙，请稍候再试", 500),
 SYSTEM_ERROR("系统异常，请稍候再试", 510),
 
 INVALID_PARAMEGER("参数不符合要求", 501),
 
 REFLECTION_GET_FAILED("GlobalExceptionEnum.reflectionGetFailed", 502),
 UNSUPPORTED_ENCODING("GlobalExceptionEnum.unsupportedEncodingException", 503),
 
 INVALID_ACCOUNT_PASSWORD("账号或密码不正确", 504),
 ACCESS_DENIED("无访问权限", 505),
 ANNOYMOUS("您处于登出状态，请重新登录", 506),
 ACCOUNT_LOCKED("账号已被锁定", 507),
 
 QINIU_INVALID_CALLBACK("非法请求", 508),
 TOKEN_EXPIRED("会话已失效，请退出应用后重新打开", 509),
 ALREADY_LOGIN("您已处于登陆状态", 511)
 */
