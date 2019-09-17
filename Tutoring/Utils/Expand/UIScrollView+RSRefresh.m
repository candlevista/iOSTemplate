//
//  UIScrollView+RSRefresh.m
//  56finance
//
//  Created by ClariS on 2018/4/6.
//

#import "UIScrollView+RSRefresh.h"

@implementation UIScrollView (RSRefresh)

- (void)rs_addHeaderRefresh:(MJRefreshComponentRefreshingBlock)headerBlock {
    if (!self.mj_header && headerBlock) {
        MJRefreshNormalHeader *header = [MJRefreshNormalHeader headerWithRefreshingBlock:headerBlock];
        [[header lastUpdatedTimeLabel] setHidden:YES];
        header.stateLabel.textColor = [UIColor color999];
        [header setTitle:@"正在刷新数据" forState:MJRefreshStateRefreshing];
        self.mj_header = header;
    }
}

- (void)rs_addFooterRefresh:(MJRefreshComponentRefreshingBlock)footerBlock {
    if (!self.mj_footer && footerBlock) {
        MJRefreshAutoNormalFooter *footer = [MJRefreshAutoNormalFooter footerWithRefreshingBlock:footerBlock];
        footer.stateLabel.textColor = [UIColor color999];
        self.mj_footer = footer;
        self.mj_footer.hidden = YES;
    }
}

@end
