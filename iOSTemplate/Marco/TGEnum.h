//
//  TGEnum.h
//  Tutoring
//
//  Created by ClariS on 2019/2/11.
//  Copyright © 2019年 ClariS. All rights reserved.
//

#ifndef TGEnum_h
#define TGEnum_h

typedef NS_ENUM(NSUInteger, TGEmptyViewType) {
    TGEmptyViewLoading,     // 加载中
    TGEmptyViewNothing,     // 没数据
    TGEmptyViewHaveData,    // 有数据
    TGEmptyViewError        // 加载出错
};

#endif /* TGEnum_h */
