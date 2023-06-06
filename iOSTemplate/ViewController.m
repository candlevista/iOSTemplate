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
#import <Test2/Test2-Swift.h>
#import <JJSPods/OCProtocol.h>
#import <YogaKit/UIView+Yoga.h>
#import <BaiduMapAPI_Map/BMKMapView.h>

@interface ViewController () <BMKMapViewDelegate>

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    Test2Swift *sw = [[Test2Swift alloc] initWithFrame:CGRectMake(100, 100, 100, 100)];
    sw.backgroundColor = [UIColor redColor];
    [self.view addSubview:sw];
    
    NSProgress *progress;
    [progress cancel];
    [OCPods2 oc2fun];
    NSLog(@"ViewController");
    
    Class def = NSClassFromString(@"JJSPods.SwiftPods2");
    id <OCProtocol>obj = [[def alloc] init];
    [obj protocoljfhfref];
    
    BMKMapView *map = [[BMKMapView alloc] initWithFrame:CGRectMake(0, 200, 375, 200)];
    map.delegate = self;
    [self.view addSubview:map];
}

- (IBAction)buttonAction:(id)sender {
    SecondViewController *vc = [[SecondViewController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
