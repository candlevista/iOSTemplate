//
//  JFBatchRequest.h
//  56jf
//
//  Created by ClariS on 2018/5/25.
//  Copyright © 2018年 JinYun. All rights reserved.
//  批量请求

#import <YTKNetwork/YTKNetwork.h>
#import "JFBaseRequest.h"

@class JFBatchRequest;

typedef void(^JFBatchRequestCompletionBlock)(JFBatchRequest *batchRequest);

@interface JFBatchRequest : YTKBatchRequest

@property (nonatomic, strong, readonly) NSError *customError;
@property (nonatomic, assign, readonly, getter=isSucceed) BOOL succeed;
@property (nonatomic, strong, readonly) NSArray<JFBaseRequest *> *requestArray;

- (instancetype)initWithRequestArray:(NSArray<JFBaseRequest *> *)requestArray;
- (void)startWithCompletionBlock:(JFBatchRequestCompletionBlock)completionBlock;

@end
