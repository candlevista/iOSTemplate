//
//  ViewController.m
//  iOSTemplate
//
//  Created by zhuwj on 14/7/2020.
//  Copyright © 2020 ClariS. All rights reserved.
//

#import "ViewController.h"
#import <iOSTemplate-Swift.h>
#import <JJSPods/OCPods.h>
#import <JJSPods/OCPods2.h>
#import <iOSTemplate-Swift.h>

@interface ViewController ()

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
//    Test2Swift *sw = [[Test2Swift alloc] initWithFrame:CGRectMake(100, 100, 100, 100)];
//    sw.backgroundColor = [UIColor redColor];
//    [sw testObjcFun];
//    [self.view addSubview:sw];
    
    NSProgress *progress;
    [progress cancel];
    [OCPods2 oc2fun];
    
}

- (IBAction)buttonAction:(id)sender {
    SecondViewController *vc = [[SecondViewController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
