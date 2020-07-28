//
//  UIScrollView+RSRefresh.m
//  56finance
//
//  Created by ClariS on 2018/4/6.
//

#import "UIScrollView+RSRefresh.h"

@implementation UIScrollView (RSRefresh)

- (void)rs_addHeaderRefresh:(MJRefreshComponentAction)headerBlock {
    if (!self.mj_header && headerBlock) {
        MJRefreshNormalHeader *header = [MJRefreshNormalHeader headerWithRefreshingBlock:headerBlock];
        [[header lastUpdatedTimeLabel] setHidden:YES];
        header.stateLabel.textColor = [UIColor hex:@"999999"];
        [header setTitle:@"正在刷新数据" forState:MJRefreshStateRefreshing];
        self.mj_header = header;
    }
}

- (void)rs_addFooterRefresh:(MJRefreshComponentAction)footerBlock {
    if (!self.mj_footer && footerBlock) {
        MJRefreshAutoNormalFooter *footer = [MJRefreshAutoNormalFooter footerWithRefreshingBlock:footerBlock];
        footer.stateLabel.textColor = [UIColor hex:@"999999"];
        self.mj_footer = footer;
        self.mj_footer.hidden = YES;
    }
}

@end
