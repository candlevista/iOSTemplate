//
//  TGBaseTableAdapter.h
//  56jf
//
//  Created by ClariS on 2018/7/9.
//  Copyright © 2018年 JinYun. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <DZNEmptyDataSet/UIScrollView+EmptyDataSet.h>
#import "TGPageModel.h"

@class TGBaseTableAdapter;
@protocol TGBaseTableAdapterDelegate <NSObject>

@optional
- (void)adapter:(TGBaseTableAdapter *)adapter didSelectedItemAtIndex:(NSIndexPath *)index;

@end

@interface TGBaseTableAdapter : NSObject <UITableViewDelegate, UITableViewDataSource, DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, weak) UIViewController *viewController;

@property (nonatomic, strong) NSMutableArray *datas;
@property (nonatomic, assign) TGEmptyViewType emptyStatus;
@property (nonatomic, strong) TGPageModel *pageModel;
@property (nonatomic, copy) NSString *emptyTitle;

- (void)updateFooterStatus;

@end
