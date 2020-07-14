//
//  TGEmptyView.h
//  56finance
//
//  Created by ClariS on 2018/2/9.
//

#import <UIKit/UIKit.h>

@class TGEmptyView;
/** 非DZNEmptyDataSet方式实现空白页展示 */
@protocol TGEmptyViewProtocol <NSObject>

@property (nonatomic, strong) TGEmptyView *emptyView;

/**
 配置空白页类型
 */
- (void)configEmptyViewWithType:(TGEmptyViewType)emptyType;

/**
 是否显示空白页
 */
- (void)showEmptyView:(BOOL)show;

/**
 空白页按钮点击事件
 */
- (void)clickedEmptyViewHandleAction;

@end


@interface TGEmptyView : UIView

@property (nonatomic, assign) TGEmptyViewType emptyType;

@end

@interface TGEmptyNothingView : TGEmptyView

@property (nonatomic, strong) UIImageView *imageView;
@property (nonatomic, strong) UILabel *textLabel;
+ (instancetype)createEmptyViewWithFrame:(CGRect)frame image:(UIImage *)image text:(NSString *)text;

@end


@interface TGEmptyLoadingView : TGEmptyView

@property (nonatomic, strong) UILabel *textLabel;
+ (instancetype)createEmptyLoadingViewWithFrame:(CGRect)frame text:(NSString *)text;

@end


typedef void(^TGEmptyClickHandle)(void);
@interface TGEmptyErrorView : TGEmptyView

@property (nonatomic, strong) UIImageView *imageView;
@property (nonatomic, strong) UILabel *textLabel;
@property (nonatomic, strong) UIButton *clickBtn;
+ (instancetype)createEmptyErrorViewWithFrame:(CGRect)frame image:(UIImage *)image text:(NSString *)text clickHandle:(TGEmptyClickHandle)handle;

@end



@interface TGEmptyMiniLoadingView : TGEmptyView

+ (instancetype)createEmptyLoadingViewWithFrame:(CGRect)frame;

@end
