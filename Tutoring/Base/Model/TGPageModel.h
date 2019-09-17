//
//  TGPageModel.h
//  56finance
//
//  Created by ClariS on 2018/4/6.
//

#import <Foundation/Foundation.h>

@interface TGPageModel : NSObject

@property (nonatomic, assign) NSInteger totalPageNo;        ///< 总页数
@property (nonatomic, assign) NSInteger count;              ///< 每页条数
@property (nonatomic, assign) NSInteger offset;             
@property (nonatomic, assign) NSInteger total;              ///< 总条数
@property (nonatomic, assign) NSInteger page;               ///< 当前页数
@property (nonatomic, copy) NSArray *array;
@property (nonatomic, assign, getter=isLastPage) BOOL lastPage;

- (NSInteger)nextPage;

@end


