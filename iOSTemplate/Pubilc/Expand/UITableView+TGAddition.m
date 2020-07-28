//
//  UITableView+TGAddition.m
//  intochina-ios
//
//  Created by ClariS on 2018/11/24.
//  Copyright © 2018年 Wili. All rights reserved.
//

#import "UITableView+TGAddition.h"

@implementation UITableView (TGAddition)

- (void)tg_listStyle {
    self.separatorColor = [UIColor hex:@"f1f1f1"];
    self.backgroundColor = [UIColor whiteColor];
    self.tableFooterView = [UIView new];
    self.layoutMargins = UIEdgeInsetsMake(0, 20*kScreenWidthRate, 0, 20*kScreenWidthRate);
    self.separatorInset = UIEdgeInsetsMake(0, 20*kScreenWidthRate, 0, 20*kScreenWidthRate);
    self.estimatedRowHeight = 0;
}

@end



@implementation UICollectionView (TGAddition)

- (void)tg_listStyle {
    self.backgroundColor = [UIColor whiteColor];
}

@end
