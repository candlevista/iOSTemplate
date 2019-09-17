//
//  UITableViewCell+TGAddition.m
//  counselor
//
//  Created by ClariS on 2018/9/12.
//  Copyright © 2018年 wili. All rights reserved.
//

#import "UITableViewCell+TGAddition.h"

@implementation UITableViewCell (TGAddition)

- (void)tg_listStyle {
    self.layoutMargins = UIEdgeInsetsMake(0, 20*kScreenWidthRate, 0, 20*kScreenWidthRate);
}

+ (NSString*)tg_reuseIdentifier{
    return NSStringFromClass([self class]);
}

@end

@implementation UICollectionViewCell (TGAddition)

+ (NSString*)tg_reuseIdentifier{
    return NSStringFromClass([self class]);
}

@end
