//
//  JFBaseRequest.h
//  56jf
//
//  Created by ClariS on 2018/5/14.
//  Copyright © 2018年 JinYun. All rights reserved.
//

#import <YTKNetwork/YTKNetwork.h>

@class JFBaseRequest;

typedef void(^JFRequestCompletionBlock)(JFBaseRequest *request);

@interface JFBaseRequest : YTKRequest

@property (nonatomic, strong, readonly) id responseModel;
@property (nonatomic, assign, readonly, getter=isSucceed) BOOL succeed;
@property (nonatomic, strong, readonly) NSError *customError;
@property (nonatomic, assign, readonly) NSInteger resultCode;

- (void)startWithCompletionBlock:(JFRequestCompletionBlock)completionBlock;
- (NSString *)modelClassName;

@end
