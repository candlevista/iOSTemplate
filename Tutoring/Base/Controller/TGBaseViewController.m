//
//  TGBaseViewController.m
//  Tutoring
//
//  Created by ClariS on 2019/2/11.
//  Copyright © 2019年 ClariS. All rights reserved.
//

#import "TGBaseViewController.h"

@interface TGBaseViewController ()

@property (nonatomic, assign) BOOL translucent;
@property (nonatomic, weak) id naviDelegate;
@property (nonatomic, assign) BOOL isLoad;

@end

@implementation TGBaseViewController

- (void)dealloc {
    DD_LOG(@"释放%@", self.title);
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self configNavigationBar];    
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.translucent = self.navigationController.navigationBar.translucent;
    self.navigationController.navigationBar.translucent = YES;
    
    self.naviDelegate = self.navigationController.interactivePopGestureRecognizer.delegate;
    if (!self.noPopGestureRecognizer) {
        self.navigationController.interactivePopGestureRecognizer.delegate = (id)self;
    }
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    self.navigationController.navigationBar.translucent = self.translucent;
    self.navigationController.interactivePopGestureRecognizer.delegate = self.naviDelegate;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    if (!self.isLoad) {
        self.isLoad = YES;
        [self configNavStack];
    }
}

- (void)viewSafeAreaInsetsDidChange {
    [super viewSafeAreaInsetsDidChange];
    [self.navigationBar mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(self.view.safeAreaInsets.top+44);
    }];
}

- (void)configNavigationBar {
    self.view.backgroundColor = [UIColor whiteColor];
    [self.navigationController setNavigationBarHidden:YES animated:NO];

    [self.view addSubview:self.navigationBar];
    [self.navigationBar mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.mas_equalTo(0);
        make.height.mas_equalTo(64);
    }];
    if (self.navigationController.viewControllers.count > 1) {
        self.navigationBar.backButton.hidden = NO;
    } else {
        self.navigationBar.backButton.hidden = YES;
    }
}

- (void)configNavStack {
    if (self.popVCClassName.length) {
        Class popVCClass = NSClassFromString(self.popVCClassName);
        if (!popVCClass) {
            return;
        }
        NSMutableArray *VCs = [self.navigationController.viewControllers mutableCopy];
        UIViewController *tmpVC;
        for (int i = 0; i < VCs.count; i++) {
            UIViewController *vc = VCs[VCs.count-i-1];
            if ([vc isMemberOfClass:popVCClass]) {
                tmpVC = vc;
                break;
            }
        }
        if (tmpVC) {
            NSInteger index = [VCs indexOfObject:tmpVC];
            NSMutableArray *newVCs = [NSMutableArray arrayWithArray:[VCs subarrayWithRange:NSMakeRange(0, index+1)]];
            [newVCs addObject:self];
            self.navigationController.viewControllers = [newVCs copy];
        }
    }
}

#pragma mark - action

- (void)backAction:(id)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

#pragma mark - set/get

- (BOOL)hidesBottomBarWhenPushed {
    return YES;
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleDefault;
}

- (TGBaseNavigationBar *)navigationBar {
    if (!_navigationBar) {
        _navigationBar = [[TGBaseNavigationBar alloc] init];
        [_navigationBar.backButton addTarget:self action:@selector(backAction:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _navigationBar;
}

- (void)setTitle:(NSString *)title {
    [super setTitle:title];
    self.navigationBar.titleLabel.text = title;
}

- (BOOL)isVisible {
    return (self.isViewLoaded && self.view.window);
}

@end
