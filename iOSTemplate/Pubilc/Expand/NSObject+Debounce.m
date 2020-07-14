//
//  NSObject+Debounce.m
//  JJSLibrary
//
//  Created by zhuwj on 2020/3/15.
//  Copyright © 2020 JJSHome. All rights reserved.
//

#import "NSObject+Debounce.h"

@implementation NSObject (Debounce)

- (void)performSelector:(SEL)aSelector withDebounce:(NSTimeInterval)inteval {
    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:aSelector object:nil];
    [self performSelector:aSelector withObject:nil afterDelay:inteval];
}

@end
