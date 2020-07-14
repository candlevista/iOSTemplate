//
//  TGBlock.h
//  Tutoring
//
//  Created by ClariS on 2019/2/11.
//  Copyright © 2019年 ClariS. All rights reserved.
//

#ifndef TGBlock_h
#define TGBlock_h

typedef void(^TGIndexHandle)(NSInteger index);
typedef void(^TGVoidHandle)(void);
typedef void(^TGStringHandle)(NSString *text);
typedef void(^TGFloatHandle)(CGFloat value);
typedef void(^TGAnyHandle)(id value);

#endif /* TGBlock_h */
