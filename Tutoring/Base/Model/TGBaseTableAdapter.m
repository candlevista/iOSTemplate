//
//  TGBaseTableAdapter.m
//  56jf
//
//  Created by ClariS on 2018/7/9.
//  Copyright © 2018年 JinYun. All rights reserved.
//

#import "TGBaseTableAdapter.h"
#import "TGEmptyView.h"
#import <MJRefresh/MJRefresh.h>

@implementation TGBaseTableAdapter

- (instancetype)init {
    if (self = [super init]) {
        _datas = [NSMutableArray array];
    }
    return self;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    return nil;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 0;
}

#pragma mark - DZNEmptyDataSet

- (UIView *)customViewForEmptyDataSet:(UIScrollView *)scrollView {
    switch (self.emptyStatus) {
        case TGEmptyViewLoading:
        {
            TGEmptyLoadingView *loadingView = [TGEmptyLoadingView createEmptyLoadingViewWithFrame:scrollView.bounds text:TGLocalString(@"LoadingText")];
            loadingView.backgroundColor = [UIColor whiteColor];
            return loadingView;
        }
        case TGEmptyViewNothing:
        {
            TGEmptyNothingView *emptyView = [TGEmptyNothingView createEmptyViewWithFrame:scrollView.bounds image:[UIImage imageNamed:@"bg_empty_nothing"] text:self.emptyTitle.length>0 ? self.emptyTitle : TGLocalString(@"NoData")];
            emptyView.backgroundColor = [UIColor whiteColor];
            return emptyView;
        }
        case TGEmptyViewHaveData:
        {
            return nil;
        }
        case TGEmptyViewError:
        {
            return nil;
        }
        default:
        {
            return nil;
        }
    }
}

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView {
    return YES;
}

- (void)updateFooterStatus {
    if (!self.pageModel || [self.pageModel isLastPage]) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self.tableView.mj_footer endRefreshingWithNoMoreData];
            self.tableView.mj_footer.hidden = YES;
        });
    } else {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self.tableView.mj_footer resetNoMoreData];
            self.tableView.mj_footer.hidden = NO;
        });
    }
}

@end
