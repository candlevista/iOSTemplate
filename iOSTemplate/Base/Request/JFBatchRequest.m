//
//  JFBatchRequest.m
//  56jf
//
//  Created by ClariS on 2018/5/25.
//  Copyright © 2018年 JinYun. All rights reserved.
//

#import "JFBatchRequest.h"
//#import "JFUserManager+Setter.h"
//#import "JFGlobalAlertManager.h"

@interface JFBatchRequest ()

@property (nonatomic, strong, readwrite) NSError *customError;

@end

@implementation JFBatchRequest

- (instancetype)initWithRequestArray:(NSArray<JFBaseRequest *> *)requestArray {
    return [super initWithRequestArray:requestArray];
}

- (void)startWithCompletionBlock:(JFBatchRequestCompletionBlock)completionBlock {
//    [super startWithCompletionBlockWithSuccess:^(YTKBatchRequest * _Nonnull batchRequest) {
//        for (JFBaseRequest *ele in batchRequest.requestArray) {
//            NSDictionary *dict = ele.responseJSONObject[@"status"];
//            NSInteger errCode = [ele resultCode];
//            if ([[JFGlobalAlertManager sharedInstance] handleRequest:ele]) {
//            } else if (errCode != 200) {
//                NSString *message = dict[@"message"] ?: kNetworkError;
//                ((JFBatchRequest *)batchRequest).customError = [NSError errorWithDomain:@"com.chd.chd56lc" code:ele.resultCode userInfo:@{NSLocalizedDescriptionKey:message}];
//            } else {
//                NSString *token = ele.responseHeaders[kJFAccessToken];
//                if (token.length > 0 && ![token isEqualToString:@"null"]) {
//                    [JFUserManager sharedInstance].token = token;
//                }
//            }
//            if (errCode == 506) {
//                [[YTKNetworkAgent sharedAgent] cancelAllRequests];
//                [[JFUserManager sharedInstance] clearUserInfo];
//                [[NSNotificationCenter defaultCenter] postNotificationName:kJFLoginInvalidNotification object:nil];
//                break;
//            }
//        }
//        completionBlock((JFBatchRequest *)batchRequest);
//    } failure:^(YTKBatchRequest * _Nonnull batchRequest) {
//        if (completionBlock) {
//            NSString *message = kNetworkError;
//            ((JFBatchRequest *)batchRequest).customError = [NSError errorWithDomain:@"com.chd.chd56lc" code:batchRequest.failedRequest.error.code userInfo:@{NSLocalizedDescriptionKey:message}];
//            completionBlock((JFBatchRequest *)batchRequest);
//        }
//    }];
}

- (BOOL)isSucceed {
    for (JFBaseRequest *ele in self.requestArray) {
        if (!ele.isSucceed) {
            return NO;
        }
    }
    return YES;
}

@end
