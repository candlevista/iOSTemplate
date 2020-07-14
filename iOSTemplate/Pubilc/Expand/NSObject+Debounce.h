//
//  NSObject+Debounce.h
//  JJSLibrary
//
//  Created by zhuwj on 2020/3/15.
//  Copyright © 2020 JJSHome. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSObject (Debounce)

- (void)performSelector:(SEL)aSelector withDebounce:(NSTimeInterval)inteval;

@end

NS_ASSUME_NONNULL_END
