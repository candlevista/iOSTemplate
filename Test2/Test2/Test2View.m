//
//  Test2View.m
//  test2
//
//  Created by zhuwj on 22/7/2020.
//  Copyright © 2020 jjshome. All rights reserved.
//

#import "Test2View.h"
#import <Masonry/Masonry.h>
#import <JJSPods/Define.h>

@implementation Test2View

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = [UIColor redColor];
        UIImageView *imgV = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"live_house"]];
        [self addSubview:imgV];
        [imgV mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self);
        }];
    }
    return self;
}

@end
