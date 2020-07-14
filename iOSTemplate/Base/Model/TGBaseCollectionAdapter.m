//
//  TGBaseCollectionAdapter.m
//  intochina-ios
//
//  Created by ClariS on 2018/11/21.
//  Copyright © 2018年 Wili. All rights reserved.
//

#import "TGBaseCollectionAdapter.h"
#import "TGEmptyView.h"
#import <MJRefresh/MJRefresh.h>

@implementation TGBaseCollectionAdapter

- (instancetype)init {
    if (self = [super init]) {
        _datas = [NSMutableArray array];
    }
    return self;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return 0;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    return nil;
}

#pragma mark - DZNEmptyDataSet

- (UIView *)customViewForEmptyDataSet:(UIScrollView *)scrollView {
    switch (self.emptyStatus) {
        case TGEmptyViewLoading:
        {
            TGEmptyLoadingView *loadingView = [TGEmptyLoadingView createEmptyLoadingViewWithFrame:scrollView.bounds text:@"获取数据中"];
            loadingView.backgroundColor = [UIColor whiteColor];
            return loadingView;
        }
        case TGEmptyViewNothing:
        {
            TGEmptyNothingView *emptyView = [TGEmptyNothingView createEmptyViewWithFrame:scrollView.bounds image:[UIImage imageNamed:@"bg_empty_nothing"] text:self.emptyTitle.length>0 ? self.emptyTitle : @"暂无数据"];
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
            [self.collectionView.mj_footer endRefreshingWithNoMoreData];
            self.collectionView.mj_footer.hidden = YES;
        });
    } else {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self.collectionView.mj_footer resetNoMoreData];
            self.collectionView.mj_footer.hidden = NO;
        });
    }
}


@end
