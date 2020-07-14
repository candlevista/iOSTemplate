//
//  UITableViewCell+TGAddition.h
//  counselor
//
//  Created by ClariS on 2018/9/12.
//  Copyright © 2018年 wili. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface UITableViewCell (TGAddition)

- (void)tg_listStyle;
+ (NSString*)tg_reuseIdentifier;

@end


@interface UICollectionViewCell (TGAddition)

+ (NSString*)tg_reuseIdentifier;

@end
