//
//  RSHUD.h
//  Rocket Snack
//
//  Created by ClariS on 2018/6/6.
//  Copyright © 2018年 ClariS. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, RSHUDType) {
    /** 默认模式,使用系统自带的菊花*/
    RSHUDTypeIndeterminate,
    /** 用饼图显示进度 */
    RSHUDTypeDeterminate,
    /** 进度条 */
    RSHUDTypeDeterminateHorizontalBar,
    /** 圆环 */
    RSHUDTypeAnnularDeterminate,
    /** 自定义视图 */
    RSHUDTypeCustomView,
    /** 只显示文字 */
    RSHUDTypeText
};

typedef void(^RSHUDFinishHandle)(void);

/** 显示提示字 */
extern void RSShowHud(NSString *string);
/** 显示进度条 */
extern void RSShowProgress(NSString *title, RSHUDType type);
/** 设置进度 */
extern void RSSetProgress(CGFloat progress);
/** 隐藏进度条 */
extern void RSHideProgress(void);
/** 显示完成 */
extern void RSShowFinish(NSString *title, BOOL isSuccess, RSHUDFinishHandle finishHandle);


