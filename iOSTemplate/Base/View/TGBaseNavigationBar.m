//
//  TGBaseNavigationBar.m
//  Tutoring
//
//  Created by ClariS on 2019/2/11.
//  Copyright © 2019年 ClariS. All rights reserved.
//

#import "TGBaseNavigationBar.h"

@implementation TGBaseNavigationBar

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = [UIColor whiteColor];
        [self initSubviews];
    }
    return self;
}

- (void)initSubviews {
    UIButton *backBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [self addSubview:backBtn];
    [backBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(10*kScreenWidthRate);
        make.bottom.mas_equalTo(-8);
        make.size.mas_equalTo(CGSizeMake(30, 30));
    }];
    [backBtn setImage:[UIImage imageNamed:@"ic_return_g_30x30"] forState:UIControlStateNormal];
    self.backButton = backBtn;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    [self addSubview:titleLabel];
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(-14);
        make.height.mas_equalTo(17);
        make.centerX.equalTo(self);
    }];
    titleLabel.textColor = [UIColor hex:@"333333"];
    titleLabel.font = TGFontWithSize(17);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    self.titleLabel = titleLabel;
    
    UIView *bottomLine = [[UIView alloc] init];
    [self addSubview:bottomLine];
    [bottomLine mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.bottom.right.mas_equalTo(0);
        make.height.mas_equalTo(1);
    }];
    bottomLine.backgroundColor = [UIColor hex:@"f1f1f1"];
    self.bottomLine = bottomLine;
}

@end
