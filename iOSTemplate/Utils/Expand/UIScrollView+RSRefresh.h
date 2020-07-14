//
//  UIScrollView+RSRefresh.h
//  56finance
//
//  Created by ClariS on 2018/4/6.
//

#import <UIKit/UIKit.h>
#import <MJRefresh/MJRefresh.h>

@interface UIScrollView (RSRefresh)

- (void)rs_addHeaderRefresh:(MJRefreshComponentRefreshingBlock)headerBlock;
- (void)rs_addFooterRefresh:(MJRefreshComponentRefreshingBlock)footerBlock;

@end
