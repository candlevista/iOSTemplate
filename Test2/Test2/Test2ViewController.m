//
//  Test2ViewController.m
//  test2
//
//  Created by zhuwj on 16/5/2020.
//  Copyright © 2020 jjshome. All rights reserved.
//

#import "Test2ViewController.h"
#import "Test2View.h"
#import <JJSPods/OCPods.h>
#import <JJSPods/OCPods2.h>
#import <JJSPods/OCPods3.h>
#import <JJSPods/OCPodView.h>
#import <Test2/Test2-Swift.h>
#import <JJSPods/JJSPods-Swift.h>
#import "Test2CusView.h"

@interface Test2ViewController ()

@property (nonatomic, weak) UIView *lllll;

@end

@implementation Test2ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.lllll = [[UIView alloc] init];
    [OCPods2 oc2fun];
    [[OCPods alloc] init];
    [[[Test2Swift alloc] init] testObjcFunWithCallback:^{
        
    }];
    
    Class <ClassMettttt>mmm = NSClassFromString(@"Test2CusView");
    [mmm classrekfjkernfkerferg];        
}

- (void)adddddddddd {
    NSLog(@"Test2ViewController");
}

- (BOOL)dddddad {
    NSLog(@"");
    return NO;
}

@end
