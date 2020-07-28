//
//  TGEmptyView.m
//  56finance
//
//  Created by ClariS on 2018/2/9.
//

#import "TGEmptyView.h"

@implementation TGEmptyView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = [UIColor whiteColor];
        //支撑作用的view，如果没有，DZEmptyDataSet中的空白页高度会变成0.
        UIView *bgView = [[UIView alloc] init];
        [self addSubview:bgView];
        [bgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(frame.size.width, frame.size.height));
        }];
    }
    return self;
}

@end



@implementation TGEmptyNothingView

+ (instancetype)createEmptyViewWithFrame:(CGRect)frame image:(UIImage *)image text:(NSString *)text {
    TGEmptyNothingView *view = [[TGEmptyNothingView alloc] initWithFrame:frame];
    view.imageView.image = image;
    view.textLabel.text = text;
    return view;
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self initSubviews];
    }
    return self;
}

- (void)initSubviews {
    UIImageView *imageV = [[UIImageView alloc] init];
    [self addSubview:imageV];
    [imageV mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(self).offset(-45);
//        make.size.mas_equalTo(CGSizeMake(140*kScreenWidthRate, 140*kScreenWidthRate));
    }];
    self.imageView = imageV;
    
    UILabel *textLabel = [[UILabel alloc] init];
    [self addSubview:textLabel];
    [textLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(imageV.mas_bottom).offset(30*kScreenWidthRate);
        make.left.right.mas_equalTo(0);
        make.height.mas_equalTo(15*kScreenWidthRate);
    }];
    textLabel.textAlignment = NSTextAlignmentCenter;
    textLabel.textColor = [UIColor grayColor];
    textLabel.font = TGFontWithSize(15*kScreenWidthRate);
    self.textLabel = textLabel;
}

- (TGEmptyViewType)emptyType {
    return TGEmptyViewNothing;
}

@end



@implementation TGEmptyLoadingView

+ (instancetype)createEmptyLoadingViewWithFrame:(CGRect)frame text:(NSString *)text {
    TGEmptyLoadingView *loadingView = [[TGEmptyLoadingView alloc] initWithFrame:frame];
    loadingView.textLabel.text = text;
    return loadingView;
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self initSubviews];
    }
    return self;
}

- (void)initSubviews {
    UIActivityIndicatorView *indicatorView = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleWhiteLarge];
    [self addSubview:indicatorView];
    indicatorView.color = [UIColor grayColor];
    [indicatorView startAnimating];
    [indicatorView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(self).offset(-50*kScreenWidthRate);
        make.size.mas_equalTo(CGSizeMake(30, 30));
    }];
    
    UILabel *textLabel = [[UILabel alloc] init];
    [self addSubview:textLabel];
    [textLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(indicatorView.mas_bottom).offset(20);
        make.left.right.mas_equalTo(0);
        make.height.mas_equalTo(20);
    }];
    textLabel.textAlignment = NSTextAlignmentCenter;
    textLabel.textColor = [UIColor hex:@"333333"];
    textLabel.font = TGFontWithSize(14);
    self.textLabel = textLabel;
}

- (TGEmptyViewType)emptyType {
    return TGEmptyViewLoading;
}

@end



@interface TGEmptyErrorView ()

@property (nonatomic, copy) TGEmptyClickHandle clickHandle;

@end

@implementation TGEmptyErrorView

+ (instancetype)createEmptyErrorViewWithFrame:(CGRect)frame image:(UIImage *)image text:(NSString *)text clickHandle:(TGEmptyClickHandle)handle {
    TGEmptyErrorView *errorView = [[TGEmptyErrorView alloc] initWithFrame:frame];
    errorView.imageView.image = image;
    errorView.textLabel.text = text;
    errorView.clickHandle = handle;
    return errorView;
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self initSubviews];
    }
    return self;
}

- (void)initSubviews {
    UIImageView *imageV = [[UIImageView alloc] init];
    [self addSubview:imageV];
    [imageV mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(self).offset(-80);
        make.size.mas_equalTo(CGSizeMake(180, 120));
    }];
    self.imageView = imageV;
    
    UILabel *textLabel = [[UILabel alloc] init];
    [self addSubview:textLabel];
    [textLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(imageV.mas_bottom).offset(20);
        make.left.right.mas_equalTo(0);
        make.height.mas_equalTo(20);
    }];
    textLabel.textAlignment = NSTextAlignmentCenter;
    textLabel.textColor = [UIColor hex:@"999999"];
    textLabel.font = TGFontWithSize(12);
    self.textLabel = textLabel;
    
    UIButton *clickBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [self addSubview:clickBtn];
    [clickBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(textLabel.mas_bottom).offset(25);
        make.size.mas_equalTo(CGSizeMake(120, 35));
        make.centerX.equalTo(textLabel);
    }];
    clickBtn.layer.cornerRadius = 17.5;
    clickBtn.layer.borderWidth = 0.5;
//    clickBtn.layer.borderColor = UTGolorHex(0x0099FF).CGColor;
//    [clickBtn setTitleColor:UTGolorHex(0x0099FF) forState:UTGontrolStateNormal];
    clickBtn.titleLabel.font = TGFontWithSize(14);
    [clickBtn setTitle:@"重新加载" forState:UIControlStateNormal];
    [clickBtn addTarget:self action:@selector(clickAction:) forControlEvents:UIControlEventTouchUpInside];
    self.clickBtn = clickBtn;
}

- (void)clickAction:(id)sender {
    if (self.clickHandle) {
        self.clickHandle();
    }
}

- (TGEmptyViewType)emptyType {
    return TGEmptyViewError;
}

@end



@implementation TGEmptyMiniLoadingView

+ (instancetype)createEmptyLoadingViewWithFrame:(CGRect)frame {
    TGEmptyMiniLoadingView *loadingView = [[TGEmptyMiniLoadingView alloc] initWithFrame:frame];
    return loadingView;
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self initSubviews];
    }
    return self;
}

- (void)initSubviews {
    UIActivityIndicatorView *indicatorView = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleGray];
    [self addSubview:indicatorView];
    indicatorView.color = [UIColor grayColor];
    [indicatorView startAnimating];
    [indicatorView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(self);
        make.size.mas_equalTo(CGSizeMake(15, 15));
    }];
}

@end
