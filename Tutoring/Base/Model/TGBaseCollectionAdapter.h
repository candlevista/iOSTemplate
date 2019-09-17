//
//  TGBaseCollectionAdapter.h
//  intochina-ios
//
//  Created by ClariS on 2018/11/21.
//  Copyright © 2018年 Wili. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <DZNEmptyDataSet/UIScrollView+EmptyDataSet.h>
#import "TGPageModel.h"

NS_ASSUME_NONNULL_BEGIN

@class TGBaseCollectionAdapter;
@protocol TGBaseCollectionAdapterDelegate <NSObject>

@optional
- (void)collectionAdapter:(TGBaseCollectionAdapter *)adapter didSelectedIndex:(NSIndexPath *)indexPath;

@end



@interface TGBaseCollectionAdapter : NSObject <UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, weak) UIViewController *viewController;

@property (nonatomic, strong) NSMutableArray *datas;
@property (nonatomic, assign) TGEmptyViewType emptyStatus;
@property (nonatomic, strong) TGPageModel *pageModel;
@property (nonatomic, copy) NSString *emptyTitle;

- (void)updateFooterStatus;

@end

NS_ASSUME_NONNULL_END
