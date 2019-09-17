//
//  TGBaseNavigationBar.h
//  Tutoring
//
//  Created by ClariS on 2019/2/11.
//  Copyright © 2019年 ClariS. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TGBaseNavigationBar : UIView

@property (nonatomic, strong) UIButton *backButton;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIView *bottomLine;

@end

NS_ASSUME_NONNULL_END
