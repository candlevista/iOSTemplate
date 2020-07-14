//
//  RSHUD.m
//  Rocket Snack
//
//  Created by ClariS on 2018/6/6.
//  Copyright © 2018年 ClariS. All rights reserved.
//

#import "RSHUD.h"
#import <MBProgressHUD/MBProgressHUD.h>

static NSInteger const kProgressTag = 1025;

void RSShowHud(NSString *string) {
    if (!string.length) {
        return;
    }
    MBProgressHUD *hud = [MBProgressHUD showHUDAddedTo:[UIApplication sharedApplication].keyWindow animated:YES];
    hud.mode = MBProgressHUDModeText;
    hud.detailsLabel.text = string;
    
    hud.detailsLabel.font = TGLightWithSize(14*kScreenWidthRate);
    hud.userInteractionEnabled = NO;
    [hud hideAnimated:YES afterDelay:1.5];
}

void RSShowProgress(NSString *title, RSHUDType type) {
    MBProgressHUD *hud = [MBProgressHUD showHUDAddedTo:[UIApplication sharedApplication].keyWindow animated:YES];
    switch (type) {
        case RSHUDTypeIndeterminate:
        {
            hud.mode = MBProgressHUDModeIndeterminate;
        }
            break;
        case RSHUDTypeDeterminate:
        {
            hud.mode = MBProgressHUDModeDeterminate;
        }
            break;
        case RSHUDTypeDeterminateHorizontalBar:
        {
            hud.mode = MBProgressHUDModeDeterminateHorizontalBar;
        }
            break;
        case RSHUDTypeAnnularDeterminate:
        {
            hud.mode = MBProgressHUDModeAnnularDeterminate;
        }
            break;
        case RSHUDTypeCustomView:
        {
            hud.mode = MBProgressHUDModeCustomView;
        }
            break;
        case RSHUDTypeText:
        {
            hud.mode = MBProgressHUDModeText;
        }
            break;
        default:
            break;
    }
    hud.detailsLabel.text = title;
    hud.detailsLabel.font = TGLightWithSize(15*kScreenWidthRate);
    hud.tag = kProgressTag;
}

void RSSetProgress(CGFloat progress) {
    MBProgressHUD *hud = (MBProgressHUD *)[[UIApplication sharedApplication].delegate.window viewWithTag:kProgressTag];
    hud.progress = progress;
}

void RSHideProgress(void) {
    MBProgressHUD *hud = (MBProgressHUD *)[[UIApplication sharedApplication].delegate.window viewWithTag:kProgressTag];
    [hud hideAnimated:YES];
}

void RSShowFinish(NSString *title, BOOL isSuccess, RSHUDFinishHandle finishHandle) {
    MBProgressHUD *hud = [MBProgressHUD showHUDAddedTo:[UIApplication sharedApplication].keyWindow animated:YES];
    UIImage *image;
    if (isSuccess) {
        image = [[UIImage imageNamed:@"Checkmark"] imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
    } else {
        image = [[UIImage imageNamed:@"CheckError"] imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
    }
    UIImageView *imageView = [[UIImageView alloc] initWithImage:image];
    imageView.tintColor = [UIColor whiteColor];
    hud.customView = imageView;
    hud.mode = MBProgressHUDModeCustomView;
    hud.detailsLabel.text = title;
    hud.detailsLabel.font = TGFontWithSize(14);
    [hud hideAnimated:YES afterDelay:1.0];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (finishHandle) {
            finishHandle();
        }
    });
}

