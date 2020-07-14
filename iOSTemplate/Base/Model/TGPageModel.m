//
//  TGPageModel.m
//  56finance
//
//  Created by ClariS on 2018/4/6.
//

#import "TGPageModel.h"

@implementation TGPageModel

- (BOOL)isLastPage {
    return self.page >= self.totalPageNo || self.totalPageNo == 0 || (self.page == 0 && self.total == 0);
}

- (NSInteger)nextPage {
    return self.page + 1;
}

@end
